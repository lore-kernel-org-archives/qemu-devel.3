Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CCA606A32E
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o0zzykpq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtio-00078H-Me; Mon, 30 Nov 2026 00:14:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXti6-0006xX-WF
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:13:56 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXti5-00020d-1L
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 00:13:54 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b43d30822fso5176277a91.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 21:13:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796015632; x=1796620432; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qg9ybg0UnLxFYsAItgrXqlypj/kLhvD/VjQULjPkCUQ=;
 b=o0zzykpq8+VZkFHFmvXoEKKednJhT8jPMhMYsbolM5YjqZu62QihrTH9lOop3FOeTm
 X8sA2SU0kqHIg4+Co6HkgMJ9r+J8tD1JoIsl2+SSYkKhEJYVd77ULPCvLvf2vjWIhYoH
 KzTVYZOG74saQ5iGG27BXCpJtGRvv8J42lKTSulIQptHAEL9vfpFhRfKDV018irLDJzJ
 kjAlO7tSdydUIX6dynbXdZ3rwi7uiqH1/PONBlf/9mdkO7G4f6KejfmhBmIhyiG98rsx
 1+F9/jSQhaiJ1ixLzi1+rGKS1Yc0mX22ICkx7PGK1asemxbRAF4l+EpQ0QjmX4lnL39K
 VVeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796015632; x=1796620432;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Qg9ybg0UnLxFYsAItgrXqlypj/kLhvD/VjQULjPkCUQ=;
 b=2Kfryv11pnM16PlviWXw2gR1tkIkrbzNriHvzIjwnYsbN2cu7YxtXPchrx2rQi6Whs
 hjhlAXiyWKO7EAsYxiKIAn2CK0JhZV7aoJTqixoxdfH7sBfMWa5YX6f3Jew6ZUj/JncZ
 F1/PyO9GcMC1amTqUydhGQAwfrOKXamidP0Z2fiCwwxQf7bK8Ez6aqlnG5s3v27M40xD
 0kh3bQs+w8GCfVicMbPAM2LwWVS0rhI6qr9wfd2o3uNqgJaqtetvioD6iNEZkf2IU8SW
 I6uAQzuwVGQCHDsC6k1fOKzIyopkZfbyOXskGnKtR2LgrmB6gNqhitSnl/ZFPjFle1DV
 Qrtw==
X-Gm-Message-State: APuU4Z8HZfmM/qS18h0ljpSBEmxtpWgVAOhWbkyNncLkaE9R+JP/H+rO
 rjHO3QaA/s9b6qalITM2P048WJgKnndrlTl8YS36IqGuAMFiw1+MsGHv
X-Gm-Gg: AZFdTZeY7dp+KixqWyMbpMuiMp1manXPhTeyxWqyK0cxHHyAzhJYCzb32/X/+fDS2Pc
 TtKYivaJYpjLJXoAaqYkwmqzEv6sQysBUa2Gz6/dRLsv42PM2pb2MKh+Pnrm+h7LUQ8ia7XEq5t
 /wQhUXtUdKJq36/tgms+q8pXTx0530/glR+88rHjG+R7cvdbR0StCfcskr6nwwdagVzRQQTsNVp
 of+qjfe1zLtFaoE4Y1w00WiBLB+u8W0KcnMbumELh1NLyLX1NNaILxQQEE+AKckfSVoJXY3IDtd
 VRHAIBdadTAJBCrGeupwEHHDASZCRK2geuHeKenOIVLNazlVU4WXIOAuZ+yb5I00yuhVbOiZIji
 dNq1qeOY3q9EFZADvIx0m2S96rqAhOLMUVC11QPxI2qd4KoWD2haTHatM+uKEyjXsFL9kVtUVeq
 oCMZiLKamxPhMHJbKgj6KoDeLxqPlGVl+37hXGaROSPFwvQtmAHx59i0DVLXVvJku2nMuO0t2W0
 If3hCQk70rEJVZ2N294jePa5paB9wqMXl9m1KChiZJuFORTs3pJK3X8EvaKiwFgD2g2Q4cx6DIY
 DvlfTNJDdvE5t32R4AQbl8UVJlR2CL4TGZIuycYV23lGCQOyjdS0/1nvACl+EtP/ArfSvsS7wj6
 X06r2ebLUYRoAdjWTz1QwJcH6LF787Iw=
X-Received: by 2002:a17:90b:1641:b0:3b4:fcba:8c57 with SMTP id
 98e67ed59e1d1-3b4fcba964fmr15783778a91.20.1796015631620; 
 Sun, 29 Nov 2026 21:13:51 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41adcafe0sm53353774a91.16.2026.11.29.21.13.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 21:13:51 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 05:13:49 +0000
Subject: [PATCH 2/9] hw/scsi/esp: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-scsi-resettable-v1-2-5ad16e5754e5@gmail.com>
References: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
In-Reply-To: <20261130-scsi-resettable-v1-0-5ad16e5754e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, qemu-block@nongnu.org, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1036.google.com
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/scsi/esp.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/scsi/esp.c b/hw/scsi/esp.c
index 9332714..024a7e5 100644
--- a/hw/scsi/esp.c
+++ b/hw/scsi/esp.c
@@ -25,6 +25,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "hw/core/resettable.h"
 #include "hw/core/sysbus.h"
 #include "migration/vmstate.h"
 #include "hw/core/irq.h"
@@ -1611,9 +1612,9 @@ static void sysbus_esp_realize(DeviceState *dev, Error **errp)
     scsi_bus_init(&s->bus, sizeof(s->bus), dev, &esp_scsi_info);
 }
 
-static void sysbus_esp_hard_reset(DeviceState *dev)
+static void sysbus_esp_hard_reset_hold(Object *obj, ResetType type)
 {
-    SysBusESPState *sysbus = SYSBUS_ESP(dev);
+    SysBusESPState *sysbus = SYSBUS_ESP(obj);
     ESPState *s = ESP(&sysbus->esp);
 
     esp_hard_reset(s);
@@ -1641,9 +1642,10 @@ static const VMStateDescription vmstate_sysbus_esp_scsi = {
 static void sysbus_esp_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = sysbus_esp_realize;
-    device_class_set_legacy_reset(dc, sysbus_esp_hard_reset);
+    rc->phases.hold = sysbus_esp_hard_reset_hold;
     dc->vmsd = &vmstate_sysbus_esp_scsi;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
 }

-- 
2.53.0


