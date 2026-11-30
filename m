Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB528606A32A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrhkBmWj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2EL-0004Nw-0g; Mon, 30 Nov 2026 09:19:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EI-0004Kt-AR
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:42 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EE-0002M8-Kc
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:42 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so60245205ad.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048377; x=1796653177; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BL7Khawadop6SMlV4pt4npwVXtVz9vKi8YqpKlyMoWc=;
 b=ZrhkBmWj/XVqDsvsAMx4pLma9lOZdnZMOsM0iuWDc3H7PoMAZ8AR5rWZzL6d1S0iYu
 ppg1S9QtWKgBJQplDkj62HeXtJ1Bb/apf8ZP8XsSlNWybfkUaoMKy+NGLAmzC7eDaBTh
 PdF3ZPLRkny1sNzVJva98w/pNFuqgdLp+4jiQ92rfwjXvL1j1QFfLROp5pxmr8+P/PLF
 SWC0rIEzZXtF042FUCX+SwF80yD+u82OzH8TjPsFjkCjC78XP72G9TS8kaLW3/r/sXuW
 47xRzE0pqMr4S/z46DbZb/nsvI2DTrRDp//Rd7fFDnnNvCrCdcvp7r4GS74YxgFk/fNK
 HAPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048377; x=1796653177;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BL7Khawadop6SMlV4pt4npwVXtVz9vKi8YqpKlyMoWc=;
 b=H2B6ytCH/7KCOHuA4jw4hUmv5aLrkBXHZjQoTR0ZdwCmFKw+5pCSbGo0IutiarYMa6
 aDaOObXSFQH4nFbUoSBuxQxtitl7zTmFd1/PJCU/Uk3wSFi9xQRyifYQ2YHz2ykmDEEq
 52Tup1LXOr7AdkBER9Ic2pHk0u17tciIixDrHGe3Y6CLdkcTPF51cV8oLhEEy2SvATkh
 13tkiFHYCmFoGzesNO83a6++77GH2bhjaa1w/0zUDo/VES4/rIqygo++iE3Y26u52MXx
 jxCCtmq/jUOHNzCDd995a9eppdd5gukoJadYQVlagE5IJIHYe4wejBfMNmLfX2R2kvrp
 CnBA==
X-Gm-Message-State: APuU4Z+kQoISJAH3y2k7Ut3oAULW7S2kEl/MAs09FNqGfhEhzPPtrPdz
 b+YutFF515HtthMScWdYbtNSPnMSeM4NUEJEFPuOBPjfVvgtDgkvryRK
X-Gm-Gg: AZFdTZcfqixdImfPOAlOt91C9gTfiJp76Zo5V6p5G1XKTLj9fXOSsTPlHa8ssBWRm35
 M1LZG9JR8KRkmBBqS3njxsgexm2Iw3jKo1LZEoP5TqRPm9SQClzJJiUvtaIn9CfEvfIytUWfPco
 QDb+vVbvtT++aIZjjcL0lu//qIpV5lyjLwZ1iUS8f5MXTmPcIMs6QMC4+thguF58wyBmtBM67q6
 bZp53Lqx7qhNWg+kJlp5mt6XeuM7DjOyOphxxg+k8jjqJzEeycWHabqz/qPMqrkYSKLOcvHBBcl
 cLccMh/KrO1zx6ZwOT/kaMkugYuDdUYr5pGEPRuRa2V3PUoOyDKpFQYScz56R8lvKcj8F3wQBWc
 31WLVKvoxNDrAoFAzmgTl7x4L5L13FeDfC3Lr3pkQsq7k4y58eJkGDID6B4fgvt0EIb5dKdvhGK
 bImefIvWdUH7RcuvI+09M3YQHghADd5EXdSPE9Ekg1/8QX7JT1yR7+e0lVnenPRU55En2FHg/qv
 i+CKesi73vT6SjHWztKmIsyGD35SsGrJrljCYEFUKRrLd83VcT3XxcmBeeCdtMdLunmEmhYvz4I
 IxO2tIWrnJgxKwO/hfC7lgHdA3nuofy0DkDMIvbW/YeuR3S41KrsT6lxsyrYbTEOo2lePD0JgxW
 apmcyNxx2Z/SOXYVg0KBDETCKtNhiIKg=
X-Received: by 2002:a17:903:4586:b0:2dd:ad73:5b6d with SMTP id
 d9443c01a7336-2f03f1452bemr321636235ad.29.1796048377008; 
 Mon, 30 Nov 2026 06:19:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:19:31 +0000
Subject: [PATCH 1/8] hw/sd/allwinner-sdhost: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v1-1-363b45b4769d@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62d.google.com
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
allwinner_sdhost_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/allwinner-sdhost.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/allwinner-sdhost.c b/hw/sd/allwinner-sdhost.c
index 87bb7df..2becd08 100644
--- a/hw/sd/allwinner-sdhost.c
+++ b/hw/sd/allwinner-sdhost.c
@@ -835,9 +835,9 @@ static void allwinner_sdhost_realize(DeviceState *dev, Error **errp)
     address_space_init(&s->dma_as, s->dma_mr, "sdhost-dma");
 }
 
-static void allwinner_sdhost_reset(DeviceState *dev)
+static void allwinner_sdhost_reset_hold(Object *obj, ResetType type)
 {
-    AwSdHostState *s = AW_SDHOST(dev);
+    AwSdHostState *s = AW_SDHOST(obj);
     AwSdHostClass *sc = AW_SDHOST_GET_CLASS(s);
 
     s->global_ctl = REG_SD_GCTL_RST;
@@ -896,8 +896,9 @@ static void allwinner_sdhost_bus_class_init(ObjectClass *klass,
 static void allwinner_sdhost_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_sdhost_reset);
+    rc->phases.hold = allwinner_sdhost_reset_hold;
     dc->vmsd = &vmstate_allwinner_sdhost;
     dc->realize = allwinner_sdhost_realize;
     device_class_set_props(dc, allwinner_sdhost_properties);

-- 
2.53.0


