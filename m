Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043DF606A680
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufub1AfT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXih-0007km-B5; Fri, 18 Dec 2026 08:09:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adityasinghv05@gmail.com>)
 id 1xeXif-0007kM-3o
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:09:57 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adityasinghv05@gmail.com>)
 id 1xeXid-0005bx-4m
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:09:56 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso4812080eec.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 05:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797599393; x=1798204193; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4PSFoF356r5TOFJMagzwzy2jOYTz7l0811tEJLTxhy4=;
 b=ufub1AfTIf+4u8/XkHBuXU58V4M8KWny2Sil9h7CGPhZv2hvqZ8VskeX153YqzRxrf
 XW7tOYwShKSvOqbzAD/HvsK4BUx7UpmAa+XkF07d2ils3yMJUCI2DXFtH32sAKfXoLZp
 ojkL4UDtxv6gorkAolbOXzqf2mRgqaKu26vL1j4EutrwheiDgy+31VUDXqYjd3d378af
 CXBURr52b+jnun+t7O5p0L4eEajXph21Mjq1szJLvYgzZ0TtTm6o5cFBsouWKoWy1urS
 mmxG4g8TffT8PwO5ki5zqZcjk1JqwejMxgwSfSmk5IVNYXA/hKMvDcQElCR9E40Geqbd
 bpCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599393; x=1798204193;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4PSFoF356r5TOFJMagzwzy2jOYTz7l0811tEJLTxhy4=;
 b=VOP9wghsudLcYPK7Z5wxdWGxeGCNKeb1HT0uUnjpMHSvr1MBmvkXvWkV3wZQlJZtAs
 CEKLKCzQPMhks6vTWKMHYNyDNJyReeXKPKwSBFJZsURXdQ5CLepdsELry9qf3JLJWWtl
 usaHAVKkmqp5SQssBV2NwTav86pa85GjINvoxZwvKSZl27gRqjtFbiCAOQxnlUeRnwsJ
 HwHJK1alm5gw89JTYTAjtufN71sYYXxp+XeXDW1CLroVH1rSPuOCx1UuiAjuKlNMFHdV
 0S1A5SWCZIP0clAsi6Xg0rL3es7Lw3GJM2uyVPUmmj/GA4oT+SCoZObA5IgyhoySW/YQ
 +qdg==
X-Gm-Message-State: AB4q+uF2rHIsz7iLKPyebUWrui8oPNuVq1Wh/TglgvmUjC9kYCXoTJlf
 Bp5RKnt1CB3sHmsJ08vzTNLHO5zujUq//dH+7SYHa5bVtQepGAjghw+EHDiwGbswYF8=
X-Gm-Gg: AZFdTZf8SKo9vkbhd+hjBREgRQMSF8V6f6Ly5t+jKqc/V9Jr2Y59yoRfcfwbHtUahRu
 mnOcfvDpe3+x0BrOVz8A2Jpqa2+fLvpM2N7nW4pUyZaCkgUmAomWJ6Lm2fOuMEosHezfE1qAMSJ
 JV/4qxOVgmcmk4uqNqZlUEMjwGMu6093jz5SH5W6MdF8Oi5rChP9swPvczBLlT9ahNSYdW4KDLd
 +V3nSjPjTLvsp3V5sZeyr1XKaOg9xMqHVCg1DQUOLwmgFqzF6Fs+MbRzc/QFnaGOme/muJhiOt5
 EebCq+QdPhQDfFwEWiqZMJGMKI1x4w/xJR1iOIyGDbB2v4KgguXsdkKQA733GqjA93NGWsxwgpt
 jrGw6UvQhFMnNq2R/lVTz0JlKOR7nGTy1pQQ436yzlW9Uw8CyNbzvtTGNpVWrCdthe6PqScvw3+
 Ew9gi2Z+drBXcKElRUrbWDrjWsyZr5oNjwTTJL344ZhPrQyhZvz0NkOE3/zMoJNwPX2CjnAmDzC
 yv/yR9vlvfYU8fynH1kYM0ckqcMza7l84sICaYd0+E2VTG/9RWV1bRz10aXTOgr/0bzwKL8XFE0
 6vdXgg6yNgqNjiB2EBmDqcoeF3a1gnYhH2xvZaUsis7VkjnPbMOAk5k=
