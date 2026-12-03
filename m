Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA131606A686
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:27:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7lq-0001P1-77; Thu, 03 Dec 2026 09:26:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xZ7ll-0001O4-38; Thu, 03 Dec 2026 09:26:45 -0500
Received: from zero.eik.bme.hu ([2001:738:2001:2001::2001])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xZ7lj-0001qr-6R; Thu, 03 Dec 2026 09:26:44 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 750DD60C931;
 Thu, 03 Dec 2026 15:26:38 +0100 (CET)
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id J7lnTsng1Iqx; Thu,  3 Dec 2026 15:26:36 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id 5BEA360C932; Thu, 03 Dec 2026 15:26:36 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 599CC1398B0;
 Thu, 03 Dec 2026 15:26:36 +0100 (CET)
Date: Thu, 3 Dec 2026 15:26:36 +0100 (CET)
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
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
Subject: Re: [PATCH 00/15] hw/display: Convert display devices to Resettable
 interface
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
Message-ID: <07126b79-b419-c61a-8fe8-f090e48233fa@eik.bme.hu>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="3866299591-460354043-1796307996=:71133"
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--3866299591-460354043-1796307996=:71133
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8BIT

On Wed, 2 Dec 2026, Oscar Alejandro Sánchez Lucero wrote:
> Convert standalone display devices in hw/display/ from the deprecated
> device_class_set_legacy_reset() API to the three-phase Resettable
> interface by implementing the hold phase.
>
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
> Oscar Alejandro Sánchez Lucero (15):
>      hw/display/ati: Convert to Resettable interface
>      hw/display/cg3: Convert to Resettable interface
>      hw/display/exynos4210_fimd: Convert to Resettable interface
>      hw/display/g364fb: Convert to Resettable interface
>      hw/display/i2c-ddc: Convert to Resettable interface
>      hw/display/imx6ul_lcdif: Convert to Resettable interface
>      hw/display/jazz_led: Convert to Resettable interface
>      hw/display/qxl: Convert to Resettable interface
>      hw/display/sii9022: Convert to Resettable interface
>      hw/display/tcx: Convert to Resettable interface
>      hw/display/vga-isa: Convert to Resettable interface
>      hw/display/vga-mmio: Convert to Resettable interface
>      hw/display/vga-pci: Convert to Resettable interface
>      hw/display/vmware_vga: Convert to Resettable interface
>      hw/display/xlnx_dp: Convert to Resettable interface
>
> hw/display/ati.c             | 7 ++++---
> hw/display/cg3.c             | 7 ++++---
> hw/display/exynos4210_fimd.c | 7 ++++---
> hw/display/g364fb.c          | 7 ++++---
> hw/display/i2c-ddc.c         | 7 ++++---
> hw/display/imx6ul_lcdif.c    | 7 ++++---
> hw/display/jazz_led.c        | 7 ++++---
> hw/display/qxl.c             | 7 ++++---
> hw/display/sii9022.c         | 7 ++++---
> hw/display/tcx.c             | 7 ++++---
> hw/display/vga-isa.c         | 7 ++++---
> hw/display/vga-mmio.c        | 7 ++++---
> hw/display/vga-pci.c         | 7 ++++---
> hw/display/vmware_vga.c      | 7 ++++---
> hw/display/xlnx_dp.c         | 7 ++++---
> 15 files changed, 60 insertions(+), 45 deletions(-)

I guess you have a branch with all these series with thse conversions that 
you're submitting by directory. Out of curiosity Could you please send 
just a diffstat of that tree to see all the files changed everywhere in 
tree by this and how much churn it causes? I'd like to see how many 
devices use legacy reset and converting them would cause how many 
additional lines which is hard to see from individual series.

Regards,
BALATON Zoltan
--3866299591-460354043-1796307996=:71133--

