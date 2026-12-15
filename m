Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D88D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WooOYMhP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTLr-000470-Q8; Tue, 15 Dec 2026 09:17:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLa-00042o-Vj
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:44 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLY-0005Bw-3n
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:42 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so7145635e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344258; x=1797949058; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=keuoGfaK5cO8RqXiVCr2izOlrNwI6H6iFJy1LQwLzfw=;
 b=WooOYMhPmven6ZUDjD7EtmgnzpWJ4UDNdKLF03qHsTwkWEDssL483n7/7iVJMJuM55
 Mcfcbwda3xLGu9l38Q6hZcl0io5C8yRtJAeNBLXtwtNObot7uUspyizfC04F3urLvdZC
 WNoJE9mdREpQsTbbpkKDM8rT3WPtTuSOhA1B8uIzrzqwFjCL92JuBZL6T6RO+DMJ/53Q
 U6Pn218npqQ5l5UWpAiyQ282sNpyO39O+oo41MICAmT2sNxP8ALrGcmBAPSeOekppDvV
 S1hwd7zIgrK/nUV3JVcssLcMpiNsctejwbadt3c6Jb98R3O1SnxWosKhGVLvAAi0XIiQ
 D6bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344258; x=1797949058;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=keuoGfaK5cO8RqXiVCr2izOlrNwI6H6iFJy1LQwLzfw=;
 b=vTusJwG3rjAujnuyH68xFBdtsY9f30h2YKOCObRJWZsP0iowFXheoA22wRiwL0MV/3
 DE4kzioIXuQ9Bu2PA67qAgKtrWQlGpMPaWmcH4gqxDPvL9vI/sO7KqDESe0Cspnau4VS
 74yzx2zp/44U2iT2cAhQHQgyvU5ySxhjeXUnsS5vn4O9jsCEcQwTSRWS+L8XJAiFeV9e
 2Z5aWJaD5JNGEtHOUA6Xkr5EFgWDBYSrKARwA50Euk3fXrBgDC/k1AnknayqhR8AD5nv
 Akn93ZJTWvzHp5qn6gTIrCpsrjwrXHnN27qMehWW8unRCUHER/kp3055NunPChuObfp8
 sw/w==
X-Gm-Message-State: AB4q+uGObM7Jb9rApkFlHT3V+u7q+Ccozbhw06Y2JQb5s+p6vT26RJ2g
 ghZfh13qqWnJGXVfe7eHHbcYOm86e/aNNfKRPUX7qdc1J5DQP8Hi+5vmBYwVrJjR4lmEqAu6Yx0
 qWBy2OdQ=
X-Gm-Gg: AZFdTZegBG/+6E++Bqiq4Thy4YB28YqREpn+fsOUhl4qOYTMkR8fUede9qh1ApLW2Hv
 kbGz6SxGYnD++xxvwutWMzT5bHONz/MYxTp1FfqFz3Wwea3/EchXisAVTJ+I8hbrvtVxIYBFf/S
 rCic6OhM+6bzSxAIxpaYBdfd1ec5x6xsjFlnhLXKzATQX24SBEarhr7zcCHZyij8Z19sYlTkABt
 S+bIYeS7nZ/nZBMSzED4gCx7bymFBv9THOL1yPY1jgBTEPV01ofKaxrqggprY8cjMrFjuzUyWxd
 c/s6x8icQcLlYt83v0oCQ56mdMpV73Yc6GD2Rzhy+l6rV9LKXzKrK7tfVy+EcwKR5bCKSJqGjUt
 gc/Tcj15haDRHQRob/SzZl27h9LOlTHCeKt0O7eGTBm5eDm+jXno8i0ZkCAj76MDQwKSLGXcC/n
 rcvkvHYt+eADXlHEdTV9qqTK9jOkrpL8jyBU/Xm9ePSiA3Hczr0/H8rsP26T5Zg5Jbh21iv54zr
 dqnwT5DlwSIklVkyQ4tnIsU3WTjbD55zqH03ErrrBZ4CUZXa4ry5ttJUJ74alzpf4hf7VFt/79u
 UzXH6brCPZQ7bAeoAonjgJdryEFcgutuLJhwKxLid3jbayI4XL2K3wZP3B6SGSMPSsp41iBsee0
 9Odrol2ucyKsgCGHjIE2wfII91vhjlQ75R5whXvysvmgfusXffkawgeGcyibTUTyQiJn08CHst0
 FqrcdH0hSFO0/A41cnwHH4o0cwFRscp2aUb+aGHvKI8EWHe7UCQaw=
X-Received: by 2002:a05:600c:698d:b0:4bc:549a:d5c with SMTP id
 5b1f17b1804b1-4bc549a0f92mr131725185e9.12.1797344258107; 
 Tue, 15 Dec 2026 06:17:38 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:37 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 01/10] chardev: char-hub: also consider r == 0 as an error
Date: Tue, 15 Dec 2026 15:17:25 +0100
Message-ID: <20261215141734.52419-2-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x331.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Preparing for having qemu_chr_fe_write return 0 on EAGAIN.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 chardev/char-hub.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/chardev/char-hub.c b/chardev/char-hub.c
index 05cf722b5b..6c4e620bd9 100644
--- a/chardev/char-hub.c
+++ b/chardev/char-hub.c
@@ -65,8 +65,8 @@ static int hub_chr_write(Chardev *chr, const uint8_t *buf, int len)
             continue;
         }
         r = qemu_chr_fe_write(&d->backends[i].fe, buf, len);
-        if (r < 0) {
-            if (errno == EAGAIN) {
+        if (r <= 0) {
+            if (len != 0) {
                 /* Set index and expect to be called soon on watch wake up */
                 d->be_eagain_ind = i;
             }
-- 
2.54.0 (Apple Git-157)


