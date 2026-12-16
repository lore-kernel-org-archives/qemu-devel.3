Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D23606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Wjo6o6xQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xduoZ-0008Tc-Vq; Wed, 16 Dec 2026 14:37:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduoT-0008Sl-Rb
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:37:22 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduoQ-0007gz-A0
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:37:21 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b4dd5cb4f6so21182887b3.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797449837; x=1798054637; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=lHnHzFHFpsp1ExT1Rx6ZEBRfLw6SVKEE5+oZVna9KKw=;
 b=Wjo6o6xQLj63ZGH3DIstMM4Br6BnLbUceIBHO1t0UpzBgV8yf1ldSjuoASebWAk03D
 cLIuW4sbLjivpdySCzpCS07fTVxUZ+vLiRH8Mh8DgRYPi2gnihCFoFqzis9uZrmXRvZm
 4TEArkoj2oMxZ5e8/8FjdOyg8ncPBW85nQEJqgl+02rMVW3ElZRSiboLeqaW7sjmImQz
 SyYz37oCDDO7VxrcVWT9ACD0E29b98x3Ei6UW27W7UoAhgvvzi83N8MU9o1hm5bU+P4h
 VF9dnX6h7NHn0BndzwzQjdbHtxcGALs96RtmfVClxFHm/V/bl3kNefGeEt/uxdMMjsYG
 Fkig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797449837; x=1798054637;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lHnHzFHFpsp1ExT1Rx6ZEBRfLw6SVKEE5+oZVna9KKw=;
 b=h3+gURqcIWC8TA/cFcTUC7CLMhnWWse5/k1CUeDL9+vwTG3dI8T/AYmB5jzLc4yxCe
 Qdj3/MQzAKraid/wrf5w2PABWXqV5IqKEOV/HNbdCK9Z0EC6ElbO+3Qu/TAJmmM6MVxY
 P5PHdHj1hf6BNTfB1bZJIWl0or4NC8cmmKmZm4B/XI62yMGlJMliBsT19kvEFS+fh3d4
 Vp71EZhzcCel9wJ/KbDGn31UXEO6As8Z4//LsQFEpUrdErHH/Hu0vgbvZFIDiknllyeh
 6jErUhvQ+po5lxDMl+KCMPjGiGII+KrD89bu3xVh+djCjKJ7OG4XETO7O1Sk+llwa7SA
 qtLQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGvCv+q9/btx8+nRliDBPM9A1Y7F1BcQFGVpZYsT/7AwHbpX9Op/vZ5I5TXLl1nRBgNjLWNAIEMZZiN@nongnu.org
X-Gm-Message-State: AB4q+uGqx41Un+GR7EQELBKHWqPcyW/Tox9yU1Ml9KUM5isFZzt58Dfp
 UNfWy0VtPjR4fM7ct0rIBJIyY6y8LdRO4nW96PlFwlwwZhGaY6vEJ9dDv6vk3Bf/Jh06CUU90Fn
 +/p69IO8=
X-Gm-Gg: AZFdTZdgHHIGBacFmE9unof93limU8h0MN804KVtb3ep3jNuMjWzOuxTt0XbNBNpH/g
 l+xDfQrsir9FPStS3tECeF3BRFUietL5ex3iAkodLatAc+T6Jj9HCybdQ9xNMFhDrFJMWMD/vqY
 OiKJuwUDitre04xmFJwOsOnISVyHwKBkJ7EjUb86tnSWlwds5zdZekP+MN8hJVwzZ2t7ZHhrGh4
 xExyyQkt1Ruo76ZWsME9oeOwEXQGnUHuBMukuz0w0GXrf59Ss2iZ/ug0WsG1xAsH4av1x0m+wm2
 Ul6D0+3qFd12DabgFEVxUvU6hf9CinADD+445e989DApHmJXfKlyuci9YhGOtTBLWhxKkizu6qE
 pfpLj3e0W+ZPTyaxChtGCpSgmULXWRgsGZw2HM3w0qv3qwLe5PKCKQ9YGE1MoprC2swVUG10tu7
 YdP1/KV5YDJVdsqiKFE9s36RnY2XaQx7dHJclScRapSA5Qd9BOOv/j93TPgoKbDxuXR0cgJNWcR
 g8GAaIXnyedOePok1j1Nj/ueunxF3/nUymDgxq6dB8FYYGyQKs6573BAG7J5EMLQea/sOXmKd9Q
 aK1gIo74xVf9FSxJ3Cvhx+oSxRIwJaOSDi2t2UDxI31lsNXOaioN1l37wHVLrIyXJLdmR8nkI/i
 Ars8MW99tjAmnjQzsxhaYhuhU
