Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF247606A33E
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GE0GfT3q;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=au3Higg+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayNT-0000Ft-QD; Tue, 08 Dec 2026 11:49:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xayND-0000EW-Ah
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:49:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xayN9-00054l-U0
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:49:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796748539;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=t9pp0nRPXi807NRJo7OCEdANKOwM0RYyIEBbyZ+1h4w=;
 b=GE0GfT3qzWDbTLY6f8YaxwkLZgHneXISL6gQzbdWAeLEXN+jcFjc85TgNNmOImr6p+FZiQ
 0BzlLmKEW4710JMfTvemKRlyWEXW6DNa4+fyQZVev/9yoICdVa4LWT52qAlfTP3ZBHAtiR
 b4QHcvaH3lyVE2Pm21+phZxK5mmHCFc=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-368-Tw5t7kcKPdiHk-25gBp6lg-1; Tue, 8 Dec 2026 16:48:56 +0000
X-MC-Unique: Tw5t7kcKPdiHk-25gBp6lg-1
X-Mimecast-MFC-AGG-ID: Tw5t7kcKPdiHk-25gBp6lg_1796748535
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bc0743d26bso8733525e9.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796748535; x=1797353335; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=t9pp0nRPXi807NRJo7OCEdANKOwM0RYyIEBbyZ+1h4w=;
 b=au3Higg+B9CMXp9nJoEuwzHvUzt21wqs2bVYqikR9b0tlj56rCMSHLSAtkSX9PmHCW
 m/BJzVYDnuHyZCufEzwGcZoRENQzvi7sL5x0BFn3evxlr3zMHXV2gqC2pTb3DnIY1ae5
 9tltd8Omu5crbsAq87HwRMdwK4t5Qk+8fznPDrtD/14UKC8s6zFiji27wxHVD7b4mUu1
 DDwJL6io+cBolGiReyj1gq2gMnDUXhHrCLA54P5GQUUuHSWsi7OSDjWrBPPbw83dUrU4
 o9mrq8xKPGMdWkY2FHfoQ5SRvjFNW2/ToPSnwITx7v3a0dDNRj48tNsWDgQEErHAeW6d
 mLUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796748535; x=1797353335;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=t9pp0nRPXi807NRJo7OCEdANKOwM0RYyIEBbyZ+1h4w=;
 b=BxDZVjwYAGdhWbLcCFll7IYj4GsC40ZpNeYCujLiB7PSyE+DGzlKCzKSl//4YwTuTg
 zCuZXflN0Gcmw9LvE3b+kTkZxUXasAoghJna0wwq0vkh8jhOmEZXXOFuROAc8hK9K51D
 kN0ddihwRLZaCLkxyVD7U1qkzMeZicgoqvSec6V8YiLfZ0hdzPXdLzCigy1Yw5DIIQUf
 QAMG61uodZoib5LNIAWJGofibTPo0XIjYiXr5Z8HbrvDm/4eZs7NiZKx/nluytR4vU48
 nNKw5FUaf3dsC/TOiW6Fuj1k6xB4yC2ncUbvrPSttGyOg9oWfc23Sp/7PiGOXk4Pnimp
 9xqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHXZa5AWG5XPhln2AUA530D1sWB7Wboko5lRbQpIuQLmLfJorjOgkoXxVgxdJse3/AJ/K9DSwcRTJmG@nongnu.org
X-Gm-Message-State: APuU4Z8MTnsNzyhvM97CWslw5R4f8pSPTInCVA0Ugvw+FuU8/Vzs3bfG
 sog+JO2i00SwMlaZ7qhgC+PMXXA+rHiXmE4GJUSIVX+JhGXUgLHe4+lxDWkvwbRzmKIWg/Ejbb9
 jtDiCkjyxoGw9l7I393CBrxcdWaNnDqQQjvZBAnZ1lEfhmvOLUsivQ6IfBDHK9q14
