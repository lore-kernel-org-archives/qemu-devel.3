Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D34606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hEKDppan
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbaSM-0004aG-4c; Thu, 10 Dec 2026 04:28:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xbaSI-0004Zq-14
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:28:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xbaSF-0001aS-LO
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:28:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796894927;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=IXHzdBDrh+HFRH+NydHm7GWb8WDBEyHcr6Dk7agDTzk=;
 b=hEKDppan/RbLPo95+8PMwNDp8a/OBrjIrlmfif4il0NRnBsj6SopBo06XKHs2EsQDnFKW2
 mrW8UvEIuOy/MbMQVIsiOP4DGWEnBC3u9vZEUuwFxKzEEF+Nor7an0F1seo4/AhJImfrfX
 q9O3WjVbzOVxOWaXPEr+Zewt7meUW+k=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-529-wrjcgOu0M6qK5EIhupRwgA-1; Thu,
 10 Dec 2026 09:28:41 +0000
X-MC-Unique: wrjcgOu0M6qK5EIhupRwgA-1
X-Mimecast-MFC-AGG-ID: wrjcgOu0M6qK5EIhupRwgA_1796894920
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A600A188FEF8; Thu, 10 Dec 2026 09:28:39 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id DB6071956048; Thu, 10 Dec 2026 09:28:36 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Gerd Hoffmann <kraxel@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>
Cc: qemu-devel@nongnu.org,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 "Michael S . Tsirkin" <mst@redhat.com>, qemu-stable@nongnu.org
Subject: [PATCH] hw/uefi: Fix double-free in build_trust_list_authvar()
 (CVE-2026-149289)
Date: Thu, 10 Dec 2026 10:28:35 +0100
Message-ID: <20261210092835.234286-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When gnutls_x509_crt_import(signer, ...) fails in the function
build_trust_list_authvar(), the error path frees the "signer" variable
with gnutls_x509_crt_deinit(signer) and jumps to the "done:" label
without clearing the pointer.
The "done:" then calls gnutls_x509_crt_deinit(signer) again, operating
on freed memory that has already been freed.

The code can be triggered by guest code running in kernel mode, and this
could cause either a crash of QEMU, or in the worst case, with exploiting
some other bugs and heap grooming, even a guest-to-host escape (e.g. on
older versions of glibc that still support "__free_hook", see
https://gitlab.com/qemu-project/qemu/-/work_items/5142).

Fixes: 3e33af2cb306 ("hw/uefi: add var-service-pkcs7.c")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5062
Reported-by: Kunwei Wu
Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 hw/uefi/var-service-pkcs7.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/hw/uefi/var-service-pkcs7.c b/hw/uefi/var-service-pkcs7.c
index a47f36492ff..6de92f24fd0 100644
--- a/hw/uefi/var-service-pkcs7.c
+++ b/hw/uefi/var-service-pkcs7.c
@@ -281,7 +281,6 @@ static gnutls_x509_trust_list_t build_trust_list_authvar(gnutls_pkcs7_t pkcs7,
     if (rc < 0) {
         warn_report("gnutls_x509_crt_import error: %s",
                     gnutls_strerror(rc));
-        gnutls_x509_crt_deinit(signer);
         goto done;
     }
 
-- 
2.56.1


