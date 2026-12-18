Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C939C606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I0V5FPv3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVyL-0003Aj-Ak; Fri, 18 Dec 2026 06:18:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxl-0002qC-9j
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxh-0000qT-UM
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592641;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+Jd7cNijV7E5H0TZfi+2RH7T885WTBkVWFPzY5hWg1c=;
 b=I0V5FPv3EGUcZwhFIvRJDQ6BMUTj80mOyyJg1Dvw9VEFpWpDF0SRih72d/4PAAvICha/eu
 7D0dJG5+H2ce2vUHKNFFJpEQ7FK8AdvyEIOiHvqXT7k0gh0JgKsYgXfF+PL479XCgt/EbU
 qJVEnxe6MzG9HfE5Pcd6fJw+dWDMkoQ=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-130-Ln8YElKyMiy5gs_FWTIycQ-1; Fri,
 18 Dec 2026 11:17:19 +0000
X-MC-Unique: Ln8YElKyMiy5gs_FWTIycQ-1
X-Mimecast-MFC-AGG-ID: Ln8YElKyMiy5gs_FWTIycQ_1797592638
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 13F0D180047F
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:18 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 525F9180047A; Fri, 18 Dec 2026 11:17:17 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 10/27] hw: add 'secure' marker to built-in devices for x86
 machines
Date: Fri, 18 Dec 2026 11:16:47 +0000
Message-ID: <20261218111704.1516266-11-berrange@redhat.com>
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

Mark the devices built-in to the various secure x86 machine
types as secure.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hw/acpi/generic_event_device.c | 1 +
 hw/acpi/piix4.c                | 1 +
 hw/audio/pcspk.c               | 1 +
 hw/block/fdc-isa.c             | 1 +
 hw/block/fdc.c                 | 1 +
 hw/char/parallel.c             | 1 +
 hw/dma/i8257.c                 | 1 +
 hw/i2c/smbus_eeprom.c          | 1 +
 hw/i2c/smbus_ich9.c            | 1 +
 hw/i2c/smbus_slave.c           | 1 +
 hw/i386/kvm/apic.c             | 1 +
 hw/i386/kvm/i8254.c            | 1 +
 hw/i386/kvm/i8259.c            | 2 ++
 hw/i386/kvm/ioapic.c           | 1 +
 hw/i386/port92.c               | 1 +
 hw/i386/vapic.c                | 1 +
 hw/i386/xen/xen_apic.c         | 1 +
 hw/input/pckbd.c               | 1 +
 hw/intc/apic.c                 | 1 +
 hw/intc/apic_common.c          | 1 +
 hw/intc/i8259.c                | 2 ++
 hw/intc/i8259_common.c         | 1 +
 hw/intc/ioapic.c               | 1 +
 hw/intc/ioapic_common.c        | 1 +
 hw/isa/isa-bus.c               | 1 +
 hw/isa/lpc_ich9.c              | 1 +
 hw/isa/piix.c                  | 2 ++
 hw/nvram/fw_cfg.c              | 2 ++
 hw/timer/hpet.c                | 1 +
 hw/timer/i8254.c               | 1 +
 hw/timer/i8254_common.c        | 1 +
 31 files changed, 35 insertions(+)

diff --git a/hw/acpi/generic_event_device.c b/hw/acpi/generic_event_device.c
index 65a5d1612fa..2bf730531f4 100644
--- a/hw/acpi/generic_event_device.c
+++ b/hw/acpi/generic_event_device.c
@@ -628,6 +628,7 @@ static const TypeInfo acpi_ged_info = {
     .instance_init  = acpi_ged_initfn,
     .class_init    = acpi_ged_class_init,
     .class_size    = sizeof(AcpiGedClass),
+    .secure        = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_HOTPLUG_HANDLER },
         { TYPE_ACPI_DEVICE_IF },
diff --git a/hw/acpi/piix4.c b/hw/acpi/piix4.c
index a7d5356340b..9a99dc8a29e 100644
--- a/hw/acpi/piix4.c
+++ b/hw/acpi/piix4.c
@@ -636,6 +636,7 @@ static const TypeInfo piix4_pm_info = {
     .instance_init  = piix4_pm_init,
     .instance_size = sizeof(PIIX4PMState),
     .class_init    = piix4_pm_class_init,
+    .secure        = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_HOTPLUG_HANDLER },
         { TYPE_ACPI_DEVICE_IF },