X-Received: by 2002:a05:690c:593:b0:8b5:e22e:49ef with SMTP id
 00721157ae682-8b7bafedda1mr17809767b3.5.1797449836587; 
 Wed, 16 Dec 2026 11:37:16 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8482d70sm28571927b3.36.2026.12.16.11.37.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 11:37:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v1 1/3] hw/sd: add Kendryte K230 SDHCI controller
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Bin Meng <bmeng.cn@gmail.com>
Cc: Xin Xie <xinxie908@gmail.com>, qemu-devel@nongnu.org, 
 qemu-riscv@nongnu.org, Chao Liu <chao.liu@processmission.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Weiwei Li <liwei1518@gmail.com>
In-Reply-To: <CAEUhbmXYYzy8=Sj7cBvFGLx8ArERHqHF6wtECLp_9yz+7_dm0A@mail.gmail.com>
References: <20260729105904.272939-1-xinxie908@gmail.com>
 <20260729105904.272939-2-xinxie908@gmail.com>
 <CAEUhbmXYYzy8=Sj7cBvFGLx8ArERHqHF6wtECLp_9yz+7_dm0A@mail.gmail.com>
Date: Wed, 16 Dec 2026 13:36:52 -0600
Message-Id: <179744981206.1523643.10182905019036016882.b4-reply@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112a.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-08-14 16:50:03+08:00, Bin Meng wrote:
> On Wed, Jul 29, 2026 at 7:56 PM Xin Xie <xinxie908@gmail.com> wrote:
> 
> > Add a minimal K230 SDHCI model based on the generic SDHCI model. Reuse
> > the generic commands and data paths while providing the extended register
> > layout and documented reset values.
> >
> > K230 SDHCI controller contains the standard SDHCI register block followed
> > by preset, extension pointer, PHY and vendor-specific registers. This model
> > implements the preset and extension pointer registers as read-only, retain
> > writes to most PHY and vendor-specific registers, and keep PHY_PWRGOOD
> > asserted so that the K230 SDK reset sequence can complete.
> 
> Please split the k230_sdhci model into 2 separate models:
> 
> - One is generic Synopsys DesignWare Mobile Storage Host Controller IP
> model (hw/sd/dw_mshc.c)
> - Optional Canann K230 specific wrapper glue model to the dw_mshc IP
> (if the generic Synopsys DesignWare MSHC IP model, or plus some unimp
> region, is good enough to make the software happy, no need to create
> this one)

The synopsys dwc mshci controller drivers in linux and u-boot work fine with
QEMU's sysbus_sdhci implementation. A separate implementation for that
(hw/sd/dw_mshc.c) isn't needed.

Most implementations have a vendor/phy region on top of the standard SDHCI
register range. Yours seems to too. That implementation can live in this file.

