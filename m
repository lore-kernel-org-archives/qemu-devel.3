Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40919606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rk3YxZ6j;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=A+3wv/rL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xac2B-0003CM-Sk; Mon, 07 Dec 2026 11:57:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xac2A-0003Bo-4l
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:57:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xac27-0003WU-TJ
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:57:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796662667;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=ZSR98eQ+ANiZOeS/h35TIzZtoVyBAkfHlPjUhGc5jyk=;
 b=Rk3YxZ6j3r0fOY7rFqJhARdoYfFGzpxoJDBAuDDDFWt9xdyPVVM+IPU1dfIetkYNNbx7Wn
 lJDkYkPvrnycW5s/vN3VU+Th5uARkICC0i/BYI1VZ1Wlw3wuwB48HXVaSJosTBBq/OkeGi
 66TyUxN46syfGV933xJ25ANA669qsz0=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-681-QBwmn3G5OEGAPQmEgfjMXQ-1; Mon, 7 Dec 2026 16:57:44 +0000
X-MC-Unique: QBwmn3G5OEGAPQmEgfjMXQ-1
X-Mimecast-MFC-AGG-ID: QBwmn3G5OEGAPQmEgfjMXQ_1796662663
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4beee84c431so25842f8f.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 08:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796662663; x=1797267463; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZSR98eQ+ANiZOeS/h35TIzZtoVyBAkfHlPjUhGc5jyk=;
 b=A+3wv/rLAsslSNgBqKAzauHelPqO+0hEQoQycgswJOfTNVGUTL1yj83C/myy+Wo8UC
 Mzmm6uvmVIMzYQcpaialjz1hq2kaCxxtLhZA5zwGSrbQBi2SSG+FsJlp3VNd42eA8fhk
 DXgvHsR6FoOaL3nzC1e7cXPL1v7Pw5eXK0xCUf6pJb81ee6T3y1Vt69zwmzeCH1WVVW6
 ocLiy9+NdeV0calyFF7YwAG6oVsekbSOiAu+V9dXaVKS+cjAAN7dJ2z1Bjgp2yd/ZvqO
 6yT383Uohrp2gi27xh4yHhYKTkiNKpKATAirDxG4YNZpyIOmwE3TYL/Ud0K8l7nuLdg3
 Wx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662663; x=1797267463;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZSR98eQ+ANiZOeS/h35TIzZtoVyBAkfHlPjUhGc5jyk=;
 b=DYPTnnN2JhnAPHZFupD74+5Cjcd4QxwuCDCbb/IhCR7+n/URjevTjmcraSldjpWUeh
 UhxOt25Di+03WhEU5f25HUod2NhlaPenJkOa3vF8P2RAwwFRSUzXJndOaAF1O7zeyqWL
 1jk/THEw7695T3quJP9ClcP06coY15UWth7sr77/ev2VUj2D7Sr45cJ18+epr9LVzVsZ
 ZdxFyJh7PHim6ZEBw1dzTNAG1DyEq6QnGwM2NZ3jdc/S8dcdYLNj4TlBimV2gDFRrAmj
 CAOavZHp/j5J0NHhBHZrs5j/XRUsLZN3nwaS7tpfWj9D5usSIk3g/uBwTegTspPvxkL8
 1dcw==
X-Forwarded-Encrypted: i=1;
 AL+hErGLOKPYNHkV8MVIBs5rP3xm8R4Y4l1cR3vCTf9ccFuXzZ6o91CrX209Nz/K7lyR4YycM2NTDqwQ0Nlx@nongnu.org
X-Gm-Message-State: AB4q+uELUpMARHVX0uXJ7flULCzNBjvh193+Sp7/6st2r/WafrgtvMzp
 SekOORAewNrNVw7x3+JY4UcAeMkgWjBZWd3SPQMnY/5cxQ3F0NG63SjcMIUb46fLvRWuqfj/uVl
 VCHNLs8M69XVgvxnWONZ3HDmJVzmbiSJ99mhIyzbEDCxrDFOFP5y/1yDvn6/WNaaQ
