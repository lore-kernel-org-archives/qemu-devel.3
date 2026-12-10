Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237E5606A325
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fq8TZ6R8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdfS-0006gD-GZ; Thu, 10 Dec 2026 07:54:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfO-0006fR-NT
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:54:34 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfM-0000ZP-Ph
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:54:34 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-386bd881d39so4135080eec.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796907271; x=1797512071; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zreFqvVmEM0/xRlX+EL+4GLLqLq1APR1aQAgZ145/M8=;
 b=Fq8TZ6R8L8SgH6mz+D7IpksTvN5Bz/yLggzjntsB3RdBaxIAtM/H7FTmZPyVCcfYed
 mvIxI9t/eBVkKAwKDryN/Kn435MS3goYaj4+8eap3nRYP3XppqG1/B+vdQdoEycBpWie
 btwnWfzNuiKl66PodTjGHoBtl3CJNxMb4IIb0fZ6Mh5SRy/rBoMRk3xYu25rIGblO1ob
 ICPVGC7ZXlf5d4cRvMAsrQP0g38vSosOEgMaR9drI2tuF9yd/QWisLTl/zi9PtqcDDKm
 TfBnTkxKouqZ4bdyCvMBoDi/GlKBBvZmGL9znvtWyme2Iz6yzpmks4HU3gDnH3KdJG+4
 0NPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796907271; x=1797512071;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zreFqvVmEM0/xRlX+EL+4GLLqLq1APR1aQAgZ145/M8=;
 b=q4cEhEs/SVZ9eTzYlWLcWEjL+Kyvel26JDJjmQtYUv3z0q2wCD4vNaEXA3E8RGBIEL
 NQd7zQmw3eZwum7piObk+LEUJ6eoLRBx87b/JKpukes2c8UOWkd9Hvc27XSzpM+3c9kh
 E7L0bTOr+8fBV7bZKPTmr93zLKRgMPiJoV6fPn7T+nZqjgvUu/py9GAbYJshG61qEfYo
 thitDZJJyw/H43fxJ55zu/0mvVeRjx1QUeJbzhusLfSPhRQTqjRKgYus5+UFue5FZCxy
 9BlM73LxqGo8HZrLWkpRynsD3vFFN3r8CW6lILJezmUcIu8Gj3EzurL3uYrGux6lE9gT
 UvAg==
X-Gm-Message-State: AB4q+uFHGmJjFpqdO46X4EZWz2+KVxZHqwxbTelUN97j9HYi+i+wuGGk
 u0IunkXkGyp8eRNIdPxbng3c4nBVOCRjLhyUGCA5ywctD6RyvcE20HGH9uLwWwTI
X-Gm-Gg: AZFdTZdIOJSvsm5RkwbQl4J6ka5TrLbv8uE4Ybgn4l2PwVSv6kZG1sX6qHAapQCvLOp
 Zy4oFQvgQHT0VmS06P2rhRDjcZ1nYI4ex0LkR1O65NXBtO6YCxcJEBCGH5RWe7uvs9Nwa+spd6o
 5BW9QoFygf24P0mEK/kFyR2CrwnAPj3UCEn+/iL0RzHgoEftwbRCsYBYK6GXZVAOAG+npLVHl3c
 MWdAgzLsObsxNZaN056qScwglB561hbTZiRgaFvfSlfjtKzaTZqUCNHPeyZ8JXoervhgfvAl9td
 O6djujA/09qi1DVc3v+7bQLL8W3IF0stikaPnR4oHQ0g24x1/+wVGWVjPAR3TpJNyutdsPlCMgO
 fnhd61+NQZrXLFE0eAJC3JQRF0aU+VlcmM4JHKFN1fmN0vdv3IJ6HorPs3v5CUuW1m9PSlVa7Vc
 xzvfVR5HFStsuFyglCo4m8r9B8mikISxfyLxRVleNxSPhaiKOZiGFYuBl9pNGVoZtRluDnmIkmN
 z0ioxHzcHgHLfR/VeY8dtYA1Mu/CcWSQgFn5YmV38guNNXCB8eBbtppRIwDxxscCP3wTeFjbubk
 4g0vFr923L/yHKaUOeA4IIXNJ2dEwJIjMNCAUpcRJeCtv7b9DcY1r8LHJD03zXOjA0xl8KHbV4j
 HtrbTan6Tc9YdvIYz6hrBRmj6enJbWaYElIr2zhqAZFT16Gk/0eX9aOO9UvR4Rl+53zki3WEvxz
 +KJfnY1Q5prJuxZPlGfPRKtG2VDXbNB2Enj6ccDGCl5mVTqqWCrhO9FQxxBXwr2huN/3ra5W5T3
 L85EO0UjFe4PVHtGjWlBTgH
X-Received: by 2002:a05:693c:310a:b0:386:a915:8b97 with SMTP id
 5a478bee46e88-389bc59b3ddmr8600662eec.27.1796907270661; 
 Thu, 10 Dec 2026 04:54:30 -0800 (PST)
Received: from localhost.localdomain ([2405:201:c40a:d06d:1455:d45:64e8:2744])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23c2fsm20404220eec.7.2026.12.10.04.54.26
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:54:30 -0800 (PST)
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
Subject: [PATCH v5 4/4] hw/net/can/ctucan: count a frame dropped on RX overrun
 and set RXI
