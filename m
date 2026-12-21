Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876EF606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=Jihg2gPv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfe37-00017B-0X; Mon, 21 Dec 2026 09:07:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfe2Y-00015O-KG
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:07:08 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfe2U-0000wl-OI
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:07:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797862011; bh=ck2z0zgFCuM/zxuIIz7ieXkRoLoYqZFvFwaysrlUR64=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=Jihg2gPv/CKDP1iios9vHxOVUxyfIlWcvxyzpFMOpoXS3mS8/4ICzXe4finqZSg0y
 zoBY/HvTo20XTiZjgGPYhN8cZGjqN4Fc9bPBgl0epm4WC4/hCrPJu4I6Dz6d7vnJ89
 wY+QLn8/ONL4sFGAzUsxr2mhqqORuJ20LFD3+cj0=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 15:06:51 +0100 (CET)
X-EA-Auth: 2fxMox0+qOazBrRYmFeSUiQRNoNBTMmtJCmyHx2DQ5TtjOagTEiKAPgnvTg5qKMqQ6Fvvk9qqmidZ2IPunt3YXW7G5cNH9fR
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Fam Zheng <fam@euphon.net>,
 Fabiano Rosas <farosas@suse.de>, Darren Kenny <darren.kenny@oracle.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, Craig Lalley <mr_lalley@yahoo.com>,
 Jens von Bulow <jens@tnt.co.za>, Helge Deller <deller@gmx.de>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 2/7] hw/scsi/lsi53c895a: Do not reset SCSI bus on
 ISTAT0.SRST
Date: Mon, 21 Dec 2026 15:06:33 +0100
Message-ID: <20261221140639.16586-3-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221140639.16586-1-philmd@mailo.com>
References: <20261221140639.16586-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Craig Lalley <mr_lalley@yahoo.com>

ISTAT0.SRST calls device_cold_reset(), which clears DCNTL.COM
and also resets the devices on the SCSI bus, raising UNIT
ATTENTION.

Per the LSI53C895A manual (v2.2, p. 4-49), SRST clears the
operating registers but does not assert SCSI RST/, and DCNTL.COM
is not affected by a software reset. Cancel the HBA requests,
reset only the operating registers and keep DCNTL.COM.

Unlike real hardware, SRST stays self-clearing, for SeaBIOS
which does not write a following 0.

Fixes: 2f0772c5b481 ("lsi: use qdev_reset_all")
Reported-by: Jens von Bulow <jens@tnt.co.za>
Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
Signed-off-by: Helge Deller <deller@gmx.de>
[PMD: Split patch, reworded description]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@mailo.com>
---
 hw/scsi/lsi53c895a.c | 68 ++++++++++++++++++++++++++++++++++++++++++--
 hw/scsi/trace-events |  1 +
 2 files changed, 67 insertions(+), 2 deletions(-)

diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
index ebc83cc60d70..a61703b34638 100644
--- a/hw/scsi/lsi53c895a.c
+++ b/hw/scsi/lsi53c895a.c
@@ -273,7 +273,8 @@ static lsi_request *get_pending_req(LSIState *s)
 /*
  * Reset the controller's own operating registers and sequencer state to
  * their defaults without touching PCI configuration space, the SCSI bus,
- * or attached SCSI devices.
+ * or attached SCSI devices. Shared by device reset (lsi_soft_reset) and
+ * the ISTAT0.SRST software reset (lsi_istat_srst).
  */
 static void lsi_reset_operating_registers(LSIState *s)
 {
@@ -1824,6 +1825,66 @@ static uint8_t lsi_reg_readb(LSIState *s, int offset)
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
@@ -1837,6 +1898,8 @@ static void lsi_reg_writeb(LSIState *s, int offset, uint8_t val)
     case addr + 2: s->name &= 0xff00ffff; s->name |= val << 16; break; \
     case addr + 3: s->name &= 0x00ffffff; s->name |= val << 24; break;
 
+    uint8_t prev_istat0;
+
     trace_lsi_reg_write(offset < ARRAY_SIZE(names) ? names[offset] : "???",
                         offset, val);
 
@@ -1899,9 +1962,10 @@ static void lsi_reg_writeb(LSIState *s, int offset, uint8_t val)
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
index 843d8f1a1e27..47b22b5fb03a 100644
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
2.55.0




