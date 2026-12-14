Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C988606A32F
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01P1GkHe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd71Z-0002ch-3j; Mon, 14 Dec 2026 09:27:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adityasinghv05@gmail.com>)
 id 1xd498-0001kG-DI
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:23:17 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adityasinghv05@gmail.com>)
 id 1xd496-0000en-4o
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:23:09 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-ce1b8d16c31so527492a12.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797247387; x=1797852187; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jcNa8p5HckQhd8eNm5+p6NMEJlRmP4jk71ydHeQdN8U=;
 b=01P1GkHehICaXi7PSVHRRHlF+iBktKoPTWoXQG4voISPsgrGmXeWCuUAVOeaX6HQqZ
 8G/lGOnYiz22UKWafgs1K7et29xohJQmtiTfrSXlPMCamU8sXpzWe6mxXMElBx4NUXw8
 2RuhTrBSvv9VqhT1tLcIOm+pOeQ7ZHWPdFjFiyYsFNAxdXvCpGmPOGZk2XRglMK3cmlH
 J8L8V1akk1Fe218MukRGCkYzqpxqiaDy+6XEGJhW4D063bDVyNqBe3BLzU6WltH9SrMb
 COJj+hsYllh62tnLvUivuTk2T8+ZQc+S1Xz2u4VbCsC6F8uPWYRotsBJc662XIFvUJwE
 qTHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797247387; x=1797852187;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jcNa8p5HckQhd8eNm5+p6NMEJlRmP4jk71ydHeQdN8U=;
 b=wRo47vBL0Mn6HDBZiaDI/n/54YF0cBS+o8QVE3QLaY6K3ag0Bn4QrJoGj8lsbJigwu
 qVFUBKfqIgnfszA7ImkJBVlkFSRBkglzoiDU+S0/Xnc5q24mE3tNXm054MKBhGqNi7Om
 aDimdF8Rmr9YT2hQMRwXrwg8AoaRzwgdfQeAivvjw0YW2nNJTJiYIqWjCgGTFkQ1StVm
 kklhzJa7s43Nh0vHk8FuguD6aja5nga/yKs+QBLRA5qtFejKkOKzSCyGOgJAFrPcitB7
 gpVpfHhIQhnGUjTZtkMAhl/cSP2oq0IWMtjYsSdmjtoG7S9tJce3KgDDurUyVdH1MHdw
 xTOw==
X-Gm-Message-State: AB4q+uET1GPc5nDfMJ1miQNNkOFD2U/t7TLP2xojO2PfLe9B3FxC9eLR
 VODsrHyYdc1B4RQg3YRTLIsKGab6nn81/fdmRd5cdRFV1yth+Mxl7CSbgbdtwfuQ3nU=
X-Gm-Gg: AZFdTZe8pDMOMKJkPr6XE8MHx6x2ukMVjuCWbSTGRmwK2V2obIf8EOzaeb/HB6gErsw
 5E6qNDUMtjkrl2DGTKHutmR6EgRi4ue4g9w4FFLjqzeKhkAcoWxliPuUVDqFLdTZVsr8utOjoIo
 FDYmGqFENouHZ4rQ1g27CxS1KJ2bkuWiGMlDE35E1Wc/ZJUQ4Wm09y5TsT+AWKVCfE2a4T6UTxg
 62CzYU8TSJT2T9sDzsqbko3CmBWZme/B2IXSdR6hmYxWRmrV7GnKyv9bj6xUlcbB4nXbZSV8FND
 E3G+2dYaHMbdGJ4Nx+NAgksbQCT04sbrXcJQkQ1rvSexFQ44O/CHQVoF9O0MUTh71PqJpAa8+Hg
 HXMmEp+TF5rmBvfEWP0Fhue776obtTh35l9CWo+LIPKYKggKAeVurIkxXJZNfoSQFcqXL5Jc2Cn
 qOXCKiG4UIOS7+z8pK5DaIQWxM6KU009b6YTtKesgebMe0ClxiJOw7AZ4uHfB2sgcVg4MQvLcJZ
 xW7AmhLgaG9O/YZwkXwNrYKt58dZSeNfQk/tQ52nUW0yA+A7GbcqTlAlUMkUskXY44smdGCE3kf
 4Pw+rYPBg6xNk5xhhWcuhYJWpevhiBzQzA==
X-Received: by 2002:a17:90b:4c90:b0:3b4:184c:c216 with SMTP id
 98e67ed59e1d1-3b8e072b27fmr5270154a91.53.1797247386633; 
 Mon, 14 Dec 2026 03:23:06 -0800 (PST)
Received: from archlinux ([202.131.133.60]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bededf1fsm17215958a91.1.2026.12.14.03.23.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:23:06 -0800 (PST)
From: Aditya Singh <adityasinghv05@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, berrange@redhat.com, arei.gonglei@huawei.com,
 zhenwei.pi@linux.dev, th.huth+qemu@posteo.eu,
 Aditya Singh <adityasinghv05@gmail.com>
Subject: [PATCH 1/2] crypto: reject setiv when GnuTLS cipher handle is NULL
Date: Mon, 14 Dec 2026 16:52:47 +0530
Message-ID: <0ab38ed83d7ea7e020d1e14095671df202387daa.1797244173.git.adityasinghv05@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797244173.git.adityasinghv05@gmail.com>
References: <cover.1797244173.git.adityasinghv05@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=adityasinghv05@gmail.com; helo=mail-pg1-x535.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 14 Dec 2026 09:27:31 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the GnuTLS backend, any ECB cipher (such as AES-ECB or 3DES-ECB)
leaves ctx->handle NULL, because GnuTLS has no native ECB support and
QEMU emulates it instead. If a guest with control of its
kernel/driver sends an ECB request with a block-sized IV over
virtio-crypto, qcrypto_cipher_setiv() passes that NULL handle to
gnutls_cipher_set_iv() and crashes QEMU on the host.

Check !ctx->handle before the IV-size check and return -1 instead.
Checking the handle directly guards against the NULL dereference for
any handle-less mode, and avoids a misleading IV-size error when the
cipher does not take an IV at all.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5156
Cc: qemu-stable@nongnu.org
AI-used-for: code
Signed-off-by: Aditya Singh <adityasinghv05@gmail.com>
---
 crypto/cipher-gnutls.c.inc | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/crypto/cipher-gnutls.c.inc b/crypto/cipher-gnutls.c.inc
index 963b328..5c2e8e9 100644
--- a/crypto/cipher-gnutls.c.inc
+++ b/crypto/cipher-gnutls.c.inc
@@ -213,6 +213,12 @@ qcrypto_gnutls_cipher_setiv(QCryptoCipher *cipher,
 {
     QCryptoCipherGnutls *ctx = container_of(cipher, QCryptoCipherGnutls, base);
 
+    /* ECB mode has no gnutls handle and takes no IV */
+    if (!ctx->handle) {
+        error_setg(errp, "Setting IV is not supported in ECB mode");
+        return -1;
+    }
+
     if (niv != ctx->blocksize) {
         error_setg(errp, "Expected IV size %zu not %zu",
                    ctx->blocksize, niv);
-- 
2.56.1


