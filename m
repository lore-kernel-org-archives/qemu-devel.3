Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6B4606A32E
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kdt1mm6t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdfY-0006hM-3l; Thu, 10 Dec 2026 07:54:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfN-0006fH-1L
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:54:34 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfI-0008PS-IE
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:54:32 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-386bd881d39so4134957eec.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796907267; x=1797512067; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vaRWQe8F0ELbWXCE5VAMepHZm6ww7bs8nTnmTU3+2TU=;
 b=Kdt1mm6tVU4u78G4+aAaYv4dUPlZMa+wd/ch69KzqtiOFw+Zsp7VxrgUh3gP+eUskJ
 sS97yzB5YZnnAPdBm8q6lzLQsXZwr2grAixAkMJPpLXsV2WqfxEPMcZAjbDkRS8AlTHh
 U0PtK2/+j+Um5nOUpGP4pVjDyKciWrhxoQVkUI0KHBFX+vseENGl+prGu/fNBD9mBKbY
 0PRIeUrK33Ft3r/SyfkunT8J7CvQOgORxCuqG8pal3GlkvhtEtxC00kaEQwxbA4JsSTO
 NwXgMkCDnnSrH79ouuiMUlqGQXNlvuhz/IddsqqXg/dispqgbolW9LSTxNLqbcrprhe4
 xKwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796907267; x=1797512067;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vaRWQe8F0ELbWXCE5VAMepHZm6ww7bs8nTnmTU3+2TU=;
 b=iTRNVxQmA6ZEdK39zlb9FonqyPPheIQ7gOD42npoPWOIItFnKRBmakfyz5P7rwQ55T
 N53weiCVtkAuXcQf/k6fUz5NwS6v9w/kk7G20ZR2PmY/k0mdP6k/7I0h6oPUnvw/OzAo
 oTStWfSwVy9fFoRdgs8qzs5eheRZeA8AFzIY9GGfk/X4Af3URpbPYdq+OF6MIo0ZXavf
 hzSG1cTQ6CU+NA10lUX1aD5rg0An5TH5hBv/CxeFbvvnc0dKeWdU7xltNVi0ioS3S963
 AArQn5YuOBk59Mcqku/vPguydCH0KA+EuFb0uNwQO50aTYZdTPtHmc5gO3+B2t2tLheb
 vfaQ==
X-Gm-Message-State: AB4q+uGQYiy4dASEYkeGOoX0XizViKacx0pVF20DReRrl5p+9wO6PBuD
 2uFowh1YjHYH2sUwF/myPFFJ1kK53SjFD5qv5DdNW9gzVXVKc7tLORWC5iXMz0oN
X-Gm-Gg: AZFdTZeqL18poBSChJvXK/vmOgpVMAqVbLuLAQ23vSMIVkPSM5vsG4hkyZsapPtienw
 ZP7LxCVV7CH5NRFVgApSH1mMo45t2R17a0vO+QECw0dq8UYC85N8voIIMY6NH05osfepoWzKaCg
 5D0elSMmJA3AOKI8kqbIVjdmks7cB+48sSO3qyNl+Z3I0dPw/Ux7LmyT2QerTSxvo2e0uWcdhpc
 Ml6aj3ZAL2bp13HlN6mQT5kbl60ddVIKFQQoLR4cL4YQjdeH1Eqv+FqokESk4qHyfxLwlus3+y7
 2caRQOKvXRn/hROoXMfvI/V2gyZ6XSBnN13eGDl9uuemIxjhH5EX6z+TqAu1WnrJn86tDMkAElK
 GBLJRzoz6q8Wbdcy0ccJ/lX2sxWoLqVJ6C2kVF3Cppb1B1AfGBjDs6b4GBIOUUSxKkH2oBcwMpx
 rokcR/mg8CUc8WuowxDA6qr3anyFOiyvxCax/+JGvfguHNMbw5uZgkRD01d2H0K7CZXE7V6rKlI
 gJh1yJOdPAV4T6vaHrh6cTqY6bE1Bc8qGSO7uxcy0IDpbCKzgJah49QWKhBE/3fnCr7SxaT8KAV
 GcH6kFWJd+ir50efkFBDdP1znerXYXQS7t6AWJKxdMjnv3HS0+hV96tM/LZyZQoDvlDt2yydoFF
 R5wyFdqyJgYQMkdcOWHpUVST/vebGg90pdUcJlFzXHTUwNRF20bLn2KdQSAaVtilMAWC+xYl9aa
 OuDgBHQGDxlERBr0oMuSXrJOp+aX9OqGE4pAFZ3/7H6NksOLW4FwfAiJJk2OQ47biHBLJ+7jxNj
 3o=
X-Received: by 2002:a05:7301:460d:b0:381:3a24:1be2 with SMTP id
 5a478bee46e88-389bc5484e3mr5807740eec.13.1796907266561; 
 Thu, 10 Dec 2026 04:54:26 -0800 (PST)
Received: from localhost.localdomain ([2405:201:c40a:d06d:1455:d45:64e8:2744])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23c2fsm20404220eec.7.2026.12.10.04.54.22
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:54:26 -0800 (PST)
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
Subject: [PATCH v5 3/4] tests/qtest: add a test for the CTU CAN FD PCI device
Date: Thu, 10 Dec 2026 18:24:06 +0530
Message-ID: <20261210125407.8581-4-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210125407.8581-1-puranikyashaswinsharma@gmail.com>
References: <20261210125407.8581-1-puranikyashaswinsharma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dy1-x132c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is no qtest for the CTU CAN FD model yet. Add one that uses the
two cores of one ctucan_pci device. Both cores are connected to the
same can-bus object, so core 0 sends and core 1 receives, and no host
CAN interface is needed. All register accesses are 32 bits wide. Each
test clears INT_MASK of both cores before it enables them, so that it
does not rely on the reset value.

