Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E6B606A33A
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OsQfK8CE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd7Ec-0008OP-UH; Mon, 14 Dec 2026 09:41:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xd7EX-0008No-UR
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 09:40:59 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xd7ET-0001TN-N9
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 09:40:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797259251;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5SzimNtMWdSs11UBY/Ug0uB/AatVCeAc4n/wraWiwSQ=;
 b=OsQfK8CEUTBl1S+ZkfZAH9AIcDZOeEE3pwldhBFk3fDP0A7kRoBGK7Rb3JMSrcdXTXJqs7
 5Z1siogRB9tTg5hzZaSwq3a7CQp0sLqpolrsmNd8CxfH77HuPfboLGNsrp7VJn8YsMVi+Z
 Sd7tjP2V1wkh1Rw22h6p+G96mHa51Ac=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-412-90_9zIiwOfW_M9dedciNvQ-1; Mon,
 14 Dec 2026 14:40:44 +0000
X-MC-Unique: 90_9zIiwOfW_M9dedciNvQ-1
X-Mimecast-MFC-AGG-ID: 90_9zIiwOfW_M9dedciNvQ_1797259243
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A2A71195609D; Mon, 14 Dec 2026 14:40:42 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4869B30002D3; Mon, 14 Dec 2026 14:40:39 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org, Bernhard Beschow <shentey@gmail.com>,
 Sven Schnelle <svens@stackframe.org>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Thomas Huth <th.huth+qemu@posteo.eu>, Zhao Liu <zhao1.liu@intel.com>,
 John Snow <jsnow@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH 0/6] tests/functional/i386: Test QBasic BLOAD into VGA
 memory
Date: Mon, 14 Dec 2026 15:40:36 +0100
Message-ID: <20261214144037.135752-1-pbonzini@redhat.com>
In-Reply-To: <26851a97-afd5-49d3-907f-2a052b0343f4@oss.qualcomm.com>
References: <20261211000829.3396-1-philmd@oss.qualcomm.com>
 <axvIxrgO9QqMQtz9@redhat.com> <axwHhOPXZ37mJ5FT@redhat.com>
 <26851a97-afd5-49d3-907f-2a052b0343f4@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 16:13:51 +0100, Philippe Mathieu-Daudé wrote:
> I have one prepared in case installing MS-DOS was rejected:

I like this - and we can also add a hard-disk testcase so that we
cover both ISA and PCI sources.

Even better would be programming directly the floppy controller
and ISA DMA, instead of going through the BIOS.

Paolo

> -- >8 --
> tests/functional/i386: Test floppy DMA into VGA memory
>
> Boot a sector which uses INT 13h to read a picture from floppy straight
> to B800h, so the ISA DMA controller writes to VGA memory. This is a
> legitimate access that restrictions on DMA to MMIO must not break.
>
> Suggested-by: Paolo Bonzini <pbonzini@redhat.com>
> Link: 
> https://lore.kernel.org/qemu-devel/7e4fd726-07e9-dc09-d66b-5692dd51820f@redhat.com/
> AI-used-for: tests
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>
> diff --git a/tests/functional/i386/meson.build 
> b/tests/functional/i386/meson.build
> index 23d8c216be7b..3b1fbf855f0d 100644
> --- a/tests/functional/i386/meson.build
> +++ b/tests/functional/i386/meson.build
> @@ -1,6 +1,7 @@
>   # SPDX-License-Identifier: GPL-2.0-or-later
>
>   tests_i386_system_quick = [
> +  'floppy_vga_dma',
>     'migration',
>   ]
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


