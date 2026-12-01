Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F09606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uv1K/kZE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYIiT-0007DI-Bg; Tue, 01 Dec 2026 02:55:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYIiN-000796-Vb
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:55:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYIiK-0000s1-0A
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:55:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796111748;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1+ETJkhZIrftIhD225S7YIz5VNY/e15gx65me00jpDQ=;
 b=Uv1K/kZE8k4XiKvoK4YiCp13gszbGvIjgCwb3W2RnuHXeO8uaG9z1LA2yETFnoKqKQf65O
 V84Y/hpIVjevlHHARCxWE9nELDyFsLRpT2l0mF+fzBDfxzP6V2mkmPv+d8FViFO9KANUWX
 VEoQk/NLSKKGHA+D4yzFKgwfYkX7a0I=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-467-dX-rtWX2M8KFMTulKU2QqQ-1; Tue,
 1 Dec 2026 07:55:45 +0000
X-MC-Unique: dX-rtWX2M8KFMTulKU2QqQ-1
X-Mimecast-MFC-AGG-ID: dX-rtWX2M8KFMTulKU2QqQ_1796111743
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 96CEC1954B2F; Tue,  1 Dec 2026 07:55:43 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D7D2C342; Tue,  1 Dec 2026 07:55:41 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Harsh Prateek Bora <harshpb@linux.ibm.com>,
	qemu-ppc@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-devel@nongnu.org
Subject: [PATCH 2/3] hw/ppc/spapr: Remove obsolete code for the pseries-5.1
 machine
Date: Tue,  1 Dec 2026 08:55:35 +0100
Message-ID: <20261201075536.40736-3-thuth@redhat.com>
In-Reply-To: <20261201075536.40736-1-thuth@redhat.com>
References: <20261201075536.40736-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pseries-5.1 machine has already been disabled automatically
since it is older than 6 years. Remove this dead code now,
together with the now unused "pre_5_2_numa_associativity" parts.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 include/hw/ppc/spapr.h |  1 -
 hw/ppc/spapr.c         | 14 --------------
 hw/ppc/spapr_numa.c    | 33 ++-------------------------------
 3 files changed, 2 insertions(+), 46 deletions(-)

diff --git a/include/hw/ppc/spapr.h b/include/hw/ppc/spapr.h
index 4db3a267bac..175aa8320c0 100644
--- a/include/hw/ppc/spapr.h
+++ b/include/hw/ppc/spapr.h
@@ -143,7 +143,6 @@ struct SpaprCapabilities {
 struct SpaprMachineClass {
     MachineClass parent_class;
 
-    bool pre_5_2_numa_associativity;
     bool pre_6_2_numa_affinity;
     SpaprResizeHpt resize_hpt_default;
     SpaprCapabilities default_caps;
diff --git a/hw/ppc/spapr.c b/hw/ppc/spapr.c
index 2c203622657..635276af531 100644
--- a/hw/ppc/spapr.c
+++ b/hw/ppc/spapr.c
@@ -4985,20 +4985,6 @@ static void spapr_machine_5_2_class_options(MachineClass *mc)
 
 DEFINE_SPAPR_MACHINE(5, 2);
 
-/*
- * pseries-5.1
- */
-static void spapr_machine_5_1_class_options(MachineClass *mc)
-{
-    SpaprMachineClass *smc = SPAPR_MACHINE_CLASS(mc);
-
-    spapr_machine_5_2_class_options(mc);
-    compat_props_add(mc->compat_props, hw_compat_5_1, hw_compat_5_1_len);
-    smc->pre_5_2_numa_associativity = true;
-}
-
-DEFINE_SPAPR_MACHINE(5, 1);
-
 static void spapr_machine_register_types(void)
 {
     type_register_static(&spapr_machine_info);
diff --git a/hw/ppc/spapr_numa.c b/hw/ppc/spapr_numa.c
index faa35f12275..fb47f3c7368 100644
--- a/hw/ppc/spapr_numa.c
+++ b/hw/ppc/spapr_numa.c
@@ -261,7 +261,6 @@ static void spapr_numa_FORM1_affinity_check(MachineState *machine)
 static void spapr_numa_FORM1_affinity_init(SpaprMachineState *spapr,
                                            MachineState *machine)
 {
-    SpaprMachineClass *smc = SPAPR_MACHINE_GET_CLASS(spapr);
     int nb_numa_nodes = machine->numa_state->num_nodes;
     int i, j;
 
@@ -290,13 +289,10 @@ static void spapr_numa_FORM1_affinity_init(SpaprMachineState *spapr,
     }
 
     /*
-     * Guests pseries-5.1 and older uses zeroed associativity domains,
+     * Guests that have only one NUMA node use zeroed associativity domains,
      * i.e. no domain definition based on NUMA distance input.
-     *
-     * Same thing with guests that have only one NUMA node.
      */
-    if (smc->pre_5_2_numa_associativity ||
-        machine->numa_state->num_nodes <= 1) {
+    if (machine->numa_state->num_nodes <= 1) {
         return;
     }
 
@@ -430,7 +426,6 @@ static void spapr_numa_FORM1_write_rtas_dt(SpaprMachineState *spapr,
                                            void *fdt, int rtas)
 {
     MachineState *ms = MACHINE(spapr);
-    SpaprMachineClass *smc = SPAPR_MACHINE_GET_CLASS(spapr);
     uint32_t refpoints[] = {
         cpu_to_be32(0x4),
         cpu_to_be32(0x3),
@@ -447,30 +442,6 @@ static void spapr_numa_FORM1_write_rtas_dt(SpaprMachineState *spapr,
         cpu_to_be32(maxdomain)
     };
 
-    if (smc->pre_5_2_numa_associativity ||
-        ms->numa_state->num_nodes <= 1) {
-        uint32_t legacy_refpoints[] = {
-            cpu_to_be32(0x4),
-            cpu_to_be32(0x4),
-            cpu_to_be32(0x2),
-        };
-        uint32_t legacy_maxdomains[] = {
-            cpu_to_be32(4),
-            cpu_to_be32(0),
-            cpu_to_be32(0),
-            cpu_to_be32(0),
-            cpu_to_be32(maxdomain ? maxdomain : 1),
-        };
-
-        G_STATIC_ASSERT(sizeof(legacy_refpoints) <= sizeof(refpoints));
-        G_STATIC_ASSERT(sizeof(legacy_maxdomains) <= sizeof(maxdomains));
-
-        nr_refpoints = 3;
-
-        memcpy(refpoints, legacy_refpoints, sizeof(legacy_refpoints));
-        memcpy(maxdomains, legacy_maxdomains, sizeof(legacy_maxdomains));
-    }
-
     _FDT(fdt_setprop(fdt, rtas, "ibm,associativity-reference-points",
                      refpoints, nr_refpoints * sizeof(refpoints[0])));
 
-- 
2.56.1


