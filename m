Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383CC606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqfdI+3P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdfw-0006ry-CG; Thu, 10 Dec 2026 07:55:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfs-0006qh-VR
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:55:04 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfr-0005b2-0F
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:55:04 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38747f42472so3323893eec.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796907301; x=1797512101; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nDSzw/Bn9Lz7O0WtClKYowTtUcXWzvYsMLkyudqFKXo=;
 b=eqfdI+3Pl8z5Dh6LgirLJrrYLsgDNha+whlVZ80WEfKlUtHqWMeIlmAP8lkYaR7toS
 l89lAD3a8Z7AMcS26rcjD/UbtiEztyft/oAw6gtvjchiXLOcnixlh0PiMuNd9SZFCj1N
 awVY8kM6BlJqWoxx9c9bYk71mMh0KGrJjjPnAS/TRNHHslpEeA0ilaPdKzPDGQc6xF29
 DB8e9cMhxX+0yqhrO1i1o031fCgfOhuURSU/CXsIi5O+3iql+3zOnDmfmj7ksrcLFSkV
 k31pHQCOb9BSwD5LOzQvn4qoVP69BwT0RtZJfilmvzLL6euvj7GkycYULkHR1Ihxvd+w
 rPpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796907301; x=1797512101;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nDSzw/Bn9Lz7O0WtClKYowTtUcXWzvYsMLkyudqFKXo=;
 b=uFeO935QqcmSxxmOGhTqySxZMtVqc3Yp83zXqDVYK4YL9FnqrsQ53KCSzA/O+uEGZK
 ZEH4hb+xjRF7wzGrKPcWjKkEsz333Kv8xAUXcSx8/nhgPEtljIzoZe8n2ddBV1B5aN7i
 neuSfBJIJcJlCqjMW0Q4q3V2DZq7LGnD0PtbDu2Rk6pCdfEusCx7oWPh1+i6OKPIsxSK
 t3ITpXjoYV2IFjBuvj1KO167y3mu1TPnlz++tO1tgDoLGgikX/3ctLJCDmK9pYZoo8cg
 kQaXeAS1HHely3tGfQk126CxEuNvWrWRSwDfvx/G02FsIqJY+WdRAgr6B7hnw/HvR4Zu
 mOjQ==
X-Gm-Message-State: AB4q+uEQ6QsawD/n5ldN7tsOQis0lzOUZRB9EK8t8drL6gyZvoafFW6a
 FKoinghxCzV92q3BGmZXbOTxJMdDIYbhTP5cQjy07qB/blXPZyGulDae0cR2TaXE
X-Gm-Gg: AZFdTZdcGyWAseCOHcWl0zKF9OMir3kya3MjjrTK0Qx+jU1xKfJxJE6Rm2d7VCKCUhy
 CJh1T4q3zMKrxR3Vx4Xanx/oZA1F/U4TOKfPJztj9Qk1jw4ECBn8aU3mca5+gEQjywmJmR9Ekn1
 UUGCm40Tqj9Ya52d80mFrPqy/7NGtRwTlUIyq4PTp9lEnT3LPEQKz4fLcGnhl58gvYtMJZLJ2Ne
 Dh7QpN4runlZc7oes1WLK8YzCmHjtRKL4ng1FMqVPIaXONgaNO8R5z/alRgJm1f0UFFw32mQiK3
 l7CMAPOZ/iTGjshKdfnyvO6Z01r4JiJLSj1DGwexoCZXLtgMx1LECopENIecJcs6gEgW2+NpvgS
 jdr5bghJgiBrO8D+GCosuN4lQPLZibVnJxrLCWIccjLav4CN3jT6/PwYcCQN7jdKye++cXH/L37
 HFgetBEFRxrmTeq6ZqYNrKcOxfa6pMCnkmZAocpGpiHrWSBQfqokbRG0Ez67vUm8Z9vbcpv49lS
 Xr+zV70YaYULwfirgvFEU3JTIJMWpAiyBCgTCA47tll6wUOHy7qqk05ejSXFEKndG4tk7fLpdfT
 FGcQb5RfjdHzrnEBNzE43yDp6uHnECj3VlHtptMBEeCJNjykSWCxD4lwDXmPufQQuPi2WoI1VM/
 NB6MHlgNlz124Ybel/kfGiwLOBLGZtWryvWDbhQMD/cMo9UMk9J2s+XF+56BovGTX3WECOLWP3e
 K4nGWOd26uVXDuOuL1mwgPf7/OSFv1BumvaJmyu61NjLQjnVSLRZ4+Pc/kVQo5jEFN1WMA7eA3C
 xc=
