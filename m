Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC7C606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZgX8pkbu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmlf-0005yi-7r; Wed, 16 Dec 2026 06:01:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1xdmlc-0005xb-7N
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:01:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1xdmlW-0002HY-DJ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:01:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797418901;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=S2rWQ04Kx5dhwZF7iocMeJhmp4UPv72cJw7DJWqrLlQ=;
 b=ZgX8pkbukex0amFMaBGlnNd6RM2V4MEiUtpw3LqiI785A6tq8g2XyxFROJDJXBolL0p0Fu
 fwOr476Ll5dEIBrKfKSWhdpQ/gbYmRdrDVMcIke7Cu4tC997aUJNQOU2ifcInY7l59vAeW
 Jxd0fK9SrTeQHghivuopbpnkjW0t+j4=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-101-lBICAl5eMyW_xxicYSIeRw-1; Wed,
 16 Dec 2026 11:01:39 +0000
X-MC-Unique: lBICAl5eMyW_xxicYSIeRw-1
X-Mimecast-MFC-AGG-ID: lBICAl5eMyW_xxicYSIeRw_1797418898
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7BB1319560A5
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:01:38 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.44.48.24])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0E03F3000707; Wed, 16 Dec 2026 11:01:38 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 77AE91800399; Wed, 16 Dec 2026 12:01:35 +0100 (CET)
From: Gerd Hoffmann <kraxel@redhat.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>
Subject: [PATCH v2 3/4] hw/uefi: pass attributes to check_access()
Date: Wed, 16 Dec 2026 12:01:34 +0100
Message-ID: <20261216110135.288311-4-kraxel@redhat.com>
In-Reply-To: <20261216110135.288311-1-kraxel@redhat.com>
References: <20261216110135.288311-1-kraxel@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

check_access() needs the attributes only, not the complete variable.
Update the function and all callers.  No functional change.

Signed-off-by: Gerd Hoffmann <kraxel@redhat.com>
---
 hw/uefi/var-service-vars.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/hw/uefi/var-service-vars.c b/hw/uefi/var-service-vars.c
index 0e89cb525da6..44996892d0ff 100644
--- a/hw/uefi/var-service-vars.c
+++ b/hw/uefi/var-service-vars.c
@@ -227,14 +227,14 @@ void uefi_vars_update_storage(uefi_vars_state *uv)
     }
 }
 
-static gboolean check_access(uefi_vars_state *uv, uefi_variable *var)
+static gboolean check_access(uefi_vars_state *uv, uint32_t attributes)
 {
     if (!uv->exit_boot_service) {
-        if (!(var->attributes & EFI_VARIABLE_BOOTSERVICE_ACCESS)) {
+        if (!(attributes & EFI_VARIABLE_BOOTSERVICE_ACCESS)) {
             return false;
         }
     } else {
-        if (!(var->attributes & EFI_VARIABLE_RUNTIME_ACCESS)) {
+        if (!(attributes & EFI_VARIABLE_RUNTIME_ACCESS)) {
             return false;
         }
     }
@@ -271,13 +271,13 @@ static efi_status check_update(uefi_vars_state *uv, uefi_variable *old_var,
     efi_status status;
 
     if (old_var) {
-        if (!check_access(uv, old_var)) {
+        if (!check_access(uv, old_var->attributes)) {
             return EFI_ACCESS_DENIED;
         }
     }
 
     if (new_var) {
-        if (!check_access(uv, new_var)) {
+        if (!check_access(uv, new_var->attributes)) {
             return EFI_ACCESS_DENIED;
         }
     }
@@ -381,7 +381,7 @@ static size_t uefi_vars_mm_get_variable(uefi_vars_state *uv, mm_header *mhdr,
     }
 
     /* check permissions etc. */
-    if (!check_access(uv, var)) {
+    if (!check_access(uv, var->attributes)) {
         return uefi_vars_mm_error(mhdr, mvar, EFI_ACCESS_DENIED);
     }
 
@@ -439,7 +439,7 @@ uefi_vars_mm_get_next_variable(uefi_vars_state *uv, mm_header *mhdr,
     if (uefi_strlen(name, nv->name_size) == 0) {
         /* empty string -> first */
         var = QTAILQ_FIRST(&uv->variables);
-        while (var && !check_access(uv, var)) {
+        while (var && !check_access(uv, var->attributes)) {
             var = QTAILQ_NEXT(var, next);
         }
         if (!var) {
@@ -452,7 +452,7 @@ uefi_vars_mm_get_next_variable(uefi_vars_state *uv, mm_header *mhdr,
         }
         do {
             var = QTAILQ_NEXT(var, next);
-        } while (var && !check_access(uv, var));
+        } while (var && !check_access(uv, var->attributes));
         if (!var) {
             return uefi_vars_mm_error(mhdr, mvar, EFI_NOT_FOUND);
         }
-- 
2.56.1


