Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C237606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EVuU2NZF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QZnZtJS/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfa0I-00012Y-5T; Mon, 21 Dec 2026 04:48:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xfa0F-00011k-Q0
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:48:23 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xfa0D-000492-RM
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:48:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797846500;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=jl0cNWEC/EDqwT9OkqiZlyqqX7aawjC2Id7AU/xkBy0=;
 b=EVuU2NZFQ/niro4Zvfvn37mVw4yMMR+Jofpjr8VPc9xs96sx0+Sbn6i8k7FYHzrhFj7HWQ
 Xbxmml0AEBnb4gityxozgMLUKNT0waJTAOnE3clTR0UEGXWYgZt2jlb2vlVWDn5qxHweSp
 ggjy26ueAKzqDR1kGFCMaQVKOug4nEQ=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-349-bWhV5HUwO--RPQPMfe1aNA-1; Mon, 21 Dec 2026 09:48:18 +0000
X-MC-Unique: bWhV5HUwO--RPQPMfe1aNA-1
X-Mimecast-MFC-AGG-ID: bWhV5HUwO--RPQPMfe1aNA_1797846497
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bc1a133e70so16388235e9.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 01:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797846497; x=1798451297; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jl0cNWEC/EDqwT9OkqiZlyqqX7aawjC2Id7AU/xkBy0=;
 b=QZnZtJS/WvFXR+cOnxeT0q2RleAmw0G7D4AbH5q8Ewaun0EaegWmqzma2sbLjenYn/
 4IYsI06bbp4mxR88emZoUeI4WQGXzuygKzvYLjukP2qWyNpig+JiQJVi9kDqmwCsOWS3
 BYRAbdWmZyWFDDJDFLL1JrwZyWTJjDO++bmqjHhHFvB9IvxYd8FZNkx0rTUXczwDzsQH
 83bzHXZ9dT/FWJkM04N9mqL8G5WZBeuXc4kAt6D3ioJNiwuE0corAG08PBzC7mP+9DIU
 WdiwwhYRf0Lz+5uwMYkWc3oXkArps60x1Wr36zaAVa5vO5hOyqNhC8NZiTLyFl9KNAjY
 OZqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797846497; x=1798451297;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jl0cNWEC/EDqwT9OkqiZlyqqX7aawjC2Id7AU/xkBy0=;
 b=TggaofUYzLCs+byIkOzm3n+tUqBULw/tMUvFy6jeMkbqU6D3vaaxPcvaawi81N83in
 B5Q/Wv5AXJYD+QGNB21dPvdZ7ZJPYNNm0aiFfbwlmDETdhCiYFbNj2ySa/Tf+fn5A1YR
 Xy3woZrFpoviKJE7hBcxJVNeKedBOFy1axhZgx7UWOTqn35U/4UzQLEBKemLr7UV6kX/
 aOOY/FnlZcM9wlVd6BGGUHorUsYO30fM28EuBHrEOvMm5VjqX2DR6JwLYwg9Wyiys/2E
 AoHvTda+0K02epOxzhsUyPhdzFfE2hJHZ0mC7DOc+vWR0lcoztuVGk8Vty7KtSDwM+xt
 J0dw==
X-Forwarded-Encrypted: i=1;
 AL+hErHt0i6HtT5nNu0qSuhcALHWtzy6QTqgF1l74hXrrNH4Kft0/DTE0S36JxMxb/ZDX8WvCYAQnI4NCFjX@nongnu.org
X-Gm-Message-State: AB4q+uEjPKQ2c65v3mEchEnnlFUoMZ0pNw2J5gtL4+joQnhOPy48t+Zw
 /qsa3R2lc4jy1oFoR9FaSOPHN8l6ikFxQ24E8YJEa3VC+sT/C2awghZNdSykqhtO6VDT0QwcBK6
 ZvOHjP5HFjVUxoTeSSFGt1GYrbnhbVFu7d1r9ebU7VuC5kCWZIiNqHoRN
X-Gm-Gg: AZFdTZelpXvQ/DHEhomizeweORJbremlo+gEYPcnVYrAb7/LFGTLu1DW6A4JdBgsefv
 hz0JxTLM6HPa/dGhu7Wa/JMn5nc26j5O1ClaGU26XmzvMVm0T69N/wtYb5cnxNb3Gt4CLWW7Ti9
 XJhQeKflkZ+z/v1IutXIhi3bRKataLf1OWj+JmLvEqOecM2Fb2+TzF3c7UmxOz8QGldlsoZh0WL
 9C7sN6RfzM8GuVrUsarhG8qqZo2gW7/zvtm7IggsqAPslUwRyDfsjFXPnVeg4ArteM2JNNHvu2y
 84R/gIR/7PjFUDC2/+JWrx/mKRPD9t15HqwQbGJnJO5Ql3nIhrNPrYK49pnNZN27/j/Zs0I2AIF
 pFDU3bZD9As11yWAAuukbFLP/GLEukYQqkxXemxs4G/KOPKjrtYP3q74ePoFKKQOKv2hqwExa68
 dWPPFOdc4nwcIxbfyd+w8hrQtx4A==