X-Received: by 2002:a05:7301:4593:b0:36d:3c0f:cc6f with SMTP id
 5a478bee46e88-38a721ec931mr8650057eec.3.1797599392950; 
 Fri, 18 Dec 2026 05:09:52 -0800 (PST)
Received: from archlinux ([202.131.133.60]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a682d0sm31967550eec.27.2026.12.18.05.09.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:09:52 -0800 (PST)
From: Aditya Singh <adityasinghv05@gmail.com>
To: qemu-devel@nongnu.org
Cc: berrange@redhat.com, arei.gonglei@huawei.com, zhenwei.pi@linux.dev,
 th.huth+qemu@posteo.eu, Aditya Singh <adityasinghv05@gmail.com>,
 qemu-stable@nongnu.org
Subject: [PATCH v2] crypto: reject IV in qcrypto_cipher_setiv() for modes
 without one
Date: Fri, 18 Dec 2026 18:38:07 +0530
Message-ID: <20261218130807.840573-1-adityasinghv05@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=adityasinghv05@gmail.com; helo=mail-dy1-x132c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qcrypto_cipher_setiv() in crypto/cipher.c is the common entry point for
setting an IV across all crypto backends (GnuTLS, nettle, gcrypt). Until
now it passed the IV straight to the backend without checking whether
the cipher mode actually uses one. ECB never uses an IV, and in the
GnuTLS backend an ECB cipher has a NULL handle because GnuTLS can't do
ECB natively, so setting an IV passes NULL to GnuTLS and crashes QEMU.
A guest with control of its kernel or driver can trigger this by sending
a virtio-crypto AES-ECB or 3DES-ECB request with an IV through
cryptodev-builtin. The backends were also inconsistent: nettle already
rejected it, gcrypt silently ignored the IV, and GnuTLS crashed.

Check the existing mode_need_iv[] table (also used by
qcrypto_cipher_get_iv_len()) in qcrypto_cipher_setiv() before calling
the backend, and fail with "Setting IV is not supported" (matching the
nettle backend) when the mode doesn't take an IV. Keeping this check in
the generic crypto layer means the rule for which modes take an IV lives
in one place, instead of each backend or device having to handle it on
its own.

On gcrypt builds, an IV sent with an ECB request used to be silently
ignored and the request succeeded; it now returns an error. Other
in-tree callers such as block crypto (LUKS, qcow) aren't affected, since
they only call setiv when the IV length is non-zero (and it is 0 for
ECB), so in practice only the virtio-crypto path changes.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5156
Suggested-by: Daniel P. Berrangé <berrange@redhat.com>
Cc: qemu-stable@nongnu.org
AI-used-for: code
Signed-off-by: Aditya Singh <adityasinghv05@gmail.com>
---
v2:
- Moved the check to the generic qcrypto_cipher_setiv() in
  crypto/cipher.c using the existing mode_need_iv[] table, as Daniel
  suggested, instead of only fixing it in the GnuTLS backend.
- Dropped the GnuTLS-only change and the old patch 2/2
  (backends/cryptodev-builtin.c), since knowing which modes take an IV
  belongs in the crypto layer and the device check is now redundant.
- Re-tested: AES-128-ECB and 3DES-ECB with an IV return an error with no
  crash, CBC still works, and the crypto unit tests pass (9/9).

v1: https://lore.kernel.org/qemu-devel/cover.1797244173.git.adityasinghv05@gmail.com/

 crypto/cipher.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/crypto/cipher.c b/crypto/cipher.c
index 1dc912b..b25b760 100644
--- a/crypto/cipher.c
+++ b/crypto/cipher.c
@@ -201,6 +201,11 @@ int qcrypto_cipher_setiv(QCryptoCipher *cipher,
                          Error **errp)
 {
     const QCryptoCipherDriver *drv = cipher->driver;
+
+    if (!mode_need_iv[cipher->mode]) {
+        error_setg(errp, "Setting IV is not supported");
+        return -1;
+    }
     return drv->cipher_setiv(cipher, iv, niv, errp);
 }
 
-- 
2.56.1


