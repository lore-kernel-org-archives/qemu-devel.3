Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAB8606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z2yc4I2k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUO4-0002Qw-FW; Tue, 15 Dec 2026 10:24:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1xdUNl-0002Je-MC
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:24:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1xdUNh-0004w7-3C
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:23:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797348236;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=e0DdkuM9+zgaFTX9cz3Db+64/JhGBje+IlPELD2fSrg=;
 b=Z2yc4I2kCRg0rPCsSVeKnE+2yA4Mw5/14aUo3wt0A+F6ODSCupMK/Ht6zImEPvWZ4oJbcj
 ouMkDPKKjhkKMiv05FNSU8M21POzXdixekyyYD0F77mGEd5a/DHSkRp6k0B13X1LzeP5zH
 IoqwE0DBEkLuLihMxaT9pn0XdxRknXY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-360-bee7PQPHMDyQRlhVu6UxaA-1; Tue,
 15 Dec 2026 15:23:50 +0000
X-MC-Unique: bee7PQPHMDyQRlhVu6UxaA-1
X-Mimecast-MFC-AGG-ID: bee7PQPHMDyQRlhVu6UxaA_1797348229
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7C973180049F; Tue, 15 Dec 2026 15:23:49 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.44.48.24])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3474518004FF; Tue, 15 Dec 2026 15:23:48 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 386DA18011E0; Tue, 15 Dec 2026 16:22:24 +0100 (CET)
From: Gerd Hoffmann <kraxel@redhat.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>,
	qemu-stable@nongnu.org
Subject: [PATCH 1/2] hw/uefi: reorganize variable attribute checks
Date: Tue, 15 Dec 2026 16:22:23 +0100
Message-ID: <20261215152224.59131-2-kraxel@redhat.com>
In-Reply-To: <20261215152224.59131-1-kraxel@redhat.com>
References: <20261215152224.59131-1-kraxel@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a new function for attribute checks.  Move attribute checks to
happen earlier in the variable update process, specifically before
the code branches into "new/update" and "delete" code paths.

Cc: qemu-stable@nongnu.org
Signed-off-by: Gerd Hoffmann <kraxel@redhat.com>
---
 hw/uefi/var-service-vars.c | 46 +++++++++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 16 deletions(-)

diff --git a/hw/uefi/var-service-vars.c b/hw/uefi/var-service-vars.c
index ef8849f81511..d3e3d164b853 100644
--- a/hw/uefi/var-service-vars.c
+++ b/hw/uefi/var-service-vars.c
@@ -241,6 +241,30 @@ static gboolean check_access(uefi_vars_state *uv, uefi_variable *var)
     return true;
 }
 
+static efi_status check_attributes(uefi_vars_state *uv, uefi_variable *old_var,
+                                   uint32_t new_attributes)
+{
+    new_attributes &= ~EFI_VARIABLE_APPEND_WRITE;
+
+    if (new_attributes & EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS) {
+        /* not implemented (deprecated in uefi spec) */
+        warn_report("%s: AUTHENTICATED_WRITE_ACCESS", __func__);
+        return EFI_UNSUPPORTED;
+    }
+
+    if (new_attributes & ~EFI_VARIABLE_ATTRIBUTE_SUPPORTED) {
+        return EFI_UNSUPPORTED;
+    }
+
+    if (old_var) {
+        if (old_var->attributes != new_attributes) {
+            return EFI_INVALID_PARAMETER;
+        }
+    }
+
+    return EFI_SUCCESS;
+}
+
 static efi_status check_update(uefi_vars_state *uv, uefi_variable *old_var,
                                uefi_variable *new_var)
 {
@@ -253,20 +277,11 @@ static efi_status check_update(uefi_vars_state *uv, uefi_variable *old_var,
     }
 
     if (new_var) {
-        if (new_var->attributes & ~EFI_VARIABLE_ATTRIBUTE_SUPPORTED) {
-            return EFI_UNSUPPORTED;
-        }
         if (!check_access(uv, new_var)) {
             return EFI_ACCESS_DENIED;
         }
     }
 
-    if (old_var && new_var) {
-        if (old_var->attributes != new_var->attributes) {
-            return EFI_INVALID_PARAMETER;
-        }
-    }
-
     if (new_var) {
         /* create + update */
         status = uefi_vars_policy_check(uv, new_var, old_var == NULL);
@@ -526,16 +541,15 @@ static size_t uefi_vars_mm_set_variable(uefi_vars_state *uv, mm_header *mhdr,
     uefi_trace_variable(__func__, va->guid, name, va->name_size);
 
     old_var = uefi_vars_find_variable(uv, va->guid, name, va->name_size);
+    status = check_attributes(uv, old_var, va->attributes);
+    if (status != EFI_SUCCESS) {
+        return uefi_vars_mm_error(mhdr, mvar, status);
+    }
+
     if (va->data_size) {
         new_var = add_variable(uv, va->guid, name, va->name_size,
                                va->attributes);
-        if (va->attributes & EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS) {
-            /* not implemented (deprecated in uefi spec) */
-            warn_report("%s: AUTHENTICATED_WRITE_ACCESS", __func__);
-            mvar->status = EFI_UNSUPPORTED;
-            goto rollback;
-        } else if (va->attributes &
-                   EFI_VARIABLE_TIME_BASED_AUTHENTICATED_WRITE_ACCESS) {
+        if (va->attributes & EFI_VARIABLE_TIME_BASED_AUTHENTICATED_WRITE_ACCESS) {
             status = uefi_vars_check_auth_2(uv, new_var, va, data);
             if (status != EFI_SUCCESS) {
                 mvar->status = status;
-- 
2.56.1


