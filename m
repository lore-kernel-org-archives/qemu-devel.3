Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1531C606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YNyekmN6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVyW-0003Wb-Mo; Fri, 18 Dec 2026 06:18:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxz-0002xq-3F
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxx-0003FK-Cl
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592656;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=dKxWIRHyYo4HyCBlhapFGtwUQlhnE5PY220tAizwT4w=;
 b=YNyekmN6OZo1sfxGmt0sQ4XV67N36tjvlOQnObZWIKOG6x/Kuqjg0jCPFVbxj8UV8bnyrq
 Phbazvgj1fOMAdM1QQk+iVSm061g9jH9+wjfe7nkuQ+j/nW04LnjM8apl1ptFh/YPztTtk
 CySV+8LYZe3hpPnPQ/qQPyFoqqwxNow=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-671-CGXQRz04PjehgHwSRhS2Fg-1; Fri,
 18 Dec 2026 11:17:34 +0000
X-MC-Unique: CGXQRz04PjehgHwSRhS2Fg-1
X-Mimecast-MFC-AGG-ID: CGXQRz04PjehgHwSRhS2Fg_1797592653
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3A533195608B
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:33 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 60BF9180034D; Fri, 18 Dec 2026 11:17:32 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 23/27] hw: mark interfaces secure if used from secure x86
 machines
Date: Fri, 18 Dec 2026 11:17:00 +0000
Message-ID: <20261218111704.1516266-24-berrange@redhat.com>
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

If a device is declared as secure and it implements an interface
that interface type should be considered secure too.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 backends/tpm/tpm_backend.c   | 1 +
 hw/acpi/acpi_interface.c     | 2 ++
 hw/core/hotplug.c            | 1 +
 hw/core/nmi.c                | 1 +
 hw/core/resettable.c         | 1 +
 hw/core/vmstate-if.c         | 1 +
 hw/intc/intc.c               | 1 +
 hw/isa/isa-bus.c             | 1 +
 hw/mem/memory-device.c       | 1 +
 system/ram-discard-manager.c | 1 +
 10 files changed, 11 insertions(+)

diff --git a/backends/tpm/tpm_backend.c b/backends/tpm/tpm_backend.c
index 8cf80043ac5..0619f3ef638 100644
--- a/backends/tpm/tpm_backend.c
+++ b/backends/tpm/tpm_backend.c
@@ -195,6 +195,7 @@ static const TypeInfo tpm_if_info = {
     .name = TYPE_TPM_IF,
     .parent = TYPE_INTERFACE,
     .class_size = sizeof(TPMIfClass),
+    .secure = true,
 };
 
 static void register_types(void)
diff --git a/hw/acpi/acpi_interface.c b/hw/acpi/acpi_interface.c
index a44679017ea..9ed6869a63d 100644
--- a/hw/acpi/acpi_interface.c
+++ b/hw/acpi/acpi_interface.c
@@ -9,11 +9,13 @@ static void register_types(void)
         .name          = TYPE_ACPI_DEVICE_IF,
         .parent        = TYPE_INTERFACE,
         .class_size = sizeof(AcpiDeviceIfClass),
+        .secure  = true,
     };
     static const TypeInfo acpi_dev_aml_if_info = {
         .name          = TYPE_ACPI_DEV_AML_IF,
         .parent        = TYPE_INTERFACE,
         .class_size = sizeof(AcpiDevAmlIfClass),
+        .secure  = true,
     };
 
 
diff --git a/hw/core/hotplug.c b/hw/core/hotplug.c
index 3aca0688406..52b71f158a7 100644
--- a/hw/core/hotplug.c
+++ b/hw/core/hotplug.c
@@ -61,6 +61,7 @@ static const TypeInfo hotplug_handler_info = {
     .name          = TYPE_HOTPLUG_HANDLER,
     .parent        = TYPE_INTERFACE,
     .class_size = sizeof(HotplugHandlerClass),
+    .secure = true,
 };
 
 static void hotplug_handler_register_types(void)
