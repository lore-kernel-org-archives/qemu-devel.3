Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED14606A327
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AyKVzRyU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbZdB-0002qp-L1; Thu, 10 Dec 2026 03:36:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cohuck@redhat.com>) id 1xbZd7-0002q0-Uo
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 03:35:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cohuck@redhat.com>) id 1xbZd4-0002zO-Eb
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 03:35:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796891754;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=+xVhXmpm6jmihH0rf6z0SpT4KLAzI+6nPCekR8q2LXE=;
 b=AyKVzRyUxicpZjHaryAHmHpkFsBJ+cTVIDdYrekH+igHRtt10OH5JLnQoP1SE5hpBPscxL
 vRPEezNtXX+2F5IXDaFgpjQfSrEuT4fAGp8A1WqXTyr+nAk53IAEbqm0Y6F4Um883GmmBQ
 quOhTauoc+R7q9a4bxEeX4wOwkYigN4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-125-GjGDcvobOY6IfIzaVYcp6Q-1; Thu,
 10 Dec 2026 08:35:46 +0000
X-MC-Unique: GjGDcvobOY6IfIzaVYcp6Q-1
X-Mimecast-MFC-AGG-ID: GjGDcvobOY6IfIzaVYcp6Q_1796891744
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 448271897D71; Thu, 10 Dec 2026 08:35:43 +0000 (UTC)
Received: from gondolin.fritz.box (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id AF2F6BB4; Thu, 10 Dec 2026 08:35:35 +0000 (UTC)
From: Cornelia Huck <cohuck@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, Song Gao <17746591750@163.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Laurent Vivier <laurent@vivier.eu>,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Eric Farman <farman@linux.ibm.com>,
 Matthew Rosato <mjrosato@linux.ibm.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>, David Hildenbrand <david@kernel.org>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 qemu-s390x@nongnu.org, Cornelia Huck <cohuck@redhat.com>
Subject: [PATCH for-12.0] hw: add compat machines for 12.0
Date: Thu, 10 Dec 2026 09:35:12 +0100
Message-ID: <20261210083512.766311-1-cohuck@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124; envelope-from=cohuck@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add 12.0 machine types for arm/i440fx/loongarch/m68k/q35/s390x/spapr.

Signed-off-by: Cornelia Huck <cohuck@redhat.com>
---
 hw/arm/virt.c              |  9 ++++++++-
 hw/core/machine.c          |  3 +++
 hw/i386/pc.c               |  3 +++
 hw/i386/pc_piix.c          | 13 +++++++++++--
 hw/i386/pc_q35.c           | 13 +++++++++++--
 hw/loongarch/virt.c        |  9 ++++++++-
 hw/m68k/virt.c             |  9 ++++++++-
 hw/ppc/spapr.c             | 15 +++++++++++++--
 hw/s390x/s390-virtio-ccw.c | 14 +++++++++++++-
 include/hw/core/boards.h   |  3 +++
 include/hw/i386/pc.h       |  3 +++
 11 files changed, 84 insertions(+), 10 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328cd..fb667d744959 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4453,10 +4453,17 @@ static void machvirt_machine_init(void)
 }
 type_init(machvirt_machine_init);
 
+static void virt_machine_12_0_options(MachineClass *mc)
+{
+}
+DEFINE_VIRT_MACHINE_AS_LATEST(12, 0)
+
 static void virt_machine_11_2_options(MachineClass *mc)
 {
+    virt_machine_12_0_options(mc);
+    compat_props_add(mc->compat_props, hw_compat_11_2, hw_compat_11_2_len);
 }
