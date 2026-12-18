Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B636B606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H9g1MRzc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVyY-0003c5-OI; Fri, 18 Dec 2026 06:18:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVy0-0002y1-Mr
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxz-0003WK-2x
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592658;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=N6MNbOF/2TNvC3RDMJ2qTJK+5+bgQ6dp3VGVrpgeS+w=;
 b=H9g1MRzcyxa69m9lFhSYUHHsr4RKnVJqPObh7uSpcnInef6e66Dv/G+AhxpHE1QOufdGMd
 eNgzJNCuln/rlZtKiqPMjuayaQugHnZ4lF3y8RU7KtXRRT88NttWtRN/7ijEM4cJ1hW/ON
 DY2LxdFXKTGa2O6iTn7wK3+kX1Beu8Q=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-465-0oB8MfD2NjW-R5u1UlIfoA-1; Fri,
 18 Dec 2026 11:17:36 +0000
X-MC-Unique: 0oB8MfD2NjW-R5u1UlIfoA-1
X-Mimecast-MFC-AGG-ID: 0oB8MfD2NjW-R5u1UlIfoA_1797592655
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6571A1956089
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:35 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A4768180047A; Fri, 18 Dec 2026 11:17:34 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 25/27] hw: mark interfaces secure if used from secure ppc
 machines
Date: Fri, 18 Dec 2026 11:17:02 +0000
Message-ID: <20261218111704.1516266-26-berrange@redhat.com>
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
 hw/core/fw-path-provider.c | 1 +
 hw/intc/xics.c             | 1 +
 hw/intc/xive.c             | 3 +++
 hw/ppc/spapr_irq.c         | 1 +
 hw/ppc/vof.c               | 1 +
 target/ppc/cpu_init.c      | 1 +
 6 files changed, 8 insertions(+)

diff --git a/hw/core/fw-path-provider.c b/hw/core/fw-path-provider.c
index 2a9da1aa4a2..414a1406c86 100644
--- a/hw/core/fw-path-provider.c
+++ b/hw/core/fw-path-provider.c
@@ -44,6 +44,7 @@ static const TypeInfo fw_path_provider_info = {
     .name          = TYPE_FW_PATH_PROVIDER,
     .parent        = TYPE_INTERFACE,
     .class_size    = sizeof(FWPathProviderClass),
+    .secure        = true,
 };
 
 static void fw_path_provider_register_types(void)
diff --git a/hw/intc/xics.c b/hw/intc/xics.c
index 3a7a3b30975..e56d3fbe620 100644
--- a/hw/intc/xics.c
+++ b/hw/intc/xics.c
@@ -722,6 +722,7 @@ static const TypeInfo xics_fabric_info = {
     .name = TYPE_XICS_FABRIC,
     .parent = TYPE_INTERFACE,
     .class_size = sizeof(XICSFabricClass),
+    .secure = true,
 };
 
 /*
diff --git a/hw/intc/xive.c b/hw/intc/xive.c
index 69d1918bfdf..5f590777781 100644
--- a/hw/intc/xive.c
+++ b/hw/intc/xive.c
@@ -2450,6 +2450,7 @@ static const TypeInfo xive_notifier_info = {
     .name = TYPE_XIVE_NOTIFIER,
     .parent = TYPE_INTERFACE,
     .class_size = sizeof(XiveNotifierClass),
+    .secure = true,
 };
 
 /*
@@ -2459,6 +2460,7 @@ static const TypeInfo xive_presenter_info = {
     .name = TYPE_XIVE_PRESENTER,
     .parent = TYPE_INTERFACE,
     .class_size = sizeof(XivePresenterClass),
+    .secure = true,
 };
 
 /*
@@ -2468,6 +2470,7 @@ static const TypeInfo xive_fabric_info = {
     .name = TYPE_XIVE_FABRIC,
     .parent = TYPE_INTERFACE,
     .class_size = sizeof(XiveFabricClass),
+    .secure = true,
 };
 
 static void xive_register_types(void)
diff --git a/hw/ppc/spapr_irq.c b/hw/ppc/spapr_irq.c
index 3a9c96d939b..cceb2019df5 100644
--- a/hw/ppc/spapr_irq.c
+++ b/hw/ppc/spapr_irq.c
@@ -29,6 +29,7 @@ static const TypeInfo spapr_intc_info = {
     .name = TYPE_SPAPR_INTC,
     .parent = TYPE_INTERFACE,
     .class_size = sizeof(SpaprInterruptControllerClass),
+    .secure = true,
 };
 
 static void spapr_irq_msi_init(SpaprMachineState *spapr)
diff --git a/hw/ppc/vof.c b/hw/ppc/vof.c
index e2ff9bf96a3..4ebcb404fbb 100644
--- a/hw/ppc/vof.c
+++ b/hw/ppc/vof.c
@@ -1064,6 +1064,7 @@ static const TypeInfo vof_machine_if_info = {
     .name = TYPE_VOF_MACHINE_IF,
     .parent = TYPE_INTERFACE,
     .class_size = sizeof(VofMachineIfClass),
+    .secure = true,
 };
 
 static void vof_machine_if_register_types(void)
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index 7f3036d903e..5d1362e4de8 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -7584,6 +7584,7 @@ static const TypeInfo ppc_vhyp_type_info = {
     .name = TYPE_PPC_VIRTUAL_HYPERVISOR,
     .parent = TYPE_INTERFACE,
     .class_size = sizeof(PPCVirtualHypervisorClass),
+    .secure = true,
 };
 #endif
 
-- 
2.56.1


