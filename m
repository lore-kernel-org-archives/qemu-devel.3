Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCDF606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ToRj4hjq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2P3-0003nv-Qx; Mon, 30 Nov 2026 09:30:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xY2Ox-0003lb-DH
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:30:43 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xY2Oq-00048F-Bk
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:30:41 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-386bd881d39so3382088eec.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796049034; x=1796653834; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QYhTFK/T4tmDLwJx+kKJQRT7FoP0HLDab0kCDEQOMsk=;
 b=ToRj4hjq5M/KrRZKtiZ8c/uXKDSeclwWDoodzpHMtEWdqy6J3mFEN/3uLxjED7ju4S
 ScNOxFhIo02SkZpJyzlmApYHWhehH2gxLE3MzhcLntt2czSrEjC4p38oL7etOPuVLZFj
 GjjFEuqjyBSyb/0KTxvTobcPJHWPLH+G4RYvsfzxOCdXZOpGtjXKMP1kFeVu34op9lkP
 D5ZMDBx4LUWvsZFB9oHszMamqN+Cp5wkrUDuND/cjAPeHGGt+yDfCCK/wPeB3S0Z5taj
 kOY/0sKO5UhbgKmQ1K3DGmWPihIjFoGyAlfIG3Tr7KhY4EDSuGk+Ii0BLbNXSitoxP5o
 udJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796049034; x=1796653834;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QYhTFK/T4tmDLwJx+kKJQRT7FoP0HLDab0kCDEQOMsk=;
 b=y8ECLwAkcJtL7q1m8ljeTuA+2M/ED8FtT4oXURdXFswH3Q26ip20p2cG1Qd6vzRNhu
 /dve3wvTfdiM+al6XLR7a2QBidtImaug8DTq4Q6i6kCHPpONlAhRxCZ6vsrmqPbbJbSN
 nVrv5dvNKbag2D7dbTKFGUJPQHw9QHh4mJmftB+JLCBWtOeLAvubgHMsOVztfL1zZFw5
 +X7p0xIKvnkmoqGrsoQHeBWv3Cp076J4ZjrczmiSUjRRvomuLRS+dtZotGtkMEeebV1I
 c3wC9a1oJNAdMWbMD/lY7qSmXtX/nPsmrOvNYeM/SOFV3YpcDGCL5kB5VkpAMzDNBx19
 sEFg==
X-Gm-Message-State: APuU4Z8JHiR+OhdhcX64cbArFKfv+AyRlAC+3H+38/ZqmR9uRveZkUCP
 TeejArVhWteuV/PcGbpnGusrv/qe/zaLYhS4hq+BbW6L4bhlundUW6jJPPcIwgzGz5M=
X-Gm-Gg: AZFdTZdU4Ibq14cKkq+JP+E5xfQdpeeaJdqDCVmbzBi0EudzsxRZuEcFHiMkrN4Y/we
 /yVJbYHT6gTbTiQPfqkJwhMUcEN7bNm7qmSsFofSCFUwJ4HpsNVji4JQjpdovJHh96TM5f5gtlz
 +qtuix40T8qjOInKxycUgLd5Qy895IhIfRZccUvA3nv2eteofds5tie6K4YCxz6SupnsPNuVFhZ
 y4nqAn2Ruw/8IOupd/5sLfbK9Mt275eTu6uNy728aFt0c3TK2+lMVh8ZLG5dSkCv3a2nEFx205R
 vjpLhvUPk3/PhanikwKh1PFy2SLpHCOhoU4j+F0LdjkKhwAqDY3ujmcJiQW0ZiDuQM9n7GrTxq3
 zC/IqornkD/KE5dTKIyysR79ACOozScF50xAs6AmWRjFyB/Ugm5KL+ByOAOEGY2aJ3ecthAWC9G
 Dg15iP3/652pfkHhEIqhZNdYN+HGYrxXLjpmWT05QOyPOJdEbu2yORZKsyzaGl81WfowFeTDY0F
 16+T3rZLS066CK2tXmKFpFm2eHQsjv5StqlMXwfOQZqGURlV6q98bOjJEMcx50RPBclUuEWFckN
 6kk42z+LaMfia5IAHaiVjlslW7esIpKBx/TEIuLlv0Jv8uf7lqaY0MFhUC0v7fTFwBBknutniGp
 lUUbYZAdpPHf17vBrEkc1xMwzuK24MgV08+miiibsH2cXWxdqyBj0cx/F2yin7s3fe3pUmPKOyy
 X9wAXBJajOjuct37+ZmPM71fWdR6NOV02cF95lkeoF6WjBxhf4Cc0j189OvYyu0Okuk+7ue/yrS
 Yr4m5oA
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id
 5a478bee46e88-3856c9a6408mr35466571eec.5.1796049034078; 
 Mon, 30 Nov 2026 06:30:34 -0800 (PST)
