Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E552606A6BC
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:21:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZCM4-0006Ph-So; Thu, 03 Dec 2026 14:20:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xZCM1-0006HJ-SG; Thu, 03 Dec 2026 14:20:30 -0500
Received: from zero.eik.bme.hu ([2001:738:2001:2001::2001])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xZCLz-0004Gg-Hc; Thu, 03 Dec 2026 14:20:29 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 5EF1660C167;
 Thu, 03 Dec 2026 20:20:18 +0100 (CET)
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id qGMs2TPjcNtS; Thu,  3 Dec 2026 20:20:16 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id 4615660C0C9; Thu, 03 Dec 2026 20:20:16 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 4300E1398B0;
 Thu, 03 Dec 2026 20:20:16 +0100 (CET)
Date: Thu, 3 Dec 2026 20:20:16 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: =?ISO-8859-15?Q?Oscar_Alejandro_S=E1nchez_Lucero?= <aleszlucero@gmail.com>
cc: qemu-devel@nongnu.org, Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?ISO-8859-15?Q?Herv=E9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>
Subject: Re: [PATCH 00/15] hw/display: Convert display devices to Resettable
 interface
In-Reply-To: <20261203171446.2853781-1-aleszlucero@gmail.com>
Message-ID: <3bbd869e-fd82-5b44-a210-0e58f23ed81e@eik.bme.hu>
References: <20261203171446.2853781-1-aleszlucero@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="3866299591-396756605-1796325616=:91758"
Received-SPF: pass client-ip=2001:738:2001:2001::2001;
 envelope-from=balaton@eik.bme.hu; helo=zero.eik.bme.hu
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--3866299591-396756605-1796325616=:91758
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8BIT