X-Received: by 2002:a05:7301:2024:b0:387:db0:ed7d with SMTP id
 5a478bee46e88-389bc3528ddmr4631313eec.15.1796907301224; 
 Thu, 10 Dec 2026 04:55:01 -0800 (PST)
Received: from localhost.localdomain ([2405:201:c40a:d06d:1455:d45:64e8:2744])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befa229dsm20759025eec.17.2026.12.10.04.54.57
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:55:00 -0800 (PST)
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
Subject: [PATCH 2/2] tests/qtest/ctucan-test: check the INTx pin that the two
 cores share
Date: Thu, 10 Dec 2026 18:24:46 +0530
Message-ID: <20261210125446.9703-3-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210125446.9703-1-puranikyashaswinsharma@gmail.com>
References: <20261210125446.9703-1-puranikyashaswinsharma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dy1-x1335.google.com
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

The two cores of the card use one INTx pin, and the pin must stay high
while any core has an enabled bit set in INT_STAT.

Enable RBNEI on both cores. Send an empty frame from one core to the
other, so that the receiving core holds RBNEI and the sending core holds
no enabled bit. Read the Interrupt Status bit of the PCI STATUS
register, which follows the pin. It must be set. Write 1 to every bit of
INT_STAT of the sending core, which makes that core update the pin from
its own state. The bit must still be set. Then take the frame out of the
RX FIFO of the receiving core and clear its INT_STAT. The bit must be
clear.

Run it in both directions, so that each core is the one that holds the
interrupt once.

Signed-off-by: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
---
 tests/qtest/ctucan-test.c | 116 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 115 insertions(+), 1 deletion(-)

diff --git a/tests/qtest/ctucan-test.c b/tests/qtest/ctucan-test.c
index 5f24316fa0..364c684ae7 100644
--- a/tests/qtest/ctucan-test.c
+++ b/tests/qtest/ctucan-test.c
@@ -4,7 +4,8 @@
  * Both cores of the device are connected to one can-bus object, so core 0
  * sends and core 1 receives without a host CAN interface. The tests check
  * a plain transfer, a CAN FD transfer, the choice among several Ready TXT
- * buffers, the reuse of a TXT buffer and the RX FIFO when it gets full.
+ * buffers, the reuse of a TXT buffer, the RX FIFO when it gets full and
+ * the INTx pin that the two cores share.
  *
  * Copyright (c) 2026 Yashaswin Sharma Puranik
  *     <puranikyashaswinsharma@gmail.com>
@@ -18,6 +19,7 @@
 #include "libqtest.h"
 #include "libqos/pci.h"
 #include "libqos/pci-pc.h"
+#include "standard-headers/linux/pci_regs.h"
 
 /* The same guard as in hw/net/can/ctucan_core.h. */
 #if !HOST_BIG_ENDIAN
@@ -920,6 +922,114 @@ static void test_rx_fifo_three_words_free(void)
     ctucan_stop(&t);
 }
 
