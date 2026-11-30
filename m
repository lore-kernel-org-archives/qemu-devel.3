Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEB4606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzoBM++M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2EQ-0004U5-82; Mon, 30 Nov 2026 09:19:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EK-0004Nv-P0
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:44 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EG-0002Mm-HF
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:44 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f03920c4a0so64151745ad.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048379; x=1796653179; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gueBkQNKNRxzUrFsXchA9tPwjcci/uKyEDj8gGCe/BM=;
 b=AzoBM++M3KP9nV/ak+7lfrIXJd0A2lp2qovbYQ773d4ZeS4GpfIrfGH4u7zTCxN7sJ
 ipBorixuMQF0IP38x5dONm7UiPfKdbr1ya6VA5LoBQuPr47bajpRJ9peFFgixBxN22xG
 F26UqO9R1IO4lgGSaoBLfSMIZ8KikkCRWN78ZN+9CK/tkKnQIiUZXRx70qBm5pLwX+p0
 8S8GYKTCMSU8W2VuiJmYubFTMu1swPzaBHGChvVhBhrnJ1teuq/aYsYyU5WBLy1ZWMIl
 Vhrc9huK9AaOcj5d77MVhYW5NIioJigvtiGVtOUtK5SR7eEMuHv1h2PRO46f0QvMKfkD
 v+zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048379; x=1796653179;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gueBkQNKNRxzUrFsXchA9tPwjcci/uKyEDj8gGCe/BM=;
 b=PoBbCZax26ziCq6ygbONKBLTc0dPsLa/TanY2EHvYXaJrzvYopRWw94a8nNR4tLcvs
 l9Ht9SVjEsJ5BDhwYu/pKdLnaCjGflT8uuJRbqKsp/b0QcQVtZdIdCRQQBEGT5x6CUEv
 xwbSRCSK3XIWlvB/32GhivHg7Zyvcw/kKDRp6mmQLJJz9arJPOLhX4uaBkgeQWcRSEEa
 0px3a/X1L8QAa5etHxvlWTnf3vlubKyhciHZluYszFMz1kv7AwrV4hMCXAOG/zjZPjje
 Eos2Q1PFOkwSmCIuyOtEUzsRw9h8Co0aKmKNxT1IF4vd/PinWYX7LFa2nzroV+OBShSd
 57Jw==
X-Gm-Message-State: APuU4Z9mHfdRsJ2pOOtEiEDZYtUkVA2q9FHipqcRJoE6djLAn/DWI+zF
 PqpfFbDjqRry7j6Ncn5BWEc9hPWrwKfWQCIDWgddjcp+lcybvSGiBKyM
X-Gm-Gg: AZFdTZctCkBPffuBMUDqmBx5uQlZN+4AgYUcHH8tqhg8XAhgbkCK1wMYZXWL8A1MlUk
 S6yM8PqOwvLBC3TnPn9IKJfURXlumFZCNXJV6apWbw1F7eXk05Nd5wllBrC1BXBt/UpHH0VnHvy
 hSNqbzDNYHomO7cC6p6dxM1KU+hFhldbnxykNDgL4JZ/NiPLKxoz4iMEgh8YYodErMMN9rwlORI
 xwwHE9TWTKiB1+08uCatifC5VrbRTiMX7w8pN1zkeGoWMsio8iXtFoAqvsjCbb2kYzQNpG0QTmQ
 dMNyBajSvtYm3Nd9G2sZ2ewd9QY5OPXCYbdLZdwDl2g04hWCZPYYkQunLHtJ9XEjcwNZrtBX4O7
 zwlDzAFcUrBH7qRfSBXVEj8LfuDqjVVYctxoMiKqwWI/SwyvfrVosn7shWnYctRaV/6iLGbi3j6
 NHImX8dB/GA8DDcpd0UdMrpZy7GITLCPAN759fJuYMKbFzB4LtOfKkyDRTvT1L3gfjVmmVYzbdF
 awGHTxT40kxX5yGuVbmg9pawic4/Z2LT0XeCTmqw+CR+qGu/tHvhFhr6CY1O7LNcId6VJJXuyxx
 lwI1Pta2zRRrYlnZD2Ajks2hBRXlL/1yEwcdFBXJ1aZN2+c+SJC/NDu5TbkPMfHYlK3KEK2JG4L
 FGtQLznp8eZPCTuQVoAtYVlVeMOB+0CQ=
X-Received: by 2002:a17:902:f609:b0:2e9:cd03:b432 with SMTP id
 d9443c01a7336-2f03f1feec7mr314114455ad.60.1796048378951; 
 Mon, 30 Nov 2026 06:19:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:38 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:19:33 +0000
Subject: [PATCH 3/8] hw/sd/cadence_sdhci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v1-3-363b45b4769d@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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
cadence_sdhci_reset_hold().

Extract the reset logic into cadence_sdhci_do_reset() so the MMIO
software reset path does not invoke the Resettable phase handler
directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/cadence_sdhci.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/hw/sd/cadence_sdhci.c b/hw/sd/cadence_sdhci.c
index 8476baf..e89ea10 100644
--- a/hw/sd/cadence_sdhci.c
+++ b/hw/sd/cadence_sdhci.c
@@ -56,16 +56,19 @@ static void cadence_sdhci_instance_init(Object *obj)
                             &s->sdhci, TYPE_SYSBUS_SDHCI);
 }
 
-static void cadence_sdhci_reset(DeviceState *dev)
+static void cadence_sdhci_do_reset(CadenceSDHCIState *s)
 {
-    CadenceSDHCIState *s = CADENCE_SDHCI(dev);
-
     memset(s->regs, 0, CADENCE_SDHCI_REG_SIZE);
     s->regs[TO_REG(CADENCE_SDHCI_HRS00)] = CADENCE_SDHCI_HRS00_POR_VAL;
 
     device_cold_reset(DEVICE(&s->sdhci));
 }
 
+static void cadence_sdhci_reset_hold(Object *obj, ResetType type)
+{
+    cadence_sdhci_do_reset(CADENCE_SDHCI(obj));
+}
+
 static uint64_t cadence_sdhci_read(void *opaque, hwaddr addr, unsigned int size)
 {
     CadenceSDHCIState *s = opaque;
@@ -89,7 +92,7 @@ static void cadence_sdhci_write(void *opaque, hwaddr addr, uint64_t val,
          * clears to zero, so essentially this register remains unchanged.
          */
         if (val32 & CADENCE_SDHCI_HRS00_SWR) {
-            cadence_sdhci_reset(DEVICE(s));
+            cadence_sdhci_do_reset(s);
         }
 
         break;
@@ -168,10 +171,11 @@ static const VMStateDescription vmstate_cadence_sdhci = {
 static void cadence_sdhci_class_init(ObjectClass *classp, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(classp);
+    ResettableClass *rc = RESETTABLE_CLASS(classp);
 
     dc->desc = "Cadence SD/SDIO/eMMC Host Controller (SD4HC)";
     dc->realize = cadence_sdhci_realize;
-    device_class_set_legacy_reset(dc, cadence_sdhci_reset);
+    rc->phases.hold = cadence_sdhci_reset_hold;
     dc->vmsd = &vmstate_cadence_sdhci;
 }
 

-- 
2.53.0


