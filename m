Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458FE606A33B
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AjsBfwXt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmYg-0002tu-7i; Wed, 16 Dec 2026 05:48:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdmYc-0002nz-AI
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:48:28 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdmYa-00006O-5y
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:48:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797418103;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=trCPoJFE0yPaibe5B/RlIjeVPieM33sxz/BSxo1pILs=;
 b=AjsBfwXt50VVmt2k2XQHhOJEAQI+8xbSOFAgo+tZi5yE1FgszeTzeH1l8ABiLDhkEzG8PB
 jd6saI1uS3uT6EsZJ82l/DuPNntz5/0clmIuMjV6kskrO34PGEP5Dj2rsp+BxJlHGYUT8c
 mrtKZ9u9acn0+yWLzIKFLHB3jAI2azw=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-84-bnYCInFBPgSyZD-xWsI_UQ-1; Wed,
 16 Dec 2026 10:48:19 +0000
X-MC-Unique: bnYCInFBPgSyZD-xWsI_UQ-1
X-Mimecast-MFC-AGG-ID: bnYCInFBPgSyZD-xWsI_UQ_1797418098
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 697971800471; Wed, 16 Dec 2026 10:48:18 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.40])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7D768195608D; Wed, 16 Dec 2026 10:48:16 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: Jamin Lin <jamin_lin@aspeedtech.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PULL 12/16] hw/pci-host/aspeed_pcie: Fix lost INTx interrupts
Date: Wed, 16 Dec 2026 11:47:40 +0100
Message-ID: <20261216104744.4051142-13-clg@redhat.com>
In-Reply-To: <20261216104744.4051142-1-clg@redhat.com>
References: <20261216104744.4051142-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jamin Lin <jamin_lin@aspeedtech.com>

The RC has one interrupt line for both INTx and MSI. It should be high
when an enabled INTx is pending (INT_STS & INT_EN, bits 3:0) or an
enabled MSI is pending (MSI_STS & MSI_EN).

The model only updates the line when a device raises or lowers its
INTx. A write to INT_EN does not update it. The guest firmware masks an
INTx while the handler runs, so an INTx that comes in during the
handler is lost.

For example, with INTD (bit 3, 0x8):

  1. The device raises INTD.
  2. The guest firmware masks INTD.
  3. The device lowers INTD.
  4. The device raises INTD again.
  5. The guest firmware unmasks INTD.

  step  INT_EN  INT_STS  line
  1     0x8     0x8      1
  2     0x0     0x8      1
  3     0x0     0x0      0
  4     0x0     0x8      0
  5     0x8     0x8      0    (should be 1)

The guest never sees the interrupt from step 4.

INTx and MSI also overwrite each other on the line. If an MSI is
pending (MSI_STS0 = 0x1) and a device lowers INTD, the line drops to 0.
If INTD is pending (INT_STS = 0x8) and the guest clears the last MSI,
the line drops to 0 as well.

Compute the line in one place, aspeed_pcie_rc_update_irq(), and call it
on INTx changes, MSI changes, and INT_EN, MSI_EN and MSI_STS writes.

Fixes: f002aa35f320 ("hw/pci-host/aspeed: Add AST2600 PCIe config space and host bridge")
Signed-off-by: Jamin Lin <jamin_lin@aspeedtech.com>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Link: https://lore.kernel.org/qemu-devel/20261207035648.3758449-2-jamin_lin@aspeedtech.com
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 include/hw/pci-host/aspeed_pcie.h |  3 ++
 hw/pci-host/aspeed_pcie.c         | 63 ++++++++++++++++++++++---------
 hw/pci-host/trace-events          |  6 +--
 3 files changed, 51 insertions(+), 21 deletions(-)