Date: Thu, 10 Dec 2026 18:24:07 +0530
Message-ID: <20261210125407.8581-5-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210125407.8581-1-puranikyashaswinsharma@gmail.com>
References: <20261210125407.8581-1-puranikyashaswinsharma@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dy1-x1336.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CTU CAN FD datasheet (v2.7.0) says in section 2.12.1: "When CTU CAN
FD receives CAN frame successfully (no error frame until one bit before
the end of EOF), it generates RX interrupt (INT_STAT[RXI])." Section
3.1.47 describes RX_FR_CTR_VAL as "Number of received frames by CTU CAN
FD." Section 2.10.5 says that on overrun the core "drops currently
received frame". The datasheet does not say in words whether such a
frame is counted or sets RXI. Both sentences above speak of the frame on
the bus, not of the RX buffer.

I read the RTL of CTU CAN FD
(https://github.com/Logic-Design-Services/CTU-CAN-FD) at tag v2.7,
commit b76a8888ecd10d2a1f38590eadfc8a3dc2394b48, and at tag v2.2, commit
cf6a3c19fd8198238b1f54ba6e9b63c8800f73fa, because the model reports core
version 2.2. There is no datasheet for 2.2, and as far as I read
doc/core/registerMap.lyx, it says nothing about overrun.

As far as I read the RTL, both RX_FR_CTR and RXI follow rec_valid of the
protocol control, which comes before the RX buffer. RX_FR_CTR increments
on it (can_core/bus_traffic_counters.vhd:246-247 at v2.7, :203-204 at
v2.2, with rec_valid wired in can_core/can_core.vhd:819 and :775). RXI
is set from it (interrupt_manager/int_manager.vhd:231 at both tags). The
comment in rx_buffer/rx_buffer.vhd:333-336 (v2.7) and :276-282 (v2.2)
says: "Note that "rec_valid" is not enough to indicate that frame was
sucesfully stored! If frame storing fails at some point due to lack of
memory in FIFO, Protocol control will still finish the frame and provide
"rec_valid"!"

The model returned from the overrun branch of ctucan_receive() with
only DOR and DOI set, so it neither counted the frame nor set RXI.
Increment RX_FR_CTR and set RXI in that branch.

I am not sure that this is the intent of the authors of the core, so I
ask them to confirm it.

This patch also extends rx_fifo_full_overrun of the qtest. The test
clears INT_STAT[RXI] before the frame that does not fit, and checks
afterwards that RXI is set and that RX_FR_CTR counts the frame. Without
this patch the test fails at the check of RXI.

Fixes: aa406e8b7ecd ("hw/net/can: CTU CAN FD IP open hardware core emulation.")
Signed-off-by: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
---
 hw/net/can/ctucan_core.c  |  2 ++
 tests/qtest/ctucan-test.c | 13 +++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/hw/net/can/ctucan_core.c b/hw/net/can/ctucan_core.c
index 1bd82995a5..e010b896be 100644
--- a/hw/net/can/ctucan_core.c
+++ b/hw/net/can/ctucan_core.c
@@ -554,7 +554,9 @@ ssize_t ctucan_receive(CanBusClientState *client, const qemu_can_frame *frames,
     if (s->rx_cnt + ret > CTUCAN_RCV_BUF_LEN) { /* Data overrun. */
         s->status.s.dor = 1;
         int_stat.s.doi = 1;
+        int_stat.s.rxi = 1;
         s->int_stat.u32 |= int_stat.u32 & ~s->int_mask.u32;
+        s->rx_fr_ctr.s.rx_fr_ctr_val++;
         ctucan_update_irq(s);
         DPRINTF("Receive FIFO overrun\n");
         return ret;
diff --git a/tests/qtest/ctucan-test.c b/tests/qtest/ctucan-test.c
index 018f3c7bff..5f24316fa0 100644
--- a/tests/qtest/ctucan-test.c
+++ b/tests/qtest/ctucan-test.c
@@ -756,6 +756,12 @@ static void test_rx_fifo_full_overrun(void)
     g_assert_cmpuint(ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_FR_CTR),
                      ==, frames);
 
+    /* The latch of RXI holds an old frame. Clear it to see the next one. */
+    int_stat.u32 = 0;
+    int_stat.s.rxi = 1;
+    ctucan_write(&t, CTUCAN_RX_CORE, CTU_CAN_FD_INT_STAT, int_stat.u32);
+    g_assert_cmpuint(ctucan_rx_int_stat(&t).s.rxi, ==, 0);
+
     /*
      * One more frame does not fit. Buffer 0 is TX OK from its last frame,
      * so the wait for the receiver tells that the frame really arrived.
@@ -771,6 +777,13 @@ static void test_rx_fifo_full_overrun(void)
     g_assert_cmpuint(int_stat.s.doi, ==, 1);
     rx.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_STATUS);
     g_assert_cmpuint(rx.s.rxfrc, ==, frames);
+    /*
+     * The core received the frame on the bus, so it counts the frame and
+     * sets RXI (datasheet sections 2.12.1 and 3.1.47).
+     */
+    g_assert_cmpuint(int_stat.s.rxi, ==, 1);
+    g_assert_cmpuint(ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_FR_CTR),
+                     ==, frames + 1);
 
     /* Clearing the overrun flag does not touch the frames in the FIFO. */
     command.u32 = 0;
-- 
2.56.1


