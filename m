Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602FC606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WblJxV1O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY35l-0004FI-DN; Mon, 30 Nov 2026 10:14:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35X-00043c-L7
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:14:43 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35U-0004CW-JV
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:14:43 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso6977481a12.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051679; x=1796656479; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WZNtbTnbiwmnj5mBzoAO57RsCgTsU1hcqYvcKhrjbAQ=;
 b=WblJxV1O2eOhu54O1fc80Grl4lzJHm6ftNtU4H7HHPHb3cWcumELeeLnGakbVmIKr3
 eHmBG6j/8knOjFUJlROYdiCB38BK8xtE56MChs3klN8YTni6PNCv0gCJS0GwpjdohguM
 p3b3MfNJ72NdVq0HMn8g+8nTABTiJuib5XtNTtQBVDw8iyuiqG8UOCNZL5uIi67zquXq
 R/wQWqfECkFPO7hvbg+XYz2nxesUVslnZ1EHUYk/eabl1zJKOBvhVNNTOxQQ02byjXUl
 bSzvnWy6WAL83j0NJ3tk43M/WuJl/s54eMdocnJGTLR8EbWBuomZ8AzTfsc7P70tTwv9
 jj1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051679; x=1796656479;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WZNtbTnbiwmnj5mBzoAO57RsCgTsU1hcqYvcKhrjbAQ=;
 b=nnSgWtGE7IZ/idFzEuAzQXQPbDaxEjf5XnqsYWwnrNUBVFqrb2GhjgtQsg7I4e+UWm
 vU+IDNQ1BYJMbXlkEufJjjfhMLhZK0OTvEc8E1Rwr+h1znAlHKq/+4/kUuf3lR6Voab+
 4bG06UCaItRHZuMk8DuYsJWPkLloskv15C4Ft3R7lQEKulBsXcap3VimFTlYyMP8U6nS
 pD/M16+HrlqQmPH9AfM3KgInUQEYanqqsqiLKyquGsb9FAIFtsrJfi/U6o6VVy6sqY99
 gAQomgRad+mTxTDxu2yZWZLE/djWuSrWI1+ljOBn3Sj4h4xbtjWQybRhfJiV/ksDDBck
 MnbA==
X-Gm-Message-State: APuU4Z8nbAootDrFScEB5iAKIJlQKL169TutYLTvgKiSEbrpREM+d1SJ
 jZwwOyZHes5bdb4CZtiuvJmm6YOjhNSdJ66A5Jn9dkIe1KeZVGsGfNlv
X-Gm-Gg: AZFdTZeMWzlYu1BBUqE/DFWh2OlCB0SO390sTd6/akCe7OO9RT3334jfb0qzSYPpP6e
 pjx0OToz3bDBpb0rh94fYn3I3BgUwEPf4ZuL9GplVNLh/nbV7Ac9m1qw2PWlsUBf49rzM3lnGEw
 t8R95UFkVsFZtfW8jQceGaBClu1QRdxU/2pJP8OCqzEB2tWhNRSRrCu62UWBA/9Nxsg5QLMg9IE
 djfOkpeOflH3880yVMVZMAwAarpGUie83E8wrLMAWcmaA72Jo3VB9j5AhDaBIIFssxuyWEx/G8L
 RuE/pO+K/I95ZzOJT1UzgjDl+/6ZtkNE8pqq0x6+KN+yT/DfbTaqfTBV8s3Kjt6yFLWApR+5qb3
 3yeS+WzeAF7VaZVpc9Fn4ajYREcg5L+XIET+RZ9cDy5b7gL1JBxeUr2YxpoxFdiuMhDXt3vuE9z
 bd+JVvTUqDEMu4BRAPPvMkkZS1A9mAGpwmXCPD1ieOjbvJEWWKdVQXP6FlFLX4g5N89kAEdkM62
 NTlTzjYTUiGeVGvZtaU+A2qTGTeKm+Dlmd2jcuA1eXLdrKlffcFj2YZpywnsKl+RkPEcmx1IC8Z
 9xcjo6ybv5k5F1DDPRxp4Bif4D4bv8Dtn6DK+ps6loTg0JANol0meYWh8QyyZTDpkGEyylsHmVZ
 HSA5dYpwUtezYP8WrFHnsijF6KSqhvIk=
X-Received: by 2002:a17:90b:4c07:b0:3b4:f92:ade7 with SMTP id
 98e67ed59e1d1-3b41cb20eb8mr35552872a91.52.1796051679308; 
 Mon, 30 Nov 2026 07:14:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm21457838a91.11.2026.11.30.07.14.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:14:38 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 15:14:07 +0000
Subject: [PATCH v2 6/8] hw/sd/sd: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v2-6-865a72f1ec6f@gmail.com>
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
sd_reset_hold().

Move the reset logic into sd_do_reset() so card insertion and CMD0
handlers do not invoke the Resettable phase handler directly.

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/sd.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/hw/sd/sd.c b/hw/sd/sd.c
index 81dd54b..8d2dd7e 100644
--- a/hw/sd/sd.c
+++ b/hw/sd/sd.c
@@ -911,9 +911,8 @@ static inline uint64_t sd_addr_to_wpnum(uint64_t addr)
     return addr >> (HWBLOCK_SHIFT + SECTOR_SHIFT + WPGROUP_SHIFT);
 }
 
-static void sd_reset(DeviceState *dev)
+static void sd_do_reset(SDState *sd)
 {
-    SDState *sd = SDMMC_COMMON(dev);
     SDCardClass *sc = SDMMC_COMMON_GET_CLASS(sd);
     uint64_t size;
     uint64_t sect;
@@ -958,6 +957,11 @@ static void sd_reset(DeviceState *dev)
     sd->multi_blk_cnt = 0;
 }
 
+static void sd_reset_hold(Object *obj, ResetType type)
+{
+    sd_do_reset(SDMMC_COMMON(obj));
+}
+
 static bool sd_get_inserted(SDState *sd)
 {
     return sd->blk && blk_is_inserted(sd->blk);
@@ -978,7 +982,7 @@ static void sd_cardchange(void *opaque, bool load, Error **errp)
 
     if (inserted) {
         trace_sdcard_inserted(readonly);
-        sd_reset(dev);
+        sd_do_reset(sd);
     } else {
         trace_sdcard_ejected();
     }
@@ -1674,7 +1678,7 @@ static sd_rsp_type_t sd_cmd_GO_IDLE_STATE(SDState *sd, SDRequest req)
     }
     if (sd->state != sd_inactive_state) {
         sd->state = sd_idle_state;
-        sd_reset(DEVICE(sd));
+        sd_do_reset(sd);
     }
 
     return sd_is_spi(sd) ? sd_r1 : sd_r0;
@@ -3252,7 +3256,7 @@ static void sdmmc_common_class_init(ObjectClass *klass, const void *data)
 
     device_class_set_props(dc, sdmmc_common_properties);
     dc->vmsd = &sd_vmstate;
-    device_class_set_legacy_reset(dc, sd_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = sd_reset_hold;
     dc->bus_type = TYPE_SD_BUS;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
 

-- 
2.53.0


