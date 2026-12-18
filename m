Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8676A606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y1zqMFln
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVyM-0003CS-CM; Fri, 18 Dec 2026 06:18:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxo-0002qS-I4
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxm-0001a1-QW
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592646;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=h3kl9X5Lw1kkcsQ4nG/2to3LHeRuVcamxH0w1I/pGMU=;
 b=Y1zqMFln2HQ00F9coF6VhDokEAWQN++4UCmy67rWBfOo7SalgNTmf5rVdPmeyJ4KgNjQZw
 edMQcUTzdvTQ8rYS7xFdlTj4uf52T/eYsTKU1BrVHONg6KigqZ53g6JmWx2gtN4JHvVZ1t
 kCsXPzIR+VCoMOdnY4VMOPXrzV/0wgY=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-373-_vI4HMHVN2-TC9I83us1kw-1; Fri,
 18 Dec 2026 11:17:24 +0000
X-MC-Unique: _vI4HMHVN2-TC9I83us1kw-1
X-Mimecast-MFC-AGG-ID: _vI4HMHVN2-TC9I83us1kw_1797592643
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 18309180049F
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:23 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 1CFD5180047A; Fri, 18 Dec 2026 11:17:21 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 14/27] hw: add 'secure' marker to built-in devices for
 loongarch machines
Date: Fri, 18 Dec 2026 11:16:51 +0000
Message-ID: <20261218111704.1516266-15-berrange@redhat.com>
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

Mark the devices built-in to the various secure loongarch machine
types as secure.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hw/char/serial-mm.c               | 1 +
 hw/intc/loongarch_extioi.c        | 1 +
 hw/intc/loongarch_extioi_common.c | 1 +
 hw/intc/loongarch_ipi.c           | 1 +
 hw/intc/loongarch_pch_msi.c       | 1 +
 hw/intc/loongarch_pch_pic.c       | 1 +
 hw/intc/loongarch_pic_common.c    | 1 +
 hw/intc/loongson_ipi_common.c     | 1 +
 hw/misc/unimp.c                   | 1 +
 hw/rtc/ls7a_rtc.c                 | 1 +
 10 files changed, 10 insertions(+)

diff --git a/hw/char/serial-mm.c b/hw/char/serial-mm.c
index 0e0be26fa9f..e1e169e4474 100644
--- a/hw/char/serial-mm.c
+++ b/hw/char/serial-mm.c
@@ -150,6 +150,7 @@ static const TypeInfo types[] = {
         .class_init = serial_mm_class_init,
         .instance_init = serial_mm_instance_init,
         .instance_size = sizeof(SerialMM),
+        .secure = true,
     },
 };
 
diff --git a/hw/intc/loongarch_extioi.c b/hw/intc/loongarch_extioi.c
index ccc4eed1995..fb0fadd33fb 100644
--- a/hw/intc/loongarch_extioi.c
+++ b/hw/intc/loongarch_extioi.c
@@ -513,6 +513,7 @@ static const TypeInfo loongarch_extioi_types[] = {
         .instance_size = sizeof(LoongArchExtIOIState),
         .class_size    = sizeof(LoongArchExtIOIClass),
         .class_init    = loongarch_extioi_class_init,
+        .secure        = true,
         .interfaces         = (const InterfaceInfo[]) {
             { TYPE_INTERRUPT_STATS_PROVIDER },
             { }
diff --git a/hw/intc/loongarch_extioi_common.c b/hw/intc/loongarch_extioi_common.c
index 22cbb7a0977..2e9b5652218 100644
--- a/hw/intc/loongarch_extioi_common.c
+++ b/hw/intc/loongarch_extioi_common.c
@@ -251,6 +251,7 @@ static const TypeInfo loongarch_extioi_common_types[] = {
             { }
         },
         .abstract           = true,
+        .secure             = true,
     }
 };
 
