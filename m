Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F08606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JBNmndhr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVyN-0003FL-22; Fri, 18 Dec 2026 06:18:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxl-0002qN-Vu
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxk-0001Ai-36
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592643;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=WOz1hS8jX/oKG1uNFVseUeLKiygNKG64wlxjzEHChFU=;
 b=JBNmndhrsPCvXoTRjzWBthIe9jwr8wG9Ax8S5QHOhHzMXJ0kf1vlt5LMOA/VovEomM2LQi
 3R2RoK0TA1hQffPeguUpt8n6D4EYWpPfIKGd8rbeXLsJvZ/CElEzeupnxA8Kjo0O5ogyCe
 YTiEwh2CY5FnhQ5p4GwzjCNvwPZ9+XI=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-187-SsUy2dWXPLOgnVs-cCEiIA-1; Fri,
 18 Dec 2026 11:17:21 +0000
X-MC-Unique: SsUy2dWXPLOgnVs-cCEiIA-1
X-Mimecast-MFC-AGG-ID: SsUy2dWXPLOgnVs-cCEiIA_1797592640
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3D701180034B
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:20 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7D3E0180047A; Fri, 18 Dec 2026 11:17:19 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 12/27] hw: add 'secure' marker to built-in devices for ppc
 machines
Date: Fri, 18 Dec 2026 11:16:49 +0000
Message-ID: <20261218111704.1516266-13-berrange@redhat.com>
In-Reply-To: <20261218111704.1516266-1-berrange@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

Mark the devices built-in to the various secure ppc machine
types as secure.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hw/cpu/core.c           | 1 +
 hw/intc/spapr_xive.c    | 1 +
 hw/intc/xics.c          | 2 ++
 hw/intc/xics_spapr.c    | 1 +
 hw/intc/xive.c          | 4 ++++
 hw/nvram/spapr_nvram.c  | 1 +
 hw/ppc/spapr_cpu_core.c | 2 ++
 hw/ppc/spapr_drc.c      | 6 ++++++
 hw/ppc/spapr_iommu.c    | 1 +
 hw/ppc/spapr_rtc.c      | 1 +
 hw/ppc/spapr_vio.c      | 1 +
 11 files changed, 21 insertions(+)

