Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C29606A32F
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jr/EuM4V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc2XS-0003pY-Oh; Fri, 11 Dec 2026 10:28:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xc2XP-0003pA-Q0
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:28:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xc2XL-00008Y-IG
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:27:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797002875;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IOFrtyPPXPVxUunD/DlMhZy9964gmEvmVBxQfOLzP6k=;
 b=Jr/EuM4VLkUfsdtoKZ+ppG5b28hPpBB0yxrECiTfihKy1M/rPwyzqUnq0JMw+s2TgAf2o7
 Aqw0604uygOp5LOltEd/CPkM9IIlGkFkT27kPq9PVxEQdoAtodLRTxDCixvtk6AaTeuo28
 2htUx3Nuc+oXemUDOZsJlhW18b5Qyy8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-599-X-qdC0BqN3KkTsim0gazMQ-1; Fri,
 11 Dec 2026 15:27:49 +0000
X-MC-Unique: X-qdC0BqN3KkTsim0gazMQ-1
X-Mimecast-MFC-AGG-ID: X-qdC0BqN3KkTsim0gazMQ_1797002868
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9D2C1180035F; Fri, 11 Dec 2026 15:27:47 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 74DC41956086; Fri, 11 Dec 2026 15:27:44 +0000 (UTC)
Date: Fri, 11 Dec 2026 15:27:41 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Bernhard Beschow <shentey@gmail.com>, Sven Schnelle <svens@stackframe.org>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Thomas Huth <th.huth+qemu@posteo.eu>,
 Zhao Liu <zhao1.liu@intel.com>, John Snow <jsnow@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH 0/6] tests/functional/i386: Test QBasic BLOAD into VGA
 memory
Message-ID: <axwWbcb2fZBMc6QI@redhat.com>
References: <20261211000829.3396-1-philmd@oss.qualcomm.com>
 <axvIxrgO9QqMQtz9@redhat.com> <axwHhOPXZ37mJ5FT@redhat.com>
 <26851a97-afd5-49d3-907f-2a052b0343f4@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <26851a97-afd5-49d3-907f-2a052b0343f4@oss.qualcomm.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.842,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 04:13:51PM +0100, Philippe Mathieu-Daudé wrote:
> On 11/12/26 15:24, Daniel P. BerrangÃ© wrote:
> > On Fri, Dec 11, 2026 at 09:56:22AM +0000, Daniel P. Berrangé wrote:
> > > On Fri, Dec 11, 2026 at 01:08:23AM +0100, Philippe Mathieu-Daudé wrote:
> > > > In 2020, I proposed to forbid device DMA writes to MMIO regions [1].
> > > > Paolo was concerned that this would break legitimate cases, niche
> > > > but working on real hardware, the "famous" one being loading a
> > > > picture straight into video memory from BASIC [2]:
> > > > 
> > > >    DEF SEG=&HB800
> > > >    BLOAD "picture.pic", 0
> > > > 
> > > > Unfortunately there was no functional test for it. I did it using
> > > > a pair of scripts to build a floppy image and test with Avocado
> > > > but I didn't like it much.
> > > > 
> > > > The question is relevant again: a fix for CVE-2026-144214 proposes
> > > > rejecting device DMA to the PCIe ECAM [3], and in that thread Peter
> > > > suggested extending MemReentrancyGuard instead, to cover more DMA
> > > > paths. A test for legitimate DMA into MMIO helps check that such
> > > > restrictions don't go too far.
> > > > 
> > > > LLM agents cleverness motivated me to revisit the old Avocado test
> > > > branch (refactor, prototype, test).
> > > > 
> > > > This series adds Paolo's example as a test, using QBasic on MS-DOS
> > > > 6.22 on the isapc machine. Tracing confirms that the floppy DMA writes
> > > > directly to video memory. (FreeDOS is not suitable: it reads into a
> > > > bounce buffer for such addresses.)
> > > > 
> > > > MS-DOS is downloaded from an abandonware archive, so the test is
> > > > skipped unless QEMU_TEST_ALLOW_UNTRUSTED_CODE=1 is set. It also needs
> > > > mtools and a 7z tool.
> > > 
> > > mtools and 7z ought to be added to our container images, however,
> > > before that there's a more fundamental question about the use os
> > > MS-DOS at all.
> > > 
> > > I'm pretty uncomfortable with the idea of downloading and executing
> > > anything from the winworldpc.com website.
> 
> We'll discuss how forks can run their upstream-rejected tests
> in a separate thread.
> 
> > > This site is in rather legally murky waters by redistributing
> > > proprietary software without permission. It is even more
> > > questionable for QEMU to be downloading and running it without
> > > a license.
> > > 
> > > We expect users & companies to honour QEMU's stated licenses.
> > > We must do the same in return for anything we use/consume.
> 
> Both MS-DOS and GW-BASIC are now MIT-license. Building them adds
> lot of dependencies on QEMU-CI and take quite some time to build,
> I thought first it wasn't useful enough for the project, but I'll
> resume that effort to honour QEMU license.
> 
> - https://github.com/microsoft/MS-DOS
> - https://github.com/microsoft/gw-basic

