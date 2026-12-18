Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C498F606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XR9VYobK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVyT-0003M0-T3; Fri, 18 Dec 2026 06:18:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxx-0002vo-52
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxv-0002xe-EV
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592654;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7zoQJ8+4mio7QAULUKr35R6I/nXwW0TLDLYO2UzrtgQ=;
 b=XR9VYobKTsI28RZUkohjsmAtQXRPrgrkz49X7zNzk/2o2CILhY1Qq7jv4ImhUk2V6BqnoY
 8l8rV6b2k9/VShwf23X45Hd5wg2xgM+cy+U6fPo41njVKVcN8ug2vDHawcOLyD9mjkOgBu
 UDldPxrRUT4do/o9Bk+lAFdkLzngmXM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-627-jroc0TuTPDmRKL2JbhyFZA-1; Fri,
 18 Dec 2026 11:17:32 +0000
X-MC-Unique: jroc0TuTPDmRKL2JbhyFZA-1
X-Mimecast-MFC-AGG-ID: jroc0TuTPDmRKL2JbhyFZA_1797592651
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E3A4D19560A2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:30 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0A0E8180047A; Fri, 18 Dec 2026 11:17:29 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 21/27] hw: mark buses as secure if used from secure machines
Date: Fri, 18 Dec 2026 11:16:58 +0000
Message-ID: <20261218111704.1516266-22-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-1-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

A number of buses are used by default as built-ins from machine
types that are marked as secure. By extension these buses must
be considered secure, so mark them explicitly.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hw/block/fdc.c              | 1 +
 hw/i2c/core.c               | 1 +
 hw/ide/ide-bus.c            | 1 +
 hw/isa/isa-bus.c            | 1 +
 hw/nvram/fw_cfg-interface.c | 1 +
 hw/ppc/spapr_vio.c          | 1 +
 hw/s390x/css-bridge.c       | 1 +
 hw/s390x/event-facility.c   | 1 +
 hw/s390x/virtio-ccw.c       | 1 +
 hw/scsi/scsi-bus.c          | 1 +
 hw/usb/bus.c                | 1 +
 11 files changed, 11 insertions(+)

diff --git a/hw/block/fdc.c b/hw/block/fdc.c
index 3809f1a754b..6b5c038a4eb 100644
--- a/hw/block/fdc.c
+++ b/hw/block/fdc.c
@@ -80,6 +80,7 @@ static const TypeInfo floppy_bus_info = {
     .name = TYPE_FLOPPY_BUS,
     .parent = TYPE_BUS,
     .instance_size = sizeof(FloppyBus),
+    .secure = true,
 };
 
 static void floppy_bus_create(FDCtrl *fdc, FloppyBus *bus, DeviceState *dev)
diff --git a/hw/i2c/core.c b/hw/i2c/core.c
index 72645c872ea..fb35a464eef 100644
--- a/hw/i2c/core.c
+++ b/hw/i2c/core.c
@@ -26,6 +26,7 @@ static const TypeInfo i2c_bus_info = {
     .name = TYPE_I2C_BUS,
     .parent = TYPE_BUS,
     .instance_size = sizeof(I2CBus),
+    .secure = true,
 };
 
 static int i2c_bus_pre_save(void *opaque)