diff --git a/include/hw/pci-host/aspeed_pcie.h b/include/hw/pci-host/aspeed_pcie.h
index 143b3565917a..bb9f83b8fb48 100644
--- a/include/hw/pci-host/aspeed_pcie.h
+++ b/include/hw/pci-host/aspeed_pcie.h
@@ -35,6 +35,9 @@ typedef struct AspeedPCIECfgTxDesc {
 typedef struct AspeedPCIERcRegs {
     uint32_t int_en_reg;
     uint32_t int_sts_reg;
+    uint32_t intx_mask;
+    uint32_t msi_en0_reg;
+    uint32_t msi_en1_reg;
     uint32_t msi_sts0_reg;
     uint32_t msi_sts1_reg;
 } AspeedPCIERcRegs;
diff --git a/hw/pci-host/aspeed_pcie.c b/hw/pci-host/aspeed_pcie.c
index ceb010f21338..6a499a148fa9 100644
--- a/hw/pci-host/aspeed_pcie.c
+++ b/hw/pci-host/aspeed_pcie.c
@@ -89,12 +89,31 @@ static void aspeed_pcie_root_port_class_init(ObjectClass *klass,
 
 #define ASPEED_PCIE_CFG_RC_MAX_MSI 64
 
+/*
+ * INTx and MSI share one RC interrupt line. Compute it from both, so one
+ * does not lower the line while the other is still pending.
+ */
+static void aspeed_pcie_rc_update_irq(AspeedPCIECfgState *cfg)
+{
+    uint32_t intx = cfg->regs[cfg->rc_regs->int_sts_reg] &
+                    cfg->regs[cfg->rc_regs->int_en_reg] &
+                    cfg->rc_regs->intx_mask;
+    uint32_t msi0 = cfg->regs[cfg->rc_regs->msi_sts0_reg] &
+                    cfg->regs[cfg->rc_regs->msi_en0_reg];
+    uint32_t msi1 = cfg->regs[cfg->rc_regs->msi_sts1_reg] &
+                    cfg->regs[cfg->rc_regs->msi_en1_reg];
+    bool level;
+
+    level = intx || msi0 || msi1;
+    trace_aspeed_pcie_rc_update_irq(cfg->id, intx, msi0, msi1, level);
+    qemu_set_irq(cfg->rc.irq, level);
+}
+
 static void aspeed_pcie_rc_set_irq(void *opaque, int irq, int level)
 {
     AspeedPCIERcState *rc = (AspeedPCIERcState *) opaque;
     AspeedPCIECfgState *cfg =
         container_of(rc, AspeedPCIECfgState, rc);
-    bool intx;
 
     assert(irq < PCI_NUM_PINS);
 
@@ -104,10 +123,8 @@ static void aspeed_pcie_rc_set_irq(void *opaque, int irq, int level)
         cfg->regs[cfg->rc_regs->int_sts_reg] &= ~BIT(irq);
     }
 
-    intx = !!(cfg->regs[cfg->rc_regs->int_sts_reg] &
-              cfg->regs[cfg->rc_regs->int_en_reg]);
-    trace_aspeed_pcie_rc_intx_set_irq(cfg->id, irq, intx);
-    qemu_set_irq(rc->irq, intx);
+    trace_aspeed_pcie_rc_intx_set_irq(cfg->id, irq, level);
+    aspeed_pcie_rc_update_irq(cfg);
 }
 
 static int aspeed_pcie_rc_map_irq(PCIDevice *pci_dev, int irq_num)
@@ -129,7 +146,7 @@ static void aspeed_pcie_rc_msi_notify(AspeedPCIERcState *rc, uint64_t data)
     cfg->regs[reg] |= BIT(data % 32);
 
     trace_aspeed_pcie_rc_msi_set_irq(cfg->id, data, 1);
-    qemu_set_irq(rc->irq, 1);
+    aspeed_pcie_rc_update_irq(cfg);
 }
 
 static void aspeed_pcie_rc_msi_write(void *opaque, hwaddr addr, uint64_t data,
@@ -379,6 +396,9 @@ static const AspeedPCIERegMap aspeed_regmap = {
     .rc = {
         .int_en_reg     = R_H2X_RC_H_INT_EN,
         .int_sts_reg    = R_H2X_RC_H_INT_STS,
+        .intx_mask      = H2X_RC_INT_INTX_MASK,
+        .msi_en0_reg    = R_H2X_RC_H_MSI_EN0,
+        .msi_en1_reg    = R_H2X_RC_H_MSI_EN1,
         .msi_sts0_reg   = R_H2X_RC_H_MSI_STS0,
         .msi_sts1_reg   = R_H2X_RC_H_MSI_STS1,
     },
@@ -388,6 +408,9 @@ static const AspeedPCIERegMap aspeed_2700_regmap = {
     .rc = {
         .int_en_reg     = R_H2X_INT_EN,
         .int_sts_reg    = R_H2X_INT_STS,
+        .intx_mask      = R_H2X_INT_STS_INTX_MASK,
+        .msi_en0_reg    = R_H2X_MSI_EN0,
+        .msi_en1_reg    = R_H2X_MSI_EN1,
         .msi_sts0_reg   = R_H2X_MSI_STS0,
         .msi_sts1_reg   = R_H2X_MSI_STS1,
     },
@@ -541,6 +564,12 @@ static void aspeed_pcie_cfg_write(void *opaque, hwaddr addr, uint64_t data,
             s->regs[R_H2X_TX_STS] |= R_H2X_TX_STS_IDLE_MASK;
         }
         break;
+    case R_H2X_RC_H_INT_EN:
+    case R_H2X_RC_H_MSI_EN0:
+    case R_H2X_RC_H_MSI_EN1:
+        s->regs[reg] = data;
+        aspeed_pcie_rc_update_irq(s);
+        break;
     /* preserve INTx status */
     case R_H2X_RC_H_INT_STS:
         if (data & H2X_RC_INT_INTDONE_MASK) {
@@ -557,7 +586,7 @@ static void aspeed_pcie_cfg_write(void *opaque, hwaddr addr, uint64_t data,
     case R_H2X_RC_H_MSI_STS0:
     case R_H2X_RC_H_MSI_STS1:
         if (data == 0) {
-            return ;
+            return;
         }
 
         s->regs[reg] &= ~data;
@@ -565,11 +594,7 @@ static void aspeed_pcie_cfg_write(void *opaque, hwaddr addr, uint64_t data,
             return;
         }
 
-        if (!s->regs[R_H2X_RC_H_MSI_STS0] &&
-            !s->regs[R_H2X_RC_H_MSI_STS1]) {
-            trace_aspeed_pcie_rc_msi_clear_irq(s->id, 0);
-            qemu_set_irq(s->rc.irq, 0);
-        }
+        aspeed_pcie_rc_update_irq(s);
         break;
     default:
         s->regs[reg] = data;
@@ -718,6 +743,12 @@ static void aspeed_2700_pcie_cfg_write(void *opaque, hwaddr addr,
         }
         break;
 
+    case R_H2X_INT_EN:
+    case R_H2X_MSI_EN0:
+    case R_H2X_MSI_EN1:
+        s->regs[reg] = data;
+        aspeed_pcie_rc_update_irq(s);
+        break;
     case R_H2X_INT_STS:
         s->regs[reg] &= ~data | R_H2X_INT_STS_INTX_MASK;
         break;
@@ -730,7 +761,7 @@ static void aspeed_2700_pcie_cfg_write(void *opaque, hwaddr addr,
     case R_H2X_MSI_STS0:
     case R_H2X_MSI_STS1:
         if (data == 0) {
-            return ;
+            return;
         }
 
         s->regs[reg] &= ~data;
@@ -738,11 +769,7 @@ static void aspeed_2700_pcie_cfg_write(void *opaque, hwaddr addr,
             return;
         }
 
-        if (!s->regs[R_H2X_MSI_STS0] &&
-            !s->regs[R_H2X_MSI_STS1]) {
-            trace_aspeed_pcie_rc_msi_clear_irq(s->id, 0);
-            qemu_set_irq(s->rc.irq, 0);
-        }
+        aspeed_pcie_rc_update_irq(s);
         break;
     default:
         s->regs[reg] = data;
diff --git a/hw/pci-host/trace-events b/hw/pci-host/trace-events
index a6fd88c2c466..9017f8118ed2 100644
--- a/hw/pci-host/trace-events
+++ b/hw/pci-host/trace-events
@@ -1,10 +1,10 @@
 # See docs/devel/tracing.rst for syntax documentation.
 
 # aspeed_pcie.c
-aspeed_pcie_rc_intx_set_irq(uint32_t id, int num, int level) "%d: num %d set IRQ leve %d"
+aspeed_pcie_rc_update_irq(uint32_t id, uint32_t intx, uint32_t msi0, uint32_t msi1, int level) "%d: INTx 0x%x MSI0 0x%x MSI1 0x%x level %d"
+aspeed_pcie_rc_intx_set_irq(uint32_t id, int num, int level) "%d: INTx %d level %d"
 aspeed_pcie_rc_msi_notify(uint32_t id, uint64_t addr, uint64_t data) "%d: 0x%" PRIx64 " data 0x%" PRIx64
-aspeed_pcie_rc_msi_set_irq(uint32_t id, uint64_t unm, int level) "%d: num 0x%" PRIx64 " set IRQ level %d"
-aspeed_pcie_rc_msi_clear_irq(uint32_t id, int level) "%d: clear IRQ level %d"
+aspeed_pcie_rc_msi_set_irq(uint32_t id, uint64_t num, int level) "%d: num 0x%" PRIx64 " set IRQ level %d"
 aspeed_pcie_cfg_read(uint32_t id, uint64_t addr, uint32_t value) "%d: addr 0x%" PRIx64 " value 0x%" PRIx32
 aspeed_pcie_cfg_write(uint32_t id, uint64_t addr, uint32_t value) "%d: addr 0x%" PRIx64 " value 0x%" PRIx32
 aspeed_pcie_cfg_rw(uint32_t id, const char *dir, uint8_t bus, uint8_t devfn, uint64_t addr, uint64_t data) "%d: %s bus:0x%x devfn:0x%x addr 0x%" PRIx64 " data 0x%" PRIx64
-- 
2.56.1


