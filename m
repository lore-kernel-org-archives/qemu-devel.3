Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EE3606A32A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fel.cvut.cz header.i=@fel.cvut.cz header.a=rsa-sha256 header.s=felmail header.b=R0xEW3wJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY20I-0008A4-Gm; Mon, 30 Nov 2026 09:05:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pisa@fel.cvut.cz>) id 1xY20E-00089C-EQ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:05:10 -0500
Received: from smtpx.feld.cvut.cz ([147.32.210.153] helo=smtpx.fel.cvut.cz)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <pisa@fel.cvut.cz>) id 1xY20A-0007m9-Np
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:05:10 -0500
Received: from localhost (unknown [192.168.200.27])
 by smtpx.fel.cvut.cz (Postfix) with ESMTP id 428B3FFE8;
 Mon, 30 Nov 2026 15:05:03 +0100 (CET)
X-Virus-Scanned: IMAP STYX AMAVIS
Received: from smtpx.fel.cvut.cz ([192.168.200.2])
 by localhost (cerokez-250.feld.cvut.cz [192.168.200.27]) (amavis, port 10060)
 with ESMTP id d-nRqaJuUP20; Mon, 30 Nov 2026 15:05:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fel.cvut.cz;
 s=felmail; t=1796047305;
 bh=M89u36tC8JRsdO1T5oQI08w4Y4KFdWZW3QsJaJDAZvo=;
 h=From:To:Subject:Date:Cc:References:In-Reply-To:From;
 b=R0xEW3wJF6uaY5z0OD9ceLI+AbeebWuOwuepgMLLmTp5fCoKEADP5R634uRVUq49Q
 5C4TPG8ubFp7OD/lC0Gf/ta4bluimONlmk4PPnfi3kdCkl8rlfSefMGm/E1tvbWIdE
 6/KDkprDoPWcOsCU3AYg3F8spMvVYF8N7dtEyBvnFxE5XvK2ORlEOHzk307hchORhE
 oeiRgXvqrwSK3BHQ0Slxtrw/xFr+Xe57VUU9tjndZ7yR8ShBVDVLM0X1ZHgUm7KTfk
 8MW0236HinaVv9e7WC1i1KuSq8sXBgSYvfK3deD7liAG7LB1S1Wrq8dI+IGCY3zQrn
 QfkkgMRX8UZCA==
Received: from baree.pikron.com (static-84-242-78-234.bb.vodafone.cz
 [84.242.78.234])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pisa)
 by smtpx.fel.cvut.cz (Postfix) with ESMTPSA id 11E1120205;
 Mon, 30 Nov 2026 15:01:44 +0100 (CET)
From: Pavel Pisa <pisa@fel.cvut.cz>
To: qemu-devel@nongnu.org
Subject: Re: [PATCH v3 2/2] tests/qtest: add a test for the CTU CAN FD PCI
 device
Date: Mon, 30 Nov 2026 15:01:44 +0100
User-Agent: KMail/1.9.10
Cc: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>,
 Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>,
 Jiri Novak <jnovak@fel.cvut.cz>,
 Jan Charvat <jancharvat.charvat@gmail.com>,
 Michal Lenc <michallenc7@gmail.com>, Ondrej Ille <ondrej.ille@gmail.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
References: <20261130111155.17021-1-puranikyashaswinsharma@gmail.com>
 <20261130111155.17021-3-puranikyashaswinsharma@gmail.com>
In-Reply-To: <20261130111155.17021-3-puranikyashaswinsharma@gmail.com>
X-KMail-QuotePrefix: > 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <202611301501.44170.pisa@fel.cvut.cz>
Received-SPF: pass client-ip=147.32.210.153; envelope-from=pisa@fel.cvut.cz;
 helo=smtpx.fel.cvut.cz