X-Gm-Gg: AZFdTZc0+Fqx/uNf6jvvfPeG3tza3rn3m8KSifeWLBqOqZXpNHsjVjqXaef2cjMleLt
 BhYhgmWmXLQD0nh6TwziSTAk8/46lYnVIfYXFOAmOM75UnL2jGMzu8yrGcOKziVNvEM0DG44UId
 7UdNfwjCFWrBqWateZdb+54E2Ww18Zn6K80GSfgVaoTlZQdOImf/Rx607dHZbqg5Zwo7X0UGlhT
 maCY3qjBHwPffOWpbvwO//Di4NUaI+L+4mKuWtYw75LEtjMd15PlEhXBV7OaL/HmQNtmBlQNqeK
 jcNaKo6Y5EIMnPtZgWaJoT3zWIloiiWKRHGuTHpwgphTVFPikoy/TvmV1jPd23wPWW/TP4nMV4/
 7z2P/79j6BP+kFi5WtAGsU7h6ey0IwHGr7fCswE8OKzgE7eo6XYpbMMWXB69QNTJhKZJqivGVZn
 vDWlfOBQalqjDl
X-Received: by 2002:a05:6000:1789:b0:4d1:3fc4:c6cc with SMTP id
 ffacd0b85a97d-4dd7bf1e6b9mr181866f8f.15.1796662662834; 
 Mon, 07 Dec 2026 08:57:42 -0800 (PST)
X-Received: by 2002:a05:6000:1789:b0:4d1:3fc4:c6cc with SMTP id
 ffacd0b85a97d-4dd7bf1e6b9mr181814f8f.15.1796662662277; 
 Mon, 07 Dec 2026 08:57:42 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0d4sm26012058f8f.29.2026.12.07.08.57.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 08:57:41 -0800 (PST)
Message-ID: <0b5ee59a-b227-4ac4-b6fb-2efe3245c084@redhat.com>
Date: Mon, 7 Dec 2026 17:57:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v4 3/3] vfio/pci: Wait for NVIDIA GB202 FSP readiness
 after reset
To: "Gustavo A." <gustavogyn@gmail.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <179660504317.2273589.15106838060069064594@gmail.com>
 <179660504317.2273589.17190306817725839115@gmail.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <179660504317.2273589.17190306817725839115@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 01:57, Gustavo A. wrote:
> From: "Gustavo A." <gustavogyn@gmail.com>
> 
> RTX 5090 can show a grey/blank screen on boot in passthrough setup
> because GB202's Firmware Security Processor (FSP) can still be
> initializing when PCI reset finishes, before guest firmware/drivers
> touch the card.
> 
> What was changed:
> - Hooked into vfio_pci_reset_exit() (after phases.hold, once shared bus
> resets finish), skipping when x-no-nvidia-fsp-wait is set, during
> incoming CPR, or on non-display / non-RTX 5090 / mdev devices.
> - Added a shared 5s QEMU_CLOCK_REALTIME deadline: polls config BAR
> firewall 0x2b8 bit 24 to clear, enables PCI_COMMAND_MEMORY if needed via
> a 1-byte raw config write (keeping the high byte's kernel-owned
> INTx-disable bit intact), polls BAR0 FSP status 0xad00bc == 0xff, and
> restores PCI_COMMAND.
> - Logs failures via error_report() instead of aborting QEMU, and records
> outcomes with the vfio_quirk_nvidia_gb202_reset tracepoint.
> - Included x-no-nvidia-fsp-wait to disable the wait for debugging.
> 
> Link: https://github.com/NVIDIA/open-gpu-kernel-modules/blob/e6a2e01579fbbd1ca2ed43fef2ee2589e9bd8bd9/src/nvidia/src/kernel/gpu/fsp/arch/blackwell/kern_fsp_gb202.c
> Link: https://github.com/NVIDIA/open-gpu-kernel-modules/blob/e6a2e01579fbbd1ca2ed43fef2ee2589e9bd8bd9/src/nvidia/src/kernel/gpu/bif/arch/blackwell/kernel_bif_gb202.c
> AI-used-for: code (prototype)
> Signed-off-by: Gustavo A. <gustavogyn@gmail.com>


The code looks fine now. The commit log doesn't and needs to be
reworked/rephrased. Something like:


     vfio/pci: Wait for NVIDIA GB202 FSP readiness after reset

     A GB202 card (RTX 5090, 10de:2b85) assigned to a guest can come up
     with a blank console. [TODO: describe environment a bit ]

     According to NVIDIA's open-gpu-kernel-modules driver [1], on
     Blackwell the boot FSM runs the Firmware Security Processor (FSP)
     out of chip reset, and until the FSP has completed boot it keeps
     the card's BARs firewalled. A guest that reaches the card in this
     window gets blocked accesses.

     [ TODO : describe what QEMU does, Wait in the reset exit phase,
       etc. ]
	
     The wait is bounded at 5s, matching the timeout NVIDIA's driver.
     It can be disabled by a new "x-no-nvidia-fsp-wait" property.

     [1] https://github.com/NVIDIA/open-gpu-kernel-modules/


Thanks,

C.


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