X-Gm-Gg: AZFdTZes+kjxIocKkvbRrsar7Xw82UxfL/rrRpDHbV2VoHyNM5fpcvFD6ErK0x0JIwW
 PskTPMpl4PDahmUDGUzdAZklr6Eid7nq72Zlw8j48NMjaWovKAD1J/SuVc9dNNlDIsTJT014F3r
 0PAA0vayb2pcbEgMcIkafM9b1XM/XtjMt4w/D/DDEQdtmaHtZXQw31UpZSBNY+zzuC1tpazbUUq
 Cu0pCg6s2eMczVsnL3x+9JkXdxPNkiP7hG2ERh+xFnivsPyCsNZP1N2JEUaRWuvcIOAXzA579gP
 8gGAx9P+u3U+Ix4y1rcltDqWYKC4vGzLFA3QvixHYnPQHQwm3TIRG3sWfajA8uL/4z7Fmp9XTzq
 Uk85lhN9uiMKsfFvwRAdT4O8ka3TEQ9o6DHJXL5w9zJ2y4rYg7DPaq/sah6GJsi5pDYcGNru0Ia
 CuxPcOHwmfFUjU
X-Received: by 2002:a05:600c:3b8a:b0:4a2:1a:a129 with SMTP id
 5b1f17b1804b1-4bbeb8de4c3mr293591265e9.35.1796748534677; 
 Tue, 08 Dec 2026 08:48:54 -0800 (PST)
X-Received: by 2002:a05:600c:3b8a:b0:4a2:1a:a129 with SMTP id
 5b1f17b1804b1-4bbeb8de4c3mr293590815e9.35.1796748534149; 
 Tue, 08 Dec 2026 08:48:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc078a2796sm34928245e9.0.2026.12.08.08.48.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:48:53 -0800 (PST)
Message-ID: <c401d6a3-23d1-48d4-bbdc-12ba4c6b0ed3@redhat.com>
Date: Tue, 8 Dec 2026 17:48:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/3] vfio/pci: Wait for NVIDIA GB202 FSP readiness
 after reset
To: "Gustavo A." <gustavogyn@gmail.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <179668815252.363858.34927632608875240@gmail.com>
 <179668815252.363858.10003438535287970294@gmail.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <179668815252.363858.10003438535287970294@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-22.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 01:02, Gustavo A. wrote:
