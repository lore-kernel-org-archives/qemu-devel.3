Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6878606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fel.cvut.cz header.i=@fel.cvut.cz header.a=rsa-sha256 header.s=felmail header.b=WWvh0sJe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1XI-0004jZ-0R; Mon, 30 Nov 2026 08:35:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pisa@fel.cvut.cz>) id 1xY1XE-0004hR-L0
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:35:12 -0500
Received: from smtpx.feld.cvut.cz ([147.32.210.153] helo=smtpx.fel.cvut.cz)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <pisa@fel.cvut.cz>) id 1xY1XB-00016S-Sa
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:35:12 -0500
Received: from localhost (unknown [192.168.200.27])
 by smtpx.fel.cvut.cz (Postfix) with ESMTP id D587FFED4;
 Mon, 30 Nov 2026 14:35:02 +0100 (CET)
X-Virus-Scanned: IMAP STYX AMAVIS
Received: from smtpx.fel.cvut.cz ([192.168.200.2])
 by localhost (cerokez-250.feld.cvut.cz [192.168.200.27]) (amavis, port 10060)
 with ESMTP id SxTQY5vxoq8E; Mon, 30 Nov 2026 14:35:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fel.cvut.cz;
 s=felmail; t=1796045533;
 bh=cLUsfYa0kr2qw1zjHhmELnvp9xuYKPR2G8uAzj/5rK4=;
 h=From:To:Subject:Date:Cc:References:In-Reply-To:From;
 b=WWvh0sJeWcly5qpPEc/UC0e3+QDqEeqh1QggVRj14qQd++KSMLjGFmJvgzqLrfI/J
 lhAe1GNPw32lZA+PqzHajjPdsmLBpA8wB9P06BkUYctRRdttZ6W2TwKqag9Duo5UT+
 qpWTqzPNI6ZeosSI2mR9fGHVgi7lOCDxK3e74zQ5fxqjCdNEmShJ6DAw2oXyztPV2Z
 UULnYCqc4K7poV7V/9+NRDQt8VuqN5niKax0BWqOWNbcMXl1chzXZXJ0RPrtgIVaEs
 rNT7/hnEaggT8pDQ+muHbZkKV33jh4YAWY1Nai8u22G8fR4ETdj34NZ9iVdgGtJ50r
 cbz7e5Q+1jN/w==
Received: from baree.pikron.com (static-84-242-78-234.bb.vodafone.cz
 [84.242.78.234])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: pisa)
 by smtpx.fel.cvut.cz (Postfix) with ESMTPSA id B4DDEFD72;
 Mon, 30 Nov 2026 14:32:12 +0100 (CET)
From: Pavel Pisa <pisa@fel.cvut.cz>
To: qemu-devel@nongnu.org
Subject: Re: [PATCH v3 1/2] hw/net/can/ctucan: send a Ready TXT buffer that
 has priority 0
Date: Mon, 30 Nov 2026 14:32:12 +0100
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
 <20261130111155.17021-2-puranikyashaswinsharma@gmail.com>
In-Reply-To: <20261130111155.17021-2-puranikyashaswinsharma@gmail.com>
X-KMail-QuotePrefix: > 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <202611301432.12123.pisa@fel.cvut.cz>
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Yashaswin Sharma Puranik,

thanks for update

