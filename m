Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2043D606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EZfTD3eP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVxx-0002vm-Sx; Fri, 18 Dec 2026 06:17:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxn-0002qQ-DH
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxl-0001Pj-Ng
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592645;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9IHRGh5n8CsXrVyKNwpa3UjbwYSr2cBCHoePQeY+Dao=;
 b=EZfTD3eP4RVXG60eVUbGIqxck3TCZQFBlooHdTaBd/YyJFpGDNG/0oQ6MkDu/aWRCcVzUA
 jpyhixqi8IaRSbzkpRyDWJhh+PDRnT4QD14+5yLZqwRo6heu9pNr5a/U4b7tfiWcXDJy9b
 Rd3/5naBqIAOccPlNfSqVaMzdz5cHbQ=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-278-SGGMC_VOOM-gmUC7pUNbFA-1; Fri,
 18 Dec 2026 11:17:22 +0000
X-MC-Unique: SGGMC_VOOM-gmUC7pUNbFA-1
X-Mimecast-MFC-AGG-ID: SGGMC_VOOM-gmUC7pUNbFA_1797592641
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 998411800488
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:21 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 92291180047A; Fri, 18 Dec 2026 11:17:20 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 13/27] hw: add 'secure' marker to built-in devices for arm
 machines
Date: Fri, 18 Dec 2026 11:16:50 +0000
Message-ID: <20261218111704.1516266-14-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-1-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mark the devices built-in to the various secure arm machine
types as secure.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hw/block/pflash_cfi01.c  | 1 +
 hw/char/pl011.c          | 1 +
 hw/core/platform-bus.c   | 1 +
 hw/gpio/gpio_key.c       | 1 +
 hw/gpio/pl061.c          | 1 +
 hw/intc/arm_gic.c        | 1 +
 hw/intc/arm_gic_common.c | 1 +
 hw/intc/arm_gicv2m.c     | 1 +
 hw/nvram/fw_cfg.c        | 1 +
 hw/rtc/pl031.c           | 1 +
 10 files changed, 10 insertions(+)

diff --git a/hw/block/pflash_cfi01.c b/hw/block/pflash_cfi01.c
index 7975d357897..b7effe6fb3c 100644
--- a/hw/block/pflash_cfi01.c
+++ b/hw/block/pflash_cfi01.c
@@ -942,6 +942,7 @@ static const TypeInfo pflash_cfi01_types[] = {
         .parent         = TYPE_SYS_BUS_DEVICE,
         .instance_size  = sizeof(PFlashCFI01),
         .class_init     = pflash_cfi01_class_init,
+        .secure         = true,
     },
 };
 
diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index 5ad9e7358d5..1db3801aa88 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -726,6 +726,7 @@ static const TypeInfo pl011_arm_info = {
     .instance_size = sizeof(PL011State),
     .instance_init = pl011_init,
     .class_init    = pl011_class_init,
+    .secure        = true,
 };
 
 static void pl011_luminary_init(Object *obj)
diff --git a/hw/core/platform-bus.c b/hw/core/platform-bus.c
index 16d0ecc0f37..4ed9b1fdf67 100644
--- a/hw/core/platform-bus.c
+++ b/hw/core/platform-bus.c
@@ -221,6 +221,7 @@ static const TypeInfo platform_bus_info = {
     .parent        = TYPE_SYS_BUS_DEVICE,
     .instance_size = sizeof(PlatformBusDevice),
     .class_init    = platform_bus_class_init,
+    .secure        = true,
 };
 
 static void platform_bus_register_types(void)
diff --git a/hw/gpio/gpio_key.c b/hw/gpio/gpio_key.c
index 14e0fb9d4cb..1390bc2b4f2 100644
--- a/hw/gpio/gpio_key.c
+++ b/hw/gpio/gpio_key.c
@@ -99,6 +99,7 @@ static const TypeInfo gpio_key_info = {
     .parent        = TYPE_SYS_BUS_DEVICE,
     .instance_size = sizeof(GPIOKEYState),
     .class_init    = gpio_key_class_init,
+    .secure        = true,
 };
 
 static void gpio_key_register_types(void)
diff --git a/hw/gpio/pl061.c b/hw/gpio/pl061.c
index d6a4fb90b96..92232e71fd4 100644
--- a/hw/gpio/pl061.c
+++ b/hw/gpio/pl061.c
@@ -576,6 +576,7 @@ static const TypeInfo pl061_info = {
     .instance_size = sizeof(PL061State),
     .instance_init = pl061_init,
     .class_init    = pl061_class_init,
+    .secure        = true
 };
 
 static const TypeInfo pl061_luminary_info = {
diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index 0236f45c3d1..c03c21e18ed 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -2166,6 +2166,7 @@ static const TypeInfo arm_gic_info = {
     .instance_size = sizeof(GICState),
     .class_init = arm_gic_class_init,
     .class_size = sizeof(ARMGICClass),
+    .secure = true,
 };
 
 static void arm_gic_register_types(void)
diff --git a/hw/intc/arm_gic_common.c b/hw/intc/arm_gic_common.c
index fec5662d695..a3c570193ba 100644
--- a/hw/intc/arm_gic_common.c
+++ b/hw/intc/arm_gic_common.c
@@ -393,6 +393,7 @@ static const TypeInfo arm_gic_common_type = {
     .class_size = sizeof(ARMGICCommonClass),
     .class_init = arm_gic_common_class_init,
     .abstract = true,
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_ARM_LINUX_BOOT_IF },
         { },
diff --git a/hw/intc/arm_gicv2m.c b/hw/intc/arm_gicv2m.c
index b343e17ca53..0006239db97 100644
--- a/hw/intc/arm_gicv2m.c
+++ b/hw/intc/arm_gicv2m.c
@@ -189,6 +189,7 @@ static const TypeInfo gicv2m_info = {
     .instance_size = sizeof(ARMGICv2mState),
     .instance_init = gicv2m_init,
     .class_init    = gicv2m_class_init,
+    .secure        = true,
 };
 
 static void gicv2m_register_types(void)
diff --git a/hw/nvram/fw_cfg.c b/hw/nvram/fw_cfg.c
index 572cbf1091b..ec442b2bc83 100644
--- a/hw/nvram/fw_cfg.c
+++ b/hw/nvram/fw_cfg.c
@@ -1312,6 +1312,7 @@ static const TypeInfo fw_cfg_mem_info = {
     .parent        = TYPE_FW_CFG,
     .instance_size = sizeof(FWCfgMemState),
     .class_init    = fw_cfg_mem_class_init,
+    .secure        = true,
 };
 
 static void fw_cfg_register_types(void)
diff --git a/hw/rtc/pl031.c b/hw/rtc/pl031.c
index 09d1b15c779..244f7dc1a36 100644
--- a/hw/rtc/pl031.c
+++ b/hw/rtc/pl031.c
@@ -325,6 +325,7 @@ static const TypeInfo pl031_info = {
     .instance_init = pl031_init,
     .instance_finalize = pl031_finalize,
     .class_init    = pl031_class_init,
+    .secure        = true,
 };
 
 static void pl031_register_types(void)
-- 
2.56.1


