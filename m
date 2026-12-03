Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5F2606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXqghf5H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMQ-0003lK-KD; Wed, 02 Dec 2026 19:07:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuM9-0003ia-UY
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:27 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuM6-0005Fs-PX
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:24 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8b9c51097e2so5605910b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256441; x=1796861241; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KDDfyC2OiV1c9Eu89/gEDknR2I0/+i7RlbPqagNGU58=;
 b=kXqghf5HeoQLSDem+SRpGN/hOIDe0ZebuuTQswVMA2npeI/mGmzkwJFbi9wEo19l7w
 YCcxuD343bIYQsHHEOStLpcVYm1JoRy9ajtO87BTtXQZUrtKf2pwtHKqo2DR/bTsdFt6
 dTqSE9tZY3gq/f1HREo+dJjmLhCEOj/Ks/AerlqDGkclei/YLTgTsR/q/z1YmTzU829x
 6RMBqSKvsAik1rt05waOAJdF9Ifkm74dySyaLqXKFup9/9hRdODzMd//2cyvAp4+usyk
 MJrIQr6g/yjuz6qwXN3scTOC0hN/C364tU3CVOyB0a8S9mV8rygiZ+l9qDTMy6v9bc4C
 oVyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256441; x=1796861241;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KDDfyC2OiV1c9Eu89/gEDknR2I0/+i7RlbPqagNGU58=;
 b=tcREy7Q0/A7P6DXTwk6dLlDGsp9WSH9/8As4qwlAqpahjvV5fTwNyfTnalgqn3IqQl
 yyEcqbzVSt7eOUAAzyy/NjZ1DlzOZq4tFd3/gowyzsrn4ktFEbrYrpr7N9LvVHj5Riha
 OYO8kRvz9nqlaxC/GOnqPz9h8M+UQYtj7giqiKO6PRQwLBOrKvKO+VA72UNYtiQeOLml
 AvfcEKbm0iWhaz6INqhr1AMqbd8/ZOuKPhXP/CmQNwmNvMzlZBt1xW3GECAFAgGRLDXG
 FCNvF2EgZh0DDuq10i+NquQr+tfwVtWOBr+VZGhSejHOaUtkHDYVVewnS591oTezemam
 65qQ==
X-Gm-Message-State: APuU4Z/QS8iSLxyIsS/OP7HDCCcVnNhF7f8CK7++EqFKxjJVQ/u3bJuG
 b6UkAr6Vb25hyz61+XCL11V0hRX2PbrbIl4GGvpB5FaXLMFz+jtm7VZrU2pDyCsF
X-Gm-Gg: AZFdTZe1BkNDgPOaZMSZ53tnnJLY1q5nYGTfY4NIb94U3+WN0mabJ0+ETuAqBhv4wJ1
 DLOUqj59dH9pKK/q1u/7Ok7FjqpJQ+15LCpnAKF2DAOmm0MWJ2luXQY4tqVZzOFBCMymHNo5Qok
 PwNdKbJFdS8L0v4gEdjdLa+Knl+4KUSmpkSophPFZ2zpw+G+tCKrU0Z5gufEiX+zFhdpD7Mclvc
 Lxshd2RW8dxPaxkeec+usDvpwfhO4+Dj6gFsonjI3+Yknm4BIt78kOtEYz174UiZeAxEpQ28zUo
 PCdJGolVNpM8rAR2tQQPSOgw/73BxmYOIBBn2A6oUd6JL5hmnX40QAy9/9X3HudW3WNovcqcSFz
 ShR9UWdBJsUVQUD2Lth7fPCxEuK81pY66MW2KQWIayqLTbB9J7rKnAlIi45mteO9qlVxUApqibG
 NgcO2/YX8Q98GcMj0QVU3/NGREXibweMF//BJ09GLlQHa47fA0OaXYZ19DGDdXv53PTlFJFqpzj
 Pwy7I1UseZQ0/ITDJiWmCbU3DSljpalrMfDzqYhaKxsfPvMvFP3fy56DONXdH2IwUP7YyUbWgMf
 n5QdN0VCZ129NrHWxAIZCiwLW8eiARWHTDvRjsZB09SEM4t8fJWN9EfMM7/LZEv3xcEmCih+tt9
 dcJpnq15nvIzOgRXLi3NrqcxyiANqirY=
X-Received: by 2002:a05:6a20:3ca2:b0:3f8:99b4:bef7 with SMTP id
 adf61e73a8af0-4014a17aa7emr52320147637.7.1796256441438; 
 Wed, 02 Dec 2026 16:07:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:15 +0000
Subject: [PATCH 04/17] hw/net/lance: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-4-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42e.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
lance_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/lance.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/lance.c b/hw/net/lance.c
index 5d5bf9b961..53504fb981 100644
--- a/hw/net/lance.c
+++ b/hw/net/lance.c
@@ -120,9 +120,9 @@ static void lance_realize(DeviceState *dev, Error **errp)
     pcnet_common_init(dev, s, &net_lance_info);
 }
 
-static void lance_reset(DeviceState *dev)
+static void lance_reset_hold(Object *obj, ResetType type)
 {
-    SysBusPCNetState *d = SYSBUS_PCNET(dev);
+    SysBusPCNetState *d = SYSBUS_PCNET(obj);
 
     pcnet_h_reset(&d->state);
 }
@@ -146,11 +146,12 @@ static const Property lance_properties[] = {
 static void lance_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = lance_realize;
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
     dc->fw_name = "ethernet";
-    device_class_set_legacy_reset(dc, lance_reset);
+    rc->phases.hold = lance_reset_hold;
     dc->vmsd = &vmstate_lance;
     device_class_set_props(dc, lance_properties);
 }

-- 
2.53.0