diff --git a/hw/audio/pcspk.c b/hw/audio/pcspk.c
index 6b826507ce3..c32ab08ba17 100644
--- a/hw/audio/pcspk.c
+++ b/hw/audio/pcspk.c
@@ -236,6 +236,7 @@ static const TypeInfo pcspk_info = {
     .instance_size  = sizeof(PCSpkState),
     .instance_init  = pcspk_initfn,
     .class_init     = pcspk_class_initfn,
+    .secure         = true,
 };
 
 static void pcspk_register(void)
diff --git a/hw/block/fdc-isa.c b/hw/block/fdc-isa.c
index a10f34a20f5..1e50afdc8b7 100644
--- a/hw/block/fdc-isa.c
+++ b/hw/block/fdc-isa.c
@@ -331,6 +331,7 @@ static const TypeInfo isa_fdc_info = {
     .instance_size = sizeof(FDCtrlISABus),
     .class_init    = isabus_fdc_class_init,
     .instance_init = isabus_fdc_instance_init,
+    .secure        = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_ACPI_DEV_AML_IF },
         { },
diff --git a/hw/block/fdc.c b/hw/block/fdc.c
index 41776af6a0e..3809f1a754b 100644
--- a/hw/block/fdc.c
+++ b/hw/block/fdc.c
@@ -611,6 +611,7 @@ static const TypeInfo floppy_drive_info = {
     .parent = TYPE_DEVICE,
     .instance_size = sizeof(FloppyDrive),
     .class_init = floppy_drive_class_init,
+    .secure = true,
 };
 
 /********************************************************/
diff --git a/hw/char/parallel.c b/hw/char/parallel.c
index 07bbc9443fb..10eca834e25 100644
--- a/hw/char/parallel.c
+++ b/hw/char/parallel.c
@@ -627,6 +627,7 @@ static const TypeInfo parallel_isa_info = {
     .parent        = TYPE_ISA_DEVICE,
     .instance_size = sizeof(ISAParallelState),
     .class_init    = parallel_isa_class_initfn,
+    .secure        = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_ACPI_DEV_AML_IF },
         { },
diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index 8ff4cbf4972..f4a2d4165f5 100644
--- a/hw/dma/i8257.c
+++ b/hw/dma/i8257.c
@@ -640,6 +640,7 @@ static const TypeInfo i8257_info = {
     .parent = TYPE_ISA_DEVICE,
     .instance_size = sizeof(I8257State),
     .class_init = i8257_class_init,
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_ISADMA },
         { }
diff --git a/hw/i2c/smbus_eeprom.c b/hw/i2c/smbus_eeprom.c
index 693d4762205..eb8c2720768 100644
--- a/hw/i2c/smbus_eeprom.c
+++ b/hw/i2c/smbus_eeprom.c
@@ -155,6 +155,7 @@ static const TypeInfo smbus_eeprom_types[] = {
         .parent        = TYPE_SMBUS_DEVICE,
         .instance_size = sizeof(SMBusEEPROMDevice),
         .class_init    = smbus_eeprom_class_initfn,
+        .secure        = true,
     },
 };
 
