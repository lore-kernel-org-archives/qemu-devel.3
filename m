Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E518606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=X3acCvHl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeGPj-0000WD-Pf; Thu, 17 Dec 2026 13:41:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEJ2-0006NS-3R; Thu, 17 Dec 2026 11:26:34 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEIr-0007ZG-5P; Thu, 17 Dec 2026 11:26:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523017; bh=Ha2zvgO+pgGV2Yf+Ed+lD15nrGogd1aJrYuJMjLwfo0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=X3acCvHld9gayjnPGlNnMVQALqTLqDRqfTPaC2QkaMrYnd5zuUyAW362tXR3UeDGz
 WRGzSxV8EO0kMcrsAr/hrneBwtZnQn2NcDkelRBE027AC38rgTHdgm8CyQ5Ip/YD3Z
 tyP+2ilnRTHCP9DWXlJSH8RXSwAFDrsRcyIU1N2XH5TJVtJDmnu6t0bUPtA4Wa3eJo
 huHfUQwb/v7MrloNMAtFLZGiR34veqAnalsgJrS3XGxYa3rIZp07yiljqmHOB6aHr6
 Z1idTJoo12UE1sJy8ZJ2MmjAuKNbyRnuJpJUGMEF/pJdlIgj1B1u7lvQmQlHEf50WJ
 PHkjPcREdVHfg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id DDD981F0AEB;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id DB53D47BD79;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id D69F7F02FA; Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Thomas Huth <thuth@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 53/56] hw/uefi: Fix double-free in
 build_trust_list_authvar() (CVE-2026-149289)
Date: Thu, 17 Dec 2026 18:55:47 +0300
Message-ID: <20261217155557.2570656-53-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thomas Huth <thuth@redhat.com>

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
(cherry picked from commit ac332a3c25cfccf858577f7b5a1d13e6a2b48265)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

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
2.47.3