Received: from localhost.localdomain ([182.156.3.86])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e7fc3sm89114353eec.8.2026.11.30.06.30.28
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 06:30:33 -0800 (PST)
From: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>,
 Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>,
 Jiri Novak <jnovak@fel.cvut.cz>,
 Jan Charvat <jancharvat.charvat@gmail.com>,
 Michal Lenc <michallenc7@gmail.com>, Ondrej Ille <ondrej.ille@gmail.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH v4 2/2] tests/qtest: add a test for the CTU CAN FD PCI device
Date: Mon, 30 Nov 2026 20:00:15 +0530
Message-ID: <20261130143015.98626-3-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130143015.98626-1-puranikyashaswinsharma@gmail.com>
References: <20261130143015.98626-1-puranikyashaswinsharma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dy1-x132e.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is no qtest for the CTU CAN FD model yet. Add one that uses the
two cores of one ctucan_pci device. Both cores are connected to the
same can-bus object, so core 0 sends and core 1 receives, and no host
CAN interface is needed. All register accesses are 32 bits wide.

The first test sends one frame with an extended identifier and 8 data
bytes and checks it on the receiving core. The other tests fill all
four TXT buffers and make some of them Ready with one TX_COMMAND write,
so that all of them are Ready when the core picks the first frame.
They check the order in which the frames arrive:

  one Ready buffer with priority 0
  four Ready buffers, all with priority 0
  four Ready buffers with priorities 1, 4, 7 and 2
  four Ready buffers with priorities 3, 7, 3 and 0

The expected order follows the datasheet (section 2.9). The Ready
buffer with the highest priority goes first. Of two buffers with equal
priority, the one with the lower index goes first. A buffer with
priority 0 is sent as well.

The three tests with a priority 0 buffer pass only with the fix
"hw/net/can/ctucan: send a Ready TXT buffer that has priority 0".

Signed-off-by: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
Tested-by: Pavel Pisa <pisa@fel.cvut.cz>
Acked-by: Pavel Pisa <pisa@fel.cvut.cz>
---
v4: Comments only, no change to the code. Say above ctucan_make_ready()
    that the model sends a frame inside the TX_COMMAND write and that a
    real device needs time on the bus. Mark the three places that need
    a wait when the model emulates this time (Pavel Pisa). Add
    Tested-by and Acked-by from Pavel Pisa.
v3: New patch.