> From: "Gustavo A." <gustavogyn@gmail.com>
> 
> A GB202 card (RTX 5090, 10de:2b85) assigned to a guest can come up
> with a blank console. Tested on a Linux 7.3 host (x86_64, KVM + VFIO)
> passing through an RTX 5090 to a Linux/Windows 11 guest (UEFI/OVMF).
> Seen on both cold VM boot and guest warm reboot when huge BAR
> mappings (1G BAR1) let the guest reach the GPU fast enough to race
> the GPU's firmware boot.
> 
> According to NVIDIA's open-gpu-kernel-modules driver [1], on
> Blackwell the boot FSM runs the Firmware Security Processor (FSP)
> out of chip reset, and until the FSP has completed boot it keeps
> the card's BARs firewalled. A guest that reaches the card in this
> window gets blocked accesses.
> 
> Wait for the FSP/GPU firmware during the reset exit phase, once any
> shared bus resets from the hold phase have finished.
> 
> For matching devices, poll config space until MMIO is unblocked.
> Then temporarily enable memory decoding with a 1-byte raw config
> write to preserve the high byte of PCI_COMMAND. Poll BAR0 until the
> firmware reports ready, then restore PCI_COMMAND. If an error or
> timeout occurs, log it and keep the VM running.
> 
> The wait is bounded at 5s, matching the timeout in NVIDIA's driver.
> It can be disabled by a new "x-no-nvidia-fsp-wait" property.
> 
> [1] https://github.com/NVIDIA/open-gpu-kernel-modules/
> 
> Link: https://github.com/NVIDIA/open-gpu-kernel-modules/blob/e6a2e01579fbbd1ca2ed43fef2ee2589e9bd8bd9/src/nvidia/src/kernel/gpu/fsp/arch/blackwell/kern_fsp_gb202.c
> Link: https://github.com/NVIDIA/open-gpu-kernel-modules/blob/e6a2e01579fbbd1ca2ed43fef2ee2589e9bd8bd9/src/nvidia/src/kernel/gpu/bif/arch/blackwell/kernel_bif_gb202.c
> AI-used-for: code (prototype)
> Signed-off-by: Gustavo A. <gustavogyn@gmail.com>
> ---
>   hw/vfio/pci-quirks.c | 118 +++++++++++++++++++++++++++++++++++++++++++
>   hw/vfio/pci.c        |  16 ++++++
>   hw/vfio/pci.h        |   2 +
>   hw/vfio/trace-events |   1 +
>   4 files changed, 137 insertions(+)
> 
> diff --git a/hw/vfio/pci-quirks.c b/hw/vfio/pci-quirks.c
> index a38a0e7..d146658 100644
> --- a/hw/vfio/pci-quirks.c
> +++ b/hw/vfio/pci-quirks.c
> @@ -18,6 +18,7 @@
>   #include "qemu/main-loop.h"
>   #include "qemu/module.h"
>   #include "qemu/range.h"
> +#include "qemu/timer.h"
>   #include "qapi/error.h"
>   #include "qapi/visitor.h"
>   #include <sys/ioctl.h>
> @@ -1354,6 +1355,123 @@ out:
>       return ret;
>   }
>   
> +#define NVIDIA_GB202_BAR_FIREWALL 0x2b8
> +#define NVIDIA_GB202_BAR_BLOCKED BIT(24)
> +#define NVIDIA_GB202_FSP_STATUS 0xad00bc
> +#define NVIDIA_GB202_FSP_READY 0xff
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
> +
> +        if (ret != sizeof(value)) {
> +            return ret < 0 ? ret : -EIO;
> +        }
> +
> +        if ((le32_to_cpu(value) & mask) == expected) {
> +            return 0;
> +        }
> +
> +        remaining = deadline - qemu_clock_get_ms(QEMU_CLOCK_REALTIME);
> +
> +        if (remaining <= 0) {
> +            return -ETIMEDOUT;
> +        }
> +
> +        g_usleep(MIN(remaining, 10) * 1000);
> +    }
> +}
> +
> +void vfio_pci_gb202_wait_ready(VFIOPCIDevice *vdev)
> +{
> +    VFIODevice *vbasedev = &vdev->vbasedev;
> +    VFIORegion *bar0 = &vdev->bars[0].region;
> +    int64_t deadline;
> +    uint8_t orig_cmd, cmd;
> +    bool restore_decode = false;
> +    int ret;
> +
> +    if (!vfio_pci_is(vdev, PCI_VENDOR_ID_NVIDIA, 0x2b85) || vbasedev->mdev) {
> +        return;
> +    }
> +
> +    if (vdev->config_size < NVIDIA_GB202_BAR_FIREWALL + sizeof(uint32_t)) {
> +        error_report("vfio %s: config space too small", vbasedev->name);
> +        return;
> +    }
> +
> +    if (vdev->bars[0].ioport || !(bar0->flags & VFIO_REGION_INFO_FLAG_READ)) {
> +        error_report("vfio %s: BAR0 not readable MMIO", vbasedev->name);
> +        return;
> +    }
> +
> +    if (bar0->size < NVIDIA_GB202_FSP_STATUS + sizeof(uint32_t)) {
> +        error_report("vfio %s: BAR0 too small", vbasedev->name);
> +        return;
> +    }
> +
> +    deadline = qemu_clock_get_ms(QEMU_CLOCK_REALTIME) + 5000;
> +    ret = vfio_gb202_poll(vbasedev, VFIO_PCI_CONFIG_REGION_INDEX,
> +                          NVIDIA_GB202_BAR_FIREWALL, NVIDIA_GB202_BAR_BLOCKED,
> +                          0, deadline);
> +
> +    if (ret) {
> +        goto out;
> +    }
> +
> +    ret = vfio_pci_config_space_read(vdev, PCI_COMMAND, sizeof(orig_cmd),
> +                                     &orig_cmd);
> +
> +    if (ret != sizeof(orig_cmd)) {
> +        ret = ret < 0 ? ret : -EIO;
> +        goto out;
> +    }
> +
> +    if (!(orig_cmd & PCI_COMMAND_MEMORY)) {
> +        cmd = orig_cmd | PCI_COMMAND_MEMORY;
> +        ret = vfio_pci_config_space_write(vdev, PCI_COMMAND, sizeof(cmd), &cmd);
> +
> +        if (ret != sizeof(cmd)) {
> +            ret = ret < 0 ? ret : -EIO;
> +            goto out;
> +        }
> +
> +        restore_decode = true;
> +    }
> +
> +    ret = vfio_gb202_poll(vbasedev, VFIO_PCI_BAR0_REGION_INDEX,
> +                          NVIDIA_GB202_FSP_STATUS, UINT32_MAX,
> +                          NVIDIA_GB202_FSP_READY, deadline);
> +
> +out:
> +    if (restore_decode) {
> +        int restore_ret;
> +
> +        restore_ret = vfio_pci_config_space_write(vdev, PCI_COMMAND,
> +                                                  sizeof(orig_cmd), &orig_cmd);
> +
> +        if (restore_ret != sizeof(orig_cmd)) {
> +            restore_ret = restore_ret < 0 ? restore_ret : -EIO;
> +            error_report("vfio %s: failed to restore PCI memory decode: %s",
> +                         vbasedev->name, strerror(-restore_ret));
> +        }
> +    }
> +
> +    if (ret) {
> +        error_report("vfio %s: GB202 FSP readiness wait failed: %s",
> +                     vbasedev->name, strerror(-ret));
> +    }
> +
> +    trace_vfio_quirk_nvidia_gb202_reset(vbasedev->name, ret);
> +}
> +
>   void vfio_setup_resetfn_quirk(VFIOPCIDevice *vdev)
>   {
>       switch (vdev->vendor_id) {
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index 2aa6615..8919139 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -3814,6 +3814,16 @@ post_reset:
>       vfio_pci_post_reset(vdev);
>   }
>   
> +static void vfio_pci_reset_exit(Object *obj, ResetType type)
> +{
> +    VFIOPCIDevice *vdev = VFIO_PCI_DEVICE(obj);
> +
> +    if (!vdev->no_nvidia_fsp_wait && !cpr_is_incoming() &&
> +        vfio_is_base_display(vdev)) {
> +        vfio_pci_gb202_wait_ready(vdev);
> +    }
> +}
> +
>   static void vfio_pci_init(Object *obj)
>   {
>       PCIDevice *pci_dev = PCI_DEVICE(obj);
> @@ -3912,6 +3922,8 @@ static const Property vfio_pci_properties[] = {
>       DEFINE_PROP_BOOL("migration-events", VFIOPCIDevice,
>                        vbasedev.migration_events, false),
>       DEFINE_PROP_BOOL("x-no-mmap", VFIOPCIDevice, vbasedev.no_mmap, false),
> +    DEFINE_PROP_BOOL("x-no-nvidia-fsp-wait", VFIOPCIDevice,
> +                     no_nvidia_fsp_wait, false),
>       DEFINE_PROP_BOOL("x-balloon-allowed", VFIOPCIDevice,
>                        vbasedev.ram_block_discard_allowed, false),
>       DEFINE_PROP_BOOL("x-no-kvm-intx", VFIOPCIDevice, no_kvm_intx, false),
> @@ -3958,6 +3970,7 @@ static void vfio_pci_class_init(ObjectClass *klass, const void *data)
>       ResettableClass *rc = RESETTABLE_CLASS(klass);
>   
>       rc->phases.hold = vfio_pci_reset_hold;
> +    rc->phases.exit = vfio_pci_reset_exit;
>       device_class_set_props(dc, vfio_pci_properties);
>       object_class_property_add_str(klass, "fd", NULL, vfio_pci_set_fd);
>       dc->vmsd = &vfio_cpr_pci_vmstate;
> @@ -4111,6 +4124,9 @@ static void vfio_pci_class_init(ObjectClass *klass, const void *data)
>                                             "host kernel reports ATS as unavailable for this device. "
>                                             "'auto' masks ATS only when the host kernel reports "
>                                             "ATS as unavailable");
> +    object_class_property_set_description(klass, /* 12.0 */
> +                                          "x-no-nvidia-fsp-wait",
> +                                          "Disable waiting for NVIDIA GB202 FSP firmware readiness after reset");
>   }
>   
>   static const TypeInfo vfio_pci_info = {
> diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
> index a863696..473e1ac 100644
> --- a/hw/vfio/pci.h
> +++ b/hw/vfio/pci.h
> @@ -179,6 +179,7 @@ struct VFIOPCIDevice {
>       bool no_kvm_msi;
>       bool no_kvm_msix;
>       bool no_geforce_quirks;
> +    bool no_nvidia_fsp_wait;
>       bool no_kvm_ioeventfd;
>       bool no_vfio_ioeventfd;
>       bool enable_ramfb;
> @@ -260,6 +261,7 @@ void vfio_bar_quirk_setup(VFIOPCIDevice *vdev, int nr);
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

Reviewed-by: Cédric Le Goater <clg@redhat.com>

Thanks,

C.


