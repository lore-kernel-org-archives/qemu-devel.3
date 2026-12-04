Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46EF9606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cLu9fuNV;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EQbBECtk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZUx9-0005Dn-HB; Fri, 04 Dec 2026 10:12:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xZUx6-0005DT-QM
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:12:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xZUx3-0002cj-Vu
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:12:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796397116;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=wgdwBC6b2wEM7jp+rKH+BEb0L5ZGFeXuF+qleW7Xuq8=;
 b=cLu9fuNV3zyTOyvzgUPjozxz8Vqq0hWM1ODaT4Pf0Dh60fnPntNlwG6BOmBQWPdaItDeUn
 scHfU+Cz2p4o6KyTLkmOrJMJVSH4Oifux2J5ApsrWlQxN/9NwWefk+BkdOgEHj2o3782LC
 WmPfmrXxanE6cg345U64Xn6rKAtTFE0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-44-5GhDHA_WOY2MKsSy1PeW7A-1; Fri, 4 Dec 2026 15:11:53 +0000
X-MC-Unique: 5GhDHA_WOY2MKsSy1PeW7A-1
X-Mimecast-MFC-AGG-ID: 5GhDHA_WOY2MKsSy1PeW7A_1796397112
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bb68d624baso9207955e9.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796397112; x=1797001912; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wgdwBC6b2wEM7jp+rKH+BEb0L5ZGFeXuF+qleW7Xuq8=;
 b=EQbBECtk+NQg5BgljXNf3R++CLwOicb6iQvhX3bOIKUO+2FnCPo2NUzAtQD3/yggN9
 sVvWvG5s7OffOU5NHKR/Y1ECcuGs/JBQtmrHM0N+VxCMcD9mdspVVDevYoRIJYeODIfP
 j40ZIwGXSgRAQpJOSGqAIEYXs/rwA7XT/PmnylYjylqEaw2wmf20MgDcKc6vs3f9pmyl
 NmxKQJvJoW+he16pukFHBB/fmBCDkrQOsv7BnlOYa+mTkWwLC+fQjNnupUMFu39MPXe1
 X2ZEBu2akKCtSfW8LxXR9vDh9sC/OxPsu5XbMgmczw+qSPRLBZcth7o4HOyOHKg57unb
 jDxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796397112; x=1797001912;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wgdwBC6b2wEM7jp+rKH+BEb0L5ZGFeXuF+qleW7Xuq8=;
 b=pg/uHRA+SRA8/PZNqSy2LBsnP+nfZOonUiPg54MFjwXtxIli/tKU2TRx00HW+UzUjo
 THmQ9cE+VRhQHAoEWc2ADMxsg2DK4DHKMjxfIqmWi+0frjtlVYAlMnQpkmUulnhmixiu
 5/4g1dHzI1TWL+zCsskWnvkljyfAZyDs8kZs17DmkWQQ9uaZPSuTaVloE3VKSw51Nu+V
 DIGtOKVUhBKPMIfR/0jOgDxG0al3V3UcRtf8eC/bnMzBmIxeRQbL97/jpB6ltnbaa/Dl
 IckW1BrhJ5DtHtKqp607vvkPgIn2pO6TSH2J/7EiOWa8JPnNzG0d91LJIKzJ7wYvMpSW
 TX8g==
X-Forwarded-Encrypted: i=1;
 AL+hErGZP8ECUV32NIX47lR5stP0kVx+Hgj8DkEqDKjk9LwCQk1KCa7REwAM+dKeGpcotrxAK/qc9taUrSK0@nongnu.org
X-Gm-Message-State: APuU4Z87gFDdvbws8h+17nZ7g2aD+WMNxlIPO+/03ETi/1+5uQb3YigK
 Sc94IBavtrUOOUbSG9kglRB1e3mvFJKYizOZRDpm5GsY5OEDmIxK7uTKR62f39P8Bp2otSiiIss
 wr6X18YlARhDdHQ+gxgN+Ghy+QhleHnzeYz5SzAs6DBJoV5LDdsc4qO61foLT/LFZ
