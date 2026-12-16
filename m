Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA06D606A32F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ak180ne+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmYO-0002hU-Ow; Wed, 16 Dec 2026 05:48:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdmYL-0002fv-Jz
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:48:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdmYJ-0005wu-8k
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:48:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797418086;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=U4Pq+5Hd+wI15Fs9xy4uqOdSFtN2yJ8xKdII4lmXqIc=;
 b=Ak180ne+MEfpKBpBf+HaK7iMu76w1ZyUHYR0P04HyF8u5ne679J1s7GICSF08bjdEr4FLY
 4UeNNYyWfS6aoAAjRSOp1nroVq5MDISf+qT9DkF2Q7ghzHYReC9Btuv0E6hgy7UEpDWXJ8
 xPS8VAWSZ///j7BKLLHEtoVJJH4fnkU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-347-J26sIywXPDGq-tlohBSbJQ-1; Wed,
 16 Dec 2026 10:48:00 +0000
X-MC-Unique: J26sIywXPDGq-tlohBSbJQ-1
X-Mimecast-MFC-AGG-ID: J26sIywXPDGq-tlohBSbJQ_1797418079
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 84000180047B; Wed, 16 Dec 2026 10:47:59 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.40])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5BE171956086; Wed, 16 Dec 2026 10:47:57 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: Jamin Lin <jamin_lin@aspeedtech.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PULL 04/16] hw/arm/ast27x0: Add DRAM alias for SSP SDRAM remap
Date: Wed, 16 Dec 2026 11:47:32 +0100
Message-ID: <20261216104744.4051142-5-clg@redhat.com>
In-Reply-To: <20261216104744.4051142-1-clg@redhat.com>
References: <20261216104744.4051142-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jamin Lin <jamin_lin@aspeedtech.com>

This commit adds two MemoryRegion aliases to support PSP access to
SSP SDRAM through shared memory remapping.

The SSP exposes two DRAM aliases:
  - remap1 maps PSP DRAM at 0x400000000 to SSP SDRAM offset 0x5880000
  - remap2 maps PSP DRAM at 0x42C000000 to SSP SDRAM offset 0x0

These mappings follow the default SCU register configuration used by
the ASPEED SDK firmware, which defines the memory window mapping
between PSP and the SSP.

The alias MemoryRegions belong to the SSP coprocessor state itself
(Aspeed27x0CoprocessorState), since that is what they represent; the
SCU only holds pointers to them (ssp_remap[0]/ssp_remap[1]) so its
control registers can reposition/resize the aliases at runtime. The
pointers are exposed as the SCU's "ssp-remap0"/"ssp-remap1" link
properties and are wired up by the board once the SSP is realized, so
the SSP does not need to reach into the shared SCU.

The SSP cpu_index is only known once the SSP's armv7m core is
realized, so the board also sets it in the SCU at that point. Its
"not wired up" default of -1 is set in the SCU's instance_init().

Since the default is no longer set in realize(), the AST2700 SCU's
realize handler only forwards to aspeed_scu_realize(). Drop it and
inherit realize from the parent class, like the other SCU models.

Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>
Tested-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Link: https://lore.kernel.org/qemu-devel/20261124055150.1328856-5-jamin_lin@aspeedtech.com
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 include/hw/arm/aspeed_coprocessor.h |  2 ++
 include/hw/misc/aspeed_scu.h        |  3 +++
 hw/arm/aspeed_ast27x0-fc.c          |  9 +++++++++
 hw/arm/aspeed_ast27x0-ssp.c         | 24 ++++++++++++++++++++++++
 hw/misc/aspeed_scu.c                | 15 ++++++++++++---
 5 files changed, 50 insertions(+), 3 deletions(-)

