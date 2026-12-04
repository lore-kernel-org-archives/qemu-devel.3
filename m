Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479DC606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j+bFVNji
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZRdU-00015E-41; Fri, 04 Dec 2026 06:39:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZRdT-00014u-36
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:39:31 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZRdR-0006aX-5A
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:39:30 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so7193205e9.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 03:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796384367; x=1796989167; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DOwlMlGpZf/MhR7oNxfQe1eKBfxhAfOQ9txmjhpdDCs=;
 b=j+bFVNjiaZo/sItb9E2EQVAKd9XejXHM+Ia6r/gUUmSFGiD77rM1JkrtN7Aa3EXica
 YWy5Rzb3elibunpXzFeT4xcLE1i1kdF6zIXAHubBV4HO1fHfzG9w8ME+uIJotMQXHGK3
 fYPXoDkV0tGd9hG5HYqZlBnJ5ZRghC1p6ycGgAhofBajc95+TJszLODKIcscpmFUNBLV
 0IZwKlbTQ0RV4YaQIZsEt/KXgZRdLIMUNlgUrSplS5HTOJoWi4dd9qVtnGG1qvX7XUij
 U+PssyZsStZr16T3ROO2NKpTZDMInOznKj8eySqp11uJZKhhySzxgJSrNHsu9lSFk9LP
 QZFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796384367; x=1796989167;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DOwlMlGpZf/MhR7oNxfQe1eKBfxhAfOQ9txmjhpdDCs=;
 b=hl3f7XokUMSXLgW0aln3vs7Fz0xV55MzXDFBDySODFI2KPoQ9j4BzP6FgqEETbyDjm
 i5kxDyPg5cGQX0ruIgeJ//nbX6X+UqpsPzpeh3Iuqcl5ahqy5SLgLJG6Db0lGWrz6oRE
 ESifKQWUwI49BIuIcTJj55fV9aEYeuF7FTICh/UZ30rUOcPqyFqfyKDvwUEJtfDp4McC
 6Mmge4MmL8GH0EjXkIaVLAd1iuMatdpIrR0UGkHS7XT9rvx/sz8ut9Ps26SZvJcAUxUv
 JY7QEIjYSWtbaK7kJzPesrlfsQvlwieGh9L03zJUL3aCOyIs9pKzB/keFnIfZoqdSp02
 932Q==
X-Gm-Message-State: APuU4Z9Bo8k0gZRr3EKAhiSySwA8P5Vfa2z6/rKjs8JtSkQPXqKLGp2M
 zkjJ8ebKIx2q0OG6ka3cvxDt5VKctaVeOzTqwTDn2pCKk7xehtKtZljEVPLgNZ6aFzRZEj7kf7M
 qOzfg
X-Gm-Gg: AZFdTZea/sTSjnq6Acljxnz1MyuzFtPD5MUf3kUPkykjdWm5jqea71z5W7oR8HM9fVj
 qtsG4vHk0vKzl4zzksHajZXryHiA6jlA1pqB++TZ1dSiZSD0iVIQL6PTU/C1mEnRAaeawx3nf1G
 RVeiuO+WnJ+Rr34bqEYM/b/9seJDo5qVtmBXJ+gNW6RFGztSRN6XRyztcifsxz58r2nipT1xErw
 y+BJUsxsyXi9/fLJIu9MvtznCOLDVgnKXD+uxZGxteKW+kAzngOzeTXdMdG+sbfqTXPZAJz3GPY
 /+zpRfZCwTFFjDIWfkT0wicaC2GUKknE+MUDlRHxhy94gAkqU1nJo3Hi5HHenTGLFMW0c+reerh
 2x/b7HGVfeqZqTFAAfv18Ca0dV1nSBzEo12K5i+9Jrk4e/SKHhW1GoI9e9ZYg9d44gtkLQwm1Ky
 HWM535nOatPN2DtafqaM/REdY/c5T/XI5lkhIGhb0XDt3vAaUHtuIh7vp7YSsWf/EkXw/iScKed
 oIt/dPBzHiQarSijkK1arl0EMRK1nDVZLfBf08biN+7JFTyvPo2izEpvaF0YNl6NQ4TPqb2RIlT
 2kdob+4TXO/7+uTaD+Sc0mAd3gil0SkAjf9Kl7rz+MiXH58A7bDLsblSfRetWdDxcgu9VfNmTWd
 2c08DXhCv5SYmbftNd6hyhYlt41j4AXqK5Q==
