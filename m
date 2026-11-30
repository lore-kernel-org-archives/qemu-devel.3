Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13912606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SmzY+CS4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2EQ-0004Uh-Ak; Mon, 30 Nov 2026 09:19:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EM-0004QJ-U8
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:47 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EJ-0002O6-95
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:46 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f05b465cd1so17468975ad.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048382; x=1796653182; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TQCx3+jG2kuVORCuPs5QWOUh+qGgfTYypY27IeC8Oeo=;
 b=SmzY+CS4ad+N2tFpghg1xJ1oyXaFEnnk5fAsDF+iiyy9n4x5bWBOHkeXCvVTHw+zTx
 ORybtDDF7yg7hWtAjpL+boA3A95f9Gf6Bc4Z5WoBC/nXfhYhDy+vE3+IFWEu4Tj9mYMP
 CyNFVBwOlmm+7IcqnC7jDjCc+qlDSF5aVp0vE7NxPWF1OLFtJuKSiM+lyQ2RTcKSURlf
 kOOcMUpRZwucMap7Cke4jul1VewRke32HFctJiaOVWEgQZqNMiXxr6u+4q7bNivHWHeW
 jKozM5IlXz0+kNy95Fb2Wy+O3lqO4aodtmjRKwZ0pii6Q6qwRv5IrSvVgfFMFuxzdWxT
 p5KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048382; x=1796653182;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TQCx3+jG2kuVORCuPs5QWOUh+qGgfTYypY27IeC8Oeo=;
 b=C10agS596uL8VkEcLqaC6OheY2D5dlxqbkno2i5wIw1Zufz2nC5YubrTQhfplMFV/k
 zZWgYW0eUsWrsJ9IQ7iJ+gRlFzSjR1EJODTL92JThhKoE8VxxGCXNpC3JbBxBuRZX87G
 C4KUYCPTmgvM18om833n9qiYlGDq8SgFSEzKPwdc+krS2nh6FOk0uE8Tr2tlPvJZ5Feh
 EePwTXn6vFj4nFh3+noYe7gR2l/pFLV9Ol07ne2b5UFyO5hAjgomfaLxhY0c4HLu0qan
 eZzbN+iyokifuWR+Lnie4BirfrlyqaefN9XsxbxfzLDRQ5Gn3sPcN+82tI1uG6Gr2ysH
 XMZw==
X-Gm-Message-State: APuU4Z/Q2fnaDhyE1XWE8c3GdFHo6EVw9mkrxSzsm4b5S7JL/HVnTDn5
 Ih4EysxbA9KdtKOG6aBmnqUQrX62rMSNYczxfNPaQ7yNDUH5lXz4FI8Q
X-Gm-Gg: AZFdTZeonBbC/eeAx3hgimz7lu/N+HQXsWLTCJyYqt59vVWtefmYKhQhjdmklxZ2FpG
 +QnAm/zpL137t+coERAU6vAiK5FF3p9oOBQfwtLv18lTg3oztkvMLAgVOea1ywSeVrs67eIvPZE
 P5i/5JRyNScLx5TLlARez2Pjo8IDjq9UkZg1CKuvzZJkr6VIIjafSc5yw/X8bK5sy2vuk0Fs6B1
 XReo2pyqfwRmwm4akub97gIlNzO/AfmYfpevHJ+yIKUeW6fYnLiF9DaQxUKLnBb7UYMWtDNRF4m
 I9jEMS2MdagCLk1ozieKwrd5TwicIdS58aj3hZOMhe8UYFesJKXt3XSfuEiB0RuVsVg+EFu5DT4
 A7loo2fmkt0fH+Rw7G1sn+CS9TtGNM13pcT0v+Q/y0MBJp7qwi///ucMAESsh7hWjcYKAFv/8aH
 KNmUUMoyQrartO40m8ls87eb+gYgr3pcKrVRiREWftKykZPaRWBgfMKAn+iL44/6coyZMDI5/xP
 y0ydwnZH0fIEL86JuMpuwFm9bZUmX/vPjNNYJwYqeXQkUaK+jkr0wg03saOepo1lE9zCs7qvP8Q
 lZKJHn71ZWdsmpXibB30wOjVDuOQqekUW0bng7B5/P4wT+sSicRgNjjCfSsJBJP6Atfmp2PGhlJ
 uiTawk9+oSA33p59RLn+PdI2X2Bidcsw=
X-Received: by 2002:a17:903:2c50:b0:2e9:6972:54d7 with SMTP id
 d9443c01a7336-2f03f17e712mr298429175ad.52.1796048381828; 
 Mon, 30 Nov 2026 06:19:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:19:36 +0000
Subject: [PATCH 6/8] hw/sd/sd: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v1-6-363b45b4769d@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62e.google.com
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
sd_reset_hold().

Move the reset logic into sd_do_reset() so card insertion and CMD0
handlers do not invoke the Resettable phase handler directly.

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