Even if you did want to try that I don't think it is worth while.
Keeping the tests simple & targetted is preferrable IMHO.

> > > So I don't think we can use MS-DOS 6 in our tests, even when
> > > the tests are disabled by default.
> > > 
> > > Do we actually need a original MS-DOS install for the tests ?
> > > 
> > > Can't we write a simple C/ASM program that exercises the code
> > > path in an equivalent way, either running under Linux or even
> > > just write a tiny boot sector we can execute directly without
> > > an OS ?
> > 
> > I've not tested its output, but Gemini seems to be able to slop
> > together a ASM bootsector that looks somewhat credible for testing
> > by DMA'ing a picture direct from a floppy sector into the VGA MMIO
> > regions.
> 
> I have one prepared in case installing MS-DOS was rejected:

I prefer this one, even ignoring the MS-DOS license question,
as it is concise & clear what it is intending to test, and
can be run unconditionally since it does not rely on any disk
image downloads.

> 
> -- >8 --
> tests/functional/i386: Test floppy DMA into VGA memory
> 
> Boot a sector which uses INT 13h to read a picture from floppy straight
> to B800h, so the ISA DMA controller writes to VGA memory. This is a
> legitimate access that restrictions on DMA to MMIO must not break.
> 
> Suggested-by: Paolo Bonzini <pbonzini@redhat.com>
> Link: https://lore.kernel.org/qemu-devel/7e4fd726-07e9-dc09-d66b-5692dd51820f@redhat.com/
> AI-used-for: tests
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> 
> diff --git a/tests/functional/i386/meson.build
> b/tests/functional/i386/meson.build
> index 23d8c216be7b..3b1fbf855f0d 100644
> --- a/tests/functional/i386/meson.build
> +++ b/tests/functional/i386/meson.build
> @@ -1,6 +1,7 @@
>  # SPDX-License-Identifier: GPL-2.0-or-later
> 
>  tests_i386_system_quick = [
> +  'floppy_vga_dma',
>    'migration',
>  ]
> 
> diff --git a/tests/functional/i386/test_floppy_vga_dma.py
> b/tests/functional/i386/test_floppy_vga_dma.py
> new file mode 100644
> index 000000000000..279d40fdd1c7
> --- /dev/null
> +++ b/tests/functional/i386/test_floppy_vga_dma.py
> @@ -0,0 +1,49 @@
> +#!/usr/bin/env python3
> +#
> +# Functional test: floppy DMA into the VGA text window (B800h)
> +# on isapc.
> +#
> +# A boot sector asks the BIOS (INT 13h) to read the next 8 sectors
> +# straight to B800:0000, so the ISA DMA controller writes to VGA
> +# memory. DOS is not involved.
> +#
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +from qemu_test import QemuSystemTest
> +from qemu_test.display_vga import VgaText
> +
> +BOOT_CODE = bytes.fromhex(
> +    'b800b8'    # mov ax, 0xb800
> +    '8ec0'      # mov es, ax
> +    '31db'      # xor bx, bx        ; buffer is es:bx
> +    'b80802'    # mov ax, 0x0208    ; read 8 sectors
> +    'b90200'    # mov cx, 0x0002    ; cylinder 0, from sector 2
> +    '31d2'      # xor dx, dx        ; head 0, drive A:
> +    'cd13'      # int 0x13
> +    'f4'        # hlt
> +    'ebfd'      # jmp to the hlt
> +)
> +
> +
> +class IsaPcFloppyVgaDma(QemuSystemTest):
> +    '''Read a picture from floppy into the VGA text window on isapc.'''
> +
> +    def test_isapc_floppy_dma_into_b800(self):
> +        boot_sector = BOOT_CODE.ljust(510, b'\0') + b'\x55\xaa'
> +        image = boot_sector + VgaText.colour_bar_cells()
> +        floppy = self.scratch_file('floppy.img')
> +        with open(floppy, 'wb') as fobj:
> +            fobj.write(image.ljust(1440 * 1024, b'\0'))
> +
> +        self.set_machine('isapc')
> +        # The default -vga none would leave isapc without an ISA VGA
> +        self.vm.add_args('-vga', 'std',
> +                         '-drive', f'file={floppy},format=raw,if=floppy,'
> +                                   'index=0,read-only=on')
> +        self.vm.launch()
> +
> +        VgaText(self).wait_for_colour_bars()
> +
> +
> +if __name__ == '__main__':
> +    QemuSystemTest.main()
> ---
> 

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


