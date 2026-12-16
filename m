Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34C7606A33A
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULtpS/pX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdwrR-0004Aa-2k; Wed, 16 Dec 2026 16:48:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xdwrP-000496-3b
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 16:48:31 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xdwrM-0005bN-93
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 16:48:30 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 127DB46B80;
 Wed, 16 Dec 2026 21:48:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E54C1F00936;
 Wed, 16 Dec 2026 21:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797457707;
 bh=R7uTLdxV/AnLQilGTX5zriSg/mmX552XqlLknTXBUig=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ULtpS/pXTdyBt39cjf9nwUwoH55EvhmjinwnTUss+58RM6ELpjc8lcL3An+M/M0n/
 BBgVL9llgrHZViXB0Y2DuBzhBo4Qg/ZmAe0QAn/q65zs2Z5OFt3bGB37bx6yGqacwY
 NwqhBoKtig7reSVKc0z6syVuYPNlRTLmdQwAJoR4mnZ0D2VOy/azhjoclGICXqIvUG
 ZI3aL2wBjU5eDWlL0qZXGXI/xj+c9nVB2oBbQKIF0VtIf39jIp4hbDocZtjpqaxV3v
 Wz7ADwZkcp/kvx4e23nNEVlDAso6wReuXz6x3p9qyxNFPWk9ZCM77bPjuMBL9ciULs
 q6/y8FR5bHH3Q==
From: Helge Deller <deller@kernel.org>
To: Alexander Bulekov <alxndr@bu.edu>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Darren Kenny <darren.kenny@oracle.com>, qemu-devel@nongnu.org,
 Fam Zheng <fam@euphon.net>, Stefan Hajnoczi <stefanha@redhat.com>
Cc: Craig Lalley <mr_lalley@yahoo.com>, Jens von Bulow <jens@tnt.co.za>,
 deller@gmx.de, "Claude Opus 5.5 (1M context)" <noreply@anthropic.com>,
 Gemini 4 Neon <noreply@google.com>
Subject: [PATCH 2/2] hw/scsi/lsi53c895a: sync DFIFO, read SFBR,
 model GP timer and Select STO
Date: Wed, 16 Dec 2026 22:48:17 +0100
Message-ID: <20261216214817.24679-3-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216214817.24679-1-deller@kernel.org>
References: <20261216214817.24679-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=sea.source.kernel.org
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Craig Lalley <mr_lalley@yahoo.com>

Fix four register and sequencer behaviors against the LSI53C895A
PCI-Ultra2 SCSI I/O Processor Technical Manual v2.2 (April 2001) and
add qtest regression coverage for them:

1. Sync DFIFO and CTEST5[1:0] with DBC before phase checks and during
   DMA (lsi_sync_dfifo). Per Chapter 4 (DFIFO 0x20), the difference
   "(DFIFO - DBC) & 0x3ff" reports residual bytes remaining in the DMA
   FIFO. Because this model has no DMA FIFO, DFIFO and CTEST5[1:0] must
   track DBC immediately after direct and table-indirect Block Move DBC
   loads (before the phase check) and after each lsi_do_dma() count
   update, so phase-mismatch handlers on variable-length transfers
   never compute stale residuals from an earlier transfer.

2. Return s->sfbr on reads of register 0x08 (SFBR) in lsi_reg_readb().
   Offset 0x08 in register space is SCSI First Byte Received (Chapter 4,
   p. 4-37), not the PCI Revision ID, and previously returned 0x00.

3. Model the STIME1 (0x49) one-shot general-purpose timer instead of
   raising SIST1.GEN immediately and dropping the register value. Add
   s->stime1 and a QEMU_CLOCK_VIRTUAL timer s->gp_timer using the
   80 MHz clock table in LSI53C895A Technical Manual v2.2 (Chapter 4,
   STIME0/STIME1, pp. 4-86..4-87: 100 us << (GEN - 1), scaled x16 when
   GENSF bit 5 (0x20) is set). Zero stime1 and stop gp_timer in
   lsi_reset_operating_registers(), free gp_timer in lsi_scsi_exit(),
   return stime1 on reads of 0x49, and migrate it in an optional
   "lsiscsi/gp_timer" VMState subsection needed while STIME1 is
   non-zero (leaving vmstate_lsi_scsi.version_id unchanged).

