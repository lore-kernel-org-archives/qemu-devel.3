Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D5D606A681
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hjZ0k11V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbevh-0000ww-DK; Thu, 10 Dec 2026 09:15:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xbevf-0000r7-F1
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 09:15:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xbevd-0004IQ-II
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 09:15:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796912125;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Pzzxc4IRAWu40frKl78BO98XIGltJMss5CbnfYnU0sI=;
 b=hjZ0k11VYQuoBfGIm5Rb8p7Dg3jBVcYqy8eJftEesbXeasCBD3S05ERdApgaTTa1il4H6P
 dwF3e9ElAh+6DJQ+AqfGb30T2ETRYdX0C+biC3Scz6d+Wj8XIhozZsqK05gGAtY144FuLG
 /apfWectOTDO/LWj9iHAltfsordFEME=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-461-DmmtNNvSPVuj1uP-d6SpWQ-1; Thu,
 10 Dec 2026 14:15:22 +0000
X-MC-Unique: DmmtNNvSPVuj1uP-d6SpWQ-1
X-Mimecast-MFC-AGG-ID: DmmtNNvSPVuj1uP-d6SpWQ_1796912121
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6C56A1882ED0; Thu, 10 Dec 2026 14:15:21 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B668F3001451; Thu, 10 Dec 2026 14:15:18 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: qemu-devel@nongnu.org,
	Richard Henderson <richard.henderson@linaro.org>
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PULL 7/7] hw/uefi: Fix double-free in build_trust_list_authvar()
 (CVE-2026-149289)
Date: Thu, 10 Dec 2026 15:14:54 +0100
Message-ID: <20261210141454.310269-8-thuth@redhat.com>
In-Reply-To: <20261210141454.310269-1-thuth@redhat.com>
References: <20261210141454.310269-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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

CVE: CVE-2026-149289
Fixes: 3e33af2cb306 ("hw/uefi: add var-service-pkcs7.c")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5062
Reported-by: Kunwei Wu
Message-ID: <20261210092835.234286-1-thuth@redhat.com>
Reviewed-by: Alex Bennée <alex.bennee@linaro.org>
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