X-Gm-Gg: AZFdTZcdB7XLdKA7d+2wcdbgI7dGEAOJNv2U5CXacuOqLAjBIy95NuWYpXQisR2f3+D
 twmU0ejbA9ThgqcK9UnUW+R9/11o2a5SAV/MHZ1JFgevA1832sRlvfl3vu+esNAJrAwLsxAWpbk
 AoYYo77GDffF89nUrHnbQGBPSRfgNA6IC1C6kc2XI0I39SJjzhh5PtkbahC1DdXklqTsp06ZREQ
 wbFE5Gj6p66K0qJSWldyE7QlhKiIIdU93ohuieTj8C7/l/L3Eix64fic7XxqP8BHUBp5AIYHMQi
 d3yJjEsrtKwtW033vpZ3rgw1ZkgnJqdr1b5Wz4v8pVjdn009fMwTxr+jZBJbAMpBMQsKhrsPldB
 vH7iit/0JSoncCuLKzkKkBPdn/OzuJsfApeVtBGXVbiCfPPtlz/sUPJX9BVez1dPbdBCzBK1XiZ
 /+LtHCIzqxfYGg
X-Received: by 2002:a05:600c:3f0f:b0:4a3:12fb:1ee7 with SMTP id
 5b1f17b1804b1-4bbeb8bb3e2mr40377055e9.25.1796397112278; 
 Fri, 04 Dec 2026 07:11:52 -0800 (PST)
X-Received: by 2002:a05:600c:3f0f:b0:4a3:12fb:1ee7 with SMTP id
 5b1f17b1804b1-4bbeb8bb3e2mr40376425e9.25.1796397111678; 
 Fri, 04 Dec 2026 07:11:51 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00dafdfsm156730585e9.12.2026.12.04.07.11.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 07:11:51 -0800 (PST)
Message-ID: <10e9a5c0-383c-451b-88d1-bd71aac9ece6@redhat.com>
Date: Fri, 4 Dec 2026 16:11:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v3] vfio/pci: Wait for RTX 5090 firmware after reset
To: "Gustavo A." <gustavogyn@gmail.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <179633817067.680876.16902876821555166101@gmail.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <179633817067.680876.16902876821555166101@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-22.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On 12/3/26 23:49, Gustavo A. wrote:
> From: "Gustavo A." <gustavogyn@gmail.com>
> 
> Updating the host from CachyOS 7.2.10 to 7.3 exposed grey display output
> on an RTX 5090 passthrough setup after the guest booted Linux. The
> triggering kernel change is unknown. 

Did you try bisecting the kernel to identify the root cause ?

> Restricting BAR1 to 4 KiB mappings
> masks the failure; waiting for firmware readiness also restores output
> with stock KVM, unmodified VFIO and verified 1 GiB BAR1 mappings.

So it seems related to huge pfnmap changes in the kernel ?

could it be commit e384abeb559d "mm/huge_memory: bypass THP tuneables for
huge pfnmap mappings" ?

With 4K mappings, the fault overhead slows the guest firmware display setup
enough for the FSP to finish its init. The issue becomes "visible" with
huge page faults.

> The RTX 5090's Firmware Security Processor (FSP) can still be
> initializing after PCI reset completes. Poll for the BAR firewall to
> open and the FSP boot status to report ready before guest firmware runs.
> Match the physical RTX 5090 PCI ID before applying guest overrides,
> prevent guest overrides from selecting Radeon reset quirks on an RTX
> 5090, and honor x-no-geforce-quirks.
> 
> Run the wait in the reset exit phase rather than a device resetfn.

Should be done separately. There is a series converting VFIO devices
to Resettable.

> During a VM reset, VFIO's shared bus reset handler runs in the hold
> phase and can execute after the GPU's own reset callback. Guest config
> writes requesting FLR or a D3hot-to-D0 transition go through VFIO
> separately from this QEMU reset path.
> 
> Use raw VFIO region access for the config and BAR reads. Temporarily
> enable PCI memory decoding via byte writes (preserving the kernel-managed
> INTx-disable bit) if needed, then restore it on exit. Bound both polls
> with one five-second monotonic deadline. A completed read of all ones
> can occur while registers are inaccessible and satisfies neither
> readiness check, so polling continues until ready or timeout while
> explicit VFIO I/O errors return immediately. Report readiness and
> cleanup failures separately without terminating QEMU.
> 
> Link: https://github.com/NVIDIA/open-gpu-kernel-modules/blob/e6a2e01579fbbd1ca2ed43fef2ee2589e9bd8bd9/src/nvidia/src/kernel/gpu/fsp/arch/blackwell/kern_fsp_gb202.c
> Link: https://github.com/NVIDIA/open-gpu-kernel-modules/blob/e6a2e01579fbbd1ca2ed43fef2ee2589e9bd8bd9/src/nvidia/src/kernel/gpu/bif/arch/blackwell/kernel_bif_gb202.c