4. Stop SCRIPTS on a Select instruction when SIST1.STO is already
   latched, matching the delayed-STO handling in Block Move and
   Transfer Control.

Add lsi_execute_script_select_delayed_sto, lsi_gp_timer, and
lsi_gp_timer_expired trace events, and add qtest regression tests in
tests/qtest/fuzz-lsi53c895a-test.c verifying SFBR readback, ISTAT0.SRST
preserving DCNTL.COM and PCI BAR1 while resetting operating registers,
STIME1 timer readback, 80 MHz expiry timing, and cancellation, and
masked-STO Select stopping SCRIPTS until SIST1 is cleared.

Reported-by: Jens von Bulow <jens@tnt.co.za>
Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
Co-Authored-By: Gemini 4 Neon <noreply@google.com>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/lsi53c895a.c               | 102 +++++++++++++++++++---
 hw/scsi/trace-events               |   3 +
 tests/qtest/fuzz-lsi53c895a-test.c | 133 +++++++++++++++++++++++++++++
 3 files changed, 228 insertions(+), 10 deletions(-)

diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
index a61703b346..84e555e42d 100644
--- a/hw/scsi/lsi53c895a.c
+++ b/hw/scsi/lsi53c895a.c
@@ -150,6 +150,7 @@ struct LSIState {
     MemoryRegion io_io;
     AddressSpace pci_io_as;
     QEMUTimer *scripts_timer;
+    QEMUTimer *gp_timer;
 
     int carry; /* ??? Should this be in a visible register somewhere?  */
     int status;
@@ -209,6 +210,7 @@ struct LSIState {
     uint8_t stest3;
     uint8_t sidl;
     uint8_t stime0;
+    uint8_t stime1;
     uint8_t respid0;
     uint8_t respid1;
     uint32_t mmrs;
@@ -327,6 +329,7 @@ static void lsi_reset_operating_registers(LSIState *s)
     s->stest3 = 0;
     s->sidl = 0;
     s->stime0 = 0;
+    s->stime1 = 0;
     s->respid0 = 0x80;
     s->respid1 = 0;
     s->mmrs = 0;
@@ -345,6 +348,7 @@ static void lsi_reset_operating_registers(LSIState *s)
     s->csbc = 0;
     s->sbr = 0;
     timer_del(s->scripts_timer);
+    timer_del(s->gp_timer);
 }
 
 static void lsi_soft_reset(LSIState *s)
@@ -555,6 +559,19 @@ static void lsi_bad_selection(LSIState *s, uint32_t id)
     lsi_disconnect(s);
 }
 
+/*
+ * This model has no DMA FIFO, so keep DFIFO and CTEST5[1:0] equal to the
+ * low 10 bits of DBC whenever a guest can observe them. Per the LSI53C895A
+ * Technical Manual (DFIFO 0x20), "(DFIFO - DBC) & 0x3ff" reports residual
+ * bytes remaining in the DMA FIFO; keeping them synchronized ensures a
+ * phase-mismatch handler never reads stale bytes from an earlier transfer.
+ */
+static void lsi_sync_dfifo(LSIState *s)
+{
+    s->dfifo = s->dbc & 0xff;
+    s->ctest5 = (s->ctest5 & 0xfc) | ((s->dbc >> 8) & 3);
+}
+
 /* Initiate a SCSI layer data transfer.  */
 static void lsi_do_dma(LSIState *s, int out)
 {
@@ -592,6 +609,7 @@ static void lsi_do_dma(LSIState *s, int out)
     s->csbc += count;
     s->dnad += count;
     s->dbc -= count;
+    lsi_sync_dfifo(s);
     if (p->dma_buf == NULL) {
         p->dma_buf = scsi_req_get_buf(req);
     }
@@ -1222,6 +1240,7 @@ again:
             s->dsp += 4;
             s->ia = s->dsp - 12;
         }