+/* Read INT_STAT of a core. */
+static union ctu_can_fd_int_stat ctucan_core_int_stat(CtuCanTest *t,
+                                                      int core)
+{
+    union ctu_can_fd_int_stat int_stat;
+
+    int_stat.u32 = ctucan_read(t, core, CTU_CAN_FD_INT_STAT);
+    return int_stat;
+}
+
+/* True while the INTx pin of the card is high (STATUS[Interrupt Status]). */
+static bool ctucan_intx_high(CtuCanTest *t)
+{
+    return qpci_config_readw(t->dev, PCI_STATUS) & PCI_STATUS_INTERRUPT;
+}
+
+/* Enable the RBNEI interrupt of a core (INT_ENA_SET has the INT_STAT bits). */
+static void ctucan_enable_rbnei(CtuCanTest *t, int core)
+{
+    union ctu_can_fd_int_stat rbnei;
+
+    rbnei.u32 = 0;
+    rbnei.s.rbnei = 1;
+    ctucan_write(t, core, CTU_CAN_FD_INT_ENA_SET, rbnei.u32);
+}
+
+/* Write 1 to every INT_STAT bit of a core, which clears the bits. */
+static void ctucan_clear_int_stat(CtuCanTest *t, int core)
+{
+    ctucan_write(t, core, CTU_CAN_FD_INT_STAT, CTUCAN_INT_ALL);
+}
+
+/* Send an empty frame from TXT buffer 0 of core "from". */
+static void ctucan_send_empty_frame(CtuCanTest *t, int from)
+{
+    union ctu_can_fd_tx_command cmd;
+    union ctu_can_fd_frame_form_w form;
+    union ctu_can_fd_identifier_w ident;
+    uint32_t base = ctucan_txbuf_base(0);
+
+    form.u32 = 0;
+    ident.u32 = 0;
+    ident.s.identifier_base = CTUCAN_ID_BASE;
+    ctucan_write(t, from, base + CTU_CAN_FD_FRAME_FORM_W, form.u32);
+    ctucan_write(t, from, base + CTU_CAN_FD_IDENTIFIER_W, ident.u32);
+
+    cmd.u32 = 0;
+    cmd.s.txb1 = 1;
+    cmd.s.txcr = 1;
+    ctucan_write(t, from, CTU_CAN_FD_TX_COMMAND, cmd.u32);
+}
+
+static CtuCanPoll ctucan_core_has_rbnei(CtuCanTest *t, unsigned core)
+{
+    return ctucan_core_int_stat(t, core).s.rbnei ? CTUCAN_DONE
+                                                 : CTUCAN_PENDING;
+}
+
+/*
+ * The two cores share one INTx pin, and the card raises it while any core
+ * has an enabled bit set in INT_STAT. Core "from" sends a frame to core
+ * "to". Then "to" holds RBNEI and "from" holds no enabled bit. A write to
+ * INT_STAT of "from" makes it update the pin from its own state, and that
+ * must not lower the pin while "to" still holds RBNEI.
+ */
+static void ctucan_test_shared_intx(int from, int to)
+{
+    CtuCanTest t;
+    unsigned i;
+
+    ctucan_start(&t);
+    g_assert_false(ctucan_intx_high(&t));
+    ctucan_enable_rbnei(&t, from);
+    ctucan_enable_rbnei(&t, to);
+
+    ctucan_send_empty_frame(&t, from);
+    ctucan_assert_wait(ctucan_wait(&t, ctucan_core_has_rbnei, to, 1),
+                       "RBNEI of core %d", to);
+    g_assert_cmpuint(ctucan_core_int_stat(&t, from).s.rbnei, ==, 0);
+    g_assert_true(ctucan_intx_high(&t));
+
+    ctucan_clear_int_stat(&t, from);
+    g_assert_cmpuint(ctucan_core_int_stat(&t, to).s.rbnei, ==, 1);
+    g_assert_true(ctucan_intx_high(&t));
+
+    /* Take the frame out of the RX FIFO of "to". Now nothing is pending. */
+    for (i = 0; i < CTUCAN_EMPTY_FRAME_WORDS; i++) {
+        ctucan_read(&t, to, CTU_CAN_FD_RX_DATA);
+    }
+    ctucan_clear_int_stat(&t, to);
+    g_assert_cmpuint(ctucan_core_int_stat(&t, to).s.rbnei, ==, 0);
+    g_assert_false(ctucan_intx_high(&t));
+
+    ctucan_stop(&t);
+}
+
+/* Core 1 holds the interrupt and core 0 updates the pin. */
+static void test_shared_intx_core1_pending(void)
+{
+    ctucan_test_shared_intx(CTUCAN_TX_CORE, CTUCAN_RX_CORE);
+}
+
+/* Core 0 holds the interrupt and core 1 updates the pin. */
+static void test_shared_intx_core0_pending(void)
+{
+    ctucan_test_shared_intx(CTUCAN_RX_CORE, CTUCAN_TX_CORE);
+}
+
 int main(int argc, char **argv)
 {
     g_test_init(&argc, &argv, NULL);
@@ -943,6 +1053,10 @@ int main(int argc, char **argv)
                    test_rx_fifo_full_level);
     qtest_add_func("/net/ctucan/rx_fifo_three_words_free",
                    test_rx_fifo_three_words_free);
+    qtest_add_func("/net/ctucan/shared_intx_core1_pending",
+                   test_shared_intx_core1_pending);
+    qtest_add_func("/net/ctucan/shared_intx_core0_pending",
+                   test_shared_intx_core0_pending);
 
     return g_test_run();
 }
-- 
2.56.1