There are too much changes in one patch. This should be a series
introducing progressively the changes.


> Signed-off-by: Gustavo A. <gustavogyn@gmail.com>
> ---
> 
> Hi Alex,
> 
> Resending as v3 over SMTP because Gmail wrapped long lines in v2 and
> broke git am on Patchwork. No functional changes since v2, just rebased
> onto v11.2.0-rc3 (f210851).
> 
> Summary of changes since v1:
> - Moved the wait from resetfn into ResettableClass phases.exit so it
>    runs after shared VFIO bus resets in the hold phase.
> - Detect the physical RTX 5090 in vfio_pci_config_setup() before guest
>    ID overrides, prevent Radeon resetfn selection for it, and honor
>    x-no-geforce-quirks.
> - Poll with raw VFIO region_read() at 10 ms intervals under one 5 s
>    deadline; keep polling on transient 0xffffffff reads and return
>    immediately on VFIO I/O errors.
> - Retry -EINTR and report PCI_COMMAND_MEMORY restore failures separately.
> 
> AI tools assisted with this patch. I know QEMU declines AI-derived
> submissions without an exception, so let me know if an exception makes
> sense here or if these findings are only useful as reference for a
> clean-room patch.

There are no exception to the policy. But it evolves with time. Let's
work on cleaning up this proposal, without AI please.

> 
> Physical monitor testing on the RTX 5090 (1 GiB BAR1, stock KVM, native
> VFIO) was done on the earlier revision; this reset_exit revision has
> been build- and smoke-tested on master and 11.1.4.
> 
> Main feedback I am looking for is whether phases.exit is the right place
> to wait, and whether the 5 s timeout and report-and-continue behavior
> look reasonable.

5s is an upper bound. A typical FSP boot is ~1s IIUC. The alternative
would be an async wait, which reset phases don't support. The solution
looks ok to me with opt-out knob.