On Monday 30 of November 2026 12:11:54 Yashaswin Sharma Puranik wrote:
> ctucan_send_ready_buffers() starts each round with tx_prio_max = 0 and
> takes a Ready buffer only when its priority is higher. A Ready buffer
> with priority 0 is never picked. It stays Ready and the frame is never
> sent.
>
> The CTU CAN FD datasheet (v2.7.0, section 2.9) has no such rule. The
> Ready buffer with the highest priority is sent, and of two buffers with
> equal priority the one with the lower index goes first. TX_PRIORITY
> resets to 0 for every buffer but the first. Linux does not hit this
> with four buffers, because it rotates the priorities 7 down to 4.
>
> Select the first Ready buffer regardless of its priority. Replace it
> only for a strictly higher priority, so that the lower index still goes
> first when priorities are equal.
>
> Fixes: aa406e8b7ecd ("hw/net/can: CTU CAN FD IP open hardware core
> emulation.") Suggested-by: Pavel Pisa <pisa@cmp.felk.cvut.cz>
> Signed-off-by: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>

Tested-by: Pavel Pisa <pisa@fel.cvut.cz>
Acked-by: Pavel Pisa <pisa@fel.cvut.cz>

The test with PCI and Linux kernel support on mainline QEMU integrated
CTU CAN FD mapping

qemu-system-x86_64 -enable-kvm -kernel $KERNEL \
      -m 512M \
      -initrd ramdisk.cpio \
      -virtfs local,path=shareddir,security_model=none,mount_tag=shareddir \
      -vga cirrus \
      -append "console=ttyS0 pci=resource_alignment=00:06.0" \
      -object can-bus,id=canbus0-bus \
      -object can-host-socketcan,if=can0,canbus=canbus0-bus,id=canbus0-socketcan \
      -device kvaser_pci,canbus=canbus0-bus \
      -device ctucan_pci,canbus0=canbus0-bus,canbus1=canbus0-bus \
      -nographic \

Tested even on my branch net-can-ctucanfd-platform
https://github.com/ppisa/qemu/tree/net-can-ctucanfd-platform
with GNU/Linux on AMD/XilinX Zynq with mapping to FPGA area.

I am waiting still to receive some suggestion how to implement
this valuable feature mainline acceptable way

qemu-system-arm -m 1G -M xilinx-zynq-a9 \
      -kernel kernel-zynq \
      -dtb zynq-microzed-uart1-2x-xcan-4x-ctu-axi.dtb \
      -initrd ramdisk.cpio \
      -serial null -serial mon:stdio \
      -nographic \
      -object can-bus,id=canbus0-bus \
      -object can-host-socketcan,if=can0,canbus=canbus0-bus,id=canbus0-socketcan \
      -device ctucan_mm,iobase=0x43c30000,irqnum=29,irqctrl=/machine/unattached/device[3],canbus=canbus0-bus \
      -device ctucan_mm,iobase=0x43c70000,irqnum=30,irqctrl=/machine/unattached/device[3],canbus=canbus0-bus \
      -device ctucan_mm,iobase=0x43bf0000,irqnum=31,irqctrl=/machine/unattached/device[3],canbus=canbus0-bus \
      -device ctucan_mm,iobase=0x43bb0000,irqnum=32,irqctrl=/machine/unattached/device[3],canbus=canbus0-bus \

> ---
> v3: No change to this patch. Patch 2/2 adds a qtest. On master
>     9751c6235807 it fails without this patch and passes with it.
> v2: Use the unset buffer index to recognize the first candidate and
>     leave the priority types unchanged (Pavel Pisa).
>
> Tested with this change on v6.2.0, where this function is the same as
> on master. Guest: QNX 8.0 on ctucan_pci, connected to a host vcan. A
> small program writes the registers directly, with no driver loaded.
>
>   one buffer Ready, priority 0:    before: stays Ready, no frame
>                                    after:  TX OK, frame on the bus
>   four buffers Ready, priority 0:  before: none sent
>                                    after:  all sent, lowest index first
>   priorities 0, 0 and 5:           before: only the priority 5 buffer
>                                    after:  priority 5 first, then the
>                                            other two, lowest index first
>   one buffer Ready, priority 3:    sent before and after
>
> The test suite of our QNX driver (43 tests) passes with the change.
>
>  hw/net/can/ctucan_core.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/hw/net/can/ctucan_core.c b/hw/net/can/ctucan_core.c
> index f6ff4ad..380a3ee 100644
> --- a/hw/net/can/ctucan_core.c
> +++ b/hw/net/can/ctucan_core.c
> @@ -259,7 +259,7 @@ static void ctucan_send_ready_buffers(CtuCanCoreState
> *s) continue;
>              }
>              prio = (s->tx_priority.u32 >> (i * 4)) & 0x7;
> -            if (tx_prio_max < prio) {
> +            if (tx_prio_max < prio || buff2tx_idx == -1) {
>                  tx_prio_max = prio;
>                  buff2tx_idx = i;
>              }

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

