Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D65606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cO6azx9I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr5y-0001iO-5j; Wed, 02 Dec 2026 15:38:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4z-0000jf-94
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:32 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4s-0003ff-LS
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:25 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8b32bc605d9so6537372b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243836; x=1796848636; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jaoOZoM86QaVYqRckZgGUYxvo6ANeq/vx9LstzKIPX8=;
 b=cO6azx9I6pgKS6L87r6vHgFAVTHz1cuw5pz1Du1qDxpxk5ANobaVUe0T/QbN+mHs5q
 tT4n0RzMmAbr41i6uyQL1kXgyo6Zv2oMyMwbBbYi+zw38aI6QyuG69K9+PdOyYosLr7d
 t/MNCAw+AHHAlqPC86pEFHvJ5QFUl+bpiT9H32oYFWz9IjGf6C8lG43yj1lSK3XCZpCC
 40Jet5QtYk6MGEjvTA6kbB2V9RwVwyshrrU09HkAgl5f3s6gbEajVsfpstv4RkNTC3S8
 ocVmsgEu/R885HwiARKiIPEoGzH/alojH1uKGDNyLYDphDFlyXcQGAjTbdXNahvcKMVG
 LZQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243836; x=1796848636;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jaoOZoM86QaVYqRckZgGUYxvo6ANeq/vx9LstzKIPX8=;
 b=YiUBCk2F0f4ItgL8h6VuezgJhMZISx2ueSKhXsw68aXEYRzSkFhgMnp1EV62Ayfj0x
 T+IzfX/3rxjzDrFc08OKGjRIfnZvL654MpWok89iepj0S6VIXHhecl24rpoEtECvc8Xy
 hA+Li4DsZs0XZv4kZJnCVM+xXIVaiJLQDuQqQ5PtjYXtqFQCbNP/5mukXNGu8HhK6z9H
 Ug7ODgECZq3PPp606iV2fvTsWvAxKAyz5nq1f2YqRNT8zelPVv3+J9eT2WdWXF5Si/FO
 hinfwMO5VW6y7MSEdm7yO+SzKds51SFgAOEs3xDIy+YRbHJzjPV800K0lJIW5BVR8EFj
 /KsA==
X-Gm-Message-State: APuU4Z/JQJqRkIuMdg9Hfp1qTZkjYvKVSVsCZ2Ut5fHftJiU4Zk+BKxy
 YbLBbksHoZn5EO1HLh5LI0WTdVGpWNgfV+7miRDicHHptflfgjQsB8Xr
X-Gm-Gg: AZFdTZdFiN6/Oznc/KtlYfV7gNN18t5zKK/ZZFmkFtAqEOe1uT9Y8TCvALHR+wu4MLx
 YDJmlSVTF7jfSm9rsXDIbDnV4wfY0Um4isYPm2uS3EgElIPzbiu3V6tjzrbPnTe9f1F/5dfuzF9
 YIE9zRNroySDx735bQDzDz2GbwNiAzTJpz8D2xPUEpLz/F7e9nWZtxKNUEcGT3HBNCf1Fgy6RJM
 9lg1q12k0PsnJuV/Wze5kwDDEQN7Lag2wpcxfK0qFXn3yDVEBrVYwd0TLzw+9eWHQSsHvCXCgsV
 WWZEuqRxGhjvSsAmUmPJZXItXtkBdzfQX0hF8eFJJBsc3GYADc2QrrSBeVW9Y9YQOOZ1FrPEHGB
 W8ITbUGh13tYW191gXjYNzc+tAEcWB6QB2xomPhuNPyMOZqOsYwrLmg4o+kcHuIGC4Q9iAZxuZ+
 NBsKw9MSGy0U6hDsWReIKV43UiWobboq0eGarf3fKed8ORMvia1I4gIi01akbLk21Zq8itz4dOA
 cruIBaTCIpZSuGOdbVo0Nmuvvz9I2hpuXdBFgnPf+pVzbWadJWrsgXMPYZbP16WC2/JUYNyLmog
 qsYVD/XuhzqTCcfth0MtQjWFlM/Q2HLopehRdJbEkFLBJ+2oO6twlDy1q+LPfBplqMXUTBnYgJz
 ZGIJsKpznDq3dVhuZQmXEV1p3eupb2uglQUu5MQx+XhRd5hz74DfM
X-Received: by 2002:a05:6a00:3ccf:b0:899:53a9:1ddb with SMTP id
 d2e1a72fcca58-8c87c95b9eamr40386736b3a.34.1796243836122; 
 Wed, 02 Dec 2026 12:37:16 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:10 +0000
Subject: [PATCH 05/15] hw/display/i2c-ddc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-5-5a38ea0f926c@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x430.google.com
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
i2c_ddc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/i2c-ddc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/i2c-ddc.c b/hw/display/i2c-ddc.c
index 1fddc5807a..63523cd41a 100644
--- a/hw/display/i2c-ddc.c
+++ b/hw/display/i2c-ddc.c
@@ -34,9 +34,9 @@
     }                                                                          \
 } while (0)
 
-static void i2c_ddc_reset(DeviceState *ds)
+static void i2c_ddc_reset_hold(Object *obj, ResetType type)
 {
-    I2CDDCState *s = I2CDDC(ds);
+    I2CDDCState *s = I2CDDC(obj);
 
     s->firstbyte = false;
     s->reg = 0;
@@ -102,9 +102,10 @@ static const Property i2c_ddc_properties[] = {
 static void i2c_ddc_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
     I2CSlaveClass *isc = I2C_SLAVE_CLASS(oc);
 
-    device_class_set_legacy_reset(dc, i2c_ddc_reset);
+    rc->phases.hold = i2c_ddc_reset_hold;
     dc->vmsd = &vmstate_i2c_ddc;
     device_class_set_props(dc, i2c_ddc_properties);
     isc->event = i2c_ddc_event;

-- 
2.53.0


