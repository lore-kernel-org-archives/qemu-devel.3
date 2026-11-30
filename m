Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F37606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fel.cvut.cz header.i=@fel.cvut.cz header.a=rsa-sha256 header.s=felmail header.b=iuL8cnUG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3Fn-0002yJ-Rc; Mon, 30 Nov 2026 10:25:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pisa@fel.cvut.cz>) id 1xY3Fg-0002wc-Dn
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:25:13 -0500
Received: from smtpx.feld.cvut.cz ([147.32.210.153] helo=smtpx.fel.cvut.cz)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <pisa@fel.cvut.cz>) id 1xY3Fc-0001fe-73
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:25:11 -0500
Received: from localhost (unknown [192.168.200.27])
 by smtpx.fel.cvut.cz (Postfix) with ESMTP id 3009523036;
 Mon, 30 Nov 2026 16:25:03 +0100 (CET)
X-Virus-Scanned: IMAP STYX AMAVIS
Received: from smtpx.fel.cvut.cz ([192.168.200.2])
 by localhost (cerokez-250.feld.cvut.cz [192.168.200.27]) (amavis, port 10060)
 with ESMTP id HcOFn85XObbU; Mon, 30 Nov 2026 16:25:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fel.cvut.cz;
 s=felmail; t=1796052141;
 bh=fFYnzhCgaRW/PsSc67VCeLMGw1MqjNcncLIRgAssEvw=;
 h=From:To:Subject:Date:Cc:References:In-Reply-To:From;
 b=iuL8cnUGoWJ2gOiP6BB3L/iJUm7fVDOni9jVrm29FKL98Vk+qsbZyZJWWyTl8yz5b
 ZJvuh2EHmcW+0ceo7kQvWnmzDJ+2Wp2a82vJPiRjbH2osUm2TZmixz9n8qEip4s/xe
 rhlnxK70WGC9zFkxKVN4tx2P9APJ9oCeV6+wrribcRYXnwE3jYZaNoaai0sB3HnNjy
 u24CKCayx2X1K1dEa+s1ZrFq4e9/d2kpU8TaD03lNVj8F759Evc9gll1iaMwrG2nqM
 EKbTRbCWyGwNA6K3m/ZHpgXJoKEKtBZ0Owj4SxJknJSXt+OgZfrx/MNMqm2BVocct9
 gqqeXeknJoxuQ==
Received: from baree.pikron.com (static-84-242-78-234.bb.vodafone.cz
 [84.242.78.234])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pisa)
 by smtpx.fel.cvut.cz (Postfix) with ESMTPSA id 2DFD123030;
 Mon, 30 Nov 2026 16:22:21 +0100 (CET)
From: Pavel Pisa <pisa@fel.cvut.cz>
To: qemu-devel@nongnu.org
Subject: Re: [PATCH v2 2/2] tests/qtest: add SJA1000 receive FIFO coverage
Date: Mon, 30 Nov 2026 16:22:20 +0100
User-Agent: KMail/1.9.10
Cc: Haseeb Ashraf <haseebashraf091@gmail.com>,
 Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>,
 Haseeb Ashraf <haseeb.ashraf@siemens.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 "Philippe =?utf-8?q?Mathieu-Daud=C3=A9?=" <philmd@oss.qualcomm.com>
References: <20261125083350.331457-1-haseebashraf091@gmail.com>
 <20261125110202.471181-1-haseebashraf091@gmail.com>
 <20261125110202.471181-3-haseebashraf091@gmail.com>
In-Reply-To: <20261125110202.471181-3-haseebashraf091@gmail.com>
X-KMail-QuotePrefix: > 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <202611301622.20343.pisa@fel.cvut.cz>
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

Dear Haseeb Ashraf,

thanks for adding of the tests.

