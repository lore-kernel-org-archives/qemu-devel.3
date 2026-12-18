Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0A4606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fkk4JlVv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVxt-0002ui-4i; Fri, 18 Dec 2026 06:17:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxj-0002pg-0n
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:23 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeVxf-0000fJ-Eo
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:17:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797592638;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NROqApf7vIcK5wP6aign1l2ku/cP4+9Lwu0yWW/N8p8=;
 b=fkk4JlVv653jyC9k1XSRs2NtwACyoX8UWm272PU2SMNOtA/4KDO/GV1zK9db5P1BMlcIcg
 UTmtyuONvmsM0wdRWmURfME8/TVW2VqHYG43nMvaTyjGe7dXUDTLcfZop/COmOg0ZbMINf
 qayZVazPch+R/tOKXkopJBxNjOe/AKU=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-287-CS16EfrrMPy4k461Aqznaw-1; Fri,
 18 Dec 2026 11:17:14 +0000
X-MC-Unique: CS16EfrrMPy4k461Aqznaw-1
X-Mimecast-MFC-AGG-ID: CS16EfrrMPy4k461Aqznaw_1797592633
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8A384195608B
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:17:13 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A973F180047A; Fri, 18 Dec 2026 11:17:12 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 06/27] target/i386: mark CPU models as secure
Date: Fri, 18 Dec 2026 11:16:43 +0000
Message-ID: <20261218111704.1516266-7-berrange@redhat.com>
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

Although most platforms only expose CPU models via -cpu, the x86
target exposes them via -device for the purposes of hotplug. Thus
CPU models should be marked as secure to permit their usage when
security checking is enabled.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hw/core/cpu-common.c | 1 +
 target/i386/cpu.c    | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/hw/core/cpu-common.c b/hw/core/cpu-common.c
index 4f4c87f33a0..ae271e34e47 100644
--- a/hw/core/cpu-common.c
+++ b/hw/core/cpu-common.c
@@ -378,6 +378,7 @@ static const TypeInfo cpu_type_info = {
     .instance_init = cpu_common_initfn,
     .instance_finalize = cpu_common_finalize,
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(CPUClass),
     .class_init = cpu_common_class_init,
 };
diff --git a/target/i386/cpu.c b/target/i386/cpu.c
index 40974bee26c..83055748ea4 100644
--- a/target/i386/cpu.c
+++ b/target/i386/cpu.c
@@ -8548,6 +8548,7 @@ static void x86_register_cpu_model_type(const char *name, X86CPUModel *model)
         .parent = TYPE_X86_CPU,
         .class_init = x86_cpu_cpudef_class_init,
         .class_data = model,
+        .secure = true,
     };
 
     type_register_static(&ti);
@@ -11067,6 +11068,7 @@ static const TypeInfo x86_cpu_type_info = {
     .instance_post_init = x86_cpu_post_initfn,
 
     .abstract = true,
+    .secure = true,
     .class_size = sizeof(X86CPUClass),
     .class_init = x86_cpu_common_class_init,
 };
@@ -11086,6 +11088,7 @@ static const TypeInfo x86_base_cpu_type_info = {
         .name = X86_CPU_TYPE_NAME("base"),
         .parent = TYPE_X86_CPU,
         .class_init = x86_cpu_base_class_init,
+        .secure = true,
 };
 
 static void x86_cpu_register_types(void)
-- 
2.56.1


