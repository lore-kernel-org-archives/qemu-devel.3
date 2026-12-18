Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01734606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TNbRmG4d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVyW-0003Wg-Nc; Fri, 18 Dec 2026 06:18:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxl-0002qI-Mh
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxj-00017I-SQ
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592643;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=f3joQrA7B/cNkpWT3yXsG9LX0cNkG6oGXSd5bPa6mOM=;
 b=TNbRmG4dlNp/ofp1NidCmmlqOrCm9JYDrSkAeSlwF3hBFPW1ePoXcmHI4UY95LuDFGeoH8
 Z5CQEmvR8EsOGGglcGxRfTTbwusXB+TJeQeb3MbVTacAryjcapnOteRRra1btv/7kkl3HG
 noTZF/4d1z0SWw1c0WUSiERLgheimTc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-483-JVwPkytZNtS-rPexuZBvhg-1; Fri,
 18 Dec 2026 11:17:20 +0000
X-MC-Unique: JVwPkytZNtS-rPexuZBvhg-1
X-Mimecast-MFC-AGG-ID: JVwPkytZNtS-rPexuZBvhg_1797592639
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 293A11800349
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:19 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 68C7A180034D; Fri, 18 Dec 2026 11:17:18 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 11/27] hw: add 'secure' marker to built-in devices for s390x
 machines
Date: Fri, 18 Dec 2026 11:16:48 +0000
Message-ID: <20261218111704.1516266-12-berrange@redhat.com>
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

Mark the devices built-in to the various secure s390x machine
types as secure.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hw/intc/s390_flic.c       | 2 ++
 hw/s390x/css-bridge.c     | 1 +
 hw/s390x/event-facility.c | 1 +
 hw/s390x/ipl.c            | 1 +
 hw/s390x/s390-skeys.c     | 2 ++
 hw/s390x/s390-stattrib.c  | 2 ++
 hw/s390x/sclp.c           | 1 +
 hw/s390x/sclpcpi.c        | 1 +
 hw/s390x/sclpcpu.c        | 1 +
 hw/s390x/sclpquiesce.c    | 1 +
 10 files changed, 13 insertions(+)

diff --git a/hw/intc/s390_flic.c b/hw/intc/s390_flic.c
index b5256b3ba88..97ef18a6f7b 100644
--- a/hw/intc/s390_flic.c
+++ b/hw/intc/s390_flic.c
@@ -493,6 +493,7 @@ static const TypeInfo qemu_s390_flic_info = {
     .instance_size = sizeof(QEMUS390FLICState),
     .instance_init = qemu_s390_flic_instance_init,
     .class_init    = qemu_s390_flic_class_init,
+    .secure        = true,
 };
 
 
@@ -502,6 +503,7 @@ static const TypeInfo s390_flic_common_info = {
     .instance_size = sizeof(S390FLICState),
     .class_init    = s390_flic_class_init,
     .class_size    = sizeof(S390FLICStateClass),
+    .secure        = true,
 };
 
 static void qemu_s390_flic_register_types(void)