> 
> Thanks,
> Gustavo
> 
>   hw/vfio/pci-quirks.c | 129 +++++++++++++++++++++++++++++++++++++++++++
>   hw/vfio/pci.c        |  36 +++++++++---
>   hw/vfio/pci.h        |   6 ++
>   hw/vfio/trace-events |   1 +
>   4 files changed, 163 insertions(+), 9 deletions(-)
> 
> diff --git a/hw/vfio/pci-quirks.c b/hw/vfio/pci-quirks.c
> index a38a0e7..6b03d8b 100644
> --- a/hw/vfio/pci-quirks.c
> +++ b/hw/vfio/pci-quirks.c
> @@ -1354,8 +1354,137 @@ out:
>       return ret;
>   }
>   
> +/*
> + * GB202's Firmware Security Processor can still be initializing when PCI
> + * reset completes.
> + */
> +#define NVIDIA_GB202_BAR_FIREWALL 0x2b8
> +#define NVIDIA_GB202_BAR_BLOCKED BIT(24)
> +#define NVIDIA_GB202_FSP_STATUS 0xad00bc
> +#define NVIDIA_GB202_FSP_READY 0xff
> +
> +/*
> + * PCI_COMMAND_MEMORY is in the low byte. Leave the kernel-managed INTx
> + * disable bit in the high byte alone, and verify that the write took effect.
> + */
> +static int vfio_gb202_set_memory_decode(VFIOPCIDevice *vdev, bool enable,
> +                                        bool *restore_decode)
> +{
> +    bool wrote = false;
> +    uint8_t command;
> +    int ret, retries = 3;
> +
> +    /* Cleanup must also be able to retry after the readiness timeout. */
> +    do {
> +        ret = vfio_pci_config_space_read(vdev, PCI_COMMAND, 1, &command);
> +        if (ret != 1) {
> +            continue;
> +        }
> +        if (command == UINT8_MAX) {
> +            return -EIO;
> +        }
> +        if (!!(command & PCI_COMMAND_MEMORY) == enable) {
> +            return 0;
> +        }
> +        if (wrote) {
> +            return -EIO;
> +        }
> +
> +        /* Even a failed write may have changed the device. */
> +        if (restore_decode) {
> +            *restore_decode = true;
> +        }
> +        command ^= PCI_COMMAND_MEMORY;
> +        ret = vfio_pci_config_space_write(vdev, PCI_COMMAND, 1, &command);
> +        wrote = ret == 1;
> +    } while (ret == 1 || (ret == -EINTR && retries-- > 0));

is all that code justified for a one-byte write  ...

check vfio_radeon_reset() btw. Not the best example but anyhow,
let's keep it simple and not over engineered (by AI).

> +
> +    return ret < 0 ? ret : -EIO;
> +}
> +
> +static int vfio_gb202_poll(VFIODevice *vbasedev, uint8_t region, off_t offset,
> +                           uint32_t mask, uint32_t expected, int64_t deadline)
> +{
> +    for (;;) {
> +        int64_t remaining;
> +        uint32_t value;
> +        int ret;
> +
> +        ret = vbasedev->io_ops->region_read(vbasedev, region, offset,
> +                                            sizeof(value), &value);
> +        if (ret == sizeof(value)) {
> +            /* An all-ones read during reset matches neither ready state. */
> +            if ((le32_to_cpu(value) & mask) == expected) {
> +                return 0;
> +            }
> +        } else if (ret != -EINTR) {

-EINTR can't happen. Please simplify.

> +            return ret < 0 ? ret : -EIO;
> +        }
> +
> +        remaining = deadline - g_get_monotonic_time();
> +        if (remaining <= 0) {
> +            return -ETIMEDOUT;
> +        }
> +        g_usleep(MIN(remaining, 10 * G_TIME_SPAN_MILLISECOND));


use qemu_clock_get* routines.

> +    }
> +}
> +
> +void vfio_pci_gb202_wait_ready(VFIOPCIDevice *vdev)
> +{
> +    VFIODevice *vbasedev = &vdev->vbasedev;
> +    VFIORegion *bar0 = &vdev->bars[0].region;
> +    int64_t deadline = g_get_monotonic_time() + 5 * G_TIME_SPAN_SECOND;

use qemu_clock_get* routines.

> +    bool restore_decode = false;
> +    int ret, restore_ret;
> +
> +    if (vdev->config_size < NVIDIA_GB202_BAR_FIREWALL + sizeof(uint32_t) ||
> +        vdev->bars[0].ioport || !(bar0->flags & VFIO_REGION_INFO_FLAG_READ) ||
> +        bar0->size < NVIDIA_GB202_FSP_STATUS + sizeof(uint32_t)) {


That's a lot of conditions under one if. May be split.

> +        ret = -ENODEV;
> +        goto out;

instead can't we do an early return with an error ?


> +    }
> +
> +    /* The BAR firewall must open before BAR0 can be accessed. */
> +    ret = vfio_gb202_poll(vbasedev, VFIO_PCI_CONFIG_REGION_INDEX,
> +                          NVIDIA_GB202_BAR_FIREWALL, NVIDIA_GB202_BAR_BLOCKED,
> +                          0, deadline);
> +    if (ret) {
> +        goto out;
> +    }
> +    ret = vfio_gb202_set_memory_decode(vdev, true, &restore_decode);
> +    if (!ret) {
> +        ret = vfio_gb202_poll(vbasedev, VFIO_PCI_BAR0_REGION_INDEX,
> +                              NVIDIA_GB202_FSP_STATUS, UINT32_MAX,
> +                              NVIDIA_GB202_FSP_READY, deadline);
> +    }
> +
> +out:
> +    if (ret) {
> +        error_report("vfio: %s: GB202 firmware readiness check failed: %s",
> +                     vbasedev->name, strerror(-ret));
> +    }
> +    if (restore_decode) {
> +        restore_ret = vfio_gb202_set_memory_decode(vdev, false, NULL);
> +        if (restore_ret) {
> +            error_report("vfio: %s: failed to restore GB202 PCI memory "
> +                         "decoding: %s", vbasedev->name,
> +                         strerror(-restore_ret));
> +            if (!ret) {
> +                ret = restore_ret;
> +            }
> +        }
> +    }
> +    trace_vfio_quirk_nvidia_gb202_reset(vbasedev->name, ret);
> +}
> +
>   void vfio_setup_resetfn_quirk(VFIOPCIDevice *vdev)
>   {
> +    /* Guest ID overrides must not select a Radeon reset on an RTX 5090. */
> +    if (vdev->is_rtx_5090) {
> +        vdev->resetfn = NULL;
> +        return;
> +    }

Please drop.

> +
>       switch (vdev->vendor_id) {
>       case 0x1002:
>           switch (vdev->device_id) {
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index cb7cc01..6164615 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -1141,8 +1141,8 @@ static bool vfio_pci_load_rom(VFIOPCIDevice *vdev, Error **errp)
>   }
>   
>   /* "Raw" read of underlying config space. */
> -static int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
> -                                      uint32_t size, void *data)
> +int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
> +                               uint32_t size, void *data)