On Wednesday 25 of November 2026 12:02:02 Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
>
> Exercise RTR followed by data frames in PeliCAN standard and extended
> formats and in BasicCAN mode, plus hardware and software reset
> recovery.  The cases detect FIFO misalignment caused by storing
> nonexistent RTR payload bytes, and stale receive write pointers across
> reset.
>
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Tested-by: Pavel Pisa <pisa@fel.cvut.cz>
Acked-by: Pavel Pisa <pisa@fel.cvut.cz>

In general I agree that tests should be added and proposed code
checks for possible regressions. But on the other hand, when
CAN subsystem model is extended to emulate message bus traversal
time then these tests would fail because they expect that
frame is available imediately on the receiving side.

So I would propose to add at least some warning into the
code locations which would need to be updated when the
emulation is enhanced to behave more close to the real device.
In a longer time it would be ideal to add there some solution
to wait for TX or RX interrupts (with some timeout) before
state testing. I have not checked how is that done in QEMU
tests yet. The problematic place marked inline

I have send similar remark to the Yashaswin Sharma Puranik's
patch with testing for CTU CAN FD

[PATCH v3 2/2] tests/qtest: add a test for the CTU CAN FD PCI device

Side note, I need to do something with my e-mail listing in
the MAINTAINERS because delivery to pisa@cmp.felk.cvut.cz
is unreliable and the university proposed account pisa@fel.cvut.cz
will be switched to Microsoft Exchange forcibly soon most probably.
I have only my company address ppisa@pikron.com under my control
so may it be that I declare to our dean and rector that the forced
enforce use of Microsoft Exchange is a major obstacle to my work
and participation in open projects, and therefore I will continue
to conduct my activities, with which I want to promote our university,
through my company mailbox. I am not paid was never paid for my
QEMU work by our university if I do not account that the related
theses supervision is relate to my university teaching contract.
But I work on it mostly in my personal time, I have only partial
contract at the university and for example Mondays are not on
my university contract schedule during winter term.