X-Spam_score_int: -59
X-Spam_score: -6.0
X-Spam_bar: ------
X-Spam_report: (-6.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, NICE_REPLY_A=-1.724,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Yashaswin Sharma Puranik,

thanks for update


On Monday 30 of November 2026 12:11:55 Yashaswin Sharma Puranik wrote:
> There is no qtest for the CTU CAN FD model yet. Add one that uses the
> two cores of one ctucan_pci device. Both cores are connected to the
> same can-bus object, so core 0 sends and core 1 receives, and no host
> CAN interface is needed. All register accesses are 32 bits wide.
>
> The first test sends one frame with an extended identifier and 8 data
> bytes and checks it on the receiving core. The other tests fill all
> four TXT buffers and make some of them Ready with one TX_COMMAND write,
> so that all of them are Ready when the core picks the first frame.
> They check the order in which the frames arrive:
>
>   one Ready buffer with priority 0
>   four Ready buffers, all with priority 0
>   four Ready buffers with priorities 1, 4, 7 and 2
>   four Ready buffers with priorities 3, 7, 3 and 0
>
> The expected order follows the datasheet (section 2.9). The Ready
> buffer with the highest priority goes first. Of two buffers with equal
> priority, the one with the lower index goes first. A buffer with
> priority 0 is sent as well.
>
> The three tests with a priority 0 buffer pass only with the fix
> "hw/net/can/ctucan: send a Ready TXT buffer that has priority 0".
>
> Signed-off-by: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>

Tested-by: Pavel Pisa <pisa@fel.cvut.cz>
Acked-by: Pavel Pisa <pisa@fel.cvut.cz>

In general I agree that tests should be added and proposed code
checks for possible regressions. But on the other hand, when
CAN subsystem mode is extended to emulate message bus traversal
time then these tests would fail because they expect that TXT_RDY
(pending transmition) buffer state is newer seen by user
because the TX buffer is immediately marked as TXT_TOK.
So I would propose to add at least some warning into the
code locations which would need to be updated when the
emulation is enhanced to behave more close to the real device.
In a longer time it would be ideal to add there some solution
to wait for TX or RX interrupts (with some timeout) before
state testing. I have not checked how is that done in QEMU
tests yet. The problematic places marked inline

> ---
> v3: New patch.
>
> Run on master 9751c6235807 with the x86_64 target:
>
>   without 1/2:  tx_rx_basic and tx_prio_order pass.
>                 tx_prio0_single, tx_prio0_index_order and
>                 tx_prio_order_with_prio0 fail. TX_FR_CTR reads 0, 0 and 3
>                 where 1, 4 and 4 frames are Ready.
>   with 1/2:     all five tests pass.
>
>  MAINTAINERS               |   1 +
>  tests/qtest/ctucan-test.c | 354 ++++++++++++++++++++++++++++++++++++++
>  tests/qtest/meson.build   |   1 +
>  3 files changed, 356 insertions(+)
>  create mode 100644 tests/qtest/ctucan-test.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 9e001a8..4c3aa4f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3118,6 +3118,7 @@ F: net/can/*
>  F: hw/net/can/*
>  F: include/net/can_*.h
>  F: docs/system/devices/can.rst
> +F: tests/qtest/ctucan-test.c
>
>  OpenPIC interrupt controller
>  M: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
> diff --git a/tests/qtest/ctucan-test.c b/tests/qtest/ctucan-test.c
> new file mode 100644
> index 0000000..c7e3915
> --- /dev/null
> +++ b/tests/qtest/ctucan-test.c
> @@ -0,0 +1,354 @@
> +/*
> + * QTest testcase for the CTU CAN FD PCI device (ctucan_pci)
> + *
> + * Both cores of the device are connected to one can-bus object, so core 0
> + * sends and core 1 receives without a host CAN interface. The tests check
> + * a plain transfer and the choice among several Ready TXT buffers: the
> + * highest priority goes first, a buffer with priority 0 is sent as well,
> + * and buffers of equal priority go out in the order of their index.
> + *
> + * Copyright (c) 2026 Yashaswin Sharma Puranik
> + *     <puranikyashaswinsharma@gmail.com>
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "qemu/bitops.h"
> +#include "libqtest.h"
> +#include "libqos/pci.h"
> +#include "libqos/pci-pc.h"
> +
> +/* The same guard as in hw/net/can/ctucan_core.h. */
> +#if !HOST_BIG_ENDIAN
> +#define __LITTLE_ENDIAN_BITFIELD 1
> +#endif
> +#include "hw/net/can/ctu_can_fd_frame.h"
> +#include "hw/net/can/ctu_can_fd_regs.h"
> +
> +/*
> + * The bus id must differ from the link names "canbus0" and "canbus1",
> + * else QEMU cannot resolve the second link without ambiguity.
> + */
> +#define CTUCAN_QEMU_ARGS        "-object can-bus,id=qcan0 "             \
> +                                "-device ctucan_pci,addr=04.0,"         \
> +                                "canbus0=qcan0,canbus1=qcan0"
> +
> +/* Slot of the device and the BAR that holds the cores (ctucan_pci.c). */
> +#define CTUCAN_DEVFN            QPCI_DEVFN(4, 0)
> +#define CTUCAN_CORES_BAR        1
> +/* Distance between two cores inside that BAR (CTUCAN_PCI_BYTES_PER_CORE).
> */ +#define CTUCAN_CORE_SPAN        0x4000
> +
> +#define CTUCAN_TX_CORE          0
> +#define CTUCAN_RX_CORE          1
> +
> +#define CTUCAN_TXBUF_NUM        4
> +#define CTUCAN_TXBUF_SPAN       (CTU_CAN_FD_TXTB2_DATA_1 - \
> +                                 CTU_CAN_FD_TXTB1_DATA_1)
> +
> +/* The frame sent from TXT buffer n has the standard identifier ID_BASE +
> n. */ +#define CTUCAN_ID_BASE          0x100
> +
> +/* RWCNT does not count FRAME_FORM_W: identifier and two timestamps. */
> +#define CTUCAN_EMPTY_FRAME_RWCNT 3
> +
> +typedef struct CtuCanTest {
> +    QTestState *qts;
> +    QPCIBus *pcibus;
> +    QPCIDevice *dev;
> +    QPCIBar bar;
> +} CtuCanTest;
> +
> +static uint32_t ctucan_read(CtuCanTest *t, int core, uint32_t reg)
> +{
> +    return qpci_io_readl(t->dev, t->bar, core * CTUCAN_CORE_SPAN + reg);
> +}
> +
> +static void ctucan_write(CtuCanTest *t, int core, uint32_t reg, uint32_t
> val) +{
> +    qpci_io_writel(t->dev, t->bar, core * CTUCAN_CORE_SPAN + reg, val);
> +}
> +
> +static void ctucan_enable_core(CtuCanTest *t, int core)
> +{
> +    union ctu_can_fd_mode_settings mode;
> +
> +    /* A core that is not enabled drops every frame from the bus. */
> +    mode.u32 = 0;
> +    mode.s.fde = 1;
> +    mode.s.ena = 1;
> +    ctucan_write(t, core, CTU_CAN_FD_MODE, mode.u32);
> +}
> +
> +static void ctucan_start(CtuCanTest *t)
> +{
> +    union ctu_can_fd_device_id_version idver;
> +
> +    t->qts = qtest_init(CTUCAN_QEMU_ARGS);
> +    t->pcibus = qpci_new_pc(t->qts, NULL);
> +    t->dev = qpci_device_find(t->pcibus, CTUCAN_DEVFN);
> +    g_assert_nonnull(t->dev);
> +    qpci_device_enable(t->dev);
> +    t->bar = qpci_iomap(t->dev, CTUCAN_CORES_BAR, NULL);
> +
> +    idver.u32 = ctucan_read(t, CTUCAN_TX_CORE, CTU_CAN_FD_DEVICE_ID);
> +    g_assert_cmphex(idver.s.device_id, ==, CTU_CAN_FD_ID);
> +
> +    ctucan_enable_core(t, CTUCAN_TX_CORE);
> +    ctucan_enable_core(t, CTUCAN_RX_CORE);
> +}
> +
> +static void ctucan_stop(CtuCanTest *t)
> +{
> +    g_free(t->dev);
> +    qpci_free_pc(t->pcibus);
> +    qtest_quit(t->qts);
> +}
> +
> +static uint32_t ctucan_txbuf_base(unsigned buf)
> +{
> +    return CTU_CAN_FD_TXTB1_DATA_1 + buf * CTUCAN_TXBUF_SPAN;
> +}
> +
> +/* Write an empty standard frame with identifier ID_BASE + buf into a
> buffer. */ +static void ctucan_fill_txbuf(CtuCanTest *t, unsigned buf)
> +{
> +    union ctu_can_fd_frame_form_w form;
> +    union ctu_can_fd_identifier_w ident;
> +    uint32_t base = ctucan_txbuf_base(buf);
> +
> +    form.u32 = 0;
> +    form.s.dlc = 0;
> +    form.s.rwcnt = CTUCAN_EMPTY_FRAME_RWCNT;
> +    ident.u32 = 0;
> +    ident.s.identifier_base = CTUCAN_ID_BASE + buf;
> +
> +    ctucan_write(t, CTUCAN_TX_CORE, base + CTU_CAN_FD_FRAME_FORM_W,
> form.u32); +    ctucan_write(t, CTUCAN_TX_CORE, base +
> CTU_CAN_FD_IDENTIFIER_W, +                 ident.u32);
> +}
> +
> +/* prio[n] is the priority of TXT buffer n (TXTnP, a higher value wins).
> */ +static void ctucan_set_priorities(CtuCanTest *t, const unsigned *prio)
> +{
> +    union ctu_can_fd_tx_priority p;
> +
> +    p.u32 = 0;
> +    p.s.txt1p = prio[0];
> +    p.s.txt2p = prio[1];
> +    p.s.txt3p = prio[2];
> +    p.s.txt4p = prio[3];
> +    ctucan_write(t, CTUCAN_TX_CORE, CTU_CAN_FD_TX_PRIORITY, p.u32);
> +}
> +
> +/*
> + * Set the buffers in "mask" (bit n is buffer n) to Ready with one write,
> + * so that all of them are Ready when the core picks the first one.
> + * The model sends all Ready buffers inside that write.
There should be ramark that is is simplification of the current model
and that real device needs time to transfer the message over the bus
> + */
> +static void ctucan_make_ready(CtuCanTest *t, unsigned mask)
> +{
> +    union ctu_can_fd_tx_command cmd;
> +    union ctu_can_fd_tx_command first;
> +    unsigned i;
> +
> +    cmd.u32 = 0;
> +    cmd.s.txcr = 1;
> +    first.u32 = 0;
> +    first.s.txb1 = 1;
> +    for (i = 0; i < CTUCAN_TXBUF_NUM; i++) {
> +        if (mask & (1u << i)) {
> +            cmd.u32 |= first.u32 << i;
> +        }
> +    }
> +    ctucan_write(t, CTUCAN_TX_CORE, CTU_CAN_FD_TX_COMMAND, cmd.u32);
> +}
> +
> +/* The four bits of buffer n in TX_STATUS (TX1S to TX4S). */
> +static unsigned ctucan_txbuf_state(CtuCanTest *t, unsigned buf)
> +{
> +    uint32_t status = ctucan_read(t, CTUCAN_TX_CORE,
> CTU_CAN_FD_TX_STATUS); +
> +    return extract32(status, buf * 4, 4);
> +}
> +
> +static unsigned ctucan_rx_frame_count(CtuCanTest *t)
> +{
> +    union ctu_can_fd_rx_status_rx_settings rx;
> +
> +    rx.u32 = ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_STATUS);
> +    return rx.s.rxfrc;
> +}
> +
> +/* Take one empty frame out of the RX FIFO of core 1, return its id. */
> +static unsigned ctucan_pop_empty_frame(CtuCanTest *t)
> +{
> +    union ctu_can_fd_frame_form_w form;
> +    union ctu_can_fd_identifier_w ident;
> +    unsigned i;
> +
> +    form.u32 = ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
> +    ident.u32 = ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
> +    g_assert_cmpuint(form.s.dlc, ==, 0);
> +    g_assert_cmpuint(form.s.rwcnt, ==, CTUCAN_EMPTY_FRAME_RWCNT);
> +    g_assert_cmpuint(form.s.ide, ==, 0);
> +
> +    /* The rest of the frame: the two timestamp words. */
> +    for (i = 0; i < form.s.rwcnt - 1; i++) {
> +        ctucan_read(t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
> +    }
> +    return ident.s.identifier_base;
> +}
> +
> +/*
> + * Fill all four TXT buffers, set their priorities, make the buffers in
> + * "mask" Ready at once, and check that core 1 received exactly "count"
> + * frames from the buffers listed in "order", in that order.
> + */
> +static void ctucan_test_order(const unsigned *prio, unsigned mask,
> +                              const unsigned *order, unsigned count)
> +{
> +    CtuCanTest t;
> +    unsigned i;
> +
> +    ctucan_start(&t);
> +    for (i = 0; i < CTUCAN_TXBUF_NUM; i++) {
> +        ctucan_fill_txbuf(&t, i);
> +    }
> +    ctucan_set_priorities(&t, prio);
> +    ctucan_make_ready(&t, mask);
> +

There should be wait for RX interupt or corresponding INT_STAT
bit RBNEI with some timeout. It is necessary to provide
clocks or time advance to the QEMU mode over this time.

> +    /* Every Ready buffer was sent and is now TX OK. */
> +    g_assert_cmpuint(ctucan_read(&t, CTUCAN_TX_CORE,
> CTU_CAN_FD_TX_FR_CTR), +                     ==, count);
> +    for (i = 0; i < CTUCAN_TXBUF_NUM; i++) {

There should be another check if the value of the buffer
is TXT_RDY then there should be again some wait and push
of the clock, time advance in QEMU with timeout to wait
for TXT_TOK

I suggest to document the problem there by some comment.

> +        if (mask & (1u << i)) {
> +            g_assert_cmpuint(ctucan_txbuf_state(&t, i), ==, TXT_TOK);
> +        }
> +    }
> +
> +    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, count);
> +    g_assert_cmpuint(ctucan_read(&t, CTUCAN_RX_CORE,
> CTU_CAN_FD_RX_FR_CTR), +                     ==, count);
> +    for (i = 0; i < count; i++) {
> +        g_assert_cmphex(ctucan_pop_empty_frame(&t), ==,
> +                        CTUCAN_ID_BASE + order[i]);
> +    }
> +    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, 0);
> +
> +    ctucan_stop(&t);
> +}
> +
> +/* One frame with an extended identifier and 8 data bytes, core 0 to 1. */
> +static void test_tx_rx_basic(void)
> +{
> +    const unsigned prio[] = { 1, 0, 0, 0 };
> +    const uint32_t data[] = { 0x44332211, 0x88776655 };
> +    union ctu_can_fd_frame_form_w form;
> +    union ctu_can_fd_identifier_w ident;
> +    uint32_t base = ctucan_txbuf_base(0);
> +    CtuCanTest t;
> +    unsigned i;
> +
> +    ctucan_start(&t);
> +
> +    form.u32 = 0;
> +    form.s.dlc = 8;
> +    form.s.ide = 1;
> +    form.s.rwcnt = 5;
> +    ident.u32 = 0;
> +    ident.s.identifier_base = 0x123;
> +    ident.s.identifier_ext = 0x2345;
> +    ctucan_write(&t, CTUCAN_TX_CORE, base + CTU_CAN_FD_FRAME_FORM_W,
> +                 form.u32);
> +    ctucan_write(&t, CTUCAN_TX_CORE, base + CTU_CAN_FD_IDENTIFIER_W,
> +                 ident.u32);
> +    for (i = 0; i < ARRAY_SIZE(data); i++) {
> +        ctucan_write(&t, CTUCAN_TX_CORE,
> +                     base + CTU_CAN_FD_DATA_1_4_W + i * 4, data[i]);
> +    }
> +
> +    /* TXT1P = 1 is the reset value given in the datasheet. */
> +    ctucan_set_priorities(&t, prio);
> +    ctucan_make_ready(&t, 1u << 0);
> +

Again some mechanism to wait for finis of the data transfer
would be required there when model is more close to the reality.

I suggest to document the problem there by some comment.

> +    g_assert_cmpuint(ctucan_read(&t, CTUCAN_TX_CORE,
> CTU_CAN_FD_TX_FR_CTR), +                     ==, 1);
> +    g_assert_cmpuint(ctucan_txbuf_state(&t, 0), ==, TXT_TOK);
> +    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, 1);
> +
> +    form.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
> +    g_assert_cmpuint(form.s.dlc, ==, 8);
> +    g_assert_cmpuint(form.s.ide, ==, 1);
> +    g_assert_cmpuint(form.s.fdf, ==, 0);
> +    g_assert_cmpuint(form.s.rwcnt, ==, 5);
> +    ident.u32 = ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
> +    g_assert_cmphex(ident.s.identifier_base, ==, 0x123);
> +    g_assert_cmphex(ident.s.identifier_ext, ==, 0x2345);
> +
> +    /* Skip the two timestamp words, then compare the data. */
> +    ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
> +    ctucan_read(&t, CTUCAN_RX_CORE, CTU_CAN_FD_RX_DATA);
> +    for (i = 0; i < ARRAY_SIZE(data); i++) {
> +        g_assert_cmphex(ctucan_read(&t, CTUCAN_RX_CORE,
> CTU_CAN_FD_RX_DATA), +                        ==, data[i]);
> +    }
> +    g_assert_cmpuint(ctucan_rx_frame_count(&t), ==, 0);
> +
> +    ctucan_stop(&t);
> +}
> +
> +/* One Ready buffer with priority 0 is sent. */
> +static void test_prio0_single(void)
> +{
> +    const unsigned prio[] = { 0, 0, 0, 0 };
> +    const unsigned order[] = { 1 };
> +
> +    ctucan_test_order(prio, 1u << 1, order, ARRAY_SIZE(order));
> +}
> +
> +/* All four buffers Ready with priority 0: they go in the order of index.
> */ +static void test_prio0_index_order(void)
> +{
> +    const unsigned prio[] = { 0, 0, 0, 0 };
> +    const unsigned order[] = { 0, 1, 2, 3 };
> +
> +    ctucan_test_order(prio, 0xf, order, ARRAY_SIZE(order));
> +}
> +
> +/* All four buffers Ready with different priorities: the highest first. */
> +static void test_prio_order(void)
> +{
> +    const unsigned prio[] = { 1, 4, 7, 2 };
> +    const unsigned order[] = { 2, 1, 3, 0 };
> +
> +    ctucan_test_order(prio, 0xf, order, ARRAY_SIZE(order));
> +}
> +
> +/*
> + * All four buffers Ready with priorities 3, 7, 3 and 0: the 7 goes first,
> + * then the two buffers with priority 3 by index, then the 0.
> + */
> +static void test_prio_order_with_prio0(void)
> +{
> +    const unsigned prio[] = { 3, 7, 3, 0 };
> +    const unsigned order[] = { 1, 0, 2, 3 };
> +
> +    ctucan_test_order(prio, 0xf, order, ARRAY_SIZE(order));
> +}
> +
> +int main(int argc, char **argv)
> +{
> +    g_test_init(&argc, &argv, NULL);
> +
> +    qtest_add_func("/net/ctucan/tx_rx_basic", test_tx_rx_basic);
> +    qtest_add_func("/net/ctucan/tx_prio0_single", test_prio0_single);
> +    qtest_add_func("/net/ctucan/tx_prio0_index_order",
> +                   test_prio0_index_order);
> +    qtest_add_func("/net/ctucan/tx_prio_order", test_prio_order);
> +    qtest_add_func("/net/ctucan/tx_prio_order_with_prio0",
> +                   test_prio_order_with_prio0);
> +
> +    return g_test_run();
> +}
> diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
> index 6e2938d..5089341 100644
> --- a/tests/qtest/meson.build
> +++ b/tests/qtest/meson.build
> @@ -96,6 +96,7 @@ qtests_i386 = \
>    (config_all_devices.has_key('CONFIG_TPM_TIS_ISA') ? ['tpm-tis-test'] :
> []) +              \ (config_all_devices.has_key('CONFIG_TPM_TIS_ISA') ?
> ['tpm-tis-swtpm-test'] : []) +        \
> (config_all_devices.has_key('CONFIG_RTL8139_PCI') ? ['rtl8139-test'] : [])
> +              \ +  (config_all_devices.has_key('CONFIG_CAN_CTUCANFD_PCI')
> ? ['ctucan-test'] : []) +          \
> (config_all_devices.has_key('CONFIG_E1000E_PCI_EXPRESS') ?
> ['fuzz-e1000e-test'] : []) +   \
> (config_all_devices.has_key('CONFIG_MEGASAS_SCSI_PCI') ?
> ['fuzz-megasas-test'] : []) +    \
> (config_all_devices.has_key('CONFIG_LSI_SCSI_PCI') ?
> ['fuzz-lsi53c895a-test'] : []) +     \


-- 

                Pavel Pisa
    phone:      +420 603531357
    e-mail:     pisa@cmp.felk.cvut.cz
    Department of Control Engineering FEE CVUT
    Karlovo namesti 13, 121 35, Prague 2
    university: http://control.fel.cvut.cz/
    personal:   http://cmp.felk.cvut.cz/~pisa
    social:     https://social.kernel.org/ppisa
    projects:   https://www.openhub.net/accounts/ppisa
    CAN related:http://canbus.pages.fel.cvut.cz/
    RISC-V education: https://comparch.edu.cvut.cz/
    Open Technologies Research Education and Exchange Services
    https://gitlab.fel.cvut.cz/otrees/org/-/wikis/home

