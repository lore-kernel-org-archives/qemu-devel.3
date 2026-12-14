Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556FA606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ea6c3Q2Q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd71Y-0002cA-Dw; Mon, 14 Dec 2026 09:27:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adityasinghv05@gmail.com>)
 id 1xd49D-0001l0-ON
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:23:23 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adityasinghv05@gmail.com>)
 id 1xd49A-00018r-Vc
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:23:15 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so1306891a91.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797247390; x=1797852190; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Rx1nqLwbsa1ufQcfzH7yibyd54lFzuluNaw/jn2/v+Y=;
 b=ea6c3Q2QzIAEY5Tx6KFzN1eClidct++TlFlc8ELdwZ6BfDy4xFVQJbAnM8rk4PSf6n
 TOmAmi95QTTg9MeLun81dHUjtCCLl2rbmYfSDJGc6zfvMNrp+jHxqfph7qA+sFHaqdhq
 3S1Lx1+e53jduZckWFba8CAYmEFFmt+gP11o5kskz0oQQGUojW/0TivV+U5JL1uGYlEo
 dAtihW8hTL1Nn5q/Qx+w4HZCmwsUu0VQ35jkKDyKbsGoilx26q2rqZQRQhQ8VVBI6PAi
 Q4JgfqQ5xo7L9yVNg1cu9vKTR9dzAxV9p4fRl47uomiP0HHsbhgowDMmrvLje8MfNKJW
 lwfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797247390; x=1797852190;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Rx1nqLwbsa1ufQcfzH7yibyd54lFzuluNaw/jn2/v+Y=;
 b=YFXf0hdwM008ct/55G71eQwNiXHDF6mRzkM5xhZYP3w0kYpAA2rdsHVQHdBSI0VCYT
 vZwrRpXhrqD6g6E8M+NG0rwFNoDP3eumTMKb+0A/yHdhnk8GzkHycrtRs2+CRuT4mUud
 FUlMhIBoNX+ENJlpjs/U7+3B4SWmQsVMmLXOYq13ukbg4TqSL0JZ9PB5+dO4fiA0zk6L
 LSiXkoVZguzS3vz2pEyFOM8evpXQz7qZE7Ve3PBoC8QcZs4gYhiwVyw4P9nhBfEHVVV1
 aHCBKiTKsQ06V7UGZKQUU+2Uz6H94NgvJpiT5w9tIPHKibIAV4jBf9HJ2Wfpkd8xwwk2
 0CDw==
X-Gm-Message-State: AB4q+uFG65KEpUYs/cVwm1mCqAbH/cmaXr6cy0TERhQK9pyUXDbeFMaf
 BUmJDHDvkfpGXTACznU00MnaoXQQA+PeEwA2FswIqRbLALw3hCV3rkiEHzj+ndnN
X-Gm-Gg: AZFdTZeHGP82mzXqrzoOJ6X6bBSaFDMMmGPX7UMTwogoEGH3T9yV3BlQgKQqKuLQVJD
 i/zXnvCwionORh2+C7eRaDek9UQnn6i/iSr/rxW14CBRFHC3V23KXh1ibr6zu+Wu0G8JOC0TX0U
 O3zD1rVHmRxi/jCHLZ66qv9Iz3MQCl9P8zVG8YbOVnUnhgdaaj2t11B19JSXL4p/S065pvSBDii
 Ay+jfllOb44ti+AgHsJsfzEIDt5kUgf8PbYkgXo7DWZMOinFtUykBjvcE/tAu/XJPxus3DkrZDO
 kc6IPVT/N3flMTs5mCTfPtfa/W+tkNWJdFIIXPVfTal6wBfN4f4CqA20UkANRZXJKWmz5pkz4Nv
 +CRwOe4gvbjfiQSc0Ygj1EB7V9xRbEYYXYZaBFUPgZZsuPuaMTHAv96poLrNFTgs6a+J3DOKfif
 paQ8qb9lADU9IU0eJxXab84uJxveqHzU1FYEu1XA0B7ZKQU1JD+OE8CHoR1Q6VQ1tKGUS+lgES9
 fK08Dn023y8MO5xFOdfgx2qOmLG8kJLaQ1EHVgfmED+saKjQrU5DtBpBVf6iChBl5D8bJPqQqAa
 RH1PfiaVQiZfUshLjnX59ExjApUQdXZ4
X-Received: by 2002:a17:90b:2f4d:b0:3a4:ca46:840f with SMTP id
 98e67ed59e1d1-3b8e05e0959mr4654925a91.8.1797247389892; 
 Mon, 14 Dec 2026 03:23:09 -0800 (PST)
Received: from archlinux ([202.131.133.60]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bededf1fsm17215958a91.1.2026.12.14.03.23.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 03:23:09 -0800 (PST)
From: Aditya Singh <adityasinghv05@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, berrange@redhat.com, arei.gonglei@huawei.com,
 zhenwei.pi@linux.dev, th.huth+qemu@posteo.eu,
 Aditya Singh <adityasinghv05@gmail.com>
Subject: [PATCH 2/2] cryptodev-builtin: reject non-zero IV length for ECB
 ciphers
Date: Mon, 14 Dec 2026 16:52:48 +0530
Message-ID: <215fda072c9011c5d9df38bd5bca3c35fbd52c16.1797244173.git.adityasinghv05@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797244173.git.adityasinghv05@gmail.com>
References: <cover.1797244173.git.adityasinghv05@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=adityasinghv05@gmail.com; helo=mail-pj1-x1032.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

In cryptodev_builtin_sym_operation(), op_info->iv_len comes from the
guest's virtio-crypto request and is passed to qcrypto_cipher_setiv()
even for ECB ciphers, which do not use an IV. On GnuTLS builds, a
guest with control of its kernel/driver can send an ECB
request (AES or 3DES) with a block-sized iv_len and crash QEMU on the
host.

Reject ECB requests with op_info->iv_len > 0 before calling
qcrypto_cipher_setiv(), so the guest gets an error instead. Placing
the check inside the existing iv_len > 0 branch leaves normal ECB
requests without an IV unaffected, and makes behaviour consistent
across all crypto backends.

On gcrypt builds, an IV sent with an ECB request was previously
ignored silently and the request succeeded; it now fails with an
error.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5156
Cc: qemu-stable@nongnu.org
AI-used-for: code
Signed-off-by: Aditya Singh <adityasinghv05@gmail.com>
---
 backends/cryptodev-builtin.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/backends/cryptodev-builtin.c b/backends/cryptodev-builtin.c
index 55a3fbd..5250bbc 100644
--- a/backends/cryptodev-builtin.c
+++ b/backends/cryptodev-builtin.c
@@ -457,6 +457,10 @@ static int cryptodev_builtin_sym_operation(
     }
 
     if (op_info->iv_len > 0) {
+        if (sess->cipher->mode == QCRYPTO_CIPHER_MODE_ECB) {
+            error_setg(errp, "IV is not supported in ECB mode");
+            return -VIRTIO_CRYPTO_ERR;
+        }
         ret = qcrypto_cipher_setiv(sess->cipher, op_info->iv,
                                    op_info->iv_len, errp);
         if (ret < 0) {
-- 
2.56.1