diff --git a/hw/s390x/css-bridge.c b/hw/s390x/css-bridge.c
index e7cd9ac7b60..3d1ee6b3b97 100644
--- a/hw/s390x/css-bridge.c
+++ b/hw/s390x/css-bridge.c
@@ -136,6 +136,7 @@ static const TypeInfo virtual_css_bridge_info = {
     .parent        = TYPE_SYS_BUS_DEVICE,
     .instance_size = sizeof(VirtualCssBridge),
     .class_init    = virtual_css_bridge_class_init,
+    .secure        = true,
     .interfaces = (const InterfaceInfo[]) {
         { TYPE_HOTPLUG_HANDLER },
         { }
diff --git a/hw/s390x/event-facility.c b/hw/s390x/event-facility.c
index b523ec1e9b8..c041cc2b864 100644
--- a/hw/s390x/event-facility.c
+++ b/hw/s390x/event-facility.c
@@ -454,6 +454,7 @@ static const TypeInfo sclp_event_facility_info = {
     .instance_size = sizeof(SCLPEventFacility),
     .class_init    = init_event_facility_class,
     .class_size    = sizeof(SCLPEventFacilityClass),
+    .secure        = true,
 };
 
 static void event_realize(DeviceState *qdev, Error **errp)
diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
index fe107af84de..4fcfc3ae3af 100644
--- a/hw/s390x/ipl.c
+++ b/hw/s390x/ipl.c
@@ -966,6 +966,7 @@ static const TypeInfo s390_ipl_info = {
     .parent = TYPE_DEVICE,
     .name  = TYPE_S390_IPL,
     .instance_size  = sizeof(S390IPLState),
+    .secure = true,
 };
 
 static void s390_ipl_register_types(void)
diff --git a/hw/s390x/s390-skeys.c b/hw/s390x/s390-skeys.c
index c615c9dbc8a..6044f41f18a 100644
--- a/hw/s390x/s390-skeys.c
+++ b/hw/s390x/s390-skeys.c
@@ -491,6 +491,7 @@ static const TypeInfo s390_skeys_types[] = {
         .class_init     = s390_skeys_class_init,
         .class_size     = sizeof(S390SKeysClass),
         .abstract       = true,
+        .secure         = true,
     },
     {
         .name           = TYPE_QEMU_S390_SKEYS,
@@ -498,6 +499,7 @@ static const TypeInfo s390_skeys_types[] = {
         .instance_size  = sizeof(QEMUS390SKeysState),
         .class_init     = qemu_s390_skeys_class_init,
         .class_size     = sizeof(S390SKeysClass),
+        .secure         = true,
     },
 };
 
diff --git a/hw/s390x/s390-stattrib.c b/hw/s390x/s390-stattrib.c
index e47a8ea3659..fdbdb2439d5 100644
--- a/hw/s390x/s390-stattrib.c
+++ b/hw/s390x/s390-stattrib.c
@@ -338,6 +338,7 @@ static const TypeInfo qemu_s390_stattrib_info = {
     .instance_size = sizeof(QEMUS390StAttribState),
     .class_init    = qemu_s390_stattrib_class_init,
     .class_size    = sizeof(S390StAttribClass),
+    .secure        = true,
 };
 
 /* Generic abstract object: */
@@ -390,6 +391,7 @@ static const TypeInfo s390_stattrib_info = {
     .class_init    = s390_stattrib_class_init,
     .class_size    = sizeof(S390StAttribClass),
     .abstract      = true,
+    .secure        = true,
 };
 
 static void s390_stattrib_register_types(void)
diff --git a/hw/s390x/sclp.c b/hw/s390x/sclp.c
index ebd5e859c57..19c13a124ab 100644
--- a/hw/s390x/sclp.c
+++ b/hw/s390x/sclp.c
@@ -450,6 +450,7 @@ static const TypeInfo sclp_info = {
     .instance_size = sizeof(SCLPDevice),
     .class_init = sclp_class_init,
     .class_size = sizeof(SCLPDeviceClass),
+    .secure = true,
 };
 
 static void register_types(void)
diff --git a/hw/s390x/sclpcpi.c b/hw/s390x/sclpcpi.c
index 7de38f81e7d..56897c7de56 100644
--- a/hw/s390x/sclpcpi.c
+++ b/hw/s390x/sclpcpi.c
@@ -215,6 +215,7 @@ static const TypeInfo sclp_cpi_info = {
     .parent        = TYPE_SCLP_EVENT,
     .instance_size = sizeof(SCLPEventCPI),
     .class_init    = cpi_class_init,
+    .secure        = true,
 };
 
 static void sclp_cpi_register_types(void)
diff --git a/hw/s390x/sclpcpu.c b/hw/s390x/sclpcpu.c
index 4b6ebfed469..7b8c98dedd5 100644
--- a/hw/s390x/sclpcpu.c
+++ b/hw/s390x/sclpcpu.c
@@ -96,6 +96,7 @@ static const TypeInfo sclp_cpu_info = {
     .instance_size = sizeof(SCLPEvent),
     .class_init    = sclp_cpu_class_init,
     .class_size    = sizeof(SCLPEventClass),
+    .secure        = true,
 };
 
 static void sclp_cpu_register_types(void)
diff --git a/hw/s390x/sclpquiesce.c b/hw/s390x/sclpquiesce.c
index da4c8f3e369..039ac47a431 100644
--- a/hw/s390x/sclpquiesce.c
+++ b/hw/s390x/sclpquiesce.c
@@ -140,6 +140,7 @@ static const TypeInfo sclp_quiesce_info = {
     .instance_size = sizeof(SCLPEvent),
     .class_init    = quiesce_class_init,
     .class_size    = sizeof(SCLPEventClass),
+    .secure        = true,
 };
 
 static void register_types(void)
-- 
2.56.1


