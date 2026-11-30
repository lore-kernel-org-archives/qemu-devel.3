Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37FE1606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJah21fp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2EN-0004QX-Do; Mon, 30 Nov 2026 09:19:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EL-0004OJ-Ck
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:45 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EH-0002NI-DN
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:45 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f041f88577so56764705ad.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048380; x=1796653180; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+hySlBhIfvXDoPJVjGffHd15KnmRTIEjQ7+NP8bF0Wc=;
 b=oJah21fp2xYTMDI4M3RkB6EgJo8Zf/PLi3/3LPJ9S7mhk2oLJofqY7OKLQ6qXpbNuW
 GKIpEaqSuWaeAuhytUnZEasV4EPC/htd/MYLxCoEKm0Jok5N2LFwe6WRqZM68G7YSPbE
 Na4RaeMcBOUwvyvRlCR3iX/tru+NzPRHsqQkRteUStwpgm9VIX5tnbErXYGhbsquJKP0
 kfdVhb+bxi8ic8orOSaea6itnvBLcMAi/PBNzh/LTC7ZKEFkvFeHKZ4+/39a33JXfl/o
 4z1ua0mf+6W7lh3dgjQ225ZxeAF4bzIWI9NAKrr8Je8nC6/1uoKmiZ9rvFrIBwEJTOUd
 9XHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048380; x=1796653180;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+hySlBhIfvXDoPJVjGffHd15KnmRTIEjQ7+NP8bF0Wc=;
 b=HtGh1zfxF3dc29tU30GA6L62jSg03cE++zPQ1rTGEw7aohI3umXm98Ba/f9Lqe+PXJ
 ohwbmhQaGEiDk0knMtgPK/ikWxvEwKV2/1u0VWqi94WSvxgMUx9M4n/dtUxYu+ng3YEY
 M3j8+3FSW9DzE+SjS8G86sFTDA0x8uIFjxTNeTvnAYcOqp82tfNHlggRvu1njVCFVbzq
 QRYR0ejjt8UmAyxg+Z1lwv7NsP+J5U9SzXglsvLeexQ1sItSh6m1Qa7AEGdmoBsjiQyZ
 0PWy7GY3E+qR0v3no96YcanY35yvQxXlIdGJ1o/zertItQ0aMtHc8Fuh1fQw37Mgzysa
 Vr7w==
X-Gm-Message-State: APuU4Z92lbyFxmmc/D97hJiMZ2KSgnE2/Lz4+2VVm34XIJFQpkyevf1L
 VcFP4uNmUe7l0BLYkQPBucnsP00xz7HjNeRed6ao6y6aq/7l6ueDPjMF
X-Gm-Gg: AZFdTZcwM7/J5nQVdsN9RtHWXUc824OJsHy0I0d20Pzhe5JYU/PIgWzs9fIen0MACAW
 4SfARkwQAxdFS9wpYdC+Hyy+ydMdQMPM3igwxuFLpduwoSmFmb4qHf8QYyWEdik2CNLU3rwVQOk
 wwa9YdShqOYv0VYT7KzhGU1i8BrR06wG1TGgM3b2e9yybLDUsRJWPsc7FdVPKmb/QYbdkmb35J/
 m/oR4jN19ltACUJYFwZ6+LtE2WtrCXOCckNnUBoNTnlWiUS8zDIstYuObmT/0MTCfdrvORXen6o
 eF1hDc+bJxS8lEMwhOoqD1ASSK1TB4vW9xIit41nuf96nyZ4ER5WxHRUTe1OG+Svq0O7oKN6CY8
 AXFD9fRbrRXg/q+BMJpqFagVQtnXnp98L5ZkQQyOFoOM88f175GUq+yHUxtG9G3KXw3RspcY16X
 M45iulyiZhaXTTAaElmTVdJSo4ewVGyN/naLlhzw5Dh/al1T4xVbC9ole0ftgmYZPjJFAzVN3Fs
 ovtcSgUQIeHHxP2E9j5T1jptb3TiQhRHVjlhF4FcXVp4k+Efi67/IXkqN+MC5MsznBR+8gbqw9/
 g0XFUFkva06N/mijEaQLCFv1/JnOVFmeUg8Be+zLWQYUEoCvF01J+Pn8/JeLYOPWJmhggFdieoc
 Xw5WFosYbA9pHQWaVfsFgM3y8/63V9Qs=
X-Received: by 2002:a17:902:e806:b0:2f0:2ff0:12c6 with SMTP id
 d9443c01a7336-2f03f1a495cmr343239865ad.33.1796048379941; 
 Mon, 30 Nov 2026 06:19:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:19:34 +0000
Subject: [PATCH 4/8] hw/sd/npcm7xx_sdhci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v1-4-363b45b4769d@gmail.com>
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x632.google.com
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
npcm7xx_sdhci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/npcm7xx_sdhci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/npcm7xx_sdhci.c b/hw/sd/npcm7xx_sdhci.c
index 0233d7b..cc99572 100644
--- a/hw/sd/npcm7xx_sdhci.c
+++ b/hw/sd/npcm7xx_sdhci.c
@@ -127,9 +127,9 @@ static void npcm7xx_sdhci_realize(DeviceState *dev, Error **errp)
     s->regs.prstvals[3] = NPCM7XX_PRSTVALS_3_RESET;
 }
 
-static void npcm7xx_sdhci_reset(DeviceState *dev)
+static void npcm7xx_sdhci_reset_hold(Object *obj, ResetType type)
 {
-    NPCM7xxSDHCIState *s = NPCM7XX_SDHCI(dev);
+    NPCM7xxSDHCIState *s = NPCM7XX_SDHCI(obj);
     device_cold_reset(DEVICE(&s->sdhci));
     s->regs.boottoctrl = 0;
 
@@ -152,10 +152,11 @@ static const VMStateDescription vmstate_npcm7xx_sdhci = {
 static void npcm7xx_sdhci_class_init(ObjectClass *classp, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(classp);
+    ResettableClass *rc = RESETTABLE_CLASS(classp);
 
     dc->desc = "NPCM7xx SD/eMMC Host Controller";
     dc->realize = npcm7xx_sdhci_realize;
-    device_class_set_legacy_reset(dc, npcm7xx_sdhci_reset);
+    rc->phases.hold = npcm7xx_sdhci_reset_hold;
     dc->vmsd = &vmstate_npcm7xx_sdhci;
 }
 

-- 
2.53.0


