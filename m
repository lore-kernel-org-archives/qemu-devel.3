Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EF3606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SY2ReB80
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY360-0004PZ-AO; Mon, 30 Nov 2026 10:15:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35Z-00046l-89
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:14:47 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35X-0004E0-Nj
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:14:44 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cdb684859cbso6151014a12.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051682; x=1796656482; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6ktp8w/S4/szvhMVPzJCVmvl0tad1GKe27/GFmsjT/k=;
 b=SY2ReB80LKJJKR35pJmGssQLxZYlTIirz+7or6/3kYhbvWIjo8IDdqaNac2ZoZKFSu
 FGUTaCHeHPszU7xLWsRVY/SWbNQmZd3NK98Gk/32MTLz8iERZB7l5120RSnIcbfHKJ5i
 WKyHFuPZqNZg3pimHv3x/EajHGWy0J2lpm/L3yxILW8/AJFWt+BxC0iGsLWTtHhCeMbE
 aJXVMM6TlqTTv6YbD8Se7nCbbTh6lSU2422nqWXh31YgIYpCZNuSryeAsehuhB5HX5RW
 tiird6hgQHeu+TWfmceFs/f4tUnMvElmapD6TuhCYcWKGxWpyFRavJl//EkyDPrIhLCG
 JcyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051682; x=1796656482;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6ktp8w/S4/szvhMVPzJCVmvl0tad1GKe27/GFmsjT/k=;
 b=DbwnTK7SfEDtA4dm2vF84lif68SSdYSBNovDWvBqkeEOVSlIzNPkdnfDKwMhMMOG9s
 mAcT+TaAE9IwK7ohFh0pzOAoX9h/uc0cEm9NVgqkBhWG2TtR66U5JeZxeEONap8b/uBy
 bwYnT9tuPHjvXkThDGU6iyTXu4keym1YVc32BQ3Zl2sXgVyVNE+xZILRnkC/0zuxkda/
 Ry6dyjvHdNGfcu9g3CBTU4dUziIwf3lJMxoO1sDVAr9LvpKkFxL9QMIHz1LnMHoaBMhr
 FtuZFNoon/dMnobuM9U3NguoaZFX0qJ4oO6UUqPB3JKpBCAlYBxRE4Na0moLpP68xp7d
 Y26Q==
X-Gm-Message-State: APuU4Z/pO7+OmADvN4INdilDNQQuH8vs0VKZDbUqkZXPewb8fcb2Jr1E
 nYR6LqmEBW38F/6WTgzFPxYW+mV3hmuZVHdGFdBzPgzTFQzhs8sV6tXo
X-Gm-Gg: AZFdTZcsATM4uYNDHfsnknNh/tgUpZJ4HzwylE+NnNGs0QzHQSyNfTgSaSC8ddGXygp
 gNEzObu9MsE8ocg7TCaInrrZcA/qSGb4B1ZeBkYjiTc96Q0bVNoVJdGWDcJHiwSUPU3N9C7Z4y6
 xl8I8H+vLEsjbQ8lws5qtJJH5K7Hv2vkKVKDTw0zpr4oWl64tBYMdsKCFqHXvjMIUGX3ww1IZ+F
 XpyLwIy5h8cysebWj8BYRQRlwWFiSypEcStv+tifDnsv+JNlVhGfu7oR1eVDCzRNsrP4InzlMYT
 FcLdpdSBt2tN3yuQC6nNcKr3+yg7YwooYxhmITi7+EML22KHGK1CYxOZy133WY1SU0tmYg/T3Dv
 V9ps11IYEyTlnuMpSbkr6mpJaluvPSCgoaT4/xf+QxbZ5pwa3HfQ0VVBZOPjwrNPWs5kzf89blq
 /U9JSL59yq85wx97pxTbU3sIidP2to7DZ7UNN9IR/8vHer2oJ5oypYK+Rv3wEUGBHzAfsB3XYjp
 1HZVIolmctGR2Kr+kNvqVKOQFrLjV4XkcSshkjSHGfciCgftAf9pJhfsphyFKz2VwuT3JLOg7rC
 RDW32DbCcBgrqtvb4wQJEFdUd3ihxQB0NUCDju7/jbR1EpFMCjii6xAJFkpApmGsogsLEq58u5L
 xDaQm2uPTn8POdaPg9+Ib2wyk8t35CwE=
X-Received: by 2002:a17:90b:3d90:b0:3ab:b39f:41b9 with SMTP id
 98e67ed59e1d1-3b41cb42c13mr29825871a91.61.1796051682066; 
 Mon, 30 Nov 2026 07:14:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm21457838a91.11.2026.11.30.07.14.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:14:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 15:14:09 +0000
Subject: [PATCH v2 8/8] hw/sd/ssi-sd: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v2-8-865a72f1ec6f@gmail.com>
References: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
In-Reply-To: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x532.google.com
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
ssi_sd_reset_hold().

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/ssi-sd.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/ssi-sd.c b/hw/sd/ssi-sd.c
index a3a9f0c..47645bc 100644
--- a/hw/sd/ssi-sd.c
+++ b/hw/sd/ssi-sd.c
@@ -300,9 +300,9 @@ static void ssi_sd_realize(SSIPeripheral *d, Error **errp)
     qbus_init(&s->sdbus, sizeof(s->sdbus), TYPE_SD_BUS, DEVICE(d), "sd-bus");
 }
 
-static void ssi_sd_reset(DeviceState *dev)
+static void ssi_sd_reset_hold(Object *obj, ResetType type)
 {
-    ssi_sd_state *s = SSI_SD(dev);
+    ssi_sd_state *s = SSI_SD(obj);
 
     s->mode = SSI_SD_CMD;
     s->cmd = 0;
@@ -320,12 +320,13 @@ static void ssi_sd_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     SSIPeripheralClass *k = SSI_PERIPHERAL_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = ssi_sd_realize;
     k->transfer = ssi_sd_transfer;
     k->cs_polarity = SSI_CS_LOW;
     dc->vmsd = &vmstate_ssi_sd;
-    device_class_set_legacy_reset(dc, ssi_sd_reset);
+    rc->phases.hold = ssi_sd_reset_hold;
     /* Reason: GPIO chip-select line should be wired up */
     dc->user_creatable = false;
 }

-- 
2.53.0