-DEFINE_VIRT_MACHINE_AS_LATEST(11, 2)
+DEFINE_VIRT_MACHINE(11, 2)
 
 static void virt_machine_11_1_options(MachineClass *mc)
 {
diff --git a/hw/core/machine.c b/hw/core/machine.c
index 8342a3bb94c4..e2b9fa223a84 100644
--- a/hw/core/machine.c
+++ b/hw/core/machine.c
@@ -41,6 +41,9 @@
 #include "qemu/audio.h"
 #include "hw/arm/smmuv3.h"
 
+GlobalProperty hw_compat_11_2[] = {};
+const size_t hw_compat_11_2_len = G_N_ELEMENTS(hw_compat_11_2);
+
 GlobalProperty hw_compat_11_1[] = {
     { "sysbus-ehci-usb", "x-migrate-fetch-addr-64bit", "off" },
     { "pci-ehci-usb", "x-migrate-fetch-addr-64bit", "off" },
diff --git a/hw/i386/pc.c b/hw/i386/pc.c
index d14a82106410..955a57a842a3 100644
--- a/hw/i386/pc.c
+++ b/hw/i386/pc.c
@@ -75,6 +75,9 @@
 #include "hw/xen/xen-bus.h"
 #endif
 
+GlobalProperty pc_compat_11_2[] = {};
+const size_t pc_compat_11_2_len = G_N_ELEMENTS(pc_compat_11_2);
+
 GlobalProperty pc_compat_11_1[] = {};
 const size_t pc_compat_11_1_len = G_N_ELEMENTS(pc_compat_11_1);
 
diff --git a/hw/i386/pc_piix.c b/hw/i386/pc_piix.c
index 6d04d1c75be7..1ca26ff0dee1 100644
--- a/hw/i386/pc_piix.c
+++ b/hw/i386/pc_piix.c
@@ -397,12 +397,21 @@ static void pc_i440fx_machine_options(MachineClass *m)
                      pc_piix_compat_defaults, pc_piix_compat_defaults_len);
 }
 
-static void pc_i440fx_machine_11_2_options(MachineClass *m)
+static void pc_i440fx_machine_12_0_options(MachineClass *m)
 {
     pc_i440fx_machine_options(m);
 }
 
-DEFINE_I440FX_MACHINE_AS_LATEST(11, 2);
+DEFINE_I440FX_MACHINE_AS_LATEST(12, 0);
+
+static void pc_i440fx_machine_11_2_options(MachineClass *m)
+{
+    pc_i440fx_machine_12_0_options(m);
+    compat_props_add(m->compat_props, hw_compat_11_2, hw_compat_11_2_len);
+    compat_props_add(m->compat_props, pc_compat_11_2, pc_compat_11_2_len);
+}
+
+DEFINE_I440FX_MACHINE(11, 2);
 
 static void pc_i440fx_machine_11_1_options(MachineClass *m)
 {
diff --git a/hw/i386/pc_q35.c b/hw/i386/pc_q35.c
index e6a6c711f473..16e9b788e7f3 100644
--- a/hw/i386/pc_q35.c
+++ b/hw/i386/pc_q35.c
@@ -378,12 +378,21 @@ static void pc_q35_machine_options(MachineClass *m)
                      pc_q35_compat_defaults, pc_q35_compat_defaults_len);
 }
 
-static void pc_q35_machine_11_2_options(MachineClass *m)
+static void pc_q35_machine_12_0_options(MachineClass *m)
 {
     pc_q35_machine_options(m);
 }
 