diff --git a/hw/ide/ide-bus.c b/hw/ide/ide-bus.c
index b24e4d17b48..ad87a7ffa25 100644
--- a/hw/ide/ide-bus.c
+++ b/hw/ide/ide-bus.c
@@ -51,6 +51,7 @@ static const TypeInfo ide_bus_info = {
     .parent = TYPE_BUS,
     .instance_size = sizeof(IDEBus),
     .class_init = ide_bus_class_init,
+    .secure = true,
 };
 
 void ide_bus_init(IDEBus *idebus, size_t idebus_size, DeviceState *dev,
diff --git a/hw/isa/isa-bus.c b/hw/isa/isa-bus.c
index c82a942256e..6e4d77acbcc 100644
--- a/hw/isa/isa-bus.c
+++ b/hw/isa/isa-bus.c
@@ -47,6 +47,7 @@ static const TypeInfo isa_bus_info = {
     .parent = TYPE_BUS,
     .instance_size = sizeof(ISABus),
     .class_init = isa_bus_class_init,
+    .secure = true,
 };
 
 ISABus *isa_bus_new(DeviceState *dev, MemoryRegion* address_space,
diff --git a/hw/nvram/fw_cfg-interface.c b/hw/nvram/fw_cfg-interface.c
index 0e93feeae5e..d0adbdac1dc 100644
--- a/hw/nvram/fw_cfg-interface.c
+++ b/hw/nvram/fw_cfg-interface.c
@@ -13,6 +13,7 @@ static const TypeInfo fw_cfg_data_generator_interface_info = {
     .parent = TYPE_INTERFACE,
     .name = TYPE_FW_CFG_DATA_GENERATOR_INTERFACE,
     .class_size = sizeof(FWCfgDataGeneratorClass),
+    .secure = true,
 };
 
 static void fw_cfg_register_interfaces(void)
diff --git a/hw/ppc/spapr_vio.c b/hw/ppc/spapr_vio.c
index 5455ecb08f1..154365fbe9d 100644
--- a/hw/ppc/spapr_vio.c
+++ b/hw/ppc/spapr_vio.c
@@ -63,6 +63,7 @@ static const TypeInfo spapr_vio_bus_info = {
     .parent = TYPE_BUS,
     .class_init = spapr_vio_bus_class_init,
     .instance_size = sizeof(SpaprVioBus),
+    .secure = true,
 };
 
 SpaprVioDevice *spapr_vio_find_by_reg(SpaprVioBus *bus, uint32_t reg)
diff --git a/hw/s390x/css-bridge.c b/hw/s390x/css-bridge.c
index 3d1ee6b3b97..11063503abf 100644
--- a/hw/s390x/css-bridge.c
+++ b/hw/s390x/css-bridge.c
@@ -84,6 +84,7 @@ static const TypeInfo virtual_css_bus_info = {
     .parent = TYPE_BUS,
     .instance_size = sizeof(VirtualCssBus),
     .class_init = virtual_css_bus_class_init,
+    .secure = true,
 };
 
 VirtualCssBus *virtual_css_bus_init(void)
diff --git a/hw/s390x/event-facility.c b/hw/s390x/event-facility.c
index c041cc2b864..dfd41d249bd 100644
--- a/hw/s390x/event-facility.c
+++ b/hw/s390x/event-facility.c
@@ -331,6 +331,7 @@ static void write_event_mask(SCLPEventFacility *ef, SCCB *sccb)
 static const TypeInfo sclp_events_bus_info = {
     .name = TYPE_SCLP_EVENTS_BUS,
     .parent = TYPE_BUS,
+    .secure = true,
 };
 
 static void command_handler(SCLPEventFacility *ef, SCCB *sccb, uint64_t code)
diff --git a/hw/s390x/virtio-ccw.c b/hw/s390x/virtio-ccw.c
index b169c5fb0e7..2e65641606d 100644
--- a/hw/s390x/virtio-ccw.c
+++ b/hw/s390x/virtio-ccw.c
@@ -1332,6 +1332,7 @@ static const TypeInfo virtio_ccw_bus_info = {
     .instance_size = sizeof(VirtioCcwBusState),
     .class_size = sizeof(VirtioCcwBusClass),
     .class_init = virtio_ccw_bus_class_init,
+    .secure = true,
 };
 
 static void virtio_ccw_register(void)
diff --git a/hw/scsi/scsi-bus.c b/hw/scsi/scsi-bus.c
index 4381f15fdb6..548a58c0d05 100644
--- a/hw/scsi/scsi-bus.c
+++ b/hw/scsi/scsi-bus.c
@@ -2053,6 +2053,7 @@ static const TypeInfo scsi_bus_info = {
     .parent = TYPE_BUS,
     .instance_size = sizeof(SCSIBus),
     .class_init = scsi_bus_class_init,
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_HOTPLUG_HANDLER },
         { }
diff --git a/hw/usb/bus.c b/hw/usb/bus.c
index e57373791e8..d8a9eb725d6 100644
--- a/hw/usb/bus.c
+++ b/hw/usb/bus.c
@@ -47,6 +47,7 @@ static const TypeInfo usb_bus_info = {
     .parent = TYPE_BUS,
     .instance_size = sizeof(USBBus),
     .class_init = usb_bus_class_init,
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_HOTPLUG_HANDLER },
         { }
-- 
2.56.1


