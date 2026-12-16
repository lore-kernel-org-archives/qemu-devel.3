Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97932606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QGXbaue9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmld-0005yE-2O; Wed, 16 Dec 2026 06:01:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1xdmlb-0005xP-BW
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:01:51 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1xdmlW-0002Hj-DC
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:01:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797418902;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rpUdvZCd98OD8f4uHKQYe6QjweeamHcd3FS2HGf9R+w=;
 b=QGXbaue9sEr0INSWYkIi59zKBEj/mcU7OsDFSl7mDLm0zSj2UCf2pxkEwsLBQRO/2E7Oxo
 0BaueSirKGPvC3HbId8Y9SqzKGjOwvSHYCSbFr1MReYxjxPYS0WhC/H7H87gkIyRBEgVB7
 vs6L+FbqWxJ6MnUkm3RSeKUblKY5Uks=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-495-iaa__XlgM86ucP_ivkS7uQ-1; Wed,
 16 Dec 2026 11:01:39 +0000
X-MC-Unique: iaa__XlgM86ucP_ivkS7uQ-1
X-Mimecast-MFC-AGG-ID: iaa__XlgM86ucP_ivkS7uQ_1797418899
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B32AD1800356; Wed, 16 Dec 2026 11:01:38 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.44.48.24])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C9307421; Wed, 16 Dec 2026 11:01:37 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id 6B95B180038D; Wed, 16 Dec 2026 12:01:35 +0100 (CET)
From: Gerd Hoffmann <kraxel@redhat.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, qemu-stable@nongnu.org,
 Luigi Leonardi <leonardi@redhat.com>
Subject: [PATCH v2 2/4] hw/uefi: block unauthenticated removal of
 authenticated variables.
Date: Wed, 16 Dec 2026 12:01:33 +0100
Message-ID: <20261216110135.288311-3-kraxel@redhat.com>
In-Reply-To: <20261216110135.288311-1-kraxel@redhat.com>
References: <20261216110135.288311-1-kraxel@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing authenticated variables requires a signed update request
(with empty data payload).

Cc: qemu-stable@nongnu.org
Fixes: CVE-2026-152197
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4666
Signed-off-by: Gerd Hoffmann <kraxel@redhat.com>
Acked-by: Luigi Leonardi <leonardi@redhat.com>
---
 hw/uefi/var-service-vars.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/hw/uefi/var-service-vars.c b/hw/uefi/var-service-vars.c
index d3e3d164b853..0e89cb525da6 100644
--- a/hw/uefi/var-service-vars.c
+++ b/hw/uefi/var-service-vars.c
@@ -580,7 +580,12 @@ static size_t uefi_vars_mm_set_variable(uefi_vars_state *uv, mm_header *mhdr,
             new_var = NULL;
         }
     } else {
-        new_var = NULL;
+        if (va->attributes & EFI_VARIABLE_TIME_BASED_AUTHENTICATED_WRITE_ACCESS) {
+            /* deleting auth variables requires an (empty) signed update */
+            return uefi_vars_mm_error(mhdr, mvar, EFI_SECURITY_VIOLATION);
+        } else {
+            new_var = NULL;
+        }
     }
 
     if (!old_var && !new_var) {
-- 
2.56.1