diff --git a/hw/intc/loongarch_ipi.c b/hw/intc/loongarch_ipi.c
index 7efdfc904df..12a3ff40c5f 100644
--- a/hw/intc/loongarch_ipi.c
+++ b/hw/intc/loongarch_ipi.c
@@ -262,6 +262,7 @@ static const TypeInfo loongarch_ipi_types[] = {
         .instance_size      = sizeof(LoongarchIPIState),
         .class_size         = sizeof(LoongarchIPIClass),
         .class_init         = loongarch_ipi_class_init,
+        .secure             = true,
         .interfaces         = (const InterfaceInfo[]) {
             { TYPE_HOTPLUG_HANDLER },
             { TYPE_INTERRUPT_STATS_PROVIDER },
diff --git a/hw/intc/loongarch_pch_msi.c b/hw/intc/loongarch_pch_msi.c
index 3656c6cea97..d6581e86d48 100644
--- a/hw/intc/loongarch_pch_msi.c
+++ b/hw/intc/loongarch_pch_msi.c
@@ -104,6 +104,7 @@ static const TypeInfo loongarch_pch_msi_info = {
     .instance_size = sizeof(LoongArchPCHMSI),
     .instance_init = loongarch_pch_msi_init,
     .class_init    = loongarch_pch_msi_class_init,
+    .secure        = true,
 };
 
 static void loongarch_pch_msi_register_types(void)
diff --git a/hw/intc/loongarch_pch_pic.c b/hw/intc/loongarch_pch_pic.c
index 555575a377b..0ed1a50760d 100644
--- a/hw/intc/loongarch_pch_pic.c
+++ b/hw/intc/loongarch_pch_pic.c
@@ -391,6 +391,7 @@ static const TypeInfo loongarch_pic_types[] = {
         .instance_size      = sizeof(LoongarchPICState),
         .class_size         = sizeof(LoongarchPICClass),
         .class_init         = loongarch_pic_class_init,
+        .secure             = true,
         .interfaces         = (const InterfaceInfo[]) {
             { TYPE_INTERRUPT_STATS_PROVIDER },
             { }
diff --git a/hw/intc/loongarch_pic_common.c b/hw/intc/loongarch_pic_common.c
index 309182b2fb1..039dd1da7e4 100644
--- a/hw/intc/loongarch_pic_common.c
+++ b/hw/intc/loongarch_pic_common.c
@@ -129,6 +129,7 @@ static const TypeInfo loongarch_pic_common_types[] = {
         .class_size         = sizeof(LoongArchPICCommonClass),
         .class_init         = loongarch_pic_common_class_init,
         .abstract           = true,
+        .secure             = true,
     }
 };
 
diff --git a/hw/intc/loongson_ipi_common.c b/hw/intc/loongson_ipi_common.c
index d9d8a374d36..de7ba7206c8 100644
--- a/hw/intc/loongson_ipi_common.c
+++ b/hw/intc/loongson_ipi_common.c
@@ -356,6 +356,7 @@ static const TypeInfo loongarch_ipi_common_types[] = {
         .class_size         = sizeof(LoongsonIPICommonClass),
         .class_init         = loongson_ipi_common_class_init,
         .abstract           = true,
+        .secure             = true,
     }
 };
 
diff --git a/hw/misc/unimp.c b/hw/misc/unimp.c
index 4c8dcbdff33..55caa2d74f2 100644
--- a/hw/misc/unimp.c
+++ b/hw/misc/unimp.c
@@ -88,6 +88,7 @@ static const TypeInfo unimp_info = {
     .parent = TYPE_SYS_BUS_DEVICE,
     .instance_size = sizeof(UnimplementedDeviceState),
     .class_init = unimp_class_init,
+    .secure = true,
 };
 
 static void unimp_register_types(void)
diff --git a/hw/rtc/ls7a_rtc.c b/hw/rtc/ls7a_rtc.c
index 158c8155055..1fa88026a23 100644
--- a/hw/rtc/ls7a_rtc.c
+++ b/hw/rtc/ls7a_rtc.c
@@ -478,6 +478,7 @@ static const TypeInfo ls7a_rtc_info = {
     .parent        = TYPE_SYS_BUS_DEVICE,
     .instance_size = sizeof(LS7ARtcState),
     .class_init    = ls7a_rtc_class_init,
+    .secure        = true,
 };
 
 static void ls7a_rtc_register_types(void)
-- 
2.56.1