Other patch.

>   {
>       return vdev->vbasedev.io_ops->region_read(&vdev->vbasedev,
>                                                 VFIO_PCI_CONFIG_REGION_INDEX,
> @@ -1150,8 +1150,8 @@ static int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
>   }
>   
>   /* "Raw" write of underlying config space. */
> -static int vfio_pci_config_space_write(VFIOPCIDevice *vdev, off_t offset,
> -                                       uint32_t size, void *data)
> +int vfio_pci_config_space_write(VFIOPCIDevice *vdev, off_t offset,
> +                                uint32_t size, void *data)
>   {
>       return vdev->vbasedev.io_ops->region_write(&vdev->vbasedev,
>                                                  VFIO_PCI_CONFIG_REGION_INDEX,
> @@ -3428,6 +3428,12 @@ bool vfio_pci_config_setup(VFIOPCIDevice *vdev, Error **errp)
>           return false;
>       }
>   
> +    /* Match the host RTX 5090 before applying guest PCI ID overrides. */
> +    vdev->is_rtx_5090 = !vbasedev->proxy && !vbasedev->mdev &&
> +        pci_get_word(pdev->config + PCI_VENDOR_ID) == PCI_VENDOR_ID_NVIDIA &&
> +        pci_get_word(pdev->config + PCI_DEVICE_ID) == 0x2b85 &&
> +        pdev->config[PCI_CLASS_DEVICE + 1] == PCI_BASE_CLASS_DISPLAY;
> +


This is not incorrect but all existing quirks match guest-visible IDs
(vfio_pci_is()) by convention. That's another problem to address I think.

Please read below for an alternative.


>       /* vfio emulates a lot for us, but some bits need extra love */
>       vdev->emulated_config_bits = g_malloc0(vdev->config_size);
>   
> @@ -3769,9 +3775,9 @@ static void vfio_exitfn(PCIDevice *pdev)
>       }
>   }
>   
> -static void vfio_pci_reset(DeviceState *dev)
> +static void vfio_pci_reset_hold(Object *obj, ResetType type)
>   {
> -    VFIOPCIDevice *vdev = VFIO_PCI_DEVICE(dev);
> +    VFIOPCIDevice *vdev = VFIO_PCI_DEVICE(obj);
>   
>       /* Do not reset the device during qemu_system_reset prior to cpr load */
>       if (cpr_is_incoming()) {
> @@ -3813,6 +3819,16 @@ post_reset:
>       vfio_pci_post_reset(vdev);
>   }
>   
> +static void vfio_pci_reset_exit(Object *obj, ResetType type)
> +{
> +    VFIOPCIDevice *vdev = VFIO_PCI_DEVICE(obj);
> +
> +    /* Shared VFIO bus resets also run in the hold phase. */
> +    if (vdev->is_rtx_5090 && !vdev->no_geforce_quirks && !cpr_is_incoming()) {
> +        vfio_pci_gb202_wait_ready(vdev);

how about :

       if (!vdev->no_geforce_quirks && !cpr_is_incoming() &&
           vfio_is_base_display(vdev)) {
           vfio_pci_gb202_wait_ready(vdev);
       }


and move detection into vfio_pci_gb202_wait_ready() itself.

> +    }
> +}
> +
>   static void vfio_pci_init(Object *obj)
>   {
>       PCIDevice *pci_dev = PCI_DEVICE(obj);
> @@ -3954,8 +3970,10 @@ static void vfio_pci_class_init(ObjectClass *klass, const void *data)
>   {
>       DeviceClass *dc = DEVICE_CLASS(klass);
>       PCIDeviceClass *pdc = PCI_DEVICE_CLASS(klass);
> +    ResettableClass *rc = RESETTABLE_CLASS(klass);
>   
> -    device_class_set_legacy_reset(dc, vfio_pci_reset);
> +    rc->phases.hold = vfio_pci_reset_hold;
> +    rc->phases.exit = vfio_pci_reset_exit;
>       device_class_set_props(dc, vfio_pci_properties);
>       object_class_property_add_str(klass, "fd", NULL, vfio_pci_set_fd);
>       dc->vmsd = &vfio_cpr_pci_vmstate;
> @@ -4021,8 +4039,8 @@ static void vfio_pci_class_init(ObjectClass *klass, const void *data)
>                                             "clique for device [0-15]");
>       object_class_property_set_description(klass, /* 2.12 */
>                                             "x-no-geforce-quirks",
> -                                          "Disable GeForce quirks (for NVIDIA Quadro/GRID/Tesla). "
> -                                          "Improves performance");
> +                                          "Disable GeForce MMIO quirks and "
> +                                          "the RTX 5090 firmware wait");

No. Add a new 'x-no-nvidia-fsp-wait' knob.


>       object_class_property_set_description(klass, /* 2.12 */
>                                             "display",
>                                             "Enable display support for device, ex. vGPU");
> diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
> index 7ff52e9..951b77a 100644
> --- a/hw/vfio/pci.h
> +++ b/hw/vfio/pci.h
> @@ -179,6 +179,7 @@ struct VFIOPCIDevice {
>       bool no_kvm_msi;
>       bool no_kvm_msix;
>       bool no_geforce_quirks;
> +    bool is_rtx_5090;

unused now.

>       bool no_kvm_ioeventfd;
>       bool no_vfio_ioeventfd;
>       bool enable_ramfb;
> @@ -226,6 +227,10 @@ void vfio_pci_intx_eoi(VFIODevice *vbasedev);
>   void vfio_pci_teardown_msi(VFIOPCIDevice *vdev);
>   
>   /* Config space */
> +int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
> +                               uint32_t size, void *data);
> +int vfio_pci_config_space_write(VFIOPCIDevice *vdev, off_t offset,
> +                                uint32_t size, void *data);

That's another patch.

Thanks,

C.


>   uint32_t vfio_pci_read_config(PCIDevice *pdev, uint32_t addr, int len);
>   void vfio_pci_write_config(PCIDevice *pdev,
>                              uint32_t addr, uint32_t val, int len);
> @@ -256,6 +261,7 @@ void vfio_bar_quirk_setup(VFIOPCIDevice *vdev, int nr);
>   void vfio_bar_quirk_exit(VFIOPCIDevice *vdev, int nr);
>   void vfio_bar_quirk_finalize(VFIOPCIDevice *vdev, int nr);
>   void vfio_setup_resetfn_quirk(VFIOPCIDevice *vdev);
> +void vfio_pci_gb202_wait_ready(VFIOPCIDevice *vdev);
>   bool vfio_add_virt_caps(VFIOPCIDevice *vdev, Error **errp);
>   void vfio_rom_quirk_setup(VFIOPCIDevice *vdev);
>   void vfio_quirk_reset(VFIOPCIDevice *vdev);
> diff --git a/hw/vfio/trace-events b/hw/vfio/trace-events
> index bfdaf22..7c64373 100644
> --- a/hw/vfio/trace-events
> +++ b/hw/vfio/trace-events
> @@ -80,6 +80,7 @@ vfio_quirk_ati_bonaire_reset_no_smc(const char *name) "%s"
>   vfio_quirk_ati_bonaire_reset_timeout(const char *name) "%s"
>   vfio_quirk_ati_bonaire_reset_done(const char *name) "%s"
>   vfio_quirk_ati_bonaire_reset(const char *name) "%s"
> +vfio_quirk_nvidia_gb202_reset(const char *name, int ret) "%s ret %d"
>   vfio_ioeventfd_exit(const char *name, uint64_t addr, unsigned size, uint64_t data) "%s+0x%"PRIx64"[%d]:0x%"PRIx64
>   vfio_ioeventfd_handler(const char *name, uint64_t addr, unsigned size, uint64_t data) "%s+0x%"PRIx64"[%d] -> 0x%"PRIx64
>   vfio_ioeventfd_init(const char *name, uint64_t addr, unsigned size, uint64_t data, bool vfio) "%s+0x%"PRIx64"[%d]:0x%"PRIx64" vfio:%d"


