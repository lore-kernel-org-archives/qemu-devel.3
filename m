Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047AA606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJdANU74
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYflz-0002oc-Jx; Wed, 02 Dec 2026 03:33:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflJ-0002Zc-Op
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:28 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflF-0001XZ-29
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:24 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3ae1da332bcso6297103a91.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200338; x=1796805138; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YEe7UvwcQEqeoxmUB/V5lZLBW+vwg92S5DLhmSfLDpo=;
 b=YJdANU74Csh0WseG0EDaaHX1zS0DEcCwEjia4FDQKUnS4wUMu9uv61h9XHqRtSseE6
 COKFlMPUYyW63rhNtGa0xkWuln6eHGjYV+h5SXEhT2oW9vXa/6ueUeocWSBoWaJ4kmpT
 XtlRVHhJcQews1bHc+6wi5iq1EvXIenpASwpowBonGX4KwnKbPp1Fi1RUNuRDXQZ3aAK
 sMeLyU8C7qR1Z8NUnmCueJ/AOGCWoHvEGx/KIah9w6ps56W9/D2TL7AjKNFVZyXRDulL
 95HH2fjd8PEFi/jYFcZaIlGVKZ28MtOQs6ua//oIYfm9KcYXD5fM3hzJ7IUqYPfQSqcB
 4i9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200338; x=1796805138;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YEe7UvwcQEqeoxmUB/V5lZLBW+vwg92S5DLhmSfLDpo=;
 b=cE8pN8Pus164FiMVpjGhum8plv5alA7HSTtFm9qIBHCEHDVcgRqK8tUb6qEhZ6Pue3
 pJPdc/tAHAgimz2THHGFW+LEUFbet5AcYIPMpB05a+oUa7vlMDrLpuoBsQZSY4xBvbgn
 ZwxTpcp6/X1hoYxOQKeDI0BXzPI3LcZYfIIk2WuU+9Vax2OFb83nMjbaRP8QopD4V78g
 sU/1Dh8wqeEW1nl9rrs3CTOBGBfBC/qYt1OFUqC6K0ZZs9MUZVUT4rXGOlhylmuR9Rln
 wmsYaN0tXIVKCkC1J/zN3TDaRdbMuBYMkuZJKUGarhOVVCL97r9N5b4UamOtayJVyUo8
 GLeA==
X-Gm-Message-State: APuU4Z+Gvy7/uN/6zY4Z1GovvDaTeSvsd16ds41RxN6c3pT3P441XLHm
 gABRm6JuC1KkZJ61/zzrf6zOD75zV8B8mKs4CdXpIFm7F/YjLGQliiUh
X-Gm-Gg: AZFdTZflJJgvIEGe7Kx1hQSbezlfhrsz58TTo7O8FgR7jwi9DELMola2hJOWKf2H2ed
 uAUxfHosChy5NJhvmLvlQNWVCgtvxZCfmfzcuxD7PByK3PlqPhj2q2QioGE3fBWAd5o69ci0MxQ
 z4GADI9mUoo71CGEtWjQkOa/SUedNKH9aAq7bp8M8GXZUlvIiOrRb0bZXo0tJ9h3aRMTA8r9gCX
 nF7DoS4TJTPSX8jgDc7MVrZcAjAVwGRDod64SDvpbdOSpph01KS5GStSAi3xaMC+xrl5jHZe4zi
 kUsIE0HHwlG8eyLq9nCUdErugxUBCICD6vEeCO4BDdkn5CnfJ62gu6i4u5BmDP7YA/+5jXrNm8F
 MzNibV4JUdPQTTAdvL69273UhfFW7d2AWSpCShNo7xSQsxny2WLEGJtoTPSwUDX7/cP7jNsALke
 +ejMQZ98CiZE3o2kWbscpRrTSPtNR3/YAK9LQy6NMtdh7tXWiWiC5bwH6cvCLlyY3ZJswOhXhCG
 x3POl8UcToRs1URx2jwXAvH7KAEusflqolBeDcqoyckIPvhUS9Fz8yUdSr+9I8PDOzUXx2F5+Gv
 F5eGgdsfAqKCLi6Gh+PryxfRwiNdCal4+/NzrogZlHAoBgEZJTDGG0dBaIgcQjxSHzAj+xjI8v8
 IGBuajDURMLGjGwzWc1r7MYXCHo2FiJo=
X-Received: by 2002:a17:90b:3b49:b0:3ac:b048:fa13 with SMTP id
 98e67ed59e1d1-3b41c9beaefmr41600885a91.67.1796200338282; 
 Wed, 02 Dec 2026 00:32:18 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:11 +0000
Subject: [PATCH 03/12] hw/gpio/bcm2838_gpio: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-3-9dfff1d55b1f@gmail.com>
References: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
In-Reply-To: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Glenn Miles <milesg@linux.ibm.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1035.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
bcm2838_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/bcm2838_gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/bcm2838_gpio.c b/hw/gpio/bcm2838_gpio.c
index 4ae7706..d02a3ca 100644
--- a/hw/gpio/bcm2838_gpio.c
+++ b/hw/gpio/bcm2838_gpio.c
@@ -295,9 +295,9 @@ static void bcm2838_gpio_write(void *opaque, hwaddr offset, uint64_t value,
     }
 }
 
-static void bcm2838_gpio_reset(DeviceState *dev)
+static void bcm2838_gpio_reset_hold(Object *obj, ResetType type)
 {
-    BCM2838GpioState *s = BCM2838_GPIO(dev);
+    BCM2838GpioState *s = BCM2838_GPIO(obj);
 
     memset(s->fsel, 0, sizeof(s->fsel));
 
@@ -367,10 +367,11 @@ static void bcm2838_gpio_realize(DeviceState *dev, Error **errp)
 static void bcm2838_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_bcm2838_gpio;
     dc->realize = &bcm2838_gpio_realize;
-    device_class_set_legacy_reset(dc, bcm2838_gpio_reset);
+    rc->phases.hold = bcm2838_gpio_reset_hold;
 }
 
 static const TypeInfo bcm2838_gpio_info = {

-- 
2.53.0