Run with the x86_64 target:

  master 9751c6235807 without 1/2:  tx_rx_basic and tx_prio_order pass.
                tx_prio0_single, tx_prio0_index_order and
                tx_prio_order_with_prio0 fail. TX_FR_CTR reads 0, 0 and 3
                where 1, 4 and 4 frames are Ready.
  master 9751c6235807 with 1/2:     all five tests pass.
  master 9cda597a1a39 with 1/2:     all five tests pass.

 MAINTAINERS               |   1 +
 tests/qtest/ctucan-test.c | 377 ++++++++++++++++++++++++++++++++++++++
 tests/qtest/meson.build   |   1 +
 3 files changed, 379 insertions(+)
 create mode 100644 tests/qtest/ctucan-test.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 9e001a8..4c3aa4f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3118,6 +3118,7 @@ F: net/can/*
 F: hw/net/can/*
 F: include/net/can_*.h
 F: docs/system/devices/can.rst
+F: tests/qtest/ctucan-test.c
 
 OpenPIC interrupt controller
 M: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
diff --git a/tests/qtest/ctucan-test.c b/tests/qtest/ctucan-test.c
new file mode 100644
index 0000000..95b6523
--- /dev/null
+++ b/tests/qtest/ctucan-test.c
@@ -0,0 +1,377 @@
+/*
+ * QTest testcase for the CTU CAN FD PCI device (ctucan_pci)
+ *
+ * Both cores of the device are connected to one can-bus object, so core 0
+ * sends and core 1 receives without a host CAN interface. The tests check
+ * a plain transfer and the choice among several Ready TXT buffers: the
+ * highest priority goes first, a buffer with priority 0 is sent as well,
+ * and buffers of equal priority go out in the order of their index.
+ *
+ * Copyright (c) 2026 Yashaswin Sharma Puranik
+ *     <puranikyashaswinsharma@gmail.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "qemu/bitops.h"
+#include "libqtest.h"
+#include "libqos/pci.h"
+#include "libqos/pci-pc.h"
+
+/* The same guard as in hw/net/can/ctucan_core.h. */
+#if !HOST_BIG_ENDIAN
+#define __LITTLE_ENDIAN_BITFIELD 1
+#endif
+#include "hw/net/can/ctu_can_fd_frame.h"
+#include "hw/net/can/ctu_can_fd_regs.h"
+
+/*
+ * The bus id must differ from the link names "canbus0" and "canbus1",
+ * else QEMU cannot resolve the second link without ambiguity.
+ */
+#define CTUCAN_QEMU_ARGS        "-object can-bus,id=qcan0 "             \
+                                "-device ctucan_pci,addr=04.0,"         \
+                                "canbus0=qcan0,canbus1=qcan0"
+
+/* Slot of the device and the BAR that holds the cores (ctucan_pci.c). */
+#define CTUCAN_DEVFN            QPCI_DEVFN(4, 0)
+#define CTUCAN_CORES_BAR        1
+/* Distance between two cores inside that BAR (CTUCAN_PCI_BYTES_PER_CORE). */
+#define CTUCAN_CORE_SPAN        0x4000
+
+#define CTUCAN_TX_CORE          0
+#define CTUCAN_RX_CORE          1
+
+#define CTUCAN_TXBUF_NUM        4
+#define CTUCAN_TXBUF_SPAN       (CTU_CAN_FD_TXTB2_DATA_1 - \
+                                 CTU_CAN_FD_TXTB1_DATA_1)
+
+/* The frame sent from TXT buffer n has the standard identifier ID_BASE + n. */
+#define CTUCAN_ID_BASE          0x100
+
+/* RWCNT does not count FRAME_FORM_W: identifier and two timestamps. */
+#define CTUCAN_EMPTY_FRAME_RWCNT 3
+
+typedef struct CtuCanTest {
+    QTestState *qts;
+    QPCIBus *pcibus;
+    QPCIDevice *dev;
+    QPCIBar bar;
+} CtuCanTest;
+
+static uint32_t ctucan_read(CtuCanTest *t, int core, uint32_t reg)
+{
+    return qpci_io_readl(t->dev, t->bar, core * CTUCAN_CORE_SPAN + reg);
+}
+
+static void ctucan_write(CtuCanTest *t, int core, uint32_t reg, uint32_t val)
+{
+    qpci_io_writel(t->dev, t->bar, core * CTUCAN_CORE_SPAN + reg, val);
+}
+
+static void ctucan_enable_core(CtuCanTest *t, int core)
+{
+    union ctu_can_fd_mode_settings mode;
+
+    /* A core that is not enabled drops every frame from the bus. */
+    mode.u32 = 0;
+    mode.s.fde = 1;
+    mode.s.ena = 1;
+    ctucan_write(t, core, CTU_CAN_FD_MODE, mode.u32);
+}
+
+static void ctucan_start(CtuCanTest *t)
+{
+    union ctu_can_fd_device_id_version idver;
+
+    t->qts = qtest_init(CTUCAN_QEMU_ARGS);
+    t->pcibus = qpci_new_pc(t->qts, NULL);
+    t->dev = qpci_device_find(t->pcibus, CTUCAN_DEVFN);
+    g_assert_nonnull(t->dev);
+    qpci_device_enable(t->dev);
+    t->bar = qpci_iomap(t->dev, CTUCAN_CORES_BAR, NULL);
+
+    idver.u32 = ctucan_read(t, CTUCAN_TX_CORE, CTU_CAN_FD_DEVICE_ID);
+    g_assert_cmphex(idver.s.device_id, ==, CTU_CAN_FD_ID);
+
+    ctucan_enable_core(t, CTUCAN_TX_CORE);
+    ctucan_enable_core(t, CTUCAN_RX_CORE);
+}
+
+static void ctucan_stop(CtuCanTest *t)
+{
+    g_free(t->dev);
+    qpci_free_pc(t->pcibus);
+    qtest_quit(t->qts);
+}
+
+static uint32_t ctucan_txbuf_base(unsigned buf)
+{
+    return CTU_CAN_FD_TXTB1_DATA_1 + buf * CTUCAN_TXBUF_SPAN;
+}
+
+/* Write an empty standard frame with identifier ID_BASE + buf into a buffer. */
+static void ctucan_fill_txbuf(CtuCanTest *t, unsigned buf)
+{
+    union ctu_can_fd_frame_form_w form;
+    union ctu_can_fd_identifier_w ident;
+    uint32_t base = ctucan_txbuf_base(buf);
+
+    form.u32 = 0;
+    form.s.dlc = 0;
+    form.s.rwcnt = CTUCAN_EMPTY_FRAME_RWCNT;
+    ident.u32 = 0;
+    ident.s.identifier_base = CTUCAN_ID_BASE + buf;
+
+    ctucan_write(t, CTUCAN_TX_CORE, base + CTU_CAN_FD_FRAME_FORM_W, form.u32);
+    ctucan_write(t, CTUCAN_TX_CORE, base + CTU_CAN_FD_IDENTIFIER_W,
+                 ident.u32);
+}
+
+/* prio[n] is the priority of TXT buffer n (TXTnP, a higher value wins). */
+static void ctucan_set_priorities(CtuCanTest *t, const unsigned *prio)
+{
+    union ctu_can_fd_tx_priority p;
+
+    p.u32 = 0;
+    p.s.txt1p = prio[0];
+    p.s.txt2p = prio[1];
+    p.s.txt3p = prio[2];
+    p.s.txt4p = prio[3];
+    ctucan_write(t, CTUCAN_TX_CORE, CTU_CAN_FD_TX_PRIORITY, p.u32);
+}
+
+/*
+ * Set the buffers in "mask" (bit n is buffer n) to Ready with one write,
+ * so that all of them are Ready when the core picks the first one.
+ * The model sends all Ready buffers inside that write.
+ *
+ * This is a simplification of the current model. A real device needs time
+ * to transfer a frame over the bus, so a buffer stays TXT_RDY for a while
+ * and the frame reaches the other core later. If the model is extended to
+ * emulate this time, the callers must wait before they check the result.
+ * See the comments marked "Bus time" below.
+ */
+static void ctucan_make_ready(CtuCanTest *t, unsigned mask)
+{
+    union ctu_can_fd_tx_command cmd;
+    union ctu_can_fd_tx_command first;
+    unsigned i;
+
+    cmd.u32 = 0;
+    cmd.s.txcr = 1;
+    first.u32 = 0;
+    first.s.txb1 = 1;
+    for (i = 0; i < CTUCAN_TXBUF_NUM; i++) {
+        if (mask & (1u << i)) {
+            cmd.u32 |= first.u32 << i;
+        }
+    }
+    ctucan_write(t, CTUCAN_TX_CORE, CTU_CAN_FD_TX_COMMAND, cmd.u32);
+}
+
+/* The four bits of buffer n in TX_STATUS (TX1S to TX4S). */
+static unsigned ctucan_txbuf_state(CtuCanTest *t, unsigned buf)
+{
+    uint32_t status = ctucan_read(t, CTUCAN_TX_CORE, CTU_CAN_FD_TX_STATUS);
+
+    return extract32(status, buf * 4, 4);
+}
+
+static unsigned ctucan_rx_frame_count(CtuCanTest *t)
+{
+    union ctu_can_fd_rx_status_rx_settings rx;
+
+    rx.u32 = ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_STATUS);
+    return rx.s.rxfrc;
+}
+
+/* Take one empty frame out of the RX FIFO of core 1, return its id. */
+static unsigned ctucan_pop_empty_frame(CtuCanTest *t)
+{
+    union ctu_can_fd_frame_form_w form;
+    union ctu_can_fd_identifier_w ident;
+    unsigned i;
+
+    form.u32 = ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    ident.u32 = ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    g_assert_cmpuint(form.s.dlc, ==, 0);
+    g_assert_cmpuint(form.s.rwcnt, ==, CTUCAN_EMPTY_FRAME_RWCNT);
+    g_assert_cmpuint(form.s.ide, ==, 0);
+
+    /* The rest of the frame: the two timestamp words. */
+    for (i = 0; i < form.s.rwcnt - 1; i++) {
+        ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    }
+    return ident.s.identifier_base;
+}
+
+/*
+ * Fill all four TXT buffers, set their priorities, make the buffers in
+ * "mask" Ready at once, and check that core 1 received exactly "count"
+ * frames from the buffers listed in "order", in that order.
+ */
+static void ctucan_test_order(const unsigned *prio, unsigned mask,
+                              const unsigned *order, unsigned count)
+{
+    CtuCanTest t;
+    unsigned i;
+
+    ctucan_start(&t);
+    for (i = 0; i < CTUCAN_TXBUF_NUM; i++) {
+        ctucan_fill_txbuf(&t, i);
+    }
+    ctucan_set_priorities(&t, prio);
+    ctucan_make_ready(&t, mask);
+
+    /*
+     * Bus time: the checks below read the state right after the write.
+     * With a model that emulates the time on the bus, the test must first
+     * wait here for the RX interrupt of core 1, or for RBNEI in its
+     * INT_STAT, with a timeout, and advance the clock of QEMU meanwhile.
+     */
+
+    /*
+     * Every Ready buffer was sent and is now TX OK.
+     *
+     * Bus time: with such a model a buffer can still be TXT_RDY here. The
+     * test must then wait again, with a timeout and a clock advance, until
+     * the buffer is TXT_TOK.
+     */
+    g_assert_cmpuint(ctucan_read(&t, CTUCAN_TX_CORE, CTU_CAN_FD_TX_FR_CTR),
+                     ==, count);
+    for (i = 0; i < CTUCAN_TXBUF_NUM; i++) {
+        if (mask & (1u << i)) {
+            g_assert_cmpuint(ctucan_txbuf_state(&t, i), ==, TXT_TOK);
+        }
+    }
+
+    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, count);
+    g_assert_cmpuint(ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_FR_CTR),
+                     ==, count);
+    for (i = 0; i < count; i++) {
+        g_assert_cmphex(ctucan_pop_empty_frame(&t), ==,
+                        CTUCAN_ID_BASE + order[i]);
+    }
+    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, 0);
+
+    ctucan_stop(&t);
+}
+
+/* One frame with an extended identifier and 8 data bytes, core 0 to 1. */
+static void test_tx_rx_basic(void)
+{
+    const unsigned prio[] = { 1, 0, 0, 0 };
+    const uint32_t data[] = { 0x44332211, 0x88776655 };
+    union ctu_can_fd_frame_form_w form;
+    union ctu_can_fd_identifier_w ident;
+    uint32_t base = ctucan_txbuf_base(0);
+    CtuCanTest t;
+    unsigned i;
+
+    ctucan_start(&t);
+
+    form.u32 = 0;
+    form.s.dlc = 8;
+    form.s.ide = 1;
+    form.s.rwcnt = 5;
+    ident.u32 = 0;
+    ident.s.identifier_base = 0x123;
+    ident.s.identifier_ext = 0x2345;
+    ctucan_write(&t, CTUCAN_TX_CORE, base + CTU_CAN_FD_FRAME_FORM_W,
+                 form.u32);
+    ctucan_write(&t, CTUCAN_TX_CORE, base + CTU_CAN_FD_IDENTIFIER_W,
+                 ident.u32);
+    for (i = 0; i < ARRAY_SIZE(data); i++) {
+        ctucan_write(&t, CTUCAN_TX_CORE,
+                     base + CTU_CAN_FD_DATA_1_4_W + i * 4, data[i]);
+    }
+
+    /* TXT1P = 1 is the reset value given in the datasheet. */
+    ctucan_set_priorities(&t, prio);
+    ctucan_make_ready(&t, 1u << 0);
+
+    /*
+     * Bus time: as in ctucan_test_order(), a model that emulates the time
+     * on the bus needs a wait for the end of the transfer here.
+     */
+    g_assert_cmpuint(ctucan_read(&t, CTUCAN_TX_CORE, CTU_CAN_FD_TX_FR_CTR),
+                     ==, 1);
+    g_assert_cmpuint(ctucan_txbuf_state(&t, 0), ==, TXT_TOK);
+    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, 1);
+
+    form.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    g_assert_cmpuint(form.s.dlc, ==, 8);
+    g_assert_cmpuint(form.s.ide, ==, 1);
+    g_assert_cmpuint(form.s.fdf, ==, 0);
+    g_assert_cmpuint(form.s.rwcnt, ==, 5);
+    ident.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    g_assert_cmphex(ident.s.identifier_base, ==, 0x123);
+    g_assert_cmphex(ident.s.identifier_ext, ==, 0x2345);
+
+    /* Skip the two timestamp words, then compare the data. */
+    ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    for (i = 0; i < ARRAY_SIZE(data); i++) {
+        g_assert_cmphex(ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA),
+                        ==, data[i]);
+    }
+    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, 0);
+
+    ctucan_stop(&t);
+}
+
+/* One Ready buffer with priority 0 is sent. */
+static void test_prio0_single(void)
+{
+    const unsigned prio[] = { 0, 0, 0, 0 };
+    const unsigned order[] = { 1 };
+
+    ctucan_test_order(prio, 1u << 1, order, ARRAY_SIZE(order));
+}
+
+/* All four buffers Ready with priority 0: they go in the order of index. */
+static void test_prio0_index_order(void)
+{
+    const unsigned prio[] = { 0, 0, 0, 0 };
+    const unsigned order[] = { 0, 1, 2, 3 };
+
+    ctucan_test_order(prio, 0xf, order, ARRAY_SIZE(order));
+}
+
+/* All four buffers Ready with different priorities: the highest first. */
+static void test_prio_order(void)
+{
+    const unsigned prio[] = { 1, 4, 7, 2 };
+    const unsigned order[] = { 2, 1, 3, 0 };
+
+    ctucan_test_order(prio, 0xf, order, ARRAY_SIZE(order));
+}
+
+/*
+ * All four buffers Ready with priorities 3, 7, 3 and 0: the 7 goes first,
+ * then the two buffers with priority 3 by index, then the 0.
+ */
+static void test_prio_order_with_prio0(void)
+{
+    const unsigned prio[] = { 3, 7, 3, 0 };
+    const unsigned order[] = { 1, 0, 2, 3 };
+
+    ctucan_test_order(prio, 0xf, order, ARRAY_SIZE(order));
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+
+    qtest_add_func("/net/ctucan/tx_rx_basic", test_tx_rx_basic);
+    qtest_add_func("/net/ctucan/tx_prio0_single", test_prio0_single);
+    qtest_add_func("/net/ctucan/tx_prio0_index_order",
+                   test_prio0_index_order);
+    qtest_add_func("/net/ctucan/tx_prio_order", test_prio_order);
+    qtest_add_func("/net/ctucan/tx_prio_order_with_prio0",
+                   test_prio_order_with_prio0);
+
+    return g_test_run();
+}
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 6e2938d..5089341 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -96,6 +96,7 @@ qtests_i386 = \
   (config_all_devices.has_key('CONFIG_TPM_TIS_ISA') ? ['tpm-tis-test'] : []) +              \
   (config_all_devices.has_key('CONFIG_TPM_TIS_ISA') ? ['tpm-tis-swtpm-test'] : []) +        \
   (config_all_devices.has_key('CONFIG_RTL8139_PCI') ? ['rtl8139-test'] : []) +              \
+  (config_all_devices.has_key('CONFIG_CAN_CTUCANFD_PCI') ? ['ctucan-test'] : []) +          \
   (config_all_devices.has_key('CONFIG_E1000E_PCI_EXPRESS') ? ['fuzz-e1000e-test'] : []) +   \
   (config_all_devices.has_key('CONFIG_MEGASAS_SCSI_PCI') ? ['fuzz-megasas-test'] : []) +    \
   (config_all_devices.has_key('CONFIG_LSI_SCSI_PCI') ? ['fuzz-lsi53c895a-test'] : []) +     \
-- 
2.56.1