> 
> > The SDHCI version is set to 3 due to the absence of ADMA3 support in the
> > generic model.
> >
> > Signed-off-by: Xin Xie <xinxie908@gmail.com>
> > ---
> >  MAINTAINERS                |   2 +
> >  hw/sd/Kconfig              |   4 +
> >  hw/sd/k230_sdhci.c         | 311 +++++++++++++++++++++++++++++++++++++
> >  hw/sd/meson.build          |   1 +
> >  include/hw/sd/k230_sdhci.h |  82 ++++++++++
> >  5 files changed, 400 insertions(+)
> >  create mode 100644 hw/sd/k230_sdhci.c
> >  create mode 100644 include/hw/sd/k230_sdhci.h
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 6171cc7494..06285352c4 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -1826,8 +1826,10 @@ S: Maintained
> >  F: docs/system/riscv/k230.rst
> >  F: hw/riscv/k230.c
> >  F: hw/watchdog/k230_wdt.c
> > +F: hw/sd/k230_sdhci.c
> >  F: include/hw/riscv/k230.h
> >  F: include/hw/watchdog/k230_wdt.h
> > +F: include/hw/sd/k230_sdhci.h
> >  F: tests/qtest/k230-wdt-test.c
> >
> >  RX Machines
> > diff --git a/hw/sd/Kconfig b/hw/sd/Kconfig
> > index 633b9afec9..e9a5d63b4d 100644
> > --- a/hw/sd/Kconfig
> > +++ b/hw/sd/Kconfig
> > @@ -23,3 +23,7 @@ config SDHCI_PCI
> >  config CADENCE_SDHCI
> >      bool
> >      select SDHCI
> > +
> > +config K230_SDHCI
> > +    bool
> > +    select SDHCI
> > diff --git a/hw/sd/k230_sdhci.c b/hw/sd/k230_sdhci.c
> > new file mode 100644
> > index 0000000000..34c972a2f7
> > --- /dev/null
> > +++ b/hw/sd/k230_sdhci.c
> > @@ -0,0 +1,311 @@
> > +/*
> > + * Kendryte K230 SDHCI controller
> > + *
> > + * Copyright (c) 2026 Xin Xie <xinxie908@gmail.com>
> > + *
> > + * SPDX-License-Identifier: GPL-2.0-or-later
> > + */
> > +
> > +#include "qemu/osdep.h"
> > +#include "qemu/log.h"
> > +#include "hw/sd/k230_sdhci.h"
> > +#include "hw/sd/sdhci-internal.h"
> > +#include "migration/vmstate.h"
> > +
> > +/*
> > + * The TRM describes an SDHCI v4.20 DWC MSHC, including the v4 block-count
> > + * mode, ADMA3, and extension-area registers.  QEMU's generic controller
> > + * supports up to v3 and does not implement those v4 transfer semantics.
> > + */
> > +#define K230_SDHCI_SPEC_VERSION 3
> > +
> > +/*
> > + * K230's Capabilities registers describe more functionality than the generic
> > + * QEMU SDHCI data path currently implements.  Do not expose the following TRM
> > + * capabilities to the guest:
> > + *
> > + * - ASYNC_INT requires an SDIO card-interrupt input and asynchronous interrupt
> > + *   signalling while the SD clock is stopped.  SDBus has no such input.
> > + * - TIMER_RETUNING and RETUNING_MODE require a re-tuning timer and generation
> > + *   of a re-tuning request.  The generic controller only completes an initial
> > + *   command-based tuning operation; it never schedules periodic re-tuning.
> > + * - ADMA3 requires the SDHCI v4.20 ADMA3 descriptor and command semantics,
> > + *   whereas the generic controller implements SDMA and ADMA2 only.
> > + */
> > +#define K230_SDHCI_CAPABILITIES_UNSUPPORTED \
> > +    (R_SDHC_CAPAB_ASYNC_INT_MASK | \
> > +     R_SDHC_CAPAB_TIMER_RETUNING_MASK | \
> > +     R_SDHC_CAPAB_RETUNING_MODE_MASK | \
> > +     R_SDHC_CAPAB_ADMA3_MASK)
> 
> The reset value of the capability does not agree with the TRM. Please
> confirm the value on the real hardware, or just use the value from the
> TRM.
> 
> > +#define K230_SDHCI_CAPAREG_IMPLEMENTED \
> > +    (K230_SDHCI_CAPAREG_RESET & ~K230_SDHCI_CAPABILITIES_UNSUPPORTED)
> > +
> > +#define K230_LO8(value)     ((value) & 0xff)
> > +#define K230_HI8(value)     (((value) >> 8) & 0xff)
> > +
> > +static const uint8_t k230_sdhci_preset_reset[K230_SDHCI_PRESET_SIZE] = {
> > +    [K230_SDHCI_PRESET_INIT - K230_SDHCI_PRESET_BASE] =
> > +        K230_LO8(K230_SDHCI_PRESET_INIT_RESET),
> > +    [K230_SDHCI_PRESET_INIT - K230_SDHCI_PRESET_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_PRESET_INIT_RESET),
> > +    [K230_SDHCI_PRESET_DEFAULT_SPEED - K230_SDHCI_PRESET_BASE] =
> > +        K230_LO8(K230_SDHCI_PRESET_DEFAULT_SPEED_RESET),
> > +    [K230_SDHCI_PRESET_DEFAULT_SPEED - K230_SDHCI_PRESET_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_PRESET_DEFAULT_SPEED_RESET),
> > +    [K230_SDHCI_PRESET_HIGH_SPEED - K230_SDHCI_PRESET_BASE] =
> > +        K230_LO8(K230_SDHCI_PRESET_HIGH_SPEED_RESET),
> > +    [K230_SDHCI_PRESET_HIGH_SPEED - K230_SDHCI_PRESET_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_PRESET_HIGH_SPEED_RESET),
> > +    [K230_SDHCI_PRESET_SDR12 - K230_SDHCI_PRESET_BASE] =
> > +        K230_LO8(K230_SDHCI_PRESET_SDR12_RESET),
> > +    [K230_SDHCI_PRESET_SDR12 - K230_SDHCI_PRESET_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_PRESET_SDR12_RESET),
> > +    [K230_SDHCI_PRESET_SDR25 - K230_SDHCI_PRESET_BASE] =
> > +        K230_LO8(K230_SDHCI_PRESET_SDR25_RESET),
> > +    [K230_SDHCI_PRESET_SDR25 - K230_SDHCI_PRESET_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_PRESET_SDR25_RESET),
> > +    [K230_SDHCI_PRESET_SDR50 - K230_SDHCI_PRESET_BASE] =
> > +        K230_LO8(K230_SDHCI_PRESET_SDR50_RESET),
> > +    [K230_SDHCI_PRESET_SDR50 - K230_SDHCI_PRESET_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_PRESET_SDR50_RESET),
> > +    [K230_SDHCI_PRESET_SDR104 - K230_SDHCI_PRESET_BASE] =
> > +        K230_LO8(K230_SDHCI_PRESET_SDR104_RESET),
> > +    [K230_SDHCI_PRESET_SDR104 - K230_SDHCI_PRESET_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_PRESET_SDR104_RESET),
> > +    [K230_SDHCI_PRESET_DDR50 - K230_SDHCI_PRESET_BASE] =
> > +        K230_LO8(K230_SDHCI_PRESET_DDR50_RESET),
> > +    [K230_SDHCI_PRESET_DDR50 - K230_SDHCI_PRESET_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_PRESET_DDR50_RESET),
> > +};
> > +
> > +static uint64_t k230_sdhci_preset_read(void *opaque, hwaddr addr,
> > +                                      unsigned int size)
> > +{
> > +    return ldn_le_p(&k230_sdhci_preset_reset[addr], size);
> > +}
> > +
> > +static void k230_sdhci_preset_write(void *opaque, hwaddr addr, uint64_t value,
> > +                                   unsigned int size)
> > +{
> > +    qemu_log_mask(LOG_GUEST_ERROR,
> > +                  "K230 SDHCI: write to read-only Preset Value register "
> > +                  "0x%03" HWADDR_PRIx "\n",
> > +                  K230_SDHCI_PRESET_BASE + addr);
> > +}
> > +
> > +static const MemoryRegionOps k230_sdhci_preset_ops = {
> > +    .read = k230_sdhci_preset_read,
> > +    .write = k230_sdhci_preset_write,
> > +    .endianness = DEVICE_LITTLE_ENDIAN,
> > +    .valid = {
> > +        .min_access_size = 1,
> > +        .max_access_size = 4,
> > +        .unaligned = false,
> > +    },
> > +};
> > +
> > +static const uint8_t k230_sdhci_pointer_reset[K230_SDHCI_POINTER_SIZE] = {
> > +    [K230_SDHCI_P_UHS2_SETTINGS - K230_SDHCI_POINTER_BASE] =
> > +        K230_LO8(K230_SDHCI_P_UHS2_SETTINGS_RESET),
> > +    [K230_SDHCI_P_UHS2_SETTINGS - K230_SDHCI_POINTER_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_P_UHS2_SETTINGS_RESET),
> > +    [K230_SDHCI_P_UHS2_HOST_CAPAB - K230_SDHCI_POINTER_BASE] =
> > +        K230_LO8(K230_SDHCI_P_UHS2_HOST_CAPAB_RESET),
> > +    [K230_SDHCI_P_UHS2_HOST_CAPAB - K230_SDHCI_POINTER_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_P_UHS2_HOST_CAPAB_RESET),
> > +    [K230_SDHCI_P_UHS2_TEST - K230_SDHCI_POINTER_BASE] =
> > +        K230_LO8(K230_SDHCI_P_UHS2_TEST_RESET),
> > +    [K230_SDHCI_P_UHS2_TEST - K230_SDHCI_POINTER_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_P_UHS2_TEST_RESET),
> > +    [K230_SDHCI_P_EMBEDDED_CNTRL - K230_SDHCI_POINTER_BASE] =
> > +        K230_LO8(K230_SDHCI_P_EMBEDDED_CNTRL_RESET),
> > +    [K230_SDHCI_P_EMBEDDED_CNTRL - K230_SDHCI_POINTER_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_P_EMBEDDED_CNTRL_RESET),
> > +    [K230_SDHCI_P_VENDOR_AREA1 - K230_SDHCI_POINTER_BASE] =
> > +        K230_LO8(K230_SDHCI_P_VENDOR_AREA1_RESET),
> > +    [K230_SDHCI_P_VENDOR_AREA1 - K230_SDHCI_POINTER_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_P_VENDOR_AREA1_RESET),
> > +    [K230_SDHCI_P_VENDOR_AREA2 - K230_SDHCI_POINTER_BASE] =
> > +        K230_LO8(K230_SDHCI_P_VENDOR_AREA2_RESET),
> > +    [K230_SDHCI_P_VENDOR_AREA2 - K230_SDHCI_POINTER_BASE + 1] =
> > +        K230_HI8(K230_SDHCI_P_VENDOR_AREA2_RESET),
> > +};
> > +
> > +static uint64_t k230_sdhci_pointer_read(void *opaque, hwaddr addr,
> > +                                       unsigned int size)
> > +{
> > +    return ldn_le_p(&k230_sdhci_pointer_reset[addr], size);
> > +}
> > +
> > +static void k230_sdhci_pointer_write(void *opaque, hwaddr addr, uint64_t value,
> > +                                    unsigned int size)
> > +{
> > +    qemu_log_mask(LOG_GUEST_ERROR,
> > +                  "K230 SDHCI: write to read-only pointer register "
> > +                  "0x%03" HWADDR_PRIx "\n",
> > +                  K230_SDHCI_POINTER_BASE + addr);
> > +}
> > +
> > +static const MemoryRegionOps k230_sdhci_pointer_ops = {
> > +    .read = k230_sdhci_pointer_read,
> > +    .write = k230_sdhci_pointer_write,
> > +    .endianness = DEVICE_LITTLE_ENDIAN,
> > +    .valid = {
> > +        .min_access_size = 1,
> > +        .max_access_size = 4,
> > +        .unaligned = false,
> > +    },
> > +};
> > +
> > +/*
> > + * K230 uses the standard SDHCI register set at offset zero, followed by
> > + * UHS-II, DWC MSHC PHY, Embedded Control, and vendor-specific blocks. Most
> > + * side effects of analogue PHY behaviors not simulated.
> > + *
> > + * PHY_PWRGOOD is the sole synthesized status bit.  Real hardware asserts it
> > + * after PHY power and reset sequencing; the SDK driver polls it during every
> > + * full controller reset.  A virtual PHY has no settling interval or failure
> > + * condition, so the bit is permanently asserted and cannot be cleared by a
> > + * guest write.
> > + */
> > +static uint64_t k230_sdhci_fallback_read(void *opaque, hwaddr addr,
> > +                                        unsigned int size)
> > +{
> > +    K230SDHCIState *s = opaque;
> > +    uint64_t value = ldn_le_p(&s->fallback_regs[addr], size);
> > +
> > +    if (ranges_overlap(addr, size, K230_SDHCI_PHY_CNFG,
> > +                       sizeof(uint32_t)) && addr <= K230_SDHCI_PHY_CNFG) {
> > +        unsigned int shift = (K230_SDHCI_PHY_CNFG - addr) * 8;
> > +
> > +        value |= (uint64_t)K230_SDHCI_PHY_CNFG_PWRGOOD << shift;
> > +    }
> > +
> > +    return value;
> > +}
> > +
> > +static void k230_sdhci_fallback_write(void *opaque, hwaddr addr,
> > +                                     uint64_t value, unsigned int size)
> > +{
> > +    K230SDHCIState *s = opaque;
> > +
> > +    stn_le_p(&s->fallback_regs[addr], size, value);
> > +
> > +    /* PWRGOOD reflects PHY state and is not software writable. */
> > +    s->fallback_regs[K230_SDHCI_PHY_CNFG] |=
> > +        K230_SDHCI_PHY_CNFG_PWRGOOD;
> > +}
> > +
> > +static const MemoryRegionOps k230_sdhci_fallback_ops = {
> > +    .read = k230_sdhci_fallback_read,
> > +    .write = k230_sdhci_fallback_write,
> > +    .endianness = DEVICE_LITTLE_ENDIAN,
> > +    .valid = {
> > +        .min_access_size = 1,
> > +        .max_access_size = 4,
> > +        .unaligned = false,
> > +    },
> > +};
> > +
> > +static void k230_sdhci_reset(DeviceState *dev)
> > +{
> > +    K230SDHCIState *s = K230_SDHCI(dev);
> > +
> > +    memset(s->fallback_regs, 0, sizeof(s->fallback_regs));
> > +    s->fallback_regs[K230_SDHCI_PHY_CNFG] =
> > +        K230_SDHCI_PHY_CNFG_PWRGOOD;
> > +    device_cold_reset(DEVICE(&s->sdhci));
> > +}
> > +
> > +static void k230_sdhci_realize(DeviceState *dev, Error **errp)
> > +{
> > +    K230SDHCIState *s = K230_SDHCI(dev);
> > +    SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
> > +    SysBusDevice *sdhci_sbd = SYS_BUS_DEVICE(&s->sdhci);
> > +
> > +    memory_region_init(&s->container, OBJECT(s), "k230.sdhci-container",
> > +                       K230_SDHCI_REG_SIZE);
> > +    sysbus_init_mmio(sbd, &s->container);
> > +
> > +    memory_region_init_io(&s->iomem_fallback, OBJECT(s),
> > +                          &k230_sdhci_fallback_ops, s,
> > +                          "k230.sdhci-fallback",
> > +                          K230_SDHCI_REG_SIZE);
> > +    memory_region_add_subregion(&s->container, 0, &s->iomem_fallback);
> > +
> > +    if (!sysbus_realize(sdhci_sbd, errp)) {
> > +        return;
> > +    }
> > +    memory_region_add_subregion_overlap(
> > +        &s->container, 0, sysbus_mmio_get_region(sdhci_sbd, 0), 1);
> > +
> > +    memory_region_init_io(&s->iomem_preset, OBJECT(s),
> > +                          &k230_sdhci_preset_ops, s,
> > +                          "k230.sdhci-preset", K230_SDHCI_PRESET_SIZE);
> > +    memory_region_add_subregion_overlap(&s->container,
> > +                                        K230_SDHCI_PRESET_BASE,
> > +                                        &s->iomem_preset, 2);
> > +
> > +    memory_region_init_io(&s->iomem_pointer, OBJECT(s),
> > +                          &k230_sdhci_pointer_ops, s,
> > +                          "k230.sdhci-pointers", K230_SDHCI_POINTER_SIZE);
> > +    memory_region_add_subregion_overlap(&s->container,
> > +                                        K230_SDHCI_POINTER_BASE,
> > +                                        &s->iomem_pointer, 2);
> > +
> > +    sysbus_pass_irq(sbd, sdhci_sbd);
> > +    s->bus = qdev_get_child_bus(DEVICE(sdhci_sbd), "sd-bus");
> > +}
> > +
> > +static const VMStateDescription vmstate_k230_sdhci = {
> > +    .name = TYPE_K230_SDHCI,
> > +    .version_id = 1,
> > +    .minimum_version_id = 1,
> > +    .fields = (const VMStateField[]) {
> > +        VMSTATE_UINT8_ARRAY(fallback_regs, K230SDHCIState,
> > +                            K230_SDHCI_REG_SIZE),
> > +        VMSTATE_END_OF_LIST()
> > +    },
> > +};
> > +
> > +static void k230_sdhci_instance_init(Object *obj)
> > +{
> > +    K230SDHCIState *s = K230_SDHCI(obj);
> > +
> > +    object_initialize_child(obj, "generic-sdhci", &s->sdhci,
> > +                            TYPE_SYSBUS_SDHCI);
> > +
> > +    object_property_set_uint(OBJECT(&s->sdhci), "sd-spec-version",
> > +                             K230_SDHCI_SPEC_VERSION,
> > +                             &error_abort);
> > +    object_property_set_uint(OBJECT(&s->sdhci), "capareg",
> > +                             K230_SDHCI_CAPAREG_IMPLEMENTED,
> > +                             &error_abort);
> > +    object_property_set_uint(OBJECT(&s->sdhci), "uhs", UHS_I, &error_abort);
> > +}
> > +
> > +static void k230_sdhci_class_init(ObjectClass *klass, const void *data)
> > +{
> > +    DeviceClass *dc = DEVICE_CLASS(klass);
> > +
> > +    dc->desc = "Kendryte K230 SDHCI Controller";
> > +    dc->realize = k230_sdhci_realize;
> > +    device_class_set_legacy_reset(dc, k230_sdhci_reset);
> > +    dc->vmsd = &vmstate_k230_sdhci;
> > +    set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
> > +}
> > +
> > +static const TypeInfo k230_sdhci_type_info = {
> > +    .name = TYPE_K230_SDHCI,
> > +    .parent = TYPE_SYS_BUS_DEVICE,
> > +    .instance_size = sizeof(K230SDHCIState),
> > +    .instance_init = k230_sdhci_instance_init,
> > +    .class_init = k230_sdhci_class_init,
> > +};
> > +
> > +static void k230_sdhci_register_types(void)
> > +{
> > +    type_register_static(&k230_sdhci_type_info);
> > +}
> > +
> > +type_init(k230_sdhci_register_types)
> > diff --git a/hw/sd/meson.build b/hw/sd/meson.build
> > index b43d45bc56..a109635233 100644
> > --- a/hw/sd/meson.build
> > +++ b/hw/sd/meson.build
> > @@ -10,3 +10,4 @@ system_ss.add(when: 'CONFIG_ASPEED_SOC', if_true: files('aspeed_sdhci.c'))
> >  system_ss.add(when: 'CONFIG_ALLWINNER_H3', if_true: files('allwinner-sdhost.c'))
> >  system_ss.add(when: 'CONFIG_NPCM7XX', if_true: files('npcm7xx_sdhci.c'))
> >  system_ss.add(when: 'CONFIG_CADENCE_SDHCI', if_true: files('cadence_sdhci.c'))
> > +system_ss.add(when: 'CONFIG_K230_SDHCI', if_true: files('k230_sdhci.c'))
> > diff --git a/include/hw/sd/k230_sdhci.h b/include/hw/sd/k230_sdhci.h
> > new file mode 100644
> > index 0000000000..a8389f1de4
> > --- /dev/null
> > +++ b/include/hw/sd/k230_sdhci.h
> > @@ -0,0 +1,82 @@
> > +/*
> > + * Kendryte K230 SDHCI controller
> > + *
> > + * Copyright (c) 2026 Xin Xie <xinxie908@gmail.com>
> > + *
> > + * SPDX-License-Identifier: GPL-2.0-or-later
> > + */
> > +
> > +#ifndef HW_SD_K230_SDHCI_H
> > +#define HW_SD_K230_SDHCI_H
> > +
> > +#include "qemu/bitops.h"
> > +#include "hw/sd/sdhci.h"
> > +#include "qom/object.h"
> > +
> > +#define TYPE_K230_SDHCI "k230.sdhci"
> > +OBJECT_DECLARE_SIMPLE_TYPE(K230SDHCIState, K230_SDHCI)
> > +
> > +#define K230_SDHCI_REG_SIZE             0x1000
> > +
> > +/* K230 TRM reset values for Capabilities Registers 1 and 2. */
> > +#define K230_SDHCI_CAPABILITIES1_RESET  0x256ec881ULL
> > +#define K230_SDHCI_CAPABILITIES2_RESET  0x0800a177ULL
> > +#define K230_SDHCI_CAPAREG_RESET \
> > +    ((K230_SDHCI_CAPABILITIES2_RESET << 32) \
> > +    | K230_SDHCI_CAPABILITIES1_RESET)
> > +
> > +/* SDHCI Preset Value registers. */
> > +#define K230_SDHCI_PRESET_BASE           0x060
> > +#define K230_SDHCI_PRESET_SIZE           0x010
> > +#define K230_SDHCI_PRESET_INIT           0x060
> > +#define K230_SDHCI_PRESET_DEFAULT_SPEED  0x062
> > +#define K230_SDHCI_PRESET_HIGH_SPEED     0x064
> > +#define K230_SDHCI_PRESET_SDR12          0x066
> > +#define K230_SDHCI_PRESET_SDR25          0x068
> > +#define K230_SDHCI_PRESET_SDR50          0x06a
> > +#define K230_SDHCI_PRESET_SDR104         0x06c
> > +#define K230_SDHCI_PRESET_DDR50          0x06e
> > +#define K230_SDHCI_PRESET_INIT_RESET          0x00fa
> > +#define K230_SDHCI_PRESET_DEFAULT_SPEED_RESET 0x0004
> > +#define K230_SDHCI_PRESET_HIGH_SPEED_RESET    0x0002
> > +#define K230_SDHCI_PRESET_SDR12_RESET         0x0004
> > +#define K230_SDHCI_PRESET_SDR25_RESET         0x0002
> > +#define K230_SDHCI_PRESET_SDR50_RESET         0x0001
> > +#define K230_SDHCI_PRESET_SDR104_RESET        0x0000
> > +#define K230_SDHCI_PRESET_DDR50_RESET         0x0002
> > +
> > +/* SDHCI v4 extension-area pointer registers. */
> > +#define K230_SDHCI_POINTER_BASE         0x0e0
> > +#define K230_SDHCI_POINTER_SIZE         0x00c
> > +#define K230_SDHCI_P_UHS2_SETTINGS      0x0e0
> > +#define K230_SDHCI_P_UHS2_HOST_CAPAB    0x0e2
> > +#define K230_SDHCI_P_UHS2_TEST          0x0e4
> > +#define K230_SDHCI_P_EMBEDDED_CNTRL     0x0e6
> > +#define K230_SDHCI_P_VENDOR_AREA1       0x0e8
> > +#define K230_SDHCI_P_VENDOR_AREA2       0x0ea
> > +#define K230_SDHCI_P_UHS2_SETTINGS_RESET    0x0000
> > +#define K230_SDHCI_P_UHS2_HOST_CAPAB_RESET  0x0f58
> > +#define K230_SDHCI_P_UHS2_TEST_RESET        0x0f68
> > +#define K230_SDHCI_P_EMBEDDED_CNTRL_RESET   0x0f6c
> > +#define K230_SDHCI_P_VENDOR_AREA1_RESET     0x0500
> > +#define K230_SDHCI_P_VENDOR_AREA2_RESET     0x0384
> > +
> > +/* DWC MSHC PHY register block. */
> 
> nits: remove the ending period.
> Please fix this globally in this patch series.
> 
> > +#define K230_SDHCI_PHY_CNFG             0x300
> > +#define K230_SDHCI_PHY_CNFG_RSTN        BIT(0)
> > +#define K230_SDHCI_PHY_CNFG_PWRGOOD     BIT(1)
> > +
> > +struct K230SDHCIState {
> > +    SysBusDevice parent_obj;
> > +
> > +    MemoryRegion container;
> > +    MemoryRegion iomem_fallback;
> > +    MemoryRegion iomem_preset;
> > +    MemoryRegion iomem_pointer;
> > +    BusState *bus;
> > +    uint8_t fallback_regs[K230_SDHCI_REG_SIZE];
> > +
> > +    SDHCIState sdhci;
> > +};
> > +
> > +#endif
> 
> Regards,
> Bin