diff --git a/hw/cpu/core.c b/hw/cpu/core.c
index 5fae05ae373..9dfac4752bc 100644
--- a/hw/cpu/core.c
+++ b/hw/cpu/core.c
@@ -95,6 +95,7 @@ static const TypeInfo cpu_core_type_info = {
     .name = TYPE_CPU_CORE,
     .parent = TYPE_DEVICE,
     .abstract = true,
+    .secure = true,
     .class_init = cpu_core_class_init,
     .instance_size = sizeof(CPUCore),
     .instance_init = cpu_core_instance_init,
diff --git a/hw/intc/spapr_xive.c b/hw/intc/spapr_xive.c
index c30dace4e25..220e40a84b7 100644
--- a/hw/intc/spapr_xive.c
+++ b/hw/intc/spapr_xive.c
@@ -856,6 +856,7 @@ static const TypeInfo spapr_xive_info = {
     .instance_size = sizeof(SpaprXive),
     .class_init = spapr_xive_class_init,
     .class_size = sizeof(SpaprXiveClass),
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_SPAPR_INTC },
         { }
diff --git a/hw/intc/xics.c b/hw/intc/xics.c
index e32984e9fcf..3a7a3b30975 100644
--- a/hw/intc/xics.c
+++ b/hw/intc/xics.c
@@ -380,6 +380,7 @@ static const TypeInfo icp_info = {
     .instance_size = sizeof(ICPState),
     .class_init = icp_class_init,
     .class_size = sizeof(ICPStateClass),
+    .secure = true,
 };
 
 Object *icp_create(Object *cpu, const char *type, XICSFabric *xi, Error **errp)
@@ -714,6 +715,7 @@ static const TypeInfo ics_info = {
     .instance_init = ics_instance_init,
     .class_init = ics_class_init,
     .class_size = sizeof(ICSStateClass),
+    .secure = true,
 };
 
 static const TypeInfo xics_fabric_info = {
diff --git a/hw/intc/xics_spapr.c b/hw/intc/xics_spapr.c
index 7663596a4a4..d0afb140656 100644
--- a/hw/intc/xics_spapr.c
+++ b/hw/intc/xics_spapr.c
@@ -461,6 +461,7 @@ static const TypeInfo ics_spapr_info = {
     .name = TYPE_ICS_SPAPR,
     .parent = TYPE_ICS,
     .class_init = ics_spapr_class_init,
+    .secure = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_SPAPR_INTC },
         { }
diff --git a/hw/intc/xive.c b/hw/intc/xive.c
index 712498d4af4..69d1918bfdf 100644
--- a/hw/intc/xive.c
+++ b/hw/intc/xive.c
@@ -1126,6 +1126,7 @@ static const TypeInfo xive_tctx_info = {
     .parent        = TYPE_DEVICE,
     .instance_size = sizeof(XiveTCTX),
     .class_init    = xive_tctx_class_init,
+    .secure        = true,
 };
 
 Object *xive_tctx_create(Object *cpu, XivePresenter *xptr, Error **errp)
@@ -1611,6 +1612,7 @@ static const TypeInfo xive_source_info = {
     .parent        = TYPE_DEVICE,
     .instance_size = sizeof(XiveSource),
     .class_init    = xive_source_class_init,
+    .secure        = true,
 };
 
 /*
@@ -2269,6 +2271,7 @@ static const TypeInfo xive_router_info = {
     .name          = TYPE_XIVE_ROUTER,
     .parent        = TYPE_SYS_BUS_DEVICE,
     .abstract      = true,
+    .secure        = true,
     .instance_size = sizeof(XiveRouter),
     .class_size    = sizeof(XiveRouterClass),
     .class_init    = xive_router_class_init,
@@ -2437,6 +2440,7 @@ static const TypeInfo xive_end_source_info = {
     .parent        = TYPE_DEVICE,
     .instance_size = sizeof(XiveENDSource),
     .class_init    = xive_end_source_class_init,
+    .secure        = true,
 };
 
 /*
diff --git a/hw/nvram/spapr_nvram.c b/hw/nvram/spapr_nvram.c
index 0b85412e3e8..9259871b652 100644
--- a/hw/nvram/spapr_nvram.c
+++ b/hw/nvram/spapr_nvram.c
@@ -281,6 +281,7 @@ static const TypeInfo spapr_nvram_type_info = {
     .parent        = TYPE_VIO_SPAPR_DEVICE,
     .instance_size = sizeof(SpaprNvram),
     .class_init    = spapr_nvram_class_init,
+    .secure        = true,
 };
 
 static void spapr_nvram_register_types(void)
diff --git a/hw/ppc/spapr_cpu_core.c b/hw/ppc/spapr_cpu_core.c
index 9a9351991c9..3a9cf3c15bf 100644
--- a/hw/ppc/spapr_cpu_core.c
+++ b/hw/ppc/spapr_cpu_core.c
@@ -391,6 +391,7 @@ static void spapr_cpu_core_class_init(ObjectClass *oc, const void *data)
         .class_data = POWERPC_CPU_TYPE_NAME(cpu_model), \
         .class_init = spapr_cpu_core_class_init,        \
         .name = SPAPR_CPU_CORE_TYPE_NAME(cpu_model),    \
+        .secure = true, \
     }
 
 static const TypeInfo spapr_cpu_core_type_infos[] = {
@@ -398,6 +399,7 @@ static const TypeInfo spapr_cpu_core_type_infos[] = {
         .name = TYPE_SPAPR_CPU_CORE,
         .parent = TYPE_CPU_CORE,
         .abstract = true,
+        .secure = true,
         .instance_size = sizeof(SpaprCpuCore),
         .class_size = sizeof(SpaprCpuCoreClass),
     },
diff --git a/hw/ppc/spapr_drc.c b/hw/ppc/spapr_drc.c
index 7663f232e05..27b29d766c0 100644
--- a/hw/ppc/spapr_drc.c
+++ b/hw/ppc/spapr_drc.c
@@ -756,6 +756,7 @@ static const TypeInfo spapr_dr_connector_info = {
     .class_size    = sizeof(SpaprDrcClass),
     .class_init    = spapr_dr_connector_class_init,
     .abstract      = true,
+    .secure        = true,
 };
 
 static const TypeInfo spapr_drc_physical_info = {
@@ -764,6 +765,7 @@ static const TypeInfo spapr_drc_physical_info = {
     .instance_size = sizeof(SpaprDrcPhysical),
     .class_init    = spapr_drc_physical_class_init,
     .abstract      = true,
+    .secure        = true,
 };
 
 static const TypeInfo spapr_drc_logical_info = {
@@ -771,18 +773,21 @@ static const TypeInfo spapr_drc_logical_info = {
     .parent        = TYPE_SPAPR_DR_CONNECTOR,
     .class_init    = spapr_drc_logical_class_init,
     .abstract      = true,
+    .secure        = true,
 };
 
 static const TypeInfo spapr_drc_cpu_info = {
     .name          = TYPE_SPAPR_DRC_CPU,
     .parent        = TYPE_SPAPR_DRC_LOGICAL,
     .class_init    = spapr_drc_cpu_class_init,
+    .secure        = true,
 };
 
 static const TypeInfo spapr_drc_pci_info = {
     .name          = TYPE_SPAPR_DRC_PCI,
     .parent        = TYPE_SPAPR_DRC_PHYSICAL,
     .class_init    = spapr_drc_pci_class_init,
+    .secure        = true,
 };
 
 static const TypeInfo spapr_drc_lmb_info = {
@@ -796,6 +801,7 @@ static const TypeInfo spapr_drc_phb_info = {
     .parent        = TYPE_SPAPR_DRC_LOGICAL,
     .instance_size = sizeof(SpaprDrc),
     .class_init    = spapr_drc_phb_class_init,
+    .secure        = true,
 };
 
 static const TypeInfo spapr_drc_pmem_info = {
diff --git a/hw/ppc/spapr_iommu.c b/hw/ppc/spapr_iommu.c
index 5470602ef14..94e71d01b41 100644
--- a/hw/ppc/spapr_iommu.c
+++ b/hw/ppc/spapr_iommu.c
@@ -699,6 +699,7 @@ static const TypeInfo spapr_tce_table_info = {
     .parent = TYPE_DEVICE,
     .instance_size = sizeof(SpaprTceTable),
     .class_init = spapr_tce_table_class_init,
+    .secure = true,
 };
 
 static void spapr_iommu_memory_region_class_init(ObjectClass *klass,
diff --git a/hw/ppc/spapr_rtc.c b/hw/ppc/spapr_rtc.c
index 10d4cddb428..e12885126bd 100644
--- a/hw/ppc/spapr_rtc.c
+++ b/hw/ppc/spapr_rtc.c
@@ -202,6 +202,7 @@ static const TypeInfo spapr_rtc_info = {
     .parent        = TYPE_DEVICE,
     .instance_size = sizeof(SpaprRtcState),
     .class_init    = spapr_rtc_class_init,
+    .secure        = true,
 };
 
 static void spapr_rtc_register_types(void)
diff --git a/hw/ppc/spapr_vio.c b/hw/ppc/spapr_vio.c
index d7b2a0d71a6..5455ecb08f1 100644
--- a/hw/ppc/spapr_vio.c
+++ b/hw/ppc/spapr_vio.c
@@ -601,6 +601,7 @@ static const TypeInfo spapr_vio_bridge_info = {
     .name          = TYPE_SPAPR_VIO_BRIDGE,
     .parent        = TYPE_SYS_BUS_DEVICE,
     .class_init    = spapr_vio_bridge_class_init,
+    .secure        = true,
 };
 
 const VMStateDescription vmstate_spapr_vio = {
-- 
2.56.1