> ---
>  MAINTAINERS                   |   1 +
>  tests/qtest/kvaser-pci-test.c | 258 ++++++++++++++++++++++++++++++++++
>  tests/qtest/meson.build       |   1 +
>  3 files changed, 258 insertions(+)
>  create mode 100644 tests/qtest/kvaser-pci-test.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 40bf63651c..31b8d06a1a 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3117,6 +3117,7 @@ F: net/can/*
>  F: hw/net/can/*
>  F: include/net/can_*.h
>  F: docs/system/devices/can.rst
> +F: tests/qtest/kvaser-pci-test.c
>
>  OpenPIC interrupt controller
>  M: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
> diff --git a/tests/qtest/kvaser-pci-test.c b/tests/qtest/kvaser-pci-test.c
> new file mode 100644
> index 0000000000..a29b64c361
> --- /dev/null
> +++ b/tests/qtest/kvaser-pci-test.c
> @@ -0,0 +1,258 @@
> +/*
> + * Kvaser PCI SJA1000 receive FIFO tests
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "libqtest.h"
> +#include "libqos/pci.h"
> +#include "libqos/pci-pc.h"
> +
> +typedef struct {
> +    QPCIDevice *dev;
> +    QPCIBar bar;
> +} Controller;
> +
> +static void write_reg(Controller *c, unsigned reg, uint8_t value)
> +{
> +    qpci_io_writeb(c->dev, c->bar, reg, value);
> +}
> +
> +static uint8_t read_reg(Controller *c, unsigned reg)
> +{
> +    return qpci_io_readb(c->dev, c->bar, reg);
> +}
> +
> +static void map_controller(Controller *c, QPCIBus *bus, int slot)
> +{
> +    c->dev = qpci_device_find(bus, QPCI_DEVFN(slot, 0));
> +    g_assert_nonnull(c->dev);
> +    qpci_device_enable(c->dev);
> +    c->bar = qpci_iomap(c->dev, 1, NULL);
> +}
> +
> +static void setup_controller(Controller *c, QPCIBus *bus, int slot)
> +{
> +    map_controller(c, bus, slot);
> +    write_reg(c, 31, 0x80);
> +    write_reg(c, 0, 0x09);
> +    for (int i = 20; i < 24; ++i) {
> +        write_reg(c, i, 0xff);
> +    }
> +    write_reg(c, 0, 0x08);
> +}
> +
> +static void setup_basic_controller(Controller *c, QPCIBus *bus, int slot)
> +{
> +    map_controller(c, bus, slot);
> +    write_reg(c, 31, 0);
> +    write_reg(c, 0, 0x01);
> +    write_reg(c, 4, 0);
> +    write_reg(c, 5, 0xff);
> +    write_reg(c, 0, 0);
> +}
> +
> +static void send_frame(Controller *c, bool extended, bool rtr,
> +                       unsigned dlc, uint32_t id)
> +{
> +    unsigned data_reg;
> +
> +    write_reg(c, 16, (extended ? 0x80 : 0) | (rtr ? 0x40 : 0) | dlc);
> +    if (extended) {
> +        write_reg(c, 17, id >> 21);
> +        write_reg(c, 18, id >> 13);
> +        write_reg(c, 19, id >> 5);
> +        write_reg(c, 20, id << 3);
> +        data_reg = 21;
> +    } else {
> +        write_reg(c, 17, id >> 3);
> +        write_reg(c, 18, id << 5);
> +        data_reg = 19;
> +    }
> +    for (unsigned i = 0; i < dlc; ++i) {
> +        write_reg(c, data_reg + i, 0xa0 + i);
> +    }
> +    write_reg(c, 1, 0x01);
> +}
> +
> +static void expect_frame(Controller *c, bool extended, bool rtr,
> +                         unsigned dlc, uint32_t id)
> +{
> +    uint32_t actual_id;
> +    unsigned data_reg;
> +

There should be at least remark that the test counts with
simplified model which does not notice that message is for
some time in transit on the bus.

The ideal solution in a future is to add there some
code which would run QEMU time advance and processing
and wait till the message is ready in a input buffer
with some timeout when the code fails.

> +    g_assert_cmphex(read_reg(c, 2) & 1, ==, 1);
> +    g_assert_cmphex(read_reg(c, 16), ==,
> +                    (extended ? 0x80 : 0) | (rtr ? 0x40 : 0) | dlc);
> +    if (extended) {
> +        actual_id = (uint32_t)read_reg(c, 17) << 21 |
> +                    (uint32_t)read_reg(c, 18) << 13 |
> +                    (uint32_t)read_reg(c, 19) << 5 |
> +                    read_reg(c, 20) >> 3;
> +        data_reg = 21;
> +    } else {
> +        actual_id = (uint32_t)read_reg(c, 17) << 3 | read_reg(c, 18) >> 5;
> +        data_reg = 19;
> +    }
> +    g_assert_cmphex(actual_id, ==, id);
> +    if (!rtr) {
> +        for (unsigned i = 0; i < dlc; ++i) {
> +            g_assert_cmphex(read_reg(c, data_reg + i), ==, 0xa0 + i);
> +        }
> +    }
> +    write_reg(c, 1, 0x04);
> +}
> +
> +static void send_basic_frame(Controller *c, bool rtr, unsigned dlc,
> +                             uint32_t id)
> +{
> +    write_reg(c, 10, id >> 3);
> +    write_reg(c, 11, (id << 5) | (rtr ? 0x10 : 0) | dlc);
> +    for (unsigned i = 0; i < dlc; ++i) {
> +        write_reg(c, 12 + i, 0xa0 + i);
> +    }
> +    write_reg(c, 1, 0x01);
> +}
> +
> +static void expect_basic_frame(Controller *c, bool rtr, unsigned dlc,
> +                               uint32_t id)
> +{
> +    g_assert_cmphex(read_reg(c, 2) & 1, ==, 1);
> +    g_assert_cmphex(read_reg(c, 21) & 0x1f, ==, (rtr ? 0x10 : 0) | dlc);
> +    g_assert_cmphex((uint32_t)read_reg(c, 20) << 3 |
> +                    read_reg(c, 21) >> 5, ==, id);
> +    if (!rtr) {
> +        for (unsigned i = 0; i < dlc; ++i) {
> +            g_assert_cmphex(read_reg(c, 22 + i), ==, 0xa0 + i);
> +        }
> +    }
> +    write_reg(c, 1, 0x04);
> +}
> +
> +static void test_rtr_fifo(void)
> +{
> +    QTestState *qts = qtest_init("-machine pc -nodefaults "
> +                                 "-object can-bus,id=can0 "
> +                                 "-device kvaser_pci,canbus=can0,addr=04.0
> " +                                 "-device
> kvaser_pci,canbus=can0,addr=05.0"); +    QPCIBus *bus = qpci_new_pc(qts,
> NULL);
> +    Controller tx, rx;
> +
> +    setup_controller(&tx, bus, 4);
> +    setup_controller(&rx, bus, 5);
> +    for (int extended = 0; extended <= 1; ++extended) {
> +        for (unsigned dlc = 0; dlc <= 8; ++dlc) {
> +            uint32_t id = extended ? 0x1abcdeff : 0x5e1;
> +            uint32_t data_id = extended ? 0x1abcdef0 : 0x5e2;
> +
> +            send_frame(&tx, extended, true, dlc, id);
> +            send_frame(&tx, extended, false, 8, data_id);
> +            expect_frame(&rx, extended, true, dlc, id);
> +            expect_frame(&rx, extended, false, 8, data_id);
> +            g_assert_cmphex(read_reg(&rx, 2) & 1, ==, 0);
> +        }
> +    }
> +    g_free(tx.dev);
> +    g_free(rx.dev);
> +    qpci_free_pc(bus);
> +    qtest_quit(qts);
> +}
> +
> +static void test_reset_fifo(void)
> +{
> +    QTestState *qts = qtest_init("-machine pc -nodefaults "
> +                                 "-object can-bus,id=can0 "
> +                                 "-device kvaser_pci,canbus=can0,addr=04.0
> " +                                 "-device
> kvaser_pci,canbus=can0,addr=05.0"); +    QPCIBus *bus = qpci_new_pc(qts,
> NULL);
> +    Controller tx, rx;
> +
> +    setup_controller(&tx, bus, 4);
> +    setup_controller(&rx, bus, 5);
> +    send_frame(&tx, false, false, 8, 0x5e2);
> +    expect_frame(&rx, false, false, 8, 0x5e2);
> +    qpci_iounmap(tx.dev, tx.bar);
> +    qpci_iounmap(rx.dev, rx.bar);
> +    g_free(tx.dev);
> +    g_free(rx.dev);
> +    qpci_free_pc(bus);
> +
> +    qtest_system_reset(qts);
> +    bus = qpci_new_pc(qts, NULL);
> +    setup_controller(&tx, bus, 4);
> +    setup_controller(&rx, bus, 5);
> +    send_frame(&tx, false, false, 8, 0x5e3);
> +    expect_frame(&rx, false, false, 8, 0x5e3);
> +    g_free(tx.dev);
> +    g_free(rx.dev);
> +    qpci_free_pc(bus);
> +    qtest_quit(qts);
> +}
> +
> +static void test_basiccan_rtr_fifo(void)
> +{
> +    QTestState *qts = qtest_init("-machine pc -nodefaults "
> +                                 "-object can-bus,id=can0 "
> +                                 "-device kvaser_pci,canbus=can0,addr=04.0
> " +                                 "-device
> kvaser_pci,canbus=can0,addr=05.0"); +    QPCIBus *bus = qpci_new_pc(qts,
> NULL);
> +    Controller tx, rx;
> +
> +    setup_basic_controller(&tx, bus, 4);
> +    setup_basic_controller(&rx, bus, 5);
> +    for (unsigned dlc = 0; dlc <= 8; ++dlc) {
> +        send_basic_frame(&tx, true, dlc, 0x5e1);
> +        send_basic_frame(&tx, false, 8, 0x5e2);
> +        expect_basic_frame(&rx, true, dlc, 0x5e1);
> +        expect_basic_frame(&rx, false, 8, 0x5e2);
> +        g_assert_cmphex(read_reg(&rx, 2) & 1, ==, 0);
> +    }
> +    g_free(tx.dev);
> +    g_free(rx.dev);
> +    qpci_free_pc(bus);
> +    qtest_quit(qts);
> +}
> +
> +static void test_software_reset_fifo(void)
> +{
> +    QTestState *qts = qtest_init("-machine pc -nodefaults "
> +                                 "-object can-bus,id=can0 "
> +                                 "-device kvaser_pci,canbus=can0,addr=04.0
> " +                                 "-device
> kvaser_pci,canbus=can0,addr=05.0"); +    QPCIBus *bus = qpci_new_pc(qts,
> NULL);
> +    Controller tx, rx;
> +
> +    setup_controller(&tx, bus, 4);
> +    map_controller(&rx, bus, 5);
> +    write_reg(&rx, 5, 0xff);
> +    write_reg(&rx, 0, 0);
> +
> +    send_frame(&tx, false, false, 1, 0x5e2);
> +    g_assert_cmphex(read_reg(&rx, 2) & 1, ==, 1);
> +    g_assert_cmphex(read_reg(&rx, 20), ==, 0x5e2 >> 3);
> +    write_reg(&rx, 1, 0x04);
> +
> +    write_reg(&rx, 0, 0);
> +    send_frame(&tx, false, false, 1, 0x123);
> +    g_assert_cmphex(read_reg(&rx, 2) & 1, ==, 1);
> +    g_assert_cmphex(read_reg(&rx, 20), ==, 0x123 >> 3);
> +    g_assert_cmphex(read_reg(&rx, 21), ==, ((0x123 << 5) & 0xe0) | 1);
> +    g_assert_cmphex(read_reg(&rx, 22), ==, 0xa0);
> +    write_reg(&rx, 1, 0x04);
> +
> +    g_free(tx.dev);
> +    g_free(rx.dev);
> +    qpci_free_pc(bus);
> +    qtest_quit(qts);
> +}
> +
> +int main(int argc, char **argv)
> +{
> +    g_test_init(&argc, &argv, NULL);
> +    qtest_add_func("/kvaser-pci/rtr-fifo", test_rtr_fifo);
> +    qtest_add_func("/kvaser-pci/basiccan-rtr-fifo",
> test_basiccan_rtr_fifo); +    qtest_add_func("/kvaser-pci/reset-fifo",
> test_reset_fifo);
> +    qtest_add_func("/kvaser-pci/software-reset-fifo",
> test_software_reset_fifo); +    return g_test_run();
> +}
> diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
> index 6e2938d913..913ed17aca 100644
> --- a/tests/qtest/meson.build
> +++ b/tests/qtest/meson.build
> @@ -59,6 +59,7 @@ qtests_filter = \
>  qtests_i386 = \
>    (slirp.found() ? ['pxe-test'] : []) + \
>    qtests_filter + \
> +  (config_all_devices.has_key('CONFIG_CAN_PCI') ? ['kvaser-pci-test'] :
> []) + \ (config_all_devices.has_key('CONFIG_ACPI_VMGENID') ?
> ['vmgenid-test'] : []) +             \
> (config_all_devices.has_key('CONFIG_AHCI_ICH9') and have_tools ?
> ['ahci-test'] : []) +    \ (config_all_devices.has_key('CONFIG_AHCI_ICH9')
> ? ['tco-test'] : []) +                    \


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

