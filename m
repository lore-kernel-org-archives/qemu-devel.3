Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65E5606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=aLXboARa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfe4W-0001OL-En; Mon, 21 Dec 2026 09:09:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfe2b-00015V-64
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:07:09 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xfe2V-0001L7-NK
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:07:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797862017; bh=FZpTWdLHGFQb5X8VUKDcUKgkGqUWn/a1498zNiD/uLQ=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=aLXboARa0UnLRpjn2f1BRr1PVZ3w1505hOUoQ38NcOtUnFRqe0EkcAyge+dmtHK9j
 tsjP6nAyIkAHsU6K3w0GqMj8MF09ue5KNpwXV+8xkE65+bkN7oT0Zz02Epsl8UHuBm
 rEXfmsKtkDVydnb/XjZgvseh/kszYjV46lVHkJ4w=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 15:06:56 +0100 (CET)
X-EA-Auth: AVCd/5OP5Gq8tAGspWAmCi3RcDlQ+/0mFMVnV6dU2A1+gMdBpXEfpaLc/8ylAhCtulWfVQiura7r/DlBozTb5mg3osKGk621
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Fam Zheng <fam@euphon.net>,
 Fabiano Rosas <farosas@suse.de>, Darren Kenny <darren.kenny@oracle.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, Craig Lalley <mr_lalley@yahoo.com>,
 Jens von Bulow <jens@tnt.co.za>, Helge Deller <deller@gmx.de>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 3/7] hw/scsi/lsi53c895a: Keep DFIFO in sync with DBC
Date: Mon, 21 Dec 2026 15:06:34 +0100
Message-ID: <20261221140639.16586-4-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221140639.16586-1-philmd@mailo.com>
References: <20261221140639.16586-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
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

Drivers compute (DFIFO - DBC) & 0x3ff to get the number of bytes
left in the DMA FIFO, which this model does not have. DFIFO and
CTEST5[1:0] were only updated after the phase check, so a phase
mismatch left them stale. Update them on each DBC load and in
lsi_do_dma().

Fixes: 7d8406be69ce ("PCI SCSI HBA emulation.")
Reported-by: Jens von Bulow <jens@tnt.co.za>
Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Message-ID: <20261216214817.24679-3-deller@kernel.org>
[PMD: Split patch, reworded description]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@mailo.com>
---
 hw/scsi/lsi53c895a.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
index a61703b34638..dc72e7ab31df 100644
--- a/hw/scsi/lsi53c895a.c
+++ b/hw/scsi/lsi53c895a.c
@@ -555,6 +555,19 @@ static void lsi_bad_selection(LSIState *s, uint32_t id)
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
@@ -592,6 +605,7 @@ static void lsi_do_dma(LSIState *s, int out)
     s->csbc += count;
     s->dnad += count;
     s->dbc -= count;
+    lsi_sync_dfifo(s);
     if (p->dma_buf == NULL) {
         p->dma_buf = scsi_req_get_buf(req);
     }
@@ -1222,6 +1236,7 @@ again:
             s->dsp += 4;
             s->ia = s->dsp - 12;
         }
+        lsi_sync_dfifo(s);
         if ((s->sstat1 & PHASE_MASK) != ((insn >> 24) & 7)) {
             trace_lsi_execute_script_blockmove_badphase(
                     scsi_phase_name(s->sstat1),
@@ -1260,8 +1275,7 @@ again:
             qemu_log_mask(LOG_UNIMP, "lsi_scsi: Unimplemented phase %s\n",
                           scsi_phase_name(s->sstat1));
         }
-        s->dfifo = s->dbc & 0xff;
-        s->ctest5 = (s->ctest5 & 0xfc) | ((s->dbc >> 8) & 3);
+        lsi_sync_dfifo(s);
         s->sbc = s->dbc;
         s->rbc -= s->dbc;
         s->ua = addr + s->dbc;
-- 
2.55.0




