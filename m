Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F525606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MrZLn2J0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2ES-0004XC-GX; Mon, 30 Nov 2026 09:19:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EO-0004RG-6p
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:48 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EL-0002PB-4Y
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:47 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f04fab527eso79073195ad.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048384; x=1796653184; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MnqLbdlNFWeXHZ0hFKsfYe+jskZ3yicrzZT6tVsDlj4=;
 b=MrZLn2J0A/puzCjWQXOQGpBRL/emDJ0ovu2WpT2+wm0/m3DxPDaEqRJYaWxFoKvHlg
 9vTqnncy6O3/MU07hHOQs3lqpAQZN+wvz8/jAxGPhkMHtAk1l7dPGDNuFvAC3Mx+uB5g
 EnRh/awa2U6vFAeen5wbxe8ztiP8hdps7CoPbaUJjXySWFfB6iwxsVEMWGL4zCKRsnbN
 IzQdVt/FS3YpV4xMiELT0cruHrZ2REOtMPuVLg2oq1WPYfW/4edwBPGyEqnFJqHU7YpJ
 R8BUFu9J6v+I/5ZyEcOJJSSMrj2G0bcIuT6b7A3hs0HH1uzmpUD6rSDRW1NEAy/1jfi8
 Y6iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048384; x=1796653184;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MnqLbdlNFWeXHZ0hFKsfYe+jskZ3yicrzZT6tVsDlj4=;
 b=ROQ6ERRVC0JmkW+ftmIGGr/XlCY6v929wkwxcp6T2e5KBGN+hVXJmuyKrgE+c1IqW0
 K480ghT1iq6eAAZkN3eCDl80yMgGW7hHbHRQcYICeVZQb+wnoVrJPWaKkFr50nTozeFb
 DzPiJi93Siw2Ib6vjxm/tSF6QNqgQMDFZ+SKVg8Vhlgg2xeWQDJhgj3kvvLopGdeK/24
 Qc5f77B5GaLpzb6NbdsLglUlwe4PfSIUD8qiGFlrAbDsTBv6AaFqsW4JE+63MKMed5YG
 /J0wWGWlPVXebF2OBl4kFM4u503O8h6mX5fP5b212nWFunYvKqlmCYGRG3OzTfT9XCPD
 AiAA==
X-Gm-Message-State: APuU4Z9BU3Lru9pnLAi/LfhfHha18SEQjCiYDMpjFj69fzDb1CibNhy4
 JhKT7Ejt4doWn/sMj0W8GJLsaJv5yN6ZYf5oKKhk5jusKXBcUXK06Bh5
X-Gm-Gg: AZFdTZcrIAgRa7o7ZAc2QQ6AE+5kdsalvNz7RWe2ho7tVhd1k/lDSgnhwJikx6d3Zmg
 g7mGXd6rWpeShuf/4o3hYrtkYP8LitRKnDQA3IdqfoOVdP4AzDu/KpzWL2eoAmSu1b/H8oh0Slg
 3cdoRFi2DfWX967SJIwkkrH5zHt1zwQoNpVQp/bODwSRQ18Cn8BoEoAau1cFphnFzAvIm+ovxW4
 jD0l/+aMp9LiDEhIaNlUxdXdT2N9JHRdjGOm7WI4XzkRrrPcp5Wmdm4w95EiyaJ5NrhTQ7VRG5b
 N6o7UBgojLxPacpO2qC46kC4PPyE2ZHZE+S3+nT5Km2v1DG5LrBhccKkcD6dFww25/hUfLWV+ZG
 U1FxmAspZ5THihuk54pmeIjIQGZ1NoTt/roBGKJD1wKFoXDmuvOsTtEnaHKs/1YdRe7NDO7axEs
 eRRezm9TR8Um/K7+R7idNdMHsbZUYvOaJnByVBn4jz438iM+T1/QR/J1Ox8iccHm6FG3gBdRtxJ
 zxXXoAQAm8vs/Q3a8oHAIn4arD9atfy6/DSYqFBKtMJTGZWo3g7L7YPgT1BFXXX+mvaXZLqL5kQ
 tdeXOD+JaBuOec4S9DAHgDuAG8D2EaxOvSo6wUeNF0vlL7NvcqUI+FCM1hkCbPnqZ+W2MWFCL1D
 j+SJzQfb0iXkiLEswENVE2ESbNGH4b7a30zdtqUvNNLgmwRuRtyzm
X-Received: by 2002:a17:903:2f87:b0:2ef:df75:337b with SMTP id
 d9443c01a7336-2f03f246f17mr353786365ad.48.1796048383682; 
 Mon, 30 Nov 2026 06:19:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:19:38 +0000
Subject: [PATCH 8/8] hw/sd/ssi-sd: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v1-8-363b45b4769d@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x634.google.com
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
ssi_sd_reset_hold().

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