The test tx_rx_basic sends one frame with an extended identifier and 8
data bytes and checks it on the receiving core. The test tx_rx_fd does
the same with a CAN FD frame of 64 data bytes and BRS. The six tests
tx_prio* fill all four TXT buffers and make some of them Ready with one
TX_COMMAND write, so that all of them are Ready when the core picks the
first frame. They check the order in which the frames arrive, and that
the buffers that were not Ready stay Empty. The test txbuf_reuse sends
a frame, checks TXCA and TXCE on the TX OK buffer, and sends again.

Three tests use the RX FIFO of core 1. The test rx_fifo_full_overrun
fills it with empty frames, sends one more frame, and then writes CDO
and RRB. The test rx_fifo_full_level checks INT_STAT[RXFI] after a
clear while the FIFO is full and after one frame was read out. The test
rx_fifo_three_words_free leaves 3 free words, which is less than the
smallest frame. The next frame is dropped, and RXF and RXFI stay 0.

The expected order of the frames follows the datasheet (section 2.9).
The Ready buffer with the highest priority goes first. Of two buffers
with equal priority, the one with the lower index goes first. A buffer
with priority 0 is sent as well. The core computes RWCNT for a received
frame, so the tests write 0 into it for a TXT buffer and check the value
in the RX FIFO.

Pavel Pisa pointed out that the tests expect a TXT buffer to be TX OK
as soon as TX_COMMAND is written, and that they would fail if the model
emulated the time that a frame needs on the bus. The tests now wait for
a result before they read it. A wait samples the state, and while it is
not there, it moves the virtual clock by 10 us and samples again, up to
100 ms for each frame that it waits for. The model sends inside the
TX_COMMAND write, so no wait takes a step today. A test waits for its
TXT buffers first: it gives up at once, with the state, when a buffer is
in Error or Aborted. Then it waits for the frames in the RX FIFO of
core 1. A TXT buffer that sends again is TX OK before and after the
frame, so only the receiving core shows that the frame arrived.

The test does not write BTR and BTR_FD. The model does not store them
yet, so a write would do nothing.

The tests rx_fifo_full_overrun and rx_fifo_full_level need the patch
that sets RXFI while the RX buffer is full. The check of STATUS[RXNE]
after COMMAND[RRB] needs the patch that clears RXNE when the RX buffer is
released. Both patches are earlier in this series.