diff --git a/hw/core/nmi.c b/hw/core/nmi.c
index 84f21665987..7fd5636fd06 100644
--- a/hw/core/nmi.c
+++ b/hw/core/nmi.c
@@ -57,6 +57,7 @@ static const TypeInfo nmi_info = {
     .name          = TYPE_NMI,
     .parent        = TYPE_INTERFACE,
     .class_size    = sizeof(NMIClass),
+    .secure        = true,
 };
 
 static void nmi_register_types(void)
diff --git a/hw/core/resettable.c b/hw/core/resettable.c
index 86e16c8c6e4..3c299c2d03e 100644
--- a/hw/core/resettable.c
+++ b/hw/core/resettable.c
@@ -268,6 +268,7 @@ static const TypeInfo resettable_interface_info = {
     .name       = TYPE_RESETTABLE_INTERFACE,
     .parent     = TYPE_INTERFACE,
     .class_size = sizeof(ResettableClass),
+    .secure     = true,
 };
 
 static void reset_register_types(void)
diff --git a/hw/core/vmstate-if.c b/hw/core/vmstate-if.c
index c39631c7586..460691ab7c9 100644
--- a/hw/core/vmstate-if.c
+++ b/hw/core/vmstate-if.c
@@ -13,6 +13,7 @@ static const TypeInfo vmstate_if_info = {
     .name = TYPE_VMSTATE_IF,
     .parent = TYPE_INTERFACE,
     .class_size = sizeof(VMStateIfClass),
+    .secure = true,
 };
 
 static void vmstate_register_types(void)
diff --git a/hw/intc/intc.c b/hw/intc/intc.c
index 2e1e29e753a..2bd1c05c790 100644
--- a/hw/intc/intc.c
+++ b/hw/intc/intc.c
@@ -30,6 +30,7 @@ static const TypeInfo intctrl_info = {
     .name = TYPE_INTERRUPT_STATS_PROVIDER,
     .parent = TYPE_INTERFACE,
     .class_size = sizeof(InterruptStatsProviderClass),
+    .secure = true,
 };
 
 static void intc_register_types(void)
diff --git a/hw/isa/isa-bus.c b/hw/isa/isa-bus.c
index 6e4d77acbcc..eb631cdc79a 100644
--- a/hw/isa/isa-bus.c
+++ b/hw/isa/isa-bus.c
@@ -40,6 +40,7 @@ static const TypeInfo isa_dma_info = {
     .name = TYPE_ISADMA,
     .parent = TYPE_INTERFACE,
     .class_size = sizeof(IsaDmaClass),
+    .secure = true,
 };
 
 static const TypeInfo isa_bus_info = {
diff --git a/hw/mem/memory-device.c b/hw/mem/memory-device.c
index 24bebfb6b31..ac40d5b26a2 100644
--- a/hw/mem/memory-device.c
+++ b/hw/mem/memory-device.c
@@ -551,6 +551,7 @@ static const TypeInfo memory_device_info = {
     .name          = TYPE_MEMORY_DEVICE,
     .parent        = TYPE_INTERFACE,
     .class_size = sizeof(MemoryDeviceClass),
+    .secure = true,
 };
 
 static void memory_device_register_types(void)
diff --git a/system/ram-discard-manager.c b/system/ram-discard-manager.c
index e9a609e5cd5..606fb28dac0 100644
--- a/system/ram-discard-manager.c
+++ b/system/ram-discard-manager.c
@@ -602,6 +602,7 @@ static const TypeInfo ram_discard_source_info = {
     .parent             = TYPE_INTERFACE,
     .name               = TYPE_RAM_DISCARD_SOURCE,
     .class_size         = sizeof(RamDiscardSourceClass),
+    .secure             = true,
 };
 
 static void ram_discard_manager_register_types(void)
-- 
2.56.1