-DEFINE_Q35_MACHINE_AS_LATEST(11, 2);
+DEFINE_Q35_MACHINE_AS_LATEST(12, 0);
+
+static void pc_q35_machine_11_2_options(MachineClass *m)
+{
+    pc_q35_machine_12_0_options(m);
+    compat_props_add(m->compat_props, hw_compat_11_2, hw_compat_11_2_len);
+    compat_props_add(m->compat_props, pc_compat_11_2, pc_compat_11_2_len);
+}
+
+DEFINE_Q35_MACHINE(11, 2);
 
 static void pc_q35_machine_11_1_options(MachineClass *m)
 {
diff --git a/hw/loongarch/virt.c b/hw/loongarch/virt.c
index c67dad095ab5..4d3e16a33f57 100644
--- a/hw/loongarch/virt.c
+++ b/hw/loongarch/virt.c
@@ -1588,10 +1588,17 @@ static void machvirt_machine_init(void)
 
 type_init(machvirt_machine_init);
 
+static void virt_machine_12_0_options(MachineClass *mc)
+{
+}
+DEFINE_VIRT_MACHINE_AS_LATEST(12, 0)
+
 static void virt_machine_11_2_options(MachineClass *mc)
 {
+    virt_machine_12_0_options(mc);
+    compat_props_add(mc->compat_props, hw_compat_11_2, hw_compat_11_2_len);
 }
-DEFINE_VIRT_MACHINE_AS_LATEST(11, 2)
+DEFINE_VIRT_MACHINE(11, 2)
 
 static void virt_machine_11_1_options(MachineClass *mc)
 {
diff --git a/hw/m68k/virt.c b/hw/m68k/virt.c
index e52546e4fab2..70f5e63a9936 100644
--- a/hw/m68k/virt.c
+++ b/hw/m68k/virt.c
@@ -369,10 +369,17 @@ type_init(virt_machine_register_types)
 #define DEFINE_VIRT_MACHINE(major, minor) \
     DEFINE_VIRT_MACHINE_IMPL(false, major, minor)
 
+static void virt_machine_12_0_options(MachineClass *mc)
+{
+}
+DEFINE_VIRT_MACHINE_AS_LATEST(12, 0)
+
 static void virt_machine_11_2_options(MachineClass *mc)
 {
+    virt_machine_12_0_options(mc);
+    compat_props_add(mc->compat_props, hw_compat_11_2, hw_compat_11_2_len);
 }
-DEFINE_VIRT_MACHINE_AS_LATEST(11, 2)
+DEFINE_VIRT_MACHINE(11, 2)
 
 static void virt_machine_11_1_options(MachineClass *mc)
 {
diff --git a/hw/ppc/spapr.c b/hw/ppc/spapr.c
index 54e3cc3cbe42..22327c373e2b 100644
--- a/hw/ppc/spapr.c
+++ b/hw/ppc/spapr.c
@@ -4765,15 +4765,26 @@ static void spapr_machine_latest_class_options(MachineClass *mc)
 #define DEFINE_SPAPR_MACHINE(major, minor) \
     DEFINE_SPAPR_MACHINE_IMPL(false, major, minor)
 
+/*
+ * pseries-12.0
+ */
+static void spapr_machine_12_0_class_options(MachineClass *mc)
+{
+    /* Defaults for the latest behaviour inherited from the base class */
+}
+
+DEFINE_SPAPR_MACHINE_AS_LATEST(12, 0);
+
 /*
  * pseries-11.2
  */
 static void spapr_machine_11_2_class_options(MachineClass *mc)
 {
-    /* Defaults for the latest behaviour inherited from the base class */
+    spapr_machine_12_0_class_options(mc);
+    compat_props_add(mc->compat_props, hw_compat_11_2, hw_compat_11_2_len);
 }
 
-DEFINE_SPAPR_MACHINE_AS_LATEST(11, 2);
+DEFINE_SPAPR_MACHINE(11, 2);
 
 /*
  * pseries-11.1
diff --git a/hw/s390x/s390-virtio-ccw.c b/hw/s390x/s390-virtio-ccw.c
index 214445c018fa..4737b1e0a4d3 100644
--- a/hw/s390x/s390-virtio-ccw.c
+++ b/hw/s390x/s390-virtio-ccw.c
@@ -1005,14 +1005,26 @@ static const TypeInfo ccw_machine_info = {
     DEFINE_CCW_MACHINE_IMPL(false, major, minor)
 
 
+static void ccw_machine_12_0_instance_options(MachineState *machine)
+{
+}
+
+static void ccw_machine_12_0_class_options(MachineClass *mc)
+{
+}
+DEFINE_CCW_MACHINE_AS_LATEST(12, 0);
+
 static void ccw_machine_11_2_instance_options(MachineState *machine)
 {
+    ccw_machine_12_0_instance_options(machine);
 }
 
 static void ccw_machine_11_2_class_options(MachineClass *mc)
 {
+    ccw_machine_12_0_class_options(mc);
+    compat_props_add(mc->compat_props, hw_compat_11_2, hw_compat_11_2_len);
 }
-DEFINE_CCW_MACHINE_AS_LATEST(11, 2);
+DEFINE_CCW_MACHINE(11, 2);
 
 static void ccw_machine_11_1_instance_options(MachineState *machine)
 {
diff --git a/include/hw/core/boards.h b/include/hw/core/boards.h
index a45495db81f1..08784fbfdce6 100644
--- a/include/hw/core/boards.h
+++ b/include/hw/core/boards.h
@@ -830,6 +830,9 @@ compat_props_add(GPtrArray *arr,
     }
 }
 
+extern GlobalProperty hw_compat_11_2[];
+extern const size_t hw_compat_11_2_len;
+
 extern GlobalProperty hw_compat_11_1[];
 extern const size_t hw_compat_11_1_len;
 
diff --git a/include/hw/i386/pc.h b/include/hw/i386/pc.h
index 4aa5b02fe356..65ec5a46356e 100644
--- a/include/hw/i386/pc.h
+++ b/include/hw/i386/pc.h
@@ -214,6 +214,9 @@ void pc_system_parse_ovmf_flash(uint8_t *flash_ptr, size_t flash_size);
 /* sgx.c */
 void pc_machine_init_sgx_epc(PCMachineState *pcms);
 
+extern GlobalProperty pc_compat_11_2[];
+extern const size_t pc_compat_11_2_len;
+
 extern GlobalProperty pc_compat_11_1[];
 extern const size_t pc_compat_11_1_len;
 
-- 
2.56.0