On Thu, 3 Dec 2026, Oscar Alejandro Sánchez Lucero wrote:
> Hi Zoltan,
>
> I don't keep a single monolithic branch—each subsystem is split into its own b4 series on top of master. Here is the diffstat per branch across the 59 Resettable series submitted so far:
>
>  b4/acpi-resettable                  | 2 files changed, 6 insertions(+), 6 deletions(-)
>  b4/adc-resettable                   | 2 files changed, 8 insertions(+), 6 deletions(-)
>  b4/arm-resettable                   | 2 files changed, 12 insertions(+), 9 deletions(-)
>  b4/audio-resettable                 | 8 files changed, 42 insertions(+), 26 deletions(-)
>  b4/block-resettable                 | 6 files changed, 30 insertions(+), 18 deletions(-)
>  b4/can-resettable                   | 5 files changed, 20 insertions(+), 15 deletions(-)
>  b4/char-resettable-1                | 10 files changed, 42 insertions(+), 32 deletions(-)
>  b4/char-resettable-2                | 10 files changed, 41 insertions(+), 30 deletions(-)
>  b4/cxl-resettable                   | 2 files changed, 17 insertions(+), 3 deletions(-)
>  b4/display-resettable-1             | 15 files changed, 60 insertions(+), 45 deletions(-)
>  b4/display-resettable-2             | 5 files changed, 25 insertions(+), 24 deletions(-)
>  b4/dma-resettable                   | 10 files changed, 41 insertions(+), 31 deletions(-)
>  b4/fsi-resettable                   | 3 files changed, 12 insertions(+), 9 deletions(-)
>  b4/gpio-resettable                  | 12 files changed, 48 insertions(+), 36 deletions(-)
>  b4/hyperv-resettable                | 2 files changed, 6 insertions(+), 6 deletions(-)
>  b4/i2c-resettable                   | 7 files changed, 49 insertions(+), 31 deletions(-)
>  b4/i2c-smbus-eeprom-resettable      | 1 file changed, 5 insertions(+), 4 deletions(-)
>  b4/i386-kvm-resettable              | 4 files changed, 16 insertions(+), 12 deletions(-)
>  b4/i386-resettable                  | 4 files changed, 16 insertions(+), 12 deletions(-)
>  b4/ide-resettable                   | 9 files changed, 29 insertions(+), 29 deletions(-)
>  b4/input-resettable                 | 3 files changed, 16 insertions(+), 14 deletions(-)
>  b4/isa-resettable                   | 4 files changed, 32 insertions(+), 26 deletions(-)
>  b4/m68k-resettable                  | 3 files changed, 12 insertions(+), 9 deletions(-)
>  b4/macio-resettable                 | 4 files changed, 16 insertions(+), 12 deletions(-)
>  b4/net-resettable-1                 | 17 files changed, 68 insertions(+), 51 deletions(-)
>  b4/net-resettable-2                 | 8 files changed, 42 insertions(+), 35 deletions(-)
>  b4/nvme-resettable                  | 1 file changed, 4 insertions(+), 4 deletions(-)
>  b4/nvram-resettable                 | 4 files changed, 12 insertions(+), 14 deletions(-)
>  b4/pci-bridge-resettable            | 4 files changed, 24 insertions(+), 16 deletions(-)
>  b4/pci-host-resettable              | 8 files changed, 37 insertions(+), 28 deletions(-)
>  b4/ppc-resettable                   | 7 files changed, 71 insertions(+), 41 deletions(-)
>  b4/ppc-spapr-cpu-core-resettable    | 1 file changed, 6 insertions(+), 5 deletions(-)
>  b4/remote-proxy-resettable          | 1 file changed, 5 insertions(+), 4 deletions(-)
>  b4/reset-intc-arm-soc               | 7 files changed, 28 insertions(+), 21 deletions(-)
>  b4/reset-intc-arm-xilinx            | 4 files changed, 16 insertions(+), 12 deletions(-)
>  b4/reset-intc-misc-arch             | 7 files changed, 28 insertions(+), 21 deletions(-)
>  b4/reset-intc-ppc                   | 4 files changed, 17 insertions(+), 14 deletions(-)
>  b4/reset-intc-x86                   | 3 files changed, 15 insertions(+), 7 deletions(-)
>  b4/reset-timer-arm                  | 13 files changed, 52 insertions(+), 39 deletions(-)
>  b4/reset-timer-imx                  | 2 files changed, 8 insertions(+), 6 deletions(-)
>  b4/reset-timer-nonarm               | 7 files changed, 29 insertions(+), 22 deletions(-)
>  b4/reset-timer-special              | 3 files changed, 14 insertions(+), 11 deletions(-)
>  b4/rtc-resettable                   | 7 files changed, 29 insertions(+), 22 deletions(-)
>  b4/s390x-resettable                 | 4 files changed, 20 insertions(+), 12 deletions(-)
>  b4/scsi-resettable                  | 9 files changed, 45 insertions(+), 28 deletions(-)
>  b4/sd-resettable                    | 8 files changed, 42 insertions(+), 28 deletions(-)
>  b4/sensor-resettable                | 3 files changed, 12 insertions(+), 10 deletions(-)
>  b4/sparc-iommu-resettable           | 1 file changed, 4 insertions(+), 3 deletions(-)
>  b4/sparc64-iommu-resettable         | 1 file changed, 4 insertions(+), 3 deletions(-)
>  b4/ssi-resettable                   | 12 files changed, 59 insertions(+), 39 deletions(-)
>  b4/tpm-resettable                   | 3 files changed, 15 insertions(+), 12 deletions(-)
>  b4/uefi-vars-resettable             | 1 file changed, 4 insertions(+), 3 deletions(-)
>  b4/usb-resettable                   | 11 files changed, 58 insertions(+), 39 deletions(-)
>  b4/vfio-resettable                  | 3 files changed, 15 insertions(+), 9 deletions(-)
>  b4/virtio-mmio-resettable           | 1 file changed, 4 insertions(+), 3 deletions(-)
>  b4/watchdog-resettable              | 5 files changed, 25 insertions(+), 17 deletions(-)
>  b4/watchdog-resettable-part2        | 2 files changed, 11 insertions(+), 9 deletions(-)
>  b4/xen-platform-resettable          | 1 file changed, 4 insertions(+), 3 deletions(-)
>  b4/xlnx-csu-dma-cleanups            | 1 file changed, 10 insertions(+), 9 deletions(-)
>  Total across submitted series       | 307 files changed, 1438 insertions(+), 1045 deletions(-) (net +393 lines)
>
> Most standalone devices add 1 net line (declaring `ResettableClass *rc = RESETTABLE_CLASS(klass);`).
>
> On current master, 76 files under hw/ still call 
> device_class_set_legacy_reset() (64 in hw/misc/ and 12 across hw/core/, 
> hw/pci-bridge/, hw/pci-host/, hw/ppc/, and hw/vfio-user/ waiting on 
> in-flight series). I am splitting the remaining hw/misc/ conversions 
> into small per-architecture/maintainer batches, so let me know if you 
> prefer a different grouping or pace.

Thanks for collecting the diffstats. So adding about 400-450 lines to be 
able to remove about 60. Not as bad as I thought but I still dislike that 
it introduces RESETTABLE interface to simple devices that don't need to 
know about it.

How about keeping device_class_set_legacy_reset but changing it to take a 
ResettableHoldPhase function instead of DeviceReset (or even change 
DeviceReset type to take a ResetType parameter so it is the same as 
Resettable*Phase functions and can be cast to ResettableHoldPhase or 
whatever phase is appropriate in the future in 
device_class_set_legacy_reset) and then the only change needed in devices 
are two lines to add the unused parameter to reset functions and update 
the cast on first parameter (or 3 lines if you also want to rename 
device_class_set_legacy_reset to device_class_set_simple_reset or 
device_class_set_reset_hold as well which I don't think is needed). This 
would allow removing most of the lines and comments that this series aims 
to get rid of without adding new lines and keeping out RESETTABLE 
interface from simple devices.

But before doing that or going on with the remaining dirs I think you 
should wait a bit for others' opinions on this and follow the consensus.

Regards,
BALATON Zoltan
--3866299591-396756605-1796325616=:91758--