diff --git a/hw/i2c/smbus_ich9.c b/hw/i2c/smbus_ich9.c
index 51513e73fde..f1a25409229 100644
--- a/hw/i2c/smbus_ich9.c
+++ b/hw/i2c/smbus_ich9.c
@@ -139,6 +139,7 @@ static const TypeInfo ich9_smb_info = {
     .parent = TYPE_PCI_DEVICE,
     .instance_size = sizeof(ICH9SMBState),
     .class_init = ich9_smb_class_init,
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { INTERFACE_CONVENTIONAL_PCI_DEVICE },
         { TYPE_ACPI_DEV_AML_IF },
diff --git a/hw/i2c/smbus_slave.c b/hw/i2c/smbus_slave.c
index cfb61c879e0..2e9a89766ce 100644
--- a/hw/i2c/smbus_slave.c
+++ b/hw/i2c/smbus_slave.c
@@ -233,6 +233,7 @@ static const TypeInfo smbus_device_type_info = {
     .parent = TYPE_I2C_SLAVE,
     .instance_size = sizeof(SMBusDevice),
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(SMBusDeviceClass),
     .class_init = smbus_device_class_init,
 };
diff --git a/hw/i386/kvm/apic.c b/hw/i386/kvm/apic.c
index 82355f04631..313f9cae4dc 100644
--- a/hw/i386/kvm/apic.c
+++ b/hw/i386/kvm/apic.c
@@ -266,6 +266,7 @@ static const TypeInfo kvm_apic_info = {
     .parent = TYPE_APIC_COMMON,
     .instance_size = sizeof(APICCommonState),
     .class_init = kvm_apic_class_init,
+    .secure = true,
 };
 
 static void kvm_apic_register_types(void)
diff --git a/hw/i386/kvm/i8254.c b/hw/i386/kvm/i8254.c
index 70e8fd83cd0..ef8bfbfb857 100644
--- a/hw/i386/kvm/i8254.c
+++ b/hw/i386/kvm/i8254.c
@@ -343,6 +343,7 @@ static const TypeInfo kvm_pit_info = {
     .instance_size = sizeof(KVMPITState),
     .class_init = kvm_pit_class_init,
     .class_size = sizeof(KVMPITClass),
+    .secure = true,
 };
 
 static void kvm_pit_register(void)
diff --git a/hw/i386/kvm/i8259.c b/hw/i386/kvm/i8259.c
index bf5ae334b94..aead2dca7c6 100644
--- a/hw/i386/kvm/i8259.c
+++ b/hw/i386/kvm/i8259.c
@@ -258,6 +258,7 @@ static const TypeInfo kvm_i8259_type_infos[] = {
         .instance_size = sizeof(KVMI8259State),
         .class_init = kvm_i8259_class_init,
         .class_size = sizeof(KVMI8259Class),
+        .secure = true,
     },
     {
         .name = TYPE_KVM_I8259_PIC,
@@ -265,6 +266,7 @@ static const TypeInfo kvm_i8259_type_infos[] = {
         .class_init = kvm_i8259_pic_class_init,
         .instance_init = kvm_i8259_pic_init,
         .instance_size = sizeof(KVMI8259PICState),
+        .secure = true,
         .interfaces = (const InterfaceInfo[]) {
             { TYPE_INTERRUPT_STATS_PROVIDER },
             { }
diff --git a/hw/i386/kvm/ioapic.c b/hw/i386/kvm/ioapic.c
index ba7888e3d1e..ef63c8b5ac5 100644
--- a/hw/i386/kvm/ioapic.c
+++ b/hw/i386/kvm/ioapic.c
@@ -154,6 +154,7 @@ static const TypeInfo kvm_ioapic_info = {
     .parent = TYPE_IOAPIC_COMMON,
     .instance_size = sizeof(KVMIOAPICState),
     .class_init = kvm_ioapic_class_init,
+    .secure = true,
 };
 
 static void kvm_ioapic_register_types(void)
diff --git a/hw/i386/port92.c b/hw/i386/port92.c
index 48a174316fd..40f4a6ce05e 100644
--- a/hw/i386/port92.c
+++ b/hw/i386/port92.c
@@ -118,6 +118,7 @@ static const TypeInfo port92_info = {
     .instance_size = sizeof(Port92State),
     .instance_init = port92_initfn,
     .class_init    = port92_class_initfn,
+    .secure        = true,
 };
 
 static void port92_register_types(void)
diff --git a/hw/i386/vapic.c b/hw/i386/vapic.c
index 5c3911cf9c8..96c0c190ea2 100644
--- a/hw/i386/vapic.c
+++ b/hw/i386/vapic.c
@@ -891,6 +891,7 @@ static const TypeInfo vapic_type = {
     .parent        = TYPE_SYS_BUS_DEVICE,
     .instance_size = sizeof(VAPICROMState),
     .class_init    = vapic_class_init,
+    .secure        = true,
 };
 
 static void vapic_register(void)
diff --git a/hw/i386/xen/xen_apic.c b/hw/i386/xen/xen_apic.c
index f30398fa4ae..d26812c99b6 100644
--- a/hw/i386/xen/xen_apic.c
+++ b/hw/i386/xen/xen_apic.c
@@ -94,6 +94,7 @@ static const TypeInfo xen_apic_info = {
     .parent = TYPE_APIC_COMMON,
     .instance_size = sizeof(APICCommonState),
     .class_init = xen_apic_class_init,
+    .secure = true,
 };
 
 static void xen_apic_register_types(void)
diff --git a/hw/input/pckbd.c b/hw/input/pckbd.c
index 0250252cd67..dd5e4d90b96 100644
--- a/hw/input/pckbd.c
+++ b/hw/input/pckbd.c
@@ -959,6 +959,7 @@ static const TypeInfo i8042_info = {
     .instance_size = sizeof(ISAKBDState),
     .instance_init = i8042_initfn,
     .class_init    = i8042_class_initfn,
+    .secure        = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_ACPI_DEV_AML_IF },
         { },
diff --git a/hw/intc/apic.c b/hw/intc/apic.c
index 74e25c60a80..3ea4ad194b5 100644
--- a/hw/intc/apic.c
+++ b/hw/intc/apic.c
@@ -1183,6 +1183,7 @@ static const TypeInfo apic_info = {
     .instance_size = sizeof(APICCommonState),
     .parent        = TYPE_APIC_COMMON,
     .class_init    = apic_class_init,
+    .secure        = true,
 };
 
 static void apic_register_types(void)
diff --git a/hw/intc/apic_common.c b/hw/intc/apic_common.c
index eab75dd1694..2cdb1489fc9 100644
--- a/hw/intc/apic_common.c
+++ b/hw/intc/apic_common.c
@@ -471,6 +471,7 @@ static const TypeInfo apic_common_type = {
     .class_size = sizeof(APICCommonClass),
     .class_init = apic_common_class_init,
     .abstract = true,
+    .secure = true,
 };
 
 static void apic_common_register_types(void)
diff --git a/hw/intc/i8259.c b/hw/intc/i8259.c
index 6c784ef2a40..f7ddf1bbbf2 100644
--- a/hw/intc/i8259.c
+++ b/hw/intc/i8259.c
@@ -570,6 +570,7 @@ static const TypeInfo i8259_type_infos[] = {
         .parent     = TYPE_I8259_COMMON,
         .class_init = i8259_class_init,
         .class_size = sizeof(I8259Class),
+        .secure     = true,
     },
     {
         .name          = TYPE_I8259_PIC,
@@ -577,6 +578,7 @@ static const TypeInfo i8259_type_infos[] = {
         .class_init    = i8259_pic_class_init,
         .instance_init = i8259_pic_init,
         .instance_size = sizeof(I8259PICState),
+        .secure        = true,
         .interfaces = (const InterfaceInfo[]) {
             { TYPE_INTERRUPT_STATS_PROVIDER },
             { }
diff --git a/hw/intc/i8259_common.c b/hw/intc/i8259_common.c
index ee325a659a6..4aad94d0c7e 100644
--- a/hw/intc/i8259_common.c
+++ b/hw/intc/i8259_common.c
@@ -211,6 +211,7 @@ static const TypeInfo i8259_common_type_infos[] = {
         .class_size = sizeof(I8259CommonClass),
         .class_init = i8259_common_class_init,
         .abstract = true,
+        .secure = true,
         .interfaces = (const InterfaceInfo[]) {
             { TYPE_INTERRUPT_STATS_PROVIDER },
             { }
diff --git a/hw/intc/ioapic.c b/hw/intc/ioapic.c
index e171cf84324..8179ed6ccfd 100644
--- a/hw/intc/ioapic.c
+++ b/hw/intc/ioapic.c
@@ -509,6 +509,7 @@ static const TypeInfo ioapic_info = {
     .parent        = TYPE_IOAPIC_COMMON,
     .instance_size = sizeof(IOAPICCommonState),
     .class_init    = ioapic_class_init,
+    .secure        = true,
 };
 
 static void ioapic_register_types(void)
diff --git a/hw/intc/ioapic_common.c b/hw/intc/ioapic_common.c
index d3bcd5699f5..2377f8fa5a1 100644
--- a/hw/intc/ioapic_common.c
+++ b/hw/intc/ioapic_common.c
@@ -215,6 +215,7 @@ static const TypeInfo ioapic_common_type = {
     .class_size = sizeof(IOAPICCommonClass),
     .class_init = ioapic_common_class_init,
     .abstract = true,
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_INTERRUPT_STATS_PROVIDER },
         { }
diff --git a/hw/isa/isa-bus.c b/hw/isa/isa-bus.c
index cd4b82ad6f7..c82a942256e 100644
--- a/hw/isa/isa-bus.c
+++ b/hw/isa/isa-bus.c
@@ -223,6 +223,7 @@ static const TypeInfo isabus_bridge_info = {
     .parent        = TYPE_SYS_BUS_DEVICE,
     .instance_size = sizeof(SysBusDevice),
     .class_init    = isabus_bridge_class_init,
+    .secure        = true,
 };
 
 static void isa_device_class_init(ObjectClass *klass, const void *data)
diff --git a/hw/isa/lpc_ich9.c b/hw/isa/lpc_ich9.c
index b55b5136a38..eef215bdfce 100644
--- a/hw/isa/lpc_ich9.c
+++ b/hw/isa/lpc_ich9.c
@@ -928,6 +928,7 @@ static const TypeInfo ich9_lpc_info = {
     .instance_size = sizeof(ICH9LPCState),
     .instance_init = ich9_lpc_initfn,
     .class_init  = ich9_lpc_class_init,
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_HOTPLUG_HANDLER },
         { TYPE_ACPI_DEVICE_IF },
diff --git a/hw/isa/piix.c b/hw/isa/piix.c
index 31fa53e6a40..36b93684fb5 100644
--- a/hw/isa/piix.c
+++ b/hw/isa/piix.c
@@ -445,6 +445,7 @@ static const TypeInfo piix_pci_type_info = {
     .instance_size = sizeof(PIIXState),
     .instance_init = pci_piix_init,
     .abstract = true,
+    .secure = true,
     .class_init = pci_piix_class_init,
     .interfaces = (const InterfaceInfo[]) {
         { INTERFACE_CONVENTIONAL_PCI_DEVICE },
@@ -481,6 +482,7 @@ static const TypeInfo piix3_info = {
     .parent        = TYPE_PIIX_PCI_DEVICE,
     .instance_init = piix3_init,
     .class_init    = piix3_class_init,
+    .secure        = true,
 };
 
 static void piix4_realize(PCIDevice *dev, Error **errp)
diff --git a/hw/nvram/fw_cfg.c b/hw/nvram/fw_cfg.c
index b057d870c00..572cbf1091b 100644
--- a/hw/nvram/fw_cfg.c
+++ b/hw/nvram/fw_cfg.c
@@ -1175,6 +1175,7 @@ static const TypeInfo fw_cfg_info = {
     .name          = TYPE_FW_CFG,
     .parent        = TYPE_SYS_BUS_DEVICE,
     .abstract      = true,
+    .secure        = true,
     .instance_size = sizeof(FWCfgState),
     .class_init    = fw_cfg_class_init,
 };
@@ -1249,6 +1250,7 @@ static const TypeInfo fw_cfg_io_info = {
     .parent        = TYPE_FW_CFG,
     .instance_size = sizeof(FWCfgIoState),
     .class_init    = fw_cfg_io_class_init,
+    .secure        = true,
 };
 
 
diff --git a/hw/timer/hpet.c b/hw/timer/hpet.c
index 42285cff762..81d4e40f784 100644
--- a/hw/timer/hpet.c
+++ b/hw/timer/hpet.c
@@ -781,6 +781,7 @@ static const TypeInfo hpet_device_info = {
     .instance_size = sizeof(HPETState),
     .instance_init = hpet_init,
     .class_init    = hpet_device_class_init,
+    .secure        = true,
 };
 
 static void hpet_register_types(void)
diff --git a/hw/timer/i8254.c b/hw/timer/i8254.c
index 1a8b6bf9abe..68d4c47e4a9 100644
--- a/hw/timer/i8254.c
+++ b/hw/timer/i8254.c
@@ -375,6 +375,7 @@ static const TypeInfo pit_info = {
     .instance_size = sizeof(PITCommonState),
     .class_init    = pit_class_initfn,
     .class_size    = sizeof(PITClass),
+    .secure        = true,
 };
 
 static void pit_register_types(void)
diff --git a/hw/timer/i8254_common.c b/hw/timer/i8254_common.c
index 419d4cd6e57..a8072b43fd6 100644
--- a/hw/timer/i8254_common.c
+++ b/hw/timer/i8254_common.c
@@ -262,6 +262,7 @@ static const TypeInfo pit_common_type = {
     .class_size    = sizeof(PITCommonClass),
     .class_init    = pit_common_class_init,
     .abstract      = true,
+    .secure        = true,
 };
 
 static void register_devices(void)
-- 
2.56.1