X-Received: by 2002:a05:600c:3509:b0:4bd:a2c5:1baa with SMTP id
 5b1f17b1804b1-4bdb25860bemr107326105e9.14.1797846496781; 
 Mon, 21 Dec 2026 01:48:16 -0800 (PST)
X-Received: by 2002:a05:600c:3509:b0:4bd:a2c5:1baa with SMTP id
 5b1f17b1804b1-4bdb25860bemr107325735e9.14.1797846496304; 
 Mon, 21 Dec 2026 01:48:16 -0800 (PST)
Received: from ?IPV6:2001:861:3f15:4310:2072:4859:bb20:939e?
 ([2001:861:3f15:4310:2072:4859:bb20:939e])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d3a5f4sm145429365e9.15.2026.12.21.01.48.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:48:15 -0800 (PST)
Message-ID: <09226a2a-31d2-47f6-a408-7df70a5c1430@redhat.com>
Date: Mon, 21 Dec 2026 10:48:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] vfio/pci: Add persistent BAR mmap blocking helper
To: Narayana Murty N <nnmlinux@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, sbhat@linux.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, adityag@linux.ibm.com, npiggin@gmail.com,
 harshpb@linux.ibm.com, alex@shazbot.org
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261215131248.80076-1-nnmlinux@linux.ibm.com>
 <20261215131248.80076-2-nnmlinux@linux.ibm.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261215131248.80076-2-nnmlinux@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 14:12, Narayana Murty N wrote:
> Some platform recovery flows need to stop using direct mmap-backed BAR
> subregions after a device reset. Disabling the subregions once is not
> sufficient because the VFIO INTx mmap timer and interrupt-mode
> transitions can later call vfio_mmap_set_enabled() to re-enable them.
> Furthermore, merely disabling the subregions leaves the underlying
> host mappings alive in QEMU's address space.
> 
> Add a reusable vfio_region_unmap() helper to remove the mmap-backed
> MemoryRegions and release the underlying host mappings of a VFIORegion.
> 
> Add a generic per-device mmap_blocked state and vfio_pci_mmap_block().
> Once a device is blocked, attempts to re-enable its direct BAR mmap
> subregions are ignored. The helper also cancels any pending INTx mmap
> re-enable timer and releases all currently mapped BAR subregions via
> vfio_region_unmap().
> 
> The parent VFIO MemoryRegion remains intact, allowing BAR accesses to
> continue through vfio_region_read()/vfio_region_write() using
> pread()/pwrite() on the VFIO device fd, subject to the device's access
> state. The helper contains no platform-specific recovery policy;
> callers decide when direct mmap access needs to remain blocked.
> 
> The block is intentionally persistent for the lifetime of the VFIO
> device object. No unblock operation is provided until a safe mechanism
> for re-establishing direct BAR mappings following recovery has been
> established.
> 
> Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
> ---
>   hw/vfio/pci.c         | 63 +++++++++++++++++++++++++++++++++++++++++++
>   hw/vfio/pci.h         |  7 +++++
>   hw/vfio/region.c      | 15 +++++++++++
>   hw/vfio/vfio-region.h |  1 +
>   4 files changed, 86 insertions(+)
> 
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index cb7cc011fc..2c32f031bc 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -1949,11 +1949,74 @@ static void vfio_mmap_set_enabled(VFIOPCIDevice *vdev, bool enabled)
>   {
>       int i;
>   
> +    /*
> +     * Some recovery flows require direct BAR mmap to remain disabled
> +     * after a device reset.  Honour mmap_blocked so that INTx timer
> +     * callbacks and interrupt-mode transitions cannot re-enable
> +     * the direct mmap subregions once the device has been blocked.
> +     */
> +    if (vdev->mmap_blocked) {
> +        return;
> +    }
> +
>       for (i = 0; i < PCI_ROM_SLOT; i++) {
>           vfio_region_mmaps_set_enabled(&vdev->bars[i].region, enabled);
>       }
>   }
>   
> +/**
> + * vfio_pci_mmap_block - Persistently block direct BAR mmap access
> + * @vdev: the VFIO PCI device
> + *
> + * Some recovery flows cannot safely resume direct BAR mmap access using
> + * mappings that were established before the device was reset.  Once the
> + * device is blocked, keep accesses on the VFIO region read/write path
> + * rather than allowing later interrupt-mode or timer activity to restore
> + * the direct mmap subregions.
> + *
> + * This helper:
> + *   1. Sets mmap_blocked so that no subsequent interrupt-mode
> + *      transition or INTx mmap timer callback can re-enable direct
> + *      BAR mmap access.
> + *   2. Cancels any pending INTx mmap re-enable timer.
> + *   3. Unmaps all currently active BAR mmap subregions.
> + *
> + * The parent slow-path VFIO MemoryRegion remains enabled, so BAR
> + * accesses continue via vfio_region_read()/vfio_region_write() which
> + * use pread()/pwrite() on the VFIO device fd.  This is slower than
> + * the direct mmap path but remains available while mmap is blocked.
> + *
> + * The flag is intentionally not cleared by this helper.  Blocking is
> + * persistent for the lifetime of the VFIO device object unless a future
> + * change introduces an explicit, proven-safe unblock operation.
> + *
> + * The function is idempotent.
> + */
> +void vfio_pci_mmap_block(VFIOPCIDevice *vdev)
> +{
> +    int i;
> +
> +    if (vdev->mmap_blocked) {
> +        return;
> +    }
> +
> +    vdev->mmap_blocked = true;
> +
> +    /*
> +     * Cancel any pending INTx mmap re-enable timer.  Without this the
> +     * timer could still fire and call vfio_mmap_set_enabled() with
> +     * enabled=true.  That would be blocked by the flag above, but
> +     * cancelling it avoids the unnecessary wakeup.
> +     */
> +    if (vdev->intx.mmap_timer) {
> +        timer_del(vdev->intx.mmap_timer);
> +    }
> +
> +    for (i = 0; i < PCI_ROM_SLOT; i++) {
> +        vfio_region_unmap(&vdev->bars[i].region);
> +    }
> +}
> +
>   static void vfio_bar_prepare(VFIOPCIDevice *vdev, int nr)
>   {
>       VFIOBAR *bar = &vdev->bars[nr];
> diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
> index 7ff52e9a52..d4c3c9eeae 100644
> --- a/hw/vfio/pci.h
> +++ b/hw/vfio/pci.h
> @@ -187,6 +187,12 @@ struct VFIOPCIDevice {
>       bool defer_kvm_irq_routing;
>       bool clear_parent_atomics_on_exit;
>       bool skip_vsc_check;
> +    /*
> +     * Block direct BAR mmap subregions for the lifetime of this
> +     * VFIO device.  Calls that would re-enable mmap are ignored
> +     * while this flag is set.
> +     */
> +    bool mmap_blocked;
>       uint16_t vpasid_cap_offset;
>       OnOffAuto ats;
>       VFIODisplay *dpy;
> @@ -243,6 +249,7 @@ bool vfio_populate_vga(VFIOPCIDevice *vdev, Error **errp);
>   /* BARs */
>   void vfio_pci_bars_exit(VFIOPCIDevice *vdev);
>   void vfio_sub_page_bar_update_mappings(VFIOPCIDevice *vdev);
> +void vfio_pci_mmap_block(VFIOPCIDevice *vdev);
>   
>   /* Capabilities */
>   bool vfio_pci_add_capabilities(VFIOPCIDevice *vdev, Error **errp);
> diff --git a/hw/vfio/region.c b/hw/vfio/region.c
> index 8de26f3d9b..3832984668 100644
> --- a/hw/vfio/region.c
> +++ b/hw/vfio/region.c
> @@ -536,6 +536,21 @@ void vfio_region_finalize(VFIORegion *region)
>       region->nr = 0;
>   }


The common VFIO changes are unnecessary.

vfio_region_mmap() is only called from realize and once the mappings are
released, the effect is permanent for the device lifetime. No transition
can resurrect the fast  path on its own.

I'd prefer to avoid adding per-device state to common structures for a
recovery policy specific to one platform, pseries.

you can keep vfio_region_unmap() export below.

Thanks,

C.


> +void vfio_region_unmap(VFIORegion *region)
> +{
> +    int i;
> +
> +    if (!region->mem) {
> +        return;
> +    }
> +
> +    for (i = 0; i < region->nr_mmaps; i++) {
> +        if (region->mmaps[i].mmap) {
> +            vfio_subregion_unmap(region, i);
> +        }
> +    }
> +}
> +
>   void vfio_region_mmaps_set_enabled(VFIORegion *region, bool enabled)
>   {
>       int i;
> diff --git a/hw/vfio/vfio-region.h b/hw/vfio/vfio-region.h
> index abcfbacfff..8705c41c68 100644
> --- a/hw/vfio/vfio-region.h
> +++ b/hw/vfio/vfio-region.h
> @@ -42,6 +42,7 @@ uint64_t vfio_region_read(void *opaque,
>   int vfio_region_setup(Object *obj, VFIODevice *vbasedev, VFIORegion *region,
>                         int index, const char *name, Error **errp);
>   int vfio_region_mmap(VFIORegion *region);
> +void vfio_region_unmap(VFIORegion *region);
>   void vfio_region_mmaps_set_enabled(VFIORegion *region, bool enabled);
>   void vfio_region_exit(VFIORegion *region);
>   void vfio_region_finalize(VFIORegion *region);