diff --git a/include/hw/arm/aspeed_coprocessor.h b/include/hw/arm/aspeed_coprocessor.h
index b0d72f916383..2939ac1b1ce0 100644
--- a/include/hw/arm/aspeed_coprocessor.h
+++ b/include/hw/arm/aspeed_coprocessor.h
@@ -54,6 +54,8 @@ struct Aspeed27x0CoprocessorState {
     MemoryRegion scu_alias;
     MemoryRegion scuio_alias;
     MemoryRegion fmc_alias;
+    MemoryRegion dram_remap[2];
+    MemoryRegion *dram;
     Aspeed2700SCUState *scu;
     AspeedSCUState *scuio;
     AspeedSMCState *fmc;
diff --git a/include/hw/misc/aspeed_scu.h b/include/hw/misc/aspeed_scu.h
index a7014e43f21e..d4a5fa43d07a 100644
--- a/include/hw/misc/aspeed_scu.h
+++ b/include/hw/misc/aspeed_scu.h
@@ -44,6 +44,9 @@ struct AspeedSCUState {
 
 struct Aspeed2700SCUState {
     AspeedSCUState parent_obj;
+
+    MemoryRegion *ssp_remap[2];
+    int ssp_cpuid;
 };
 
 #define AST2400_A1_SILICON_REV   0x02010303U
diff --git a/hw/arm/aspeed_ast27x0-fc.c b/hw/arm/aspeed_ast27x0-fc.c
index 73362b60d2ab..2ad1ad39f306 100644
--- a/hw/arm/aspeed_ast27x0-fc.c
+++ b/hw/arm/aspeed_ast27x0-fc.c
@@ -153,6 +153,8 @@ static bool ast2700fc_ssp_init(Ast2700FCState *s, AspeedSoCState *psp,
                             &error_abort);
     object_property_set_link(OBJECT(&s->ssp), "sram",
                              OBJECT(&psp->sram), &error_abort);
+    object_property_set_link(OBJECT(&s->ssp), "dram",
+                             OBJECT(psp->dram_mr), &error_abort);
     object_property_set_link(OBJECT(&s->ssp), "scu",
                              OBJECT(&s->ca35.scu), &error_abort);
     object_property_set_link(OBJECT(&s->ssp), "scuio",
@@ -163,6 +165,13 @@ static bool ast2700fc_ssp_init(Ast2700FCState *s, AspeedSoCState *psp,
         return false;
     }
 
+    /* The remap aliases and cpu_index only exist once the SSP is realized. */
+    object_property_set_link(OBJECT(&s->ca35.scu), "ssp-remap0",
+                             OBJECT(&s->ssp.dram_remap[0]), &error_abort);
+    object_property_set_link(OBJECT(&s->ca35.scu), "ssp-remap1",
+                             OBJECT(&s->ssp.dram_remap[1]), &error_abort);
+    s->ca35.scu.ssp_cpuid = CPU(s->ssp.armv7m.cpu)->cpu_index;
+
     return true;
 }
 
diff --git a/hw/arm/aspeed_ast27x0-ssp.c b/hw/arm/aspeed_ast27x0-ssp.c
index 8d333ef3c14c..db296ad9dc4d 100644
--- a/hw/arm/aspeed_ast27x0-ssp.c
+++ b/hw/arm/aspeed_ast27x0-ssp.c
@@ -181,6 +181,12 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState *dev_soc, Error **errp)
         return;
     }
 
+    if (!a->dram) {
+        error_setg(errp, TYPE_ASPEED27X0SSP_COPROCESSOR
+                   ": 'dram' link is not set");
+        return;
+    }
+
     /* AST27X0 SSP Core */
     armv7m = DEVICE(&a->armv7m);
     qdev_prop_set_uint32(armv7m, "num-irq", 256);
@@ -229,6 +235,22 @@ static void aspeed_soc_ast27x0ssp_realize(DeviceState *dev_soc, Error **errp)
     memory_region_add_subregion(s->memory, sc->memmap[ASPEED_DEV_SCUIO],
                                 &a->scuio_alias);
 
