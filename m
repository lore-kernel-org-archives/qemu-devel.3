Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A320F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOieHtW2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYTRe-0004kL-9r; Tue, 01 Dec 2026 14:23:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTQ0-0003Zj-VM
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:21:37 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPz-0003md-0f
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:21:36 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-cddc597d062so7293365a12.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 11:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152893; x=1796757693; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dJFm3JsO9ge+KFYXbvCBSSHVxy4GeEpRlHSqj1DKTe0=;
 b=qOieHtW2V6nSVf9+1+tHpX+8Yg/mKWK40T8NSaxMKJtLgtkE1YrAdTWTuOLo+QoTVS
 fheBxhOT8G9xGCssA/JkK6QlkuQOVJwfsH0c/jim03FbgavwRZlBqAoEMaLMqkyt9kj5
 EaBnehKgcnzsqdHRo71yVMf29qmMxCZxcbunhlQxGAYLhvhX55e4pZhszIjiPjGY+yDQ
 dD4bHy9cIpocK+jwRxQdIeWj5y5QJEM2GVWskkSLguv8tybN84QzBbeQf5Emlq0o8ox2
 0gx5XryG0cQ4uUUc8WNAEHGO9zzBeH4KKQaZSqYGRb38wlucJY5IlImZwpNr+CNeCpAO
 pm2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152893; x=1796757693;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dJFm3JsO9ge+KFYXbvCBSSHVxy4GeEpRlHSqj1DKTe0=;
 b=n+Tn+nYuBB8gkIajaRv/dXM2yJgdbAVh+hHITwUBtUxJoPyHEB0lm89M5VD6nemKTy
 zFNqUn7PCm8QlUM04OkilrpGBNeNTX9iuaOizAKsZyzEIJ1yfmujptA4KCX7/pMjuvC6
 W5Xc1H3R+x6TvvkKlhBH5RDaYhwpgKUQHcWzaMVSSWisaBcOMjKrK32lvumdA1+XkRjf
 RMx4F/0kCFZ7iqsHDg5qAwjUvnXpcEEosEWsr4lO4iU+uYIsZsOUiz2031P6b6mMcnnC
 nyg2fW4i/0++J8IYCEjeBwchwCNWyhd0tAlwoGlYZ0E6rFFZZYGzIgxqgL6UUrSR6b4w
 mTJw==
X-Gm-Message-State: APuU4Z94/putE718kfyE4hnkVnyYh56Fvur/AsfhF9oxUYIUtaw4TvoU
 tROT/0ykpeyA5Ps8rl3ndqeExCpGOHkeJcwNA/9LITPJOp8eEfONRudm
X-Gm-Gg: AZFdTZfTHAAXlU5+X0rUM/y3PgtGkjMZFVhesVnjmrzW0BRH/H4nzcaqePEcdQ0FdZ5
 f1dg3Nl3imoAftwOzCc/WL8S5XaXsO0DHbrlzV9K5U/kVEX5GLtm2Q/41FCd+EQ7Za830lSY+QG
 OKo5yn6U7g+shLmC6cTtQBD2t6PCv6RzIvDbZLwBUM2xga6BILkRNjEvKxzS3QCmx+hM1aadO0n
 sd+QJGHtNvr0Lu5CAyVkhBA9q0py7YDWXaDNwGLzr+AayGGuV4+ATtaM8eurFYhq0lfkdUmnx3m
 kG1jBRLl21TmCHpXgb5jfx5Zyogi/nr5o7b8H/BVik3yWd2hriXuj2g6oL2lcOTAt64OUwN8Mai
 B0KWaiO4dokEa2M1OEfJSFgGYoqIDENE0JpI6aJW7Vjlknx8saUr/NqJwRQl+/iBid/BPuWVljf
 BoYPrxcfK0r82ifJg1TGeS1o1DyIKhbjyto9hxWD1raXGzdHxiXWeUwSGQu2pGDsKykOhHiy7ZI
 5PUA7M4uF8Fr80N3GJ2dctNOjmxAyvWQ8z4Jh1++eSNWwFoU7dLvuJNoaL5vzebt6XFkumsZZHq
 7zybEHHrbX/8b5LeftQIZ0d/JCGT//fvmndtKuZjxcrjUfdUyf7T4yqE3DGk971UAS1n5hmE/HL
 kSwCbg/i1aBOwLC1tm4CxIhPEOhcxbGIIZOI8veMwmrUtT/7bXSeX
X-Received: by 2002:a17:90b:17cd:b0:3ac:6fcf:91d2 with SMTP id
 98e67ed59e1d1-3b41c8fe3d1mr40693927a91.19.1796152893221; 
 Tue, 01 Dec 2026 11:21:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 19:21:27 +0000
Subject: [PATCH 5/7] hw/rtc/m48t59-isa: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-rtc-resettable-v1-5-a447e795eaf6@gmail.com>
References: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
In-Reply-To: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Song Gao <17746591750@163.com>, Bibo Mao <maobibo@loongson.cn>, 
 Xianglai Li <lixianglai@loongson.cn>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
m48t59_reset_isa_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/rtc/m48t59-isa.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/rtc/m48t59-isa.c b/hw/rtc/m48t59-isa.c
index ea0f307..e40746e 100644
--- a/hw/rtc/m48t59-isa.c
+++ b/hw/rtc/m48t59-isa.c
@@ -83,9 +83,9 @@ static const Property m48t59_isa_properties[] = {
     DEFINE_PROP_UINT8("irq", M48txxISAState, isairq, 8),
 };
 
-static void m48t59_reset_isa(DeviceState *d)
+static void m48t59_reset_isa_hold(Object *obj, ResetType type)
 {
-    M48txxISAState *isa = M48TXX_ISA(d);
+    M48txxISAState *isa = M48TXX_ISA(obj);
     M48t59State *NVRAM = &isa->state;
 
     m48t59_reset_common(NVRAM);
@@ -117,9 +117,10 @@ static void m48txx_isa_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     NvramClass *nc = NVRAM_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = m48t59_isa_realize;
-    device_class_set_legacy_reset(dc, m48t59_reset_isa);
+    rc->phases.hold = m48t59_reset_isa_hold;
     device_class_set_props(dc, m48t59_isa_properties);
     nc->read = m48txx_isa_read;
     nc->write = m48txx_isa_write;

-- 
2.53.0


