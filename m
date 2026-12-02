Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B620606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tE3WjZfN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr68-00028j-NO; Wed, 02 Dec 2026 15:38:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr5B-0000ow-27
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:44 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr54-0003hH-OR
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:39 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8a05b210703so6422244b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243841; x=1796848641; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sEUbsvM6zA5gjDd7GlyRO7sLKax43huCRSPOPTejC84=;
 b=tE3WjZfNl/D2dZcoPxiUIeaifZzLl0RQNY/TaIM3w4fHa5BMkKRa7gmNDMsmmw+RMw
 d/O/nR0JfxcVW2DrHZmEMEBCvs8tq9a18eEKCjKP79VBki4IyuL4jCosfXjY6iJYo+Nc
 X2o18JVh0EU+Wm0q7VGquBbUeDQnnufiRvX7HBGitUWopRBeB2/E381nYVTu9ZW+dETt
 A1xaIzHYf+RPlneHBkFlWvC06Xgm68QJz/eowEEyyGMzjVZUlQ93tjYsbFxeoCGrA3EU
 3LTZ3dH+TPRBtwE1sN5fg8/bMiL0fdMaLYJb3v3q4uQXKCz4JyWEVsIWF0xdNI84GPPQ
 WV7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243841; x=1796848641;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sEUbsvM6zA5gjDd7GlyRO7sLKax43huCRSPOPTejC84=;
 b=i7cXhK2Ju4UW/wUmr/fYXgmAPxX55YFZ4sFKbbEbMC+2/IxCcBLJQ5s3i7Ww4rk8D2
 gl6CYeD/ymQ3RCX7eOi+NcClgnM5q7SrbhZ54JOp6BdUw5q7Ua4Kv3ubPalt9I+Kngml
 rxKMG5hGGl3ttKCA9yfxANK1gwTSfziFCLwHt34Buh0WfCNZE6+IDPUxAVlYYvOLIWhs
 yEddwV9dk4WglQjlPDyJ22wGqR8E13kPDRFUh+OJ8zw3K4dJ+ab+P5eIrXC6O8HroArF
 HsjMsZuSuIullqdeAzwJHQcYKd7lNAmwuzBRyGXbkRntzgBgifcvdLBufzTMTHcP8Wah
 iBxQ==
X-Gm-Message-State: APuU4Z/9vIYB0Rd3bX+NqosdKe2rHlnoG53WCCwcCY4UOPWz1wPbqa6I
 NV1wyYsAHmOE5+9GuH1fkO2x/LkchslGlsEAm7eKegpTakM++3xVoJuj
X-Gm-Gg: AZFdTZeNVWNEMmD/uwh6joctwSVt5/K/YKnlbyV7cv51AoGrPj2Peiv4st+0CVLWKAB
 P56ab26TnWBVBfFEs0OEy1um3NnRp5kgHx6IbHMRJkfM2rBGuoZuvUoU87saFRF8UwQkq5x6eAc
 Xh5P9uiQD9pVBe7tsuhZH+Tgckc4Bj0lITrFA/rrliyYUzmjFSEtTykwIsomUOyIDuxnSvM4EIN
 RRUQ6kNNmhJeEX03b/ZKECmYSHTu/DFOThaYgSDjkui8SMgjdTF8wQcqvnWkAHrP7W9P4pSOz2r
 cg/7roMx1PEHWbQ4an4H1MWg3IdrP67JZh3FEaxbsrnRK5uyQ8234aVHciAryF7Ov+faK8qrxMW
 fDRl3su5UYd7labfPsgWk3Y8uz+glogVNu8/SRpSg4NR0pM5UjiGnyIk1ZA/jkMBLMZM/MddUHu
 014She087lQtH0a1x24+pND22BeFtjenlq5D6yx/SBP37RmTivFAnWNli3f//87SU/Hgszikd1O
 9zchMHBC3jlFJ9xE87mMZUro1ro/WXXKPoo8JZWJr9mfGf7LqREs6lI52+VSdbTY9uddS02RiI/
 7OzwDUx1kr0WVGX53iDC4lijZs5DOi8povODlUXl4bl8A7petxVck+p3hNPJtbSJKQSGFIDwOYk
 r1xtDm8bDkCCe8SAGI96zlz0bG4AmEgA=
X-Received: by 2002:a05:6a00:4d09:b0:8c8:ee55:4e44 with SMTP id
 d2e1a72fcca58-8c8ee555082mr29350922b3a.7.1796243841211; 
 Wed, 02 Dec 2026 12:37:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:20 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:14 +0000
Subject: [PATCH 09/15] hw/display/sii9022: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-9-5a38ea0f926c@gmail.com>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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
sii9022_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/sii9022.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/sii9022.c b/hw/display/sii9022.c
index d00d3e9fc5..040ae4a040 100644
--- a/hw/display/sii9022.c
+++ b/hw/display/sii9022.c
@@ -148,9 +148,9 @@ static int sii9022_tx(I2CSlave *i2c, uint8_t data)
     return 0;
 }
 
-static void sii9022_reset(DeviceState *dev)
+static void sii9022_reset_hold(Object *obj, ResetType type)
 {
-    sii9022_state *s = SII9022(dev);
+    sii9022_state *s = SII9022(obj);
 
     s->ptr = 0;
     s->addr_byte = false;
@@ -170,12 +170,13 @@ static void sii9022_realize(DeviceState *dev, Error **errp)
 static void sii9022_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
 
     k->event = sii9022_event;
     k->recv = sii9022_rx;
     k->send = sii9022_tx;
-    device_class_set_legacy_reset(dc, sii9022_reset);
+    rc->phases.hold = sii9022_reset_hold;
     dc->realize = sii9022_realize;
     dc->vmsd = &vmstate_sii9022;
 }

-- 
2.53.0