X-Received: by 2002:a05:600c:3544:b0:4b7:6942:39bf with SMTP id
 5b1f17b1804b1-4bbeb8bf627mr31114325e9.28.1796384367392; 
 Fri, 04 Dec 2026 03:39:27 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b07dsm4748402f8f.30.2026.12.04.03.39.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 03:39:26 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: "Gonglei (Arei)" <arei.gonglei@huawei.com>,
 zhenwei pi <zhenwei.pi@linux.dev>, "Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 1/2] hw/virtio/virtio-crypto: Validate control request queue ID
Date: Fri,  4 Dec 2026 11:39:23 +0000
Message-ID: <20261204113924.2038677-2-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204113924.2038677-1-peter.maydell@linaro.org>
References: <20261204113924.2038677-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The virtio-crypto device processes control requests which include
a queue ID from the guest. We weren't validating this to be in
range, but simply passing it down to the backend, which might
crash or assert. Check the queue ID is in range, and fail the
operation if it is not.

Cc: qemu-stable@nongnu.org
Fixes: 59c360ca42121e6f ("virtio-crypto: add control queue handler")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3625
Reported-by: huntr bubble <https://gitlab.com/bubblehuntr>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/virtio/virtio-crypto.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/hw/virtio/virtio-crypto.c b/hw/virtio/virtio-crypto.c
index 51a99a6cf6e..9b0acc6f4f1 100644
--- a/hw/virtio/virtio-crypto.c
+++ b/hw/virtio/virtio-crypto.c
@@ -356,6 +356,7 @@ static void virtio_crypto_handle_ctrl(VirtIODevice *vdev, VirtQueue *vq)
     int ret;
     struct iovec *out_iov;
     struct iovec *in_iov;
+    uint32_t queues = vcrypto->multiqueue ? vcrypto->max_queues : 1;
 
     for (;;) {
         g_autofree struct iovec *out_iov_copy = NULL;
@@ -397,6 +398,11 @@ static void virtio_crypto_handle_ctrl(VirtIODevice *vdev, VirtQueue *vq)
 
         switch (opcode) {
         case VIRTIO_CRYPTO_CIPHER_CREATE_SESSION:
+            if (queue_id >= queues) {
+                virtio_crypto_create_session_completion(sreq,
+                                                        VIRTIO_CRYPTO_ERR);
+                break;
+            }
             sreq->cb = virtio_crypto_create_session_completion;
             ret = virtio_crypto_create_sym_session(vcrypto,
                             &ctrl.u.sym_create_session,
@@ -409,6 +415,11 @@ static void virtio_crypto_handle_ctrl(VirtIODevice *vdev, VirtQueue *vq)
             break;
 
         case VIRTIO_CRYPTO_AKCIPHER_CREATE_SESSION:
+            if (queue_id >= queues) {
+                virtio_crypto_create_session_completion(sreq,
+                                                        VIRTIO_CRYPTO_ERR);
+                break;
+            }
             sreq->cb = virtio_crypto_create_session_completion;
             ret = virtio_crypto_create_asym_session(vcrypto,
                              &ctrl.u.akcipher_create_session,
@@ -425,6 +436,11 @@ static void virtio_crypto_handle_ctrl(VirtIODevice *vdev, VirtQueue *vq)
         case VIRTIO_CRYPTO_MAC_DESTROY_SESSION:
         case VIRTIO_CRYPTO_AEAD_DESTROY_SESSION:
         case VIRTIO_CRYPTO_AKCIPHER_DESTROY_SESSION:
+            if (queue_id >= queues) {
+                virtio_crypto_destroy_session_completion(sreq,
+                                                         VIRTIO_CRYPTO_ERR);
+                break;
+            }
             sreq->cb = virtio_crypto_destroy_session_completion;
             ret = virtio_crypto_handle_close_session(vcrypto,
                    &ctrl.u.destroy_session, queue_id,
-- 
2.43.0