+        lsi_sync_dfifo(s);
         if ((s->sstat1 & PHASE_MASK) != ((insn >> 24) & 7)) {
             trace_lsi_execute_script_blockmove_badphase(
                     scsi_phase_name(s->sstat1),
@@ -1260,8 +1279,7 @@ again:
             qemu_log_mask(LOG_UNIMP, "lsi_scsi: Unimplemented phase %s\n",
                           scsi_phase_name(s->sstat1));
         }
-        s->dfifo = s->dbc & 0xff;
-        s->ctest5 = (s->ctest5 & 0xfc) | ((s->dbc >> 8) & 3);
+        lsi_sync_dfifo(s);
         s->sbc = s->dbc;
         s->rbc -= s->dbc;
         s->ua = addr + s->dbc;
@@ -1284,6 +1302,11 @@ again:
             s->dnad = addr;
             switch (opcode) {
             case 0: /* Select */
+                if (s->sist1 & LSI_SIST1_STO) {
+                    trace_lsi_execute_script_select_delayed_sto(id);
+                    lsi_stop_script(s);
+                    break;
+                }
                 s->sdid = id;
                 if (s->scntl1 & LSI_SCNTL1_CON) {
                     trace_lsi_execute_script_io_alreadyreselected();
@@ -1627,8 +1650,8 @@ static uint8_t lsi_reg_readb(LSIState *s, int offset)
     case 0x07: /* GPREG0 */
         ret = 0x7f;
         break;
-    case 0x08: /* Revision ID */
-        ret = 0x00;
+    case 0x08: /* SFBR */
+        ret = s->sfbr;
         break;
     case 0x09: /* SOCL */
         ret = s->socl;
@@ -1743,6 +1766,9 @@ static uint8_t lsi_reg_readb(LSIState *s, int offset)
     case 0x48: /* STIME0 */
         ret = s->stime0;
         break;
+    case 0x49: /* STIME1 */
+        ret = s->stime1;
+        break;
     case 0x4a: /* RESPID0 */
         ret = s->respid0;
         break;
@@ -1885,6 +1911,27 @@ static void lsi_istat_srst(LSIState *s, uint8_t val, uint8_t prev_istat0)
     lsi_update_irq(s);
 }
 
+/*
+ * General-purpose timer period from STIME1 (0x49): bits 3:0 select
+ * 100 us << (GEN - 1) per the 80 MHz clock table in the LSI53C895A
+ * Technical Manual v2.2 (Chapter 4, STIME0/STIME1, pp. 4-86..4-87),
+ * scaled by 16 when GENSF (bit 5, 0x20) is set.
+ */
+#define LSI_STIME1_GEN_MASK     0x0f
+#define LSI_STIME1_GENSF        0x20
+#define LSI_GP_TIMER_BASE_US    100
+
+static int64_t lsi_gp_timer_period_us(uint8_t stime1)
+{
+    int64_t period = (int64_t)LSI_GP_TIMER_BASE_US
+                     << ((stime1 & LSI_STIME1_GEN_MASK) - 1);
+
+    if (stime1 & LSI_STIME1_GENSF) {
+        period *= 16;
+    }
+    return period;
+}
+
 static void lsi_reg_writeb(LSIState *s, int offset, uint8_t val)
 {
 #define CASE_SET_REG24(name, addr) \
@@ -2072,12 +2119,14 @@ static void lsi_reg_writeb(LSIState *s, int offset, uint8_t val)
         s->stime0 = val;
         break;
     case 0x49: /* STIME1 */
-        if (val & 0xf) {
-            qemu_log_mask(LOG_UNIMP,
-                          "lsi_scsi: General purpose timer not implemented\n");
-            /* ??? Raising the interrupt immediately seems to be sufficient
-               to keep the FreeBSD driver happy.  */
-            lsi_script_scsi_interrupt(s, 0, LSI_SIST1_GEN);
+        s->stime1 = val;
+        timer_del(s->gp_timer);
+        if (val & LSI_STIME1_GEN_MASK) {
+            int64_t period_us = lsi_gp_timer_period_us(val);
+
+            trace_lsi_gp_timer(val, period_us);
+            timer_mod(s->gp_timer,
+                      qemu_clock_get_us(QEMU_CLOCK_VIRTUAL) + period_us);
         }
         break;
     case 0x4a: /* RESPID0 */
@@ -2244,6 +2293,25 @@ static int lsi_post_load(void *opaque, int version_id)
     return 0;
 }
 
+static bool lsi_gp_timer_needed(void *opaque)
+{
+    LSIState *s = opaque;
+
+    return s->stime1 != 0;
+}
+
+static const VMStateDescription vmstate_lsi_gp_timer = {
+    .name = "lsiscsi/gp_timer",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .needed = lsi_gp_timer_needed,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT8(stime1, LSIState),
+        VMSTATE_TIMER_PTR(gp_timer, LSIState),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 static const VMStateDescription vmstate_lsi_scsi = {
     .name = "lsiscsi",
     .version_id = 1,
@@ -2325,6 +2393,10 @@ static const VMStateDescription vmstate_lsi_scsi = {
 
         VMSTATE_BUFFER_UNSAFE(script_ram, LSIState, 0, 8192),
         VMSTATE_END_OF_LIST()
+    },
+    .subsections = (const VMStateDescription * const []) {
+        &vmstate_lsi_gp_timer,
+        NULL
     }
 };
 
@@ -2348,6 +2420,14 @@ static void scripts_timer_cb(void *opaque)
     lsi_execute_script(s);
 }
 
+static void lsi_gp_timer_cb(void *opaque)
+{
+    LSIState *s = opaque;
+
+    trace_lsi_gp_timer_expired();
+    lsi_script_scsi_interrupt(s, 0, LSI_SIST1_GEN);
+}
+
 static void lsi_scsi_realize(PCIDevice *dev, Error **errp)
 {
     LSIState *s = LSI53C895A(dev);
@@ -2368,6 +2448,7 @@ static void lsi_scsi_realize(PCIDevice *dev, Error **errp)
     memory_region_init_io(&s->io_io, OBJECT(s), &lsi_io_ops, s,
                           "lsi-io", 256);
     s->scripts_timer = timer_new_us(QEMU_CLOCK_VIRTUAL, scripts_timer_cb, s);
+    s->gp_timer = timer_new_us(QEMU_CLOCK_VIRTUAL, lsi_gp_timer_cb, s);
 
     /*
      * Since we use the address-space API to interact with ram_io, disable the
@@ -2393,6 +2474,7 @@ static void lsi_scsi_exit(PCIDevice *dev)
 
     address_space_destroy(&s->pci_io_as);
     timer_free(s->scripts_timer);
+    timer_free(s->gp_timer);
 }
 
 static void lsi_class_init(ObjectClass *klass, const void *data)
diff --git a/hw/scsi/trace-events b/hw/scsi/trace-events
index 47b22b5fb0..9a46327707 100644
--- a/hw/scsi/trace-events
+++ b/hw/scsi/trace-events
@@ -281,6 +281,9 @@ lsi_wait_reselect(void) "Wait Reselect"
 lsi_execute_script(uint32_t dsp, uint32_t insn, uint32_t addr) "SCRIPTS dsp=0x%"PRIx32" opcode 0x%"PRIx32" arg 0x%"PRIx32
 lsi_execute_script_blockmove_delayed(void) "Delayed select timeout"
 lsi_execute_script_blockmove_badphase(const char *phase, const char *expected) "Wrong phase got %s expected %s"
+lsi_execute_script_select_delayed_sto(uint32_t id) "Select of target %u stopped: STO still latched"
+lsi_gp_timer(uint8_t stime1, int64_t period_us) "General purpose timer armed: STIME1 0x%02x period %"PRId64" us"
+lsi_gp_timer_expired(void) "General purpose timer expired, raising SIST1.GEN"
 lsi_execute_script_io_alreadyreselected(void) "Already reselected, jumping to alternative address"
 lsi_execute_script_io_selected(uint8_t id, const char *atn) "Selected target %d%s"
 lsi_execute_script_io_disconnect(void) "Wait Disconnect"
diff --git a/tests/qtest/fuzz-lsi53c895a-test.c b/tests/qtest/fuzz-lsi53c895a-test.c
index 1b55928b9f..a1199cc6fa 100644
--- a/tests/qtest/fuzz-lsi53c895a-test.c
+++ b/tests/qtest/fuzz-lsi53c895a-test.c
@@ -140,6 +140,133 @@ static void test_lsi_do_dma_empty_queue(void)
     qtest_quit(s);
 }
 
+static void lsi_write_dsp(QTestState *s, uint64_t mmio, uint32_t dsp)
+{
+    qtest_writeb(s, mmio + 0x2c, dsp & 0xff);
+    qtest_writeb(s, mmio + 0x2d, (dsp >> 8) & 0xff);
+    qtest_writeb(s, mmio + 0x2e, (dsp >> 16) & 0xff);
+    qtest_writeb(s, mmio + 0x2f, (dsp >> 24) & 0xff);
+}
+
+/*
+ * Verify register 0x08 (SFBR) readback, STIME1 general-purpose timer
+ * readback/expiry/cancel (80 MHz 100 us base), and ISTAT0.SRST resetting
+ * operating registers while preserving DCNTL.COM and PCI configuration
+ * space.
+ */
+static void test_lsi_reg_srst_sfbr_stime1(void)
+{
+    QTestState *s;
+    const uint64_t mmio = 0xff100000;
+
+    s = qtest_init("-M q35 -m 64M -nodefaults "
+                   "-device lsi53c895a,addr=0x1");
+
+    qtest_outl(s, 0xcf8, 0x80000814); /* PCI BAR1 (MMIO) */
+    qtest_outl(s, 0xcfc, mmio);
+    qtest_outl(s, 0xcf8, 0x80000804); /* PCI Command Register */
+    qtest_outw(s, 0xcfc, 0x0007);     /* Enable I/O, Memory, Bus Master */
+
+    /* SFBR (0x08) reads back written value rather than 0x00 */
+    qtest_writeb(s, mmio + 0x08, 0x5a);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x08), ==, 0x5a);
+
+    /*
+     * STIME1 (0x49) stores value and fires SIST1.GEN after the 80 MHz
+     * period elapses: GENSF | GEN=4 -> 800 us * 16 = 12.8 ms (discriminates
+     * from 16.0 ms under the older 40 MHz 125 us base).
+     */
+    qtest_writeb(s, mmio + 0x49, 0x24);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x49), ==, 0x24);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x02, ==, 0x00);
+    qtest_clock_step(s, 10000000); /* 10 ms: must not have expired yet */
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x02, ==, 0x00);
+    qtest_clock_step(s, 4000000);  /* 14 ms total (< 16 ms): expired */
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x02, ==, 0x02);
+
+    /* Clearing STIME1 disarms timer and reads back 0x00 */
+    qtest_writeb(s, mmio + 0x49, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x49), ==, 0x00);
+
+    /* ISTAT0.SRST resets operating registers, keeps DCNTL.COM and PCI BARs */
+    qtest_writeb(s, mmio + 0x38, 0x12); /* DMODE */
+    qtest_writeb(s, mmio + 0x3b, 0x11); /* DCNTL: SSM | COM */
+    qtest_writeb(s, mmio + 0x49, 0x25); /* STIME1: GENSF | GEN=5 -> 25.6 ms */
+    qtest_writeb(s, mmio + 0x14, 0x40); /* ISTAT0.SRST */
+
+    qtest_outl(s, 0xcf8, 0x80000814);
+    g_assert_cmphex(qtest_inl(s, 0xcfc), ==, mmio);
+    qtest_outl(s, 0xcf8, 0x80000804);
+    g_assert_cmphex(qtest_inw(s, 0xcfc) & 0x0007, ==, 0x0007);
+
+    g_assert_cmphex(qtest_readb(s, mmio + 0x14), ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x38), ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x3b), ==, 0x01);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x49), ==, 0x00);
+
+    /* SRST stopped gp_timer, so advancing virtual time must not raise GEN */
+    qtest_clock_step(s, 60000000);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x02, ==, 0x00);
+
+    qtest_quit(s);
+}
+
+/*
+ * Verify that Select stops SCRIPTS immediately while SIST1.STO is already
+ * latched (with SIEN1.STO masked), and that SCRIPTS resumes normally once
+ * the driver reads SIST1 to clear STO.
+ */
+static void test_lsi_select_latched_sto(void)
+{
+    QTestState *s;
+    const uint64_t mmio = 0xff100000;
+
+    s = qtest_init("-M q35 -m 64M -nodefaults "
+                   "-device lsi53c895a,addr=0x1");
+
+    qtest_outl(s, 0xcf8, 0x80000814); /* PCI BAR1 (MMIO) */
+    qtest_outl(s, 0xcfc, mmio);
+    qtest_outl(s, 0xcf8, 0x80000804); /* PCI Command Register */
+    qtest_outw(s, 0xcfc, 0x0007);     /* Enable I/O, Memory, Bus Master */
+
+    /* Keep STO masked in SIEN1 */
+    qtest_writeb(s, mmio + 0x41, 0x00);
+
+    /* Script at 0x10000: Select absent target 2, followed by INT */
+    qtest_writel(s, 0x10000, 0x40020000);
+    qtest_writel(s, 0x10004, 0x00000000);
+    qtest_writel(s, 0x10008, 0x98080000);
+    qtest_writel(s, 0x1000c, 0x00000000);
+
+    lsi_write_dsp(s, mmio, 0x10000);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x15) & 0x02, ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x0c) & 0x04, ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x06), ==, 0x02);
+
+    /*
+     * Without reading SIST1, run a new Select (target 1) + INT script at
+     * 0x10020. Select must stop immediately on the latched SIST1.STO
+     * without updating SDID or reaching INT at 0x10028.
+     */
+    qtest_writel(s, 0x10020, 0x40010000);
+    qtest_writel(s, 0x10024, 0x00000000);
+    qtest_writel(s, 0x10028, 0x98080000);
+    qtest_writel(s, 0x1002c, 0x00000000);
+
+    lsi_write_dsp(s, mmio, 0x10020);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x15) & 0x02, ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x0c) & 0x04, ==, 0x00);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x06), ==, 0x02);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x2c), ==, 0x28);
+
+    /* Reading SIST1 acknowledges and clears STO; INT now raises DSTAT.SIR */
+    g_assert_cmphex(qtest_readb(s, mmio + 0x43) & 0x04, ==, 0x04);
+    lsi_write_dsp(s, mmio, 0x10028);
+    g_assert_cmphex(qtest_readb(s, mmio + 0x0c) & 0x04, ==, 0x04);
+
+    qtest_quit(s);
+}
+
 int main(int argc, char **argv)
 {
     g_test_init(&argc, &argv, NULL);
@@ -157,5 +284,11 @@ int main(int argc, char **argv)
     qtest_add_func("fuzz/lsi53c895a/lsi_dma_reentrancy",
                    test_lsi_dma_reentrancy);
 
+    qtest_add_func("fuzz/lsi53c895a/reg_srst_sfbr_stime1",
+                   test_lsi_reg_srst_sfbr_stime1);
+
+    qtest_add_func("fuzz/lsi53c895a/select_latched_sto",
+                   test_lsi_select_latched_sto);
+
     return g_test_run();
 }
-- 
2.54.0


