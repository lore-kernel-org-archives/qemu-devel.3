Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6A6606A69C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzrvZCDg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYfmv-00042N-7c; Wed, 02 Dec 2026 03:34:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflg-0002fF-F7
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:54 -0500
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflL-0001xT-P0
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:32:30 -0500
Received: by mail-pg1-x52a.google.com with SMTP id
 41be03b00d2f7-cded697ba49so2359973a12.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200346; x=1796805146; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t9xDN8JV8LQpXQ1O21YvhR3m4kveMm3epEUfhKmrQus=;
 b=rzrvZCDgtsq2Si+czSLwJ2BHG/+VzUzksKGRYW5yK77PWy/IXW4ptsIuZkr8QArYff
 Hso3LNwNHLD2Cvw3s6R4Lhwq6IP6dKbjpXrkCUYjtUbWdg2/tiM61SivsvY2ITi+apx5
 JxbQwjb5G7wfqk1cCDMp6344ypTKZh/5+Wzmlf2pgLNslWMLR6FtwwOeAj929sXprDHS
 WUOCtwwtlH08LEJkquTdhAKkvoPxQZ5RJORlUOdrRf5E/RzLVJYLD15JMKSwMbOCyDcZ
 T7XmaZxR8oGfRFob2FcHmTOHKlVvNFAoTpj76fYwDrZM0PsxKmXZQGw70kqPw2kRN26c
 Ssaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200346; x=1796805146;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t9xDN8JV8LQpXQ1O21YvhR3m4kveMm3epEUfhKmrQus=;
 b=f1DJro5kVN0dUfTJRX+UCq+UF0nl25y6MUrw5+NHQ6VwJC//dYHGDgSLK4ZG3i/xF1
 Y2gIC8FY0umtf5e3qfSVmyiq+w7uiVdQropc8lse18iAaT1TyvErnsF13XS97dO5QUDy
 wDF1iwuoQFBcr9phri9qZ+8zqz2/4XYwQ5oLBr9PdEdTnNgpSf1o9HMC+NK+ZjwXUekm
 7gwqjVzNbOBAbxUO2D6nUsh8D0ZIWioR2nTaOUv4TnYCiwAfr/sthPwqA7IdsmyqRn2A
 5Pyl0mozGGJekSCmXq4wXZMGS5vWHfkjfQ6/LbnkMJEPnDxfGtdLJs4DU9oW7k0V1wxD
 +jFg==
X-Gm-Message-State: APuU4Z8Cv32YSIGZ8tlHlQ8FHiUs4zmbJ7Vn9pNiX9HlJDLktQC1v6zz
 hbP+pTudkc3vEqrYdHcc8UmIg5/EOIA9radP6jMJTCMRVwtsJGjL5zg7
X-Gm-Gg: AZFdTZe33D8noPZ0lOj1RzNumwBSdQD0IYV3vlWi8jBi7VdBIfLT3prLgrbepY2rUac
 TG52aMS7QINeEu58hiX6u48dtwxILiMoSut/Irdjx3eeya7hvUnNrYBiad4a1l1XiZlmJecCnLg
 dqlJpkW53jJQwoRaGZyjyRXsz5XzGCGvjZjpPcqMpLfq0FSq1DFF4jfAYyO3uL/+CaOeAOIfSpF
 RnOWwm8KU2pb017Y8hr2XSEhLbxgywqdjInbWeFyzRxvhzXlVF7Ce0Z5lpGeISl5ARXKtmPVu+p
 igA6ZBjaEjHJ2XtfOvFvR3+DCOHEo/C88GlSXXLhs7NfkDVRyPIgRsUQZjIEefem587GlpJ9g2w
 cyHb5ekHO8v1UjM1iuQV0f1oFngdu8mo4qg5C4INkMdV9OHWW+7AYdEEnUm2Ss1RDZdxr7uy09q
 D5euEJrQkxjNmMEaJctBtsE8yT+B3MxoWQR92OgywrD0ZMcZ32KfjkMGl8GysXc8lIZAxJVHsge
 umOOD55USUAj3j6IJ93Msun0TFrh1qVhVGiusxdN0XijcHWRo6xgSCdtAXqBSo/yFRXjcS406Xj
 181VFP3xaSQH1nk/HB5v+8Kr8BBvY79t42Y0ANSR3+v+WK0y2IFsdNKFZNKb3yIh8qSPkvEc6p0
 gBoH+tvA0vGTxErAuHk665d7WUK6+fjU=
X-Received: by 2002:a17:90a:e7d0:b0:3b0:aaa3:ce8c with SMTP id
 98e67ed59e1d1-3b41c8debe8mr38295648a91.14.1796200345806; 
 Wed, 02 Dec 2026 00:32:25 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:25 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:18 +0000
Subject: [PATCH 10/12] hw/gpio/pca9554: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-10-9dfff1d55b1f@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52a.google.com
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
pca9554_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/pca9554.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/pca9554.c b/hw/gpio/pca9554.c
index 07bb00b..9dd3d15 100644
--- a/hw/gpio/pca9554.c
+++ b/hw/gpio/pca9554.c
@@ -254,9 +254,9 @@ static const VMStateDescription pca9554_vmstate = {
     }
 };
 
-static void pca9554_reset(DeviceState *dev)
+static void pca9554_reset_hold(Object *obj, ResetType type)
 {
-    PCA9554State *s = PCA9554(dev);
+    PCA9554State *s = PCA9554(obj);
     PCA9554Class *pc = PCA9554_GET_CLASS(s);
     uint8_t pin_mask = (1 << pc->pin_count) - 1;
 
@@ -320,12 +320,13 @@ static void pca9554_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
     I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
     PCA9554Class *pc = PCA9554_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->event = pca9554_event;
     k->recv = pca9554_recv;
     k->send = pca9554_send;
     dc->realize = pca9554_realize;
-    device_class_set_legacy_reset(dc, pca9554_reset);
+    rc->phases.hold = pca9554_reset_hold;
     dc->vmsd = &pca9554_vmstate;
     device_class_set_props(dc, pca9554_properties);
 

-- 
2.53.0


