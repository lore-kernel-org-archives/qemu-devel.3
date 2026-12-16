Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B86606A33A
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXw+Poko
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdwrO-00047t-7d; Wed, 16 Dec 2026 16:48:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xdwrL-000472-Ud
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 16:48:27 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xdwrJ-0005ax-LC
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 16:48:27 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4FCAA40DF7;
 Wed, 16 Dec 2026 21:48:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB6211F00936;
 Wed, 16 Dec 2026 21:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797457704;
 bh=B5OvZ8SC4Qe+lQCPa7bX9v4CGY7UmdKNV9E/SitOagU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=AXw+Poko8Vb+gutDd3G+foqh+t+EC7S20IA/EurXXu4RDG8v4AewSDXALEtiCjYCK
 qYfHxZRAecY2jAgPlQhcyjXxO/3h91wf42nhaPRKgQxKnM14nUMjCUQtqYiCVI0kmk
 7fFr8eUtHVmSmZB/yaGxfXVXp3Trwz//l+CDMFHPR51ad9Pd9vFroq+deKRXX5PRkA
 ttAbS7gI30Q/3M4OAgM8MnRe9htVxQxQKirT+gMu+tVbgBgVpCPSTiCRb0RZpDnyb6
 rj8oH9D0D/diWeI7I3AexFmSInKRt/OQRNx24P/q0PwyiSySMkNdTAd7P6760iuSC2
 VRZBBTdMVdYpA==
From: Helge Deller <deller@kernel.org>
To: Alexander Bulekov <alxndr@bu.edu>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Darren Kenny <darren.kenny@oracle.com>, qemu-devel@nongnu.org,
 Fam Zheng <fam@euphon.net>, Stefan Hajnoczi <stefanha@redhat.com>
Cc: Craig Lalley <mr_lalley@yahoo.com>, Jens von Bulow <jens@tnt.co.za>,
 deller@gmx.de, "Claude Opus 5.5 (1M context)" <noreply@anthropic.com>,
 Gemini 4 Neon <noreply@google.com>
Subject: [PATCH 1/2] hw/scsi/lsi53c895a: ISTAT0.SRST resets the controller,
 not the SCSI bus
Date: Wed, 16 Dec 2026 22:48:16 +0100
Message-ID: <20261216214817.24679-2-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216214817.24679-1-deller@kernel.org>
References: <20261216214817.24679-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Writing LSI_ISTAT0_SRST (0x40) to ISTAT0 (0x14) currently calls
device_cold_reset(DEVICE(s)), which clears DCNTL.COM and propagates a
cold reset down the child SCSIBus while leaving PCI configuration space
untouched. Any attached SCSI device receives a bus reset, raising UNIT
ATTENTION and rewinding sequential-access tape drives back to
beginning-of-partition.

Per the LSI53C895A PCI-Ultra2 SCSI I/O Processor Technical Manual v2.2
(April 2001, Chapter 4, ISTAT register 0x14, bit 6 SRST, p. 4-49):

  "Setting this bit resets the LSI53C895A. All operating registers are
   cleared to their respective default values and all SCSI signals are
   deasserted. Setting this bit does not assert the SCSI RST/ signal.
   This reset does not clear the ID Mode bit or any of the PCI
   configuration registers. This bit is not self-clearing; it must be
   cleared to clear the reset condition (a hardware reset also clears
   this bit)."

And under DCNTL (0x3b, bit 0 COM):

  "This bit is not affected by a software reset."

Split lsi_soft_reset() into lsi_reset_operating_registers() and
lsi_soft_reset(), add lsi_cancel_all_requests() to cancel active and
queued HBA requests without resetting child SCSI devices, and handle
ISTAT0.SRST in lsi_istat_srst() while preserving DCNTL.COM and PCI
configuration space. Keeping SRST self-clearing is a deliberate
backward-compatibility deviation from the final sentence quoted above
for existing SeaBIOS firmware that writes SRST without a follow-up 0
write. Add an lsi_istat_srst trace event.

Reported-by: Jens von Bulow <jens@tnt.co.za>
Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
Co-Authored-By: Gemini 4 Neon <noreply@google.com>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/lsi53c895a.c | 82 +++++++++++++++++++++++++++++++++++++++++---
 hw/scsi/trace-events |  1 +
 2 files changed, 79 insertions(+), 4 deletions(-)

diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
index 2a7c6e9c8d..a61703b346 100644
--- a/hw/scsi/lsi53c895a.c
+++ b/hw/scsi/lsi53c895a.c
@@ -270,9 +270,14 @@ static lsi_request *get_pending_req(LSIState *s)
     return NULL;
 }
 
-static void lsi_soft_reset(LSIState *s)
+/*
+ * Reset the controller's own operating registers and sequencer state to
+ * their defaults without touching PCI configuration space, the SCSI bus,
+ * or attached SCSI devices. Shared by device reset (lsi_soft_reset) and
+ * the ISTAT0.SRST software reset (lsi_istat_srst).
+ */
+static void lsi_reset_operating_registers(LSIState *s)
 {
-    trace_lsi_reset();
     s->carry = 0;
 
     s->msg_action = LSI_MSG_ACTION_COMMAND;
@@ -339,9 +344,15 @@ static void lsi_soft_reset(LSIState *s)
     s->sbc = 0;
     s->csbc = 0;
     s->sbr = 0;
+    timer_del(s->scripts_timer);
+}
+
+static void lsi_soft_reset(LSIState *s)
+{
+    trace_lsi_reset();
+    lsi_reset_operating_registers(s);
     assert(QTAILQ_EMPTY(&s->queue));
     assert(!s->current);
-    timer_del(s->scripts_timer);
 }
 
 static int lsi_dma_40bit(LSIState *s)