+    /*
+     * DRAM remap aliases used by PSP to access SSP SDRAM:
+     * - remap[0] maps PSP DRAM at 0x400000000 (size: 0x1A77E000) to
+     *   SSP SDRAM offset 0x5880000
+     * - remap[1] maps PSP DRAM at 0x42C000000 (size: 0x05880000) to
+     *   SSP SDRAM offset 0x0
+     */
+    memory_region_init_alias(&a->dram_remap[0], OBJECT(a), "ssp.dram.remap1",
+                             a->dram, 0, 0x1a77e000);
+    memory_region_init_alias(&a->dram_remap[1], OBJECT(a), "ssp.dram.remap2",
+                             a->dram, 0x2c000000, 0x05880000);
+    memory_region_add_subregion(&s->sdram, 0, &a->dram_remap[1]);
+    memory_region_add_subregion(&s->sdram,
+                                memory_region_size(&a->dram_remap[1]),
+                                &a->dram_remap[0]);
+
     /* INTC */
     if (!sysbus_realize(SYS_BUS_DEVICE(&a->intc[0]), errp)) {
         return;
@@ -298,6 +320,8 @@ static const Property aspeed_27x0_coprocessor_properties[] = {
                      TYPE_ASPEED_SCU, AspeedSCUState *),
     DEFINE_PROP_LINK("fmc", Aspeed27x0CoprocessorState, fmc, TYPE_ASPEED_SMC,
                      AspeedSMCState *),
+    DEFINE_PROP_LINK("dram", Aspeed27x0CoprocessorState, dram,
+                     TYPE_MEMORY_REGION, MemoryRegion *),
 };
 
 static void aspeed_soc_ast27x0ssp_class_init(ObjectClass *klass,
diff --git a/hw/misc/aspeed_scu.c b/hw/misc/aspeed_scu.c
index df26dd0ef427..1568b749641a 100644
--- a/hw/misc/aspeed_scu.c
+++ b/hw/misc/aspeed_scu.c
@@ -947,9 +947,18 @@ static void aspeed_ast2700_scu_reset_hold(Object *obj, ResetType type)
     s->regs[AST2700_HW_STRAP1] = s->hw_strap1;
 }
 
-static void aspeed_2700_scu_realize(DeviceState *dev, Error **errp)
+static void aspeed_2700_scu_instance_init(Object *obj)
 {
-    aspeed_scu_realize(dev, errp);
+    Aspeed2700SCUState *a = ASPEED_2700_SCU(obj);
+
+    a->ssp_cpuid = -1;
+
+    object_property_add_link(obj, "ssp-remap0", TYPE_MEMORY_REGION,
+                             (Object **)&a->ssp_remap[0],
+                             object_property_allow_set_link, 0);
+    object_property_add_link(obj, "ssp-remap1", TYPE_MEMORY_REGION,
+                             (Object **)&a->ssp_remap[1],
+                             object_property_allow_set_link, 0);
 }
 
 static void aspeed_2700_scu_class_init(ObjectClass *klass, const void *data)
@@ -959,7 +968,6 @@ static void aspeed_2700_scu_class_init(ObjectClass *klass, const void *data)
     AspeedSCUClass *asc = ASPEED_SCU_CLASS(klass);
 
     dc->desc = "ASPEED 2700 System Control Unit";
-    dc->realize = aspeed_2700_scu_realize;
     rc->phases.hold = aspeed_ast2700_scu_reset_hold;
     asc->resets = ast2700_a0_resets;
     asc->calc_hpll = aspeed_2600_scu_calc_hpll;
@@ -1196,6 +1204,7 @@ static const TypeInfo aspeed_scu_types[] = {
         .name = TYPE_ASPEED_2700_SCU,
         .parent = TYPE_ASPEED_SCU,
         .instance_size = sizeof(Aspeed2700SCUState),
+        .instance_init = aspeed_2700_scu_instance_init,
         .class_init = aspeed_2700_scu_class_init,
     },
     {
-- 
2.56.1