Signed-off-by: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
---
Changes from v4: the waits above, the tests rx_fifo_full_overrun,
rx_fifo_full_level and rx_fifo_three_words_free, the checks of the
RWCNT, RTR and BRS bits of a received frame, and the TXT buffers that
must stay Empty. The note above ctucan_make_ready() says why the model
may need a wait.

 MAINTAINERS               |   1 +
 tests/qtest/ctucan-test.c | 935 ++++++++++++++++++++++++++++++++++++++
 tests/qtest/meson.build   |   1 +
 3 files changed, 937 insertions(+)
 create mode 100644 tests/qtest/ctucan-test.c

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..562c7dc0f0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3116,6 +3116,7 @@ F: net/can/*
 F: hw/net/can/*
 F: include/net/can_*.h
 F: docs/system/devices/can.rst
+F: tests/qtest/ctucan-test.c
 
 OpenPIC interrupt controller
 M: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
diff --git a/tests/qtest/ctucan-test.c b/tests/qtest/ctucan-test.c
new file mode 100644
index 0000000000..018f3c7bff
--- /dev/null
+++ b/tests/qtest/ctucan-test.c
@@ -0,0 +1,935 @@
+/*
+ * QTest testcase for the CTU CAN FD PCI device (ctucan_pci)
+ *
+ * Both cores of the device are connected to one can-bus object, so core 0
+ * sends and core 1 receives without a host CAN interface. The tests check
+ * a plain transfer, a CAN FD transfer, the choice among several Ready TXT
+ * buffers, the reuse of a TXT buffer and the RX FIFO when it gets full.
+ *
+ * Copyright (c) 2026 Yashaswin Sharma Puranik
+ *     <puranikyashaswinsharma@gmail.com>
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "qemu/bitops.h"
+#include "qemu/host-utils.h"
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
+/* INT_MASK_CLR and INT_STAT have 12 bits. */
+#define CTUCAN_INT_ALL          0xfff
+
+/* The frame sent from TXT buffer n has the standard identifier ID_BASE + n. */
+#define CTUCAN_ID_BASE          0x100
+
+/* RWCNT does not count FRAME_FORM_W: identifier and two timestamps. */
+#define CTUCAN_EMPTY_FRAME_RWCNT 3
+/* Words that an empty frame takes in the RX FIFO, FRAME_FORM_W included. */
+#define CTUCAN_EMPTY_FRAME_WORDS (CTUCAN_EMPTY_FRAME_RWCNT + 1)
+
+/* Data words of a CAN FD frame with 64 data bytes. */
+#define CTUCAN_FD_DATA_WORDS    16
+
+/*
+ * The test moves the virtual clock in steps of 10 us. Each frame that it
+ * waits for may take 100 ms of virtual time. A frame with 8 data bytes
+ * takes about 13 ms at 10 kbit/s.
+ */
+#define CTUCAN_WAIT_STEP_NS     10000
+#define CTUCAN_WAIT_FRAME_NS    (100 * 1000 * 1000)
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
+    union ctu_can_fd_int_mask_clr mask_clr;
+    union ctu_can_fd_mode_settings mode;
+
+    /* Do not depend on the reset value of INT_MASK. */
+    mask_clr.u32 = 0;
+    mask_clr.s.int_mask_clr = CTUCAN_INT_ALL;
+    ctucan_write(t, core, CTU_CAN_FD_INT_MASK_CLR, mask_clr.u32);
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
+/*
+ * Write an empty standard frame with identifier ID_BASE + buf into a
+ * buffer. RWCNT has no meaning in a TXT buffer, so it stays 0.
+ */
+static void ctucan_fill_txbuf(CtuCanTest *t, unsigned buf)
+{
+    union ctu_can_fd_frame_form_w form;
+    union ctu_can_fd_identifier_w ident;
+    uint32_t base = ctucan_txbuf_base(buf);
+
+    form.u32 = 0;
+    form.s.dlc = 0;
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
+ * Write TX_COMMAND for the buffers in "mask" (bit n is buffer n), with one
+ * write. "cmd" holds the command bit, one of TXCE, TXCR and TXCA.
+ */
+static void ctucan_txbuf_command(CtuCanTest *t, unsigned mask,
+                                 union ctu_can_fd_tx_command cmd)
+{
+    union ctu_can_fd_tx_command first;
+    unsigned i;
+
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
+/*
+ * Set the buffers in "mask" to Ready with one write. With separate writes
+ * the core would not have all of them Ready when it picks the first one.
+ *
+ * The model sends all Ready buffers inside that write, so a frame takes no
+ * bus time. A real device needs time for it. The callers wait for the
+ * result with the ctucan_wait_*() functions below, so that their checks
+ * also hold when the model takes time on the bus.
+ */
+static void ctucan_make_ready(CtuCanTest *t, unsigned mask)
+{
+    union ctu_can_fd_tx_command cmd;
+
+    cmd.u32 = 0;
+    cmd.s.txcr = 1;
+    ctucan_txbuf_command(t, mask, cmd);
+}
+
+static uint32_t ctucan_tx_status(CtuCanTest *t)
+{
+    return ctucan_read(t, CTUCAN_TX_CORE, CTU_CAN_FD_TX_STATUS);
+}
+
+/* The four bits of buffer n in TX_STATUS (TX1S to TX4S). */
+static unsigned ctucan_txbuf_state(CtuCanTest *t, unsigned buf)
+{
+    return extract32(ctucan_tx_status(t), buf * 4, 4);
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
+static void ctucan_skip_timestamps(CtuCanTest *t)
+{
+    ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+}
+
+/* Take one empty frame out of the RX FIFO of core 1, return its id. */
+static unsigned ctucan_pop_empty_frame(CtuCanTest *t)
+{
+    union ctu_can_fd_frame_form_w form;
+    union ctu_can_fd_identifier_w ident;
+
+    form.u32 = ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    ident.u32 = ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    g_assert_cmpuint(form.s.dlc, ==, 0);
+    g_assert_cmpuint(form.s.rwcnt, ==, CTUCAN_EMPTY_FRAME_RWCNT);
+    g_assert_cmpuint(form.s.ide, ==, 0);
+    ctucan_skip_timestamps(t);
+    return ident.s.identifier_base;
+}
+
+typedef enum CtuCanPoll {
+    CTUCAN_PENDING,
+    CTUCAN_DONE,
+    CTUCAN_FAILED,
+} CtuCanPoll;
+
+typedef CtuCanPoll (*CtuCanCond)(CtuCanTest *t, unsigned arg);
+
+/*
+ * Sample "cond", and while it is pending, move the virtual clock by one
+ * step and sample again. Give up after "frames" times CTUCAN_WAIT_FRAME_NS.
+ * The sample after the last step counts. The clock moves only when the
+ * test moves it. Return true when "cond" is done, and false when it
+ * failed or the budget is used up.
+ */
+static bool ctucan_wait(CtuCanTest *t, CtuCanCond cond, unsigned arg,
+                        unsigned frames)
+{
+    int64_t budget = (int64_t)frames * CTUCAN_WAIT_FRAME_NS;
+    int64_t spent = 0;
+    CtuCanPoll poll;
+
+    for (;;) {
+        poll = cond(t, arg);
+        if (poll != CTUCAN_PENDING) {
+            return poll == CTUCAN_DONE;
+        }
+        if (spent >= budget) {
+            return false;
+        }
+        qtest_clock_step(t->qts, CTUCAN_WAIT_STEP_NS);
+        spent += CTUCAN_WAIT_STEP_NS;
+    }
+}
+
+/* Stop the test with the line of the caller and the thing it waited for. */
+#define ctucan_assert_wait(ok, what, ...)                               \
+    do {                                                                \
+        if (!(ok)) {                                                    \
+            g_error("%s:%d: ctucan: gave up waiting for " what,         \
+                    __FILE__, __LINE__, ## __VA_ARGS__);                \
+        }                                                               \
+    } while (0)
+
+/*
+ * Done when every buffer in "mask" is TX OK. Failed at once when one of
+ * them is in Error or Aborted, because it will not become TX OK.
+ */
+static CtuCanPoll ctucan_txbufs_sent(CtuCanTest *t, unsigned mask)
+{
+    uint32_t status = ctucan_tx_status(t);
+    CtuCanPoll poll = CTUCAN_DONE;
+    unsigned st;
+    unsigned i;
+
+    for (i = 0; i < CTUCAN_TXBUF_NUM; i++) {
+        if (!(mask & (1u << i))) {
+            continue;
+        }
+        st = extract32(status, i * 4, 4);
+        if (st == TXT_ERR || st == TXT_ABT) {
+            g_printerr("ctucan: TXT buffer %u is in state %u, "
+                       "TX_STATUS is 0x%08x\n", i, st, status);
+            return CTUCAN_FAILED;
+        }
+        if (st != TXT_TOK) {
+            poll = CTUCAN_PENDING;
+        }
+    }
+    return poll;
+}
+
+static CtuCanPoll ctucan_rx_has_frames(CtuCanTest *t, unsigned count)
+{
+    return ctucan_rx_frame_count(t) >= count ? CTUCAN_DONE : CTUCAN_PENDING;
+}
+
+static CtuCanPoll ctucan_rx_has_overrun(CtuCanTest *t, unsigned unused)
+{
+    union ctu_can_fd_status status;
+
+    status.u32 = ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_STATUS);
+    return status.s.dor ? CTUCAN_DONE : CTUCAN_PENDING;
+}
+
+/* Wait until every TXT buffer in "mask" is TX OK. */
+static bool ctucan_wait_txbufs(CtuCanTest *t, unsigned mask)
+{
+    return ctucan_wait(t, ctucan_txbufs_sent, mask, ctpop32(mask));
+}
+
+/* Wait until core 1 holds "count" frames in its RX FIFO. */
+static bool ctucan_wait_rx_frames(CtuCanTest *t, unsigned count)
+{
+    unsigned have = ctucan_rx_frame_count(t);
+
+    return ctucan_wait(t, ctucan_rx_has_frames, count,
+                       count > have ? count - have : 0);
+}
+
+/* Wait until core 1 reports that it dropped a frame (STATUS[DOR]). */
+static bool ctucan_wait_rx_overrun(CtuCanTest *t)
+{
+    return ctucan_wait(t, ctucan_rx_has_overrun, 0, 1);
+}
+
+/* INT_STAT of core 1 holds RBNEI as long as the FIFO has a frame. */
+static void ctucan_assert_rbnei(CtuCanTest *t)
+{
+    union ctu_can_fd_int_stat int_stat;
+
+    int_stat.u32 = ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_INT_STAT);
+    g_assert_cmpuint(int_stat.s.rbnei, ==, 1);
+}
+
+/*
+ * Fill all four TXT buffers, set their priorities, make the buffers in
+ * "mask" Ready at once, and check that core 1 received exactly "count"
+ * frames from the buffers listed in "order", in that order. The buffers
+ * outside the mask must stay Empty.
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
+    ctucan_assert_wait(ctucan_wait_txbufs(&t, mask),
+                       "TX OK of the buffers in mask 0x%x", mask);
+    ctucan_assert_wait(ctucan_wait_rx_frames(&t, count),
+                       "%u frames in the RX FIFO of core 1", count);
+    ctucan_assert_rbnei(&t);
+
+    /* Every Ready buffer was sent, and no other one was. */
+    g_assert_cmpuint(ctucan_read(&t, CTUCAN_TX_CORE, CTU_CAN_FD_TX_FR_CTR),
+                     ==, count);
+    for (i = 0; i < CTUCAN_TXBUF_NUM; i++) {
+        g_assert_cmpuint(ctucan_txbuf_state(&t, i), ==,
+                         (mask & (1u << i)) ? TXT_TOK : TXT_ETY);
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
+    ctucan_set_priorities(&t, prio);
+    ctucan_make_ready(&t, 1u << 0);
+
+    ctucan_assert_wait(ctucan_wait_txbufs(&t, 1u << 0),
+                       "TX OK of buffer 0");
+    ctucan_assert_wait(ctucan_wait_rx_frames(&t, 1),
+                       "one frame in the RX FIFO of core 1");
+    ctucan_assert_rbnei(&t);
+
+    g_assert_cmpuint(ctucan_read(&t, CTUCAN_TX_CORE, CTU_CAN_FD_TX_FR_CTR),
+                     ==, 1);
+    g_assert_cmpuint(ctucan_txbuf_state(&t, 0), ==, TXT_TOK);
+    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, 1);
+
+    /* The core computes RWCNT: identifier, two timestamps, two data words. */
+    form.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    g_assert_cmpuint(form.s.dlc, ==, 8);
+    g_assert_cmpuint(form.s.ide, ==, 1);
+    g_assert_cmpuint(form.s.rtr, ==, 0);
+    g_assert_cmpuint(form.s.fdf, ==, 0);
+    g_assert_cmpuint(form.s.brs, ==, 0);
+    g_assert_cmpuint(form.s.rwcnt, ==,
+                     CTUCAN_EMPTY_FRAME_RWCNT + ARRAY_SIZE(data));
+    ident.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    g_assert_cmphex(ident.s.identifier_base, ==, 0x123);
+    g_assert_cmphex(ident.s.identifier_ext, ==, 0x2345);
+
+    ctucan_skip_timestamps(&t);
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
+static void test_tx_prio0_single(void)
+{
+    const unsigned prio[] = { 0, 0, 0, 0 };
+    const unsigned order[] = { 1 };
+
+    ctucan_test_order(prio, 1u << 1, order, ARRAY_SIZE(order));
+}
+
+/* All four buffers Ready with priority 0: they go in the order of index. */
+static void test_tx_prio0_index_order(void)
+{
+    const unsigned prio[] = { 0, 0, 0, 0 };
+    const unsigned order[] = { 0, 1, 2, 3 };
+
+    ctucan_test_order(prio, 0xf, order, ARRAY_SIZE(order));
+}
+
+/* All four buffers Ready with different priorities: the highest first. */
+static void test_tx_prio_order(void)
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
+static void test_tx_prio_order_with_prio0(void)
+{
+    const unsigned prio[] = { 3, 7, 3, 0 };
+    const unsigned order[] = { 1, 0, 2, 3 };
+
+    ctucan_test_order(prio, 0xf, order, ARRAY_SIZE(order));
+}
+
+/*
+ * Buffers 1 and 3 are Ready. The buffers 0 and 2 have the highest priority
+ * but are not Ready, so they are skipped and stay Empty. Buffers 1 and 3
+ * have equal priority, so buffer 1 goes first although buffer 2 lies
+ * between them.
+ */
+static void test_tx_prio_skip_not_ready(void)
+{
+    const unsigned prio[] = { 7, 4, 7, 4 };
+    const unsigned order[] = { 1, 3 };
+
+    ctucan_test_order(prio, 0xa, order, ARRAY_SIZE(order));
+}
+
+/*
+ * Priorities 2, 6, 6 and 2: the index decides only between equal
+ * priorities. Buffer 0 has the lowest index but not the highest priority.
+ */
+static void test_tx_prio_equal_pairs(void)
+{
+    const unsigned prio[] = { 2, 6, 6, 2 };
+    const unsigned order[] = { 1, 2, 0, 3 };
+
+    ctucan_test_order(prio, 0xf, order, ARRAY_SIZE(order));
+}
+
+/* One frame of CAN FD with 64 data bytes and the bit rate switch. */
+static void test_tx_rx_fd(void)
+{
+    const unsigned prio[] = { 1, 0, 0, 0 };
+    uint32_t data[CTUCAN_FD_DATA_WORDS];
+    union ctu_can_fd_frame_form_w form;
+    union ctu_can_fd_identifier_w ident;
+    uint32_t base = ctucan_txbuf_base(0);
+    CtuCanTest t;
+    unsigned i;
+
+    /* The bytes of the data are 0, 1, 2 and so on up to 63. */
+    for (i = 0; i < ARRAY_SIZE(data); i++) {
+        data[i] = 0x03020100 + i * 0x04040404;
+    }
+
+    ctucan_start(&t);
+
+    form.u32 = 0;
+    form.s.dlc = 15;
+    form.s.fdf = 1;
+    form.s.brs = 1;
+    ident.u32 = 0;
+    ident.s.identifier_base = 0x5a5;
+    ctucan_write(&t, CTUCAN_TX_CORE, base + CTU_CAN_FD_FRAME_FORM_W,
+                 form.u32);
+    ctucan_write(&t, CTUCAN_TX_CORE, base + CTU_CAN_FD_IDENTIFIER_W,
+                 ident.u32);
+    for (i = 0; i < ARRAY_SIZE(data); i++) {
+        ctucan_write(&t, CTUCAN_TX_CORE,
+                     base + CTU_CAN_FD_DATA_1_4_W + i * 4, data[i]);
+    }
+
+    ctucan_set_priorities(&t, prio);
+    ctucan_make_ready(&t, 1u << 0);
+    ctucan_assert_wait(ctucan_wait_txbufs(&t, 1u << 0),
+                       "TX OK of buffer 0");
+    ctucan_assert_wait(ctucan_wait_rx_frames(&t, 1),
+                       "one frame in the RX FIFO of core 1");
+    ctucan_assert_rbnei(&t);
+
+    g_assert_cmpuint(ctucan_read(&t, CTUCAN_TX_CORE, CTU_CAN_FD_TX_FR_CTR),
+                     ==, 1);
+    g_assert_cmpuint(ctucan_txbuf_state(&t, 0), ==, TXT_TOK);
+    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, 1);
+
+    /* The core computes RWCNT. The datasheet gives 19 for 64 bytes. */
+    form.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    g_assert_cmpuint(form.s.dlc, ==, 15);
+    g_assert_cmpuint(form.s.ide, ==, 0);
+    g_assert_cmpuint(form.s.fdf, ==, 1);
+    g_assert_cmpuint(form.s.brs, ==, 1);
+    g_assert_cmpuint(form.s.rwcnt, ==,
+                     CTUCAN_EMPTY_FRAME_RWCNT + ARRAY_SIZE(data));
+    ident.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
+    g_assert_cmphex(ident.s.identifier_base, ==, 0x5a5);
+
+    ctucan_skip_timestamps(&t);
+    for (i = 0; i < ARRAY_SIZE(data); i++) {
+        g_assert_cmphex(ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA),
+                        ==, data[i]);
+    }
+    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, 0);
+
+    ctucan_stop(&t);
+}
+
+/*
+ * A TXT buffer that sent a frame can send it again. The command "abort"
+ * leaves a TX OK buffer as it is, "empty" makes it Empty, and "set ready"
+ * sends the same frame a second time.
+ */
+static void test_txbuf_reuse(void)
+{
+    const unsigned prio[] = { 1, 0, 0, 0 };
+    union ctu_can_fd_tx_command cmd;
+    CtuCanTest t;
+
+    ctucan_start(&t);
+    ctucan_fill_txbuf(&t, 0);
+    ctucan_set_priorities(&t, prio);
+    ctucan_make_ready(&t, 1u << 0);
+    ctucan_assert_wait(ctucan_wait_txbufs(&t, 1u << 0),
+                       "TX OK of buffer 0, first frame");
+    ctucan_assert_wait(ctucan_wait_rx_frames(&t, 1),
+                       "one frame in the RX FIFO of core 1");
+    g_assert_cmpuint(ctucan_txbuf_state(&t, 0), ==, TXT_TOK);
+
+    /*
+     * As far as I read the RTL, a TX OK buffer has no abort branch
+     * (txt_buffer/txt_buffer_fsm.vhd:336-345 at tag v2.7), so TXCA changes
+     * nothing here.
+     */
+    cmd.u32 = 0;
+    cmd.s.txca = 1;
+    ctucan_txbuf_command(&t, 1u << 0, cmd);
+    g_assert_cmpuint(ctucan_txbuf_state(&t, 0), ==, TXT_TOK);
+
+    cmd.u32 = 0;
+    cmd.s.txce = 1;
+    ctucan_txbuf_command(&t, 1u << 0, cmd);
+    g_assert_cmpuint(ctucan_txbuf_state(&t, 0), ==, TXT_ETY);
+
+    /*
+     * Buffer 0 was TX OK before this send. The second frame in the RX
+     * FIFO shows that the buffer sent again.
+     */
+    ctucan_make_ready(&t, 1u << 0);
+    ctucan_assert_wait(ctucan_wait_txbufs(&t, 1u << 0),
+                       "TX OK of buffer 0, second frame");
+    ctucan_assert_wait(ctucan_wait_rx_frames(&t, 2),
+                       "two frames in the RX FIFO of core 1");
+    g_assert_cmpuint(ctucan_read(&t, CTUCAN_TX_CORE, CTU_CAN_FD_TX_FR_CTR),
+                     ==, 2);
+    g_assert_cmpuint(ctucan_txbuf_state(&t, 0), ==, TXT_TOK);
+
+    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, 2);
+    g_assert_cmphex(ctucan_pop_empty_frame(&t), ==, CTUCAN_ID_BASE);
+    g_assert_cmphex(ctucan_pop_empty_frame(&t), ==, CTUCAN_ID_BASE);
+    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, 0);
+
+    ctucan_stop(&t);
+}
+
+/*
+ * Send one frame from TXT buffer "buf" and wait until core 1 holds
+ * "total" frames. The buffer was TX OK after its last frame already, so
+ * the frame in the RX FIFO is the proof that it sent again.
+ */
+static void ctucan_send_frame(CtuCanTest *t, unsigned buf, unsigned total)
+{
+    ctucan_make_ready(t, 1u << buf);
+    ctucan_assert_wait(ctucan_wait_txbufs(t, 1u << buf),
+                       "TX OK of buffer %u for frame %u", buf, total);
+    ctucan_assert_wait(ctucan_wait_rx_frames(t, total),
+                       "%u frames in the RX FIFO of core 1", total);
+}
+
+/* Read INT_STAT of core 1. */
+static union ctu_can_fd_int_stat ctucan_rx_int_stat(CtuCanTest *t)
+{
+    union ctu_can_fd_int_stat int_stat;
+
+    int_stat.u32 = ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_INT_STAT);
+    return int_stat;
+}
+
+/* Clear the RXFI bit of core 1 (a write of 1 clears the bit). */
+static void ctucan_clear_rxfi(CtuCanTest *t)
+{
+    union ctu_can_fd_int_stat clear;
+
+    clear.u32 = 0;
+    clear.s.rxfi = 1;
+    ctucan_write(t, CTUCAN_RX_CORE, CTU_CAN_FD_INT_STAT, clear.u32);
+}
+
+/*
+ * Send as many empty frames from buffer 0 as fit into the RX FIFO of
+ * core 1, and return their number. Only the last one fills the FIFO, so
+ * only after the last one INT_STAT[RXFI] is set.
+ */
+static unsigned ctucan_fill_rx_fifo(CtuCanTest *t)
+{
+    const unsigned prio[] = { 1, 0, 0, 0 };
+    union ctu_can_fd_rx_mem_info mem;
+    unsigned frames;
+    unsigned i;
+
+    ctucan_fill_txbuf(t, 0);
+    ctucan_set_priorities(t, prio);
+
+    mem.u32 = ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_MEM_INFO);
+    g_assert_cmpuint(mem.s.rx_buff_size % CTUCAN_EMPTY_FRAME_WORDS, ==, 0);
+    g_assert_cmpuint(mem.s.rx_mem_free, ==, mem.s.rx_buff_size);
+    frames = mem.s.rx_buff_size / CTUCAN_EMPTY_FRAME_WORDS;
+    g_assert_cmpuint(frames, >, 0);
+
+    for (i = 0; i < frames; i++) {
+        ctucan_send_frame(t, 0, i + 1);
+        if (ctucan_rx_int_stat(t).s.rxfi != (i == frames - 1)) {
+            g_error("ctucan: after frame %u of %u, RXFI is %u", i + 1,
+                    frames, ctucan_rx_int_stat(t).s.rxfi);
+        }
+    }
+    return frames;
+}
+
+/*
+ * Fill the RX FIFO of core 1 with empty frames: the last one sets RXFI.
+ * Then send one more. The frame is lost and the data overrun is reported.
+ * The commands "clear data overrun" and "release receive buffer" bring
+ * the core back to normal.
+ */
+static void test_rx_fifo_full_overrun(void)
+{
+    union ctu_can_fd_rx_mem_info mem;
+    union ctu_can_fd_rx_status_rx_settings rx;
+    union ctu_can_fd_status status;
+    union ctu_can_fd_int_stat int_stat;
+    union ctu_can_fd_command command;
+    CtuCanTest t;
+    unsigned frames;
+
+    ctucan_start(&t);
+    frames = ctucan_fill_rx_fifo(&t);
+
+    /* The FIFO is full, and nothing was lost yet. */
+    rx.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_STATUS);
+    g_assert_cmpuint(rx.s.rxfrc, ==, frames);
+    g_assert_cmpuint(rx.s.rxf, ==, 1);
+    g_assert_cmpuint(rx.s.rxe, ==, 0);
+    mem.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_MEM_INFO);
+    g_assert_cmpuint(mem.s.rx_mem_free, ==, 0);
+    status.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_STATUS);
+    g_assert_cmpuint(status.s.dor, ==, 0);
+    g_assert_cmpuint(status.s.rxne, ==, 1);
+    int_stat = ctucan_rx_int_stat(&t);
+    g_assert_cmpuint(int_stat.s.doi, ==, 0);
+    g_assert_cmpuint(int_stat.s.rxfi, ==, 1);
+    g_assert_cmpuint(ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_FR_CTR),
+                     ==, frames);
+
+    /*
+     * One more frame does not fit. Buffer 0 is TX OK from its last frame,
+     * so the wait for the receiver tells that the frame really arrived.
+     */
+    ctucan_make_ready(&t, 1u << 0);
+    ctucan_assert_wait(ctucan_wait_txbufs(&t, 1u << 0),
+                       "TX OK of buffer 0, frame that does not fit");
+    ctucan_assert_wait(ctucan_wait_rx_overrun(&t),
+                       "STATUS[DOR] of core 1");
+    status.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_STATUS);
+    g_assert_cmpuint(status.s.dor, ==, 1);
+    int_stat = ctucan_rx_int_stat(&t);
+    g_assert_cmpuint(int_stat.s.doi, ==, 1);
+    rx.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_STATUS);
+    g_assert_cmpuint(rx.s.rxfrc, ==, frames);
+
+    /* Clearing the overrun flag does not touch the frames in the FIFO. */
+    command.u32 = 0;
+    command.s.cdo = 1;
+    ctucan_write(&t, CTUCAN_RX_CORE, CTU_CAN_FD_COMMAND, command.u32);
+    status.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_STATUS);
+    g_assert_cmpuint(status.s.dor, ==, 0);
+    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, frames);
+
+    /* Releasing the buffer empties it. */
+    command.u32 = 0;
+    command.s.rrb = 1;
+    ctucan_write(&t, CTUCAN_RX_CORE, CTU_CAN_FD_COMMAND, command.u32);
+    rx.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_STATUS);
+    g_assert_cmpuint(rx.s.rxfrc, ==, 0);
+    g_assert_cmpuint(rx.s.rxe, ==, 1);
+    g_assert_cmpuint(rx.s.rxf, ==, 0);
+    status.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_STATUS);
+    g_assert_cmpuint(status.s.rxne, ==, 0);
+    mem.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_MEM_INFO);
+    g_assert_cmpuint(mem.s.rx_mem_free, ==, mem.s.rx_buff_size);
+
+    ctucan_stop(&t);
+}
+
+/*
+ * RXFI follows the buffer. While the FIFO is full, a clear of INT_STAT
+ * does not hold: the bit is 1 again (datasheet section 2.12.3). After one
+ * frame is read out the FIFO is not full, and the clear holds.
+ */
+static void test_rx_fifo_full_level(void)
+{
+    union ctu_can_fd_rx_status_rx_settings rx;
+    CtuCanTest t;
+    unsigned frames;
+
+    ctucan_start(&t);
+    frames = ctucan_fill_rx_fifo(&t);
+
+    ctucan_clear_rxfi(&t);
+    g_assert_cmpuint(ctucan_rx_int_stat(&t).s.rxfi, ==, 1);
+
+    g_assert_cmphex(ctucan_pop_empty_frame(&t), ==, CTUCAN_ID_BASE);
+    rx.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_STATUS);
+    g_assert_cmpuint(rx.s.rxfrc, ==, frames - 1);
+    g_assert_cmpuint(rx.s.rxf, ==, 0);
+
+    ctucan_clear_rxfi(&t);
+    g_assert_cmpuint(ctucan_rx_int_stat(&t).s.rxfi, ==, 0);
+
+    ctucan_stop(&t);
+}
+
+/*
+ * Three free words are not enough for the smallest frame, which takes 4
+ * words (datasheet section 2.10.4). The FIFO is not full then, so RXF and
+ * RXFI stay 0, and the next frame is dropped with an overrun.
+ *
+ * The frames before it have 4 words (no data) or 5 words (4 data bytes).
+ * Since 5 is 1 modulo 4, the number of words that they take, modulo 4, is
+ * the number of frames with 5 words.
+ */
+static void test_rx_fifo_three_words_free(void)
+{
+    const unsigned prio[] = { 1, 0, 0, 0 };
+    const unsigned free_words = 3;
+    const unsigned words4 = CTUCAN_EMPTY_FRAME_WORDS;
+    const unsigned words5 = CTUCAN_EMPTY_FRAME_WORDS + 1;
+    union ctu_can_fd_frame_form_w form;
+    union ctu_can_fd_rx_mem_info mem;
+    union ctu_can_fd_rx_status_rx_settings rx;
+    union ctu_can_fd_status status;
+    union ctu_can_fd_int_stat int_stat;
+    uint32_t base = ctucan_txbuf_base(1);
+    unsigned used, frames4, frames5, total;
+    CtuCanTest t;
+    unsigned i;
+
+    ctucan_start(&t);
+
+    /* Buffer 0 holds an empty frame, buffer 1 a frame with 4 data bytes. */
+    ctucan_fill_txbuf(&t, 0);
+    ctucan_fill_txbuf(&t, 1);
+    form.u32 = 0;
+    form.s.dlc = 4;
+    ctucan_write(&t, CTUCAN_TX_CORE, base + CTU_CAN_FD_FRAME_FORM_W,
+                 form.u32);
+    ctucan_write(&t, CTUCAN_TX_CORE, base + CTU_CAN_FD_DATA_1_4_W, 0);
+    ctucan_set_priorities(&t, prio);
+
+    mem.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_MEM_INFO);
+    g_assert_cmpuint(mem.s.rx_mem_free, ==, mem.s.rx_buff_size);
+    used = mem.s.rx_buff_size - free_words;
+    frames5 = used % words4;
+    g_assert_cmpuint(used, >=, frames5 * words5);
+    frames4 = (used - frames5 * words5) / words4;
+    g_assert_cmpuint(frames4 * words4 + frames5 * words5, ==, used);
+    g_assert_cmpuint(frames4, >, 0);
+
+    total = 0;
+    for (i = 0; i < frames5; i++) {
+        ctucan_send_frame(&t, 1, ++total);
+    }
+    for (i = 0; i < frames4; i++) {
+        ctucan_send_frame(&t, 0, ++total);
+    }
+
+    mem.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_MEM_INFO);
+    g_assert_cmpuint(mem.s.rx_mem_free, ==, free_words);
+    rx.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_STATUS);
+    g_assert_cmpuint(rx.s.rxfrc, ==, total);
+    g_assert_cmpuint(rx.s.rxf, ==, 0);
+    g_assert_cmpuint(ctucan_rx_int_stat(&t).s.rxfi, ==, 0);
+    status.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_STATUS);
+    g_assert_cmpuint(status.s.dor, ==, 0);
+
+    /* An empty frame needs 4 words and does not fit. */
+    ctucan_make_ready(&t, 1u << 0);
+    ctucan_assert_wait(ctucan_wait_txbufs(&t, 1u << 0),
+                       "TX OK of buffer 0, frame that does not fit");
+    ctucan_assert_wait(ctucan_wait_rx_overrun(&t),
+                       "STATUS[DOR] of core 1");
+    status.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_STATUS);
+    g_assert_cmpuint(status.s.dor, ==, 1);
+    int_stat = ctucan_rx_int_stat(&t);
+    g_assert_cmpuint(int_stat.s.doi, ==, 1);
+    g_assert_cmpuint(int_stat.s.rxfi, ==, 0);
+    rx.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_STATUS);
+    g_assert_cmpuint(rx.s.rxf, ==, 0);
+    g_assert_cmpuint(rx.s.rxfrc, ==, total);
+    mem.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_MEM_INFO);
+    g_assert_cmpuint(mem.s.rx_mem_free, ==, free_words);
+
+    ctucan_stop(&t);
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+
+    qtest_add_func("/net/ctucan/tx_rx_basic", test_tx_rx_basic);
+    qtest_add_func("/net/ctucan/tx_prio0_single", test_tx_prio0_single);
+    qtest_add_func("/net/ctucan/tx_prio0_index_order",
+                   test_tx_prio0_index_order);
+    qtest_add_func("/net/ctucan/tx_prio_order", test_tx_prio_order);
+    qtest_add_func("/net/ctucan/tx_prio_order_with_prio0",
+                   test_tx_prio_order_with_prio0);
+    qtest_add_func("/net/ctucan/tx_prio_skip_not_ready",
+                   test_tx_prio_skip_not_ready);
+    qtest_add_func("/net/ctucan/tx_prio_equal_pairs",
+                   test_tx_prio_equal_pairs);
+    qtest_add_func("/net/ctucan/tx_rx_fd", test_tx_rx_fd);
+    qtest_add_func("/net/ctucan/txbuf_reuse", test_txbuf_reuse);
+    qtest_add_func("/net/ctucan/rx_fifo_full_overrun",
+                   test_rx_fifo_full_overrun);
+    qtest_add_func("/net/ctucan/rx_fifo_full_level",
+                   test_rx_fifo_full_level);
+    qtest_add_func("/net/ctucan/rx_fifo_three_words_free",
+                   test_rx_fifo_three_words_free);
+
+    return g_test_run();
+}
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 6e2938d913..508934172d 100644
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