@@ -1814,6 +1825,66 @@ static uint8_t lsi_reg_readb(LSIState *s, int offset)
     return ret;
 }
 
+/*
+ * Cancel every active or queued request tracked by this controller without
+ * resetting any child SCSI device (no UNIT ATTENTION, no tape rewind).
+ * scsi_req_cancel() normally invokes lsi_request_cancelled() ->
+ * lsi_request_orphan(); the fallback ensures an unqueued request is still
+ * unlinked so the queue always drains.
+ */
+static void lsi_cancel_all_requests(LSIState *s)
+{
+    lsi_request *p;
+
+    p = s->current;
+    if (p) {
+        scsi_req_cancel(p->req);
+        if (s->current == p) {
+            lsi_request_orphan(s, p);
+        }
+    }
+    while ((p = QTAILQ_FIRST(&s->queue)) != NULL) {
+        scsi_req_cancel(p->req);
+        if (QTAILQ_FIRST(&s->queue) == p) {
+            lsi_request_orphan(s, p);
+        }
+    }
+}
+
+/*
+ * ISTAT0.SRST: software reset of the LSI53C895A controller only.
+ *
+ * Per the LSI53C895A PCI-Ultra2 SCSI I/O Processor Technical Manual v2.2
+ * (April 2001, Chapter 4, ISTAT 0x14 bit 6 SRST, p. 4-49), setting SRST
+ * resets the controller's operating registers and deasserts SCSI signals
+ * without asserting SCSI RST/ or resetting PCI configuration space, and
+ * per DCNTL (0x3b bit 0 COM), DCNTL.COM is preserved across software
+ * reset.
+ *
+ * Unlike real hardware (where SRST is not self-clearing and must be
+ * cleared by software), SRST remains self-clearing here as a deliberate
+ * backward-compatibility deviation for existing SeaBIOS firmware whose
+ * init_lsi_scsi() writes SRST without a follow-up 0 write.
+ */
+static void lsi_istat_srst(LSIState *s, uint8_t val, uint8_t prev_istat0)
+{
+    uint8_t keep_com = s->dcntl & LSI_DCNTL_COM;
+    int had_current = s->current != NULL;
+    int queued = 0;
+    lsi_request *p;
+
+    QTAILQ_FOREACH(p, &s->queue, next) {
+        queued++;
+    }
+    trace_lsi_istat_srst(val, prev_istat0, had_current, queued);
+
+    lsi_cancel_all_requests(s);
+    lsi_reset_operating_registers(s);
+    s->dcntl = keep_com;
+    s->istat0 = 0;
+    lsi_update_irq(s);
+}
+
 static void lsi_reg_writeb(LSIState *s, int offset, uint8_t val)
 {
 #define CASE_SET_REG24(name, addr) \
@@ -1827,6 +1898,8 @@ static void lsi_reg_writeb(LSIState *s, int offset, uint8_t val)
     case addr + 2: s->name &= 0xff00ffff; s->name |= val << 16; break; \
     case addr + 3: s->name &= 0x00ffffff; s->name |= val << 24; break;
 
+    uint8_t prev_istat0;
+
     trace_lsi_reg_write(offset < ARRAY_SIZE(names) ? names[offset] : "???",
                         offset, val);
 
@@ -1889,9 +1962,10 @@ static void lsi_reg_writeb(LSIState *s, int offset, uint8_t val)
         return;
     CASE_SET_REG32(dsa, 0x10)
     case 0x14: /* ISTAT0 */
+        prev_istat0 = s->istat0;
         s->istat0 = (s->istat0 & 0x0f) | (val & 0xf0);
         if (val & LSI_ISTAT0_SRST) {
-            device_cold_reset(DEVICE(s));
+            lsi_istat_srst(s, val, prev_istat0);
             return;
         }
         if (val & LSI_ISTAT0_ABRT) {
diff --git a/hw/scsi/trace-events b/hw/scsi/trace-events
index 843d8f1a1e..47b22b5fb0 100644
--- a/hw/scsi/trace-events
+++ b/hw/scsi/trace-events
@@ -244,6 +244,7 @@ spapr_vscsi_do_crq(unsigned c0, unsigned c1) "crq: %02x %02x ..."
 
 # lsi53c895a.c
 lsi_reset(void) "Reset"
+lsi_istat_srst(uint8_t val, uint8_t prev_istat0, int had_current, int queued) "ISTAT0.SRST: val 0x%02x prev_istat0 0x%02x current_req %d queued_reqs %d"
 lsi_update_irq(int level, uint8_t dstat, uint8_t sist1, uint8_t sist0) "Update IRQ level %d dstat 0x%02x sist 0x%02x0x%02x"
 lsi_update_irq_disconnected(void) "Handled IRQs & disconnected, looking for pending processes"
 lsi_script_scsi_interrupt(uint8_t stat1, uint8_t stat0, uint8_t sist1, uint8_t sist0) "SCSI Interrupt 0x%02x0x%02x prev 0x%02x0x%02x"
-- 
2.54.0


