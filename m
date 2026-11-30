Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583F6606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jo1iwRui
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1wA-0004F0-CK; Mon, 30 Nov 2026 09:00:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vu-00049m-OS
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:42 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vs-0006GI-EF
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:00:41 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so6689100b3a.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047239; x=1796652039; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AknIrZ/ju9WoUsqkE+uXagEG2vUMtALqPT7xC5idds4=;
 b=jo1iwRuirTsv9/NQdVXGKS7t1UeG7b8OOJWWX0CgA5xkPTFajtilhLWdZcMXgblos3
 IafplGdirjuoVfNqBqjpshh2O5GvMG/Nt5EqG5aF3dMZ+U6l5GqfinHWL9Ki7zcXFksv
 YxtOsUCbWfEBep+TMgT4ilvgaNCCZmKbNLbzSl3fQHOu8Oy/UQ+ykqIoLbfdm7xcN0xI
 csJ6xGCIHAoyu6+lAzjyFxMmSfCgXGIlHZ3MWtHogmAaCcmo1zamOaVuvQ4m5hmLMxdJ
 DLyaZLnlBuAqPUhAGj7py5GQ7je2y10aZW/QV50m1sz17AZum3YgxcNSyZc+xZ47Ro/h
 niVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047239; x=1796652039;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AknIrZ/ju9WoUsqkE+uXagEG2vUMtALqPT7xC5idds4=;
 b=Ua5YI7LlPoIplaQeF7n2mIIh6RT+digEwDVaDaxAKKz4AX+1x2Tsrdo1Yrqy2/p+ZS
 vAeG0AKjB0VkDKfowLHUEDtuQOm4X53ry9mKcgIRJUmAu7dlHse2tQJqQBJIEIWKwszt
 MO4XrZFiceNtx9aJydQYg67Ug3dj9/XCpDD/3FFEtGpb3oO7aQIUrg31xinTjZ2r/bNj
 EPn/w8Hmc7ZaZawMzgsXzzDAL40aOKk1p3iZfeoLlbO5+WGe0DWwdG9n8QiEfCucBheC
 9XB8OmEvGfNkU2Hz3CIyN4RLTqKMXdegSoubdr099jET+QeCRIu4Nukrl956xW2X7uRp
 zK6g==
X-Gm-Message-State: APuU4Z+0akFk8QpByjJfmWSQCHNT6vw0ehCYFAmJuklUd6MbaGLKNTEE
 gaQqUTJnDR2hQzQAz0st9XYOgRfku1hZkZORF+bSsO3oUOjqtnrdhvYY
X-Gm-Gg: AZFdTZel1U+k0YOB8C/UzLt53UwfbhLY2rjcKtnQTxiMwAvcyvrala7Cs7JyE3klnEM
 HHHv1xfzyFXkl5zpybhGbF6iPrMQ79Qb53+1L9kZvQu24ikMBUmAZG9UPBuIBzwRoJhUiwr3rjL
 eRfe7WuqQjJVu9wT1kRvoUnkvRMABrIkYgLIOahW9VAk7J8YV4xK/2QM+z7Lvh92Y40+OSLbvMO
 66uY94AjgfbfarZsq9nKy9WKelBUuxLrNwdeLcVxNpVjZC9kH1WJaARmRpKW9WNA03uWVvVtfl4
 HElPMi+nTdFSbt12QOrjBdUIdidIk+GsC8oiUhr23zHZg5IDt8enVh7ovChAGAEKMyrFl4mlaq9
 SGXLmch5bbF9M++89lmaq1Aggp1gurwC+6yIqpWjpoAjecVFwx8UkGo6Z3dNmF7o9PCbIzz5VKo
 DbWXfDqnZ/OItFsWuZAq+iMrVw8IGDWDkzuTiTbkL+ChFBpqnRQqn5lXNWgqwck02s+YFU9cX1a
 DWKG0P+PsCWnmbUSZdHgeu5pmY6JSVRpRN0IecXi2mJmyG0BtGiMU4FfJM0beGmreNrWRo+SUV9
 G/cqpzEDRKZYAVfV9+X8bUOO8YC3g2Th8UbFntCsZGXgHgGFLBvz1xcJPsOgMZj5vyAQcJgUIxN
 LqUYYp75bkiX4zcLw+sKlVMkEyqxGBTw=
X-Received: by 2002:a05:6a00:3902:b0:8b4:b88a:c2d4 with SMTP id
 d2e1a72fcca58-8c87d51b319mr36643933b3a.59.1796047238728; 
 Mon, 30 Nov 2026 06:00:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:37 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:00:35 +0000
Subject: [PATCH 1/7] hw/i2c/bcm2835_i2c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-i2c-resettable-v1-1-20fd09c9c35f@gmail.com>
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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
bcm2835_i2c_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/bcm2835_i2c.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i2c/bcm2835_i2c.c b/hw/i2c/bcm2835_i2c.c
index 5f60930..15a2b2b 100644
--- a/hw/i2c/bcm2835_i2c.c
+++ b/hw/i2c/bcm2835_i2c.c
@@ -227,9 +227,9 @@ static void bcm2835_i2c_realize(DeviceState *dev, Error **errp)
     sysbus_init_irq(SYS_BUS_DEVICE(dev), &s->irq);
 }
 
-static void bcm2835_i2c_reset(DeviceState *dev)
+static void bcm2835_i2c_reset_hold(Object *obj, ResetType type)
 {
-    BCM2835I2CState *s = BCM2835_I2C(dev);
+    BCM2835I2CState *s = BCM2835_I2C(obj);
 
     /* Reset values according to BCM2835 Peripheral Documentation */
     s->c = 0x0;
@@ -261,8 +261,9 @@ static const VMStateDescription vmstate_bcm2835_i2c = {
 static void bcm2835_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, bcm2835_i2c_reset);
+    rc->phases.hold = bcm2835_i2c_reset_hold;
     dc->realize = bcm2835_i2c_realize;
     dc->vmsd = &vmstate_bcm2835_i2c;
 }

-- 
2.53.0


