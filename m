Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20680606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LchsIM87
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgv7-0006lK-D6; Wed, 02 Dec 2026 04:46:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguT-0006YT-8I
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:46:02 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguP-0005CE-4c
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:45:56 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b49a6e8212so6096735a91.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 01:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204747; x=1796809547; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O82LiL7M6kA4ezrUN+MXHY0uhEJbL4boeE8vQTO1P68=;
 b=LchsIM87tZ3lT4FcllwjY68XXiJLt5OQaok6Wd33qIFWKmlmacdlIdN06t04XzAGtT
 qNW29QmzuPHPZ4ifX58IsH7dJ/r8KckInQTmZ/o3OmG8lY3LzWIkgNt1pSVyl5oLZEHK
 kuCm7rG+dwFoQxY/uiRtnldlnA7qxj9BSJkznlIwoQ4qiIjQmFxs8QczYw3J46rYw2m0
 n024qy/g8c5tJO/1iJuPcZfeImFK8THyzbuGQ1BQEkONVf+zsOQCsl+j2F4XOluhQozj
 roppU+1vEOJ0lniytsT96o8Z1Sly4oxsvtsm1ujdL5aZHC8y8Wr6UGvF+zUJwgM84JV/
 Motw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204747; x=1796809547;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O82LiL7M6kA4ezrUN+MXHY0uhEJbL4boeE8vQTO1P68=;
 b=mVzLhkXGU3RhwimEW42nxDVx9iVH1a1Pg4EOSEzAh8BDnM1yIcF3ITWVUdzL13Sg7a
 3MRoaEqkKvMNpJHFPPlIF/dP7GBMizAHPxWiHq1MGQY+tn+iPQdNhJ9Q7mZmJA5iyrgA
 ePNHzX8VSkuFAPeFbD7s77J8Aw/V0SGnZgLExyGBF2yL9odJf8kitdCX2T5h2IgJ2Xac
 0EeIY7+dtlgurOI0d7UgNzkQx6JWOEWnkZrYze7aQICpAq1VMqPq+yExzblECw8PSomD
 fT4A05Eg3/mU3pIv1QzO8bukWudxWFVMdrmMOMuRwd+FuiTZ7s63ugOckB0HajQRugNd
 XJgw==
X-Gm-Message-State: APuU4Z/iYXXz/J5WYsrH0KdvwmCuLhIlT7rWUVvUD+Xxne/PmfqmyNt1
 Q4zcbDqXIFmKCyM/CjBXmP/LCt3PG2lz0SGwHqNggGOd2uNySlrTJP4Z
X-Gm-Gg: AZFdTZcD4ZZljtDKIsoKa7YXS2ja/1ZqTCTVDvN9VP++d0dB77vLjZI7lPwF3RgdNSz
 qHep1kSXaVAw+nEw0s3DCa65Q+1BJg3A0XpwHGxHddj/rLXegcUWzM9ILVwfGKcyIgsVEdxBzDu
 3wXTpuCn7WWE/qur6kfORopnyWmzBTaBtJAGkbBpJJ9dtRlpvx0X9Ax+nhT6qU7FWxb00nGyF/M
 8WVRHzk/+QyAljeq3D+uoQrEZjpByPQGQulCJG62JbUpHNGoCXVKFiN5DX4jvpe/cpUdtxvChCW
 JDliyMOgXQw9vHbHeSwR5Y+MMF+tZEzzowvbSHaHl1BVyDGoywsHaV/3fwIArwpc5eCUMh/EcCr
 fBFAeRwrrvHV9fCeL+66gM0F/Xh/GG28VmzygikaPbOzFKm/IEM2wmMnqfEBJHkJpL9xCqVZBxU
 bW4SPvQ5J8CGMiVUo1ZavTrHTOQWLBLMNWm75E06VCpcT5e47aEuhN9XwHuz5EL/S0zeI/F0aSZ
 yPHpzRw6HLZFWcHy5lBWEnXwrBu9guexCLSBTdlbXsrScIXIgdt93j8dUBdk1fjFlCNwU5i+h1P
 0Gne6UYOjgnZc1EDy6VWJ/y7VQvieV39Qkv3PsDWet5UnOrAbGXOeeto6RMPQLFBNHjNKq6GSlY
 jyq4Hz17JBhcHzAgs84HMev5+ChbfTB8=
X-Received: by 2002:a17:90b:2e4b:b0:3b3:886d:621 with SMTP id
 98e67ed59e1d1-3b41c9e52bamr40096340a91.34.1796204746790; 
 Wed, 02 Dec 2026 01:45:46 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:46 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:26 +0000
Subject: [PATCH 08/10] hw/char/ibex_uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-8-4c01e5a91154@gmail.com>
References: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
In-Reply-To: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Antony Pavlov <antonynpavlov@gmail.com>, Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1030.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
ibex_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/ibex_uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/ibex_uart.c b/hw/char/ibex_uart.c
index 26ed1ae..4929671 100644
--- a/hw/char/ibex_uart.c
+++ b/hw/char/ibex_uart.c
@@ -227,9 +227,9 @@ static void uart_write_tx_fifo(IbexUartState *s, const uint8_t *buf,
               (s->char_tx_time * 4));
 }
 
-static void ibex_uart_reset(DeviceState *dev)
+static void ibex_uart_reset_hold(Object *obj, ResetType type)
 {
-    IbexUartState *s = IBEX_UART(dev);
+    IbexUartState *s = IBEX_UART(obj);
 
     s->uart_intr_state = 0x00000000;
     s->uart_intr_state = 0x00000000;
@@ -545,8 +545,9 @@ static void ibex_uart_realize(DeviceState *dev, Error **errp)
 static void ibex_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, ibex_uart_reset);
+    rc->phases.hold = ibex_uart_reset_hold;
     dc->realize = ibex_uart_realize;
     dc->vmsd = &vmstate_ibex_uart;
     device_class_set_props(dc, ibex_uart_properties);

-- 
2.53.0


