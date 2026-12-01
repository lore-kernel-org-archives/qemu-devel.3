Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A85606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5zpu6Kp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPcI-00068R-CO; Tue, 01 Dec 2026 10:18:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPbM-0005tG-JV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:17:05 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPbE-0003gD-ON
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:16:59 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3ae1da332bcso5846107a91.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138212; x=1796743012; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2KsOgqf0LjP4V3i3FOKWGIDK8aMhClTTiGz7VdqQbao=;
 b=I5zpu6KpvFps0rXlGKhvwe/+Vrgo/BhVeOVnO+DW/8maMYyLYhuXhs1ou6RkA+b0PV
 CcUW9dkmAvd7wy6m4m/6xPN8cBXjIxokt3yWzOkSaPvCqoiYF36uC3qUq4z2uJTzNirY
 nEnWOP/LV6nuF9dgYSeu0XZxrX18rxP9GE48l3dVGrUBQa+MNilfdk/gMaNz2MIJT22f
 nte5CuvCoW4NCj22nNTV4ieN68x6MvOWreEWwsZQBTEnHlQtEJwsI/ENKj9ZPi1r5YNw
 gruwoISkXPGGGRnSUcopKLl1zKhzdpLZGAcE3ZDAFKjTGOiot2x2Pl6C14OLl7Jy49uw
 0j2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138212; x=1796743012;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2KsOgqf0LjP4V3i3FOKWGIDK8aMhClTTiGz7VdqQbao=;
 b=eUB80FF8LQhCbC594AH+gxCfdGViirYE5AOj7pJ2TRXoCy+klNjQOk/I8f7B3hp9/r
 ruNT4Jt/XxDk6tWM5nthPhU6xDKmNN52CQ6r8n18iP14s8gDYlfcdIezYpPuCaTaVhQG
 mR/vSfkr1pgG0rugswNs16c1MJ3sAlRGv076TZ2aveGXTTDfcMUzJkcqmA44AIa+OZXx
 X3qzibbQoM/Lu/NTqsTzls/nip1Ue7SJE7lq+S8Dff9LFknIdkvy2qYPsC1xjSEnxZPx
 MuTbJKRVkImAsjPwt0s/CbjgsIOHLL8+WkkQbgJw8AMYPLxT6bdsWJmeY8Q4pWkzty/S
 ZOAA==
X-Gm-Message-State: APuU4Z9ufq/QpINmzrbO12kmuL9+K2sREoGAVcPdP0IW62jTGY9VKKoy
 j9qgV+DYQDO13SUZksqGpte8C/NqIMnbLhpfKCaOr6x3H0FJ9yBWXBWM
X-Gm-Gg: AZFdTZdF/sG4F8PrD26m0o93m5udRAt+goccXMr7HFKZXzHqeC+qg/cZ4Gufm7r3m/c
 aUSUqL6fikGVdLj4WYVAj0jX3BF+7rGafAeMCzTIDEnUDWE4+Ue6SRJS4+fhS4FQo7WbIXzhx/G
 LcsbUL4Jc37ZaoSEtLj/Ebo+54Z4g/dBLiv9Q/X9qqb1MFI3Qq9PSCIkkG5NdAIq2WQ7WFrKYSA
 HUKc8UNMfJEOuXRI9ZO03aN+CkHDtpE3CLcYOAKD9pmzAf85hbwct10esGIsX2KGxR790L0YB7r
 rrYv8wwvdjiAh4CA2UpwhOOVpwZUZUKW8Y7ffCe9sp8qzJlF07NUjzu5bGYz9UAPUn9BGkYVkZk
 xrp9cdoUfMv520fL8jxrkcFxWWx0rVkq8KStN0URh6v0Z9yPQBo/msxogowrGVeAvjJMlzd+OWS
 MUyoJds4iADUUVHzkh1MzN0dZElDunsKvyhtLzkCUcUKzvJs7iFkDi67TRHOZIfg8LrT2mHHEfZ
 h78StqVgGhPyEWhFrQccvG5jpI7xBPTAfE3qecrB6BdDAuG00L1rLK04LiiDIWMLDt4g9Vqn9pO
 0HMoAnjF0BOt7t7fylJKmuML7tNJMMDggyruGTujridtrPgEmVu1eRybYOt7IR6yaWSy7wtwi0y
 kQwksURGbz2aq84u5284kmQAiBqISHd4=
X-Received: by 2002:a17:90b:4a48:b0:3ab:2d17:51c5 with SMTP id
 98e67ed59e1d1-3b41c7b60b5mr35090400a91.6.1796138212014; 
 Tue, 01 Dec 2026 07:16:52 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b4b0f482bdsm42865699a91.14.2026.12.01.07.16.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:16:51 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:16:50 +0000
Subject: [PATCH 3/3] hw/sensor/lsm303dlhc_mag: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-sensor-resettable-v1-3-497c3be8ae80@gmail.com>
References: <20261201-sensor-resettable-v1-0-497c3be8ae80@gmail.com>
In-Reply-To: <20261201-sensor-resettable-v1-0-497c3be8ae80@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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
lsm303dlhc_mag_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sensor/lsm303dlhc_mag.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/sensor/lsm303dlhc_mag.c b/hw/sensor/lsm303dlhc_mag.c
index 1045473..7abb618 100644
--- a/hw/sensor/lsm303dlhc_mag.c
+++ b/hw/sensor/lsm303dlhc_mag.c
@@ -496,10 +496,9 @@ static void lsm303dlhc_mag_default_cfg(LSM303DLHCMagState *s)
 /*
  * Callback handler when DeviceState 'reset' is set to true.
  */
-static void lsm303dlhc_mag_reset(DeviceState *dev)
+static void lsm303dlhc_mag_reset_hold(Object *obj, ResetType type)
 {
-    I2CSlave *i2c = I2C_SLAVE(dev);
-    LSM303DLHCMagState *s = LSM303DLHC_MAG(i2c);
+    LSM303DLHCMagState *s = LSM303DLHC_MAG(obj);
 
     /* Set the device into its default reset state. */
     lsm303dlhc_mag_default_cfg(s);
@@ -534,8 +533,9 @@ static void lsm303dlhc_mag_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, lsm303dlhc_mag_reset);
+    rc->phases.hold = lsm303dlhc_mag_reset_hold;
     dc->vmsd = &vmstate_lsm303dlhc_mag;
     k->event = lsm303dlhc_mag_event;
     k->recv = lsm303dlhc_mag_recv;

-- 
2.53.0


