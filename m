Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22F8606A33A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGCPHDTO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYfmg-0003MM-Ct; Wed, 02 Dec 2026 03:33:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflg-0002fG-F0
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:54 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflN-00025Y-4A
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:33 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-cc4be0e5351so8210199a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200348; x=1796805148; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JIVSy2dgyh1MBqvikYu7a2xQl+eQGyFeCKsX0qxNpUQ=;
 b=rGCPHDTOEIDPyEi/N6yxgbowxs8tEGYkYpKme39VWwMwGhOJ6Ul2M3WN6rapejVe7u
 Lbk+ccFEw1cPPzrgz8NkCDNmtEB2rZRA2GVyMng5wx5rf0vL02++k6R5w4fdRh6AnpsY
 t0v5k3WYhTUaAKJ/XelqiLikaOW6KoP8pJJCW9KffA0IBRnOT1Grer712CFwr8JyjxAY
 CxMetXqzauazao1jYlEtcg8EH+/ivtsxYomZf4uviw+Y9eKsFTE0O2OXxt8sMJIthMAG
 yEHkp0lDlHor7UcaMvYw1tFHemCc1E1JQhhSC0VEHmUzzN3mZl/ap4j7PMu+0S5xn5i3
 790Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200348; x=1796805148;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JIVSy2dgyh1MBqvikYu7a2xQl+eQGyFeCKsX0qxNpUQ=;
 b=bxpZt3StJ3di7zsDjhQBEFtq3X52YIN0Fq4b3RqbhKXorxtX6FGXaA1uRhrAEcLy85
 oxR8ADPcSUqk2ANaxpTzk/wTpFL8MC0YZU9fsP//yFTBVYtB/K0LXjOVx4Rrt3w1fFhA
 ZGZrzNc/9fOYbYmFsHGvoWb7JkokbIZjW1F8msw9uxwJkXhCff7IJWtC39qQJ+L0KTGw
 dAgx+gSVYXYHsXdAKwzm/GJONqX2LHyuD7zxTZYszKy/iEi7dAh8Iy8fF9hJYdmj7i7P
 sukWLF8gO7ec5UlNE9BR6yfXH6ibUP0TgByk+iyRygP2S6gaXiopMLKTvL2IF2t0yxtX
 bBpQ==
X-Gm-Message-State: APuU4Z/RZwo0maaP4XVvMsOE4OUZBG/QH+AX8vYG31QeQHi09HZL9vHg
 Gi7WDcjVVYnQEqP5PQyfVfL5K2+BjfnQ3J4AA3YoK6umHD3yPZS2FZZa
X-Gm-Gg: AZFdTZeEA8UqcilypJb7YylfPhnqXfLfUdYfHbWI751h6wFkJOTwRdcHCbKO0yKl/Xw
 AtbTrjbG6oaosCFLpayzcmR4b27RTbJ/9NmdR/eASKllRoTAXHz4R+5rek16sUyFU6NJLgw/QHm
 fW8R04McofXHJ1HaJIbjkkQsSvSepZQ5Urp3tYGFA5b/UO5fBYxb7iUVqf6IaBwaJkn+BDiyK2G
 hBCinRglyZdnbGmV2h8XwBHRlWQqoxfV8IAakytzKBlh6weaUziUY3NyCiLxPEJOvZCdwG7FDFq
 Yrd3MgOpfEPJV9WhBk6LDqgmPvXAvEUtaPL0HfjV7AZNbdRkp0X77/HDd5tfmZ5L294S3lGiRQG
 YTFbzKXYfyomzfTd5Y40ElAcNLo4QixD4Rosqz62BHVXrbY1Sf6K0+QzcCRcg+x/XrbaATcr/pC
 HNu7qXNWD9gHzBjFvofj925bsAROTmQJrwGZqejyyQyEoiPKLmtuBGRri8aHulTxht1IQfXReyi
 A2X+E6OmmY2ax/K5H+kqCP1knvYhkpNWOGaXuy6AA4igCOXd5jAIjR/mVtDUZP9DyoJaTaxsOx8
 UJulZnMniyCMUZNVzwZ8pwp91NsiR3qQ0R9kqD/A/H/zZ2vqdPGFOQzTnDDvtezTVcXR51DOj3k
 v/oddhI/q4TaDHjiSDRl87USakAQen84=
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id
 98e67ed59e1d1-3b5532aefe8mr14731132a91.59.1796200347792; 
 Wed, 02 Dec 2026 00:32:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:20 +0000
Subject: [PATCH 12/12] hw/gpio/sifive_gpio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-12-9dfff1d55b1f@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::533;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x533.google.com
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
sifive_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/sifive_gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/sifive_gpio.c b/hw/gpio/sifive_gpio.c
index b7a5693..3b9e15a 100644
--- a/hw/gpio/sifive_gpio.c
+++ b/hw/gpio/sifive_gpio.c
@@ -297,9 +297,9 @@ static void sifive_gpio_set(void *opaque, int line, int value)
     update_state(s);
 }
 
-static void sifive_gpio_reset(DeviceState *dev)
+static void sifive_gpio_reset_hold(Object *obj, ResetType type)
 {
-    SIFIVEGPIOState *s = SIFIVE_GPIO(dev);
+    SIFIVEGPIOState *s = SIFIVE_GPIO(obj);
 
     s->value = 0;
     s->input_en = 0;
@@ -373,11 +373,12 @@ static void sifive_gpio_realize(DeviceState *dev, Error **errp)
 static void sifive_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, sifive_gpio_properties);
     dc->vmsd = &vmstate_sifive_gpio;
     dc->realize = sifive_gpio_realize;
-    device_class_set_legacy_reset(dc, sifive_gpio_reset);
+    rc->phases.hold = sifive_gpio_reset_hold;
     dc->desc = "SiFive GPIO";
 }
 

-- 
2.53.0


