Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0201F606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 08:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rsg.ci.i.u-tokyo.ac.jp header.i=@rsg.ci.i.u-tokyo.ac.jp header.a=rsa-sha256 header.s=rs20250326 header.b=eCGHWIDy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaU4e-0001OD-9f; Mon, 07 Dec 2026 03:27:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xaU4N-0001N8-KB
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 03:27:41 -0500
Received: from www3579.sakura.ne.jp ([49.212.243.89])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <odaki@rsg.ci.i.u-tokyo.ac.jp>)
 id 1xaU4H-0007JZ-Fp
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 03:27:35 -0500
Received: from [133.11.54.183] (h183.csg.ci.i.u-tokyo.ac.jp [133.11.54.183])
 (authenticated bits=0)
 by www3579.sakura.ne.jp (8.16.1/8.16.1) with ESMTPSA id 6B78R5xq003222
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Mon, 7 Dec 2026 17:27:05 +0900 (JST)
 (envelope-from odaki@rsg.ci.i.u-tokyo.ac.jp)
DKIM-Signature: a=rsa-sha256; bh=lDxhAvlnkximC51YMFI3zowUJbs9W3Upcch/NYrHqGk=; 
 c=relaxed/relaxed; d=rsg.ci.i.u-tokyo.ac.jp;
 h=From:Message-ID:To:Subject:Date;
 s=rs20250326; t=1796632025; v=1;
 b=eCGHWIDyTuGXRKaachexOeKPVnjszkQcoeZcE2QBgDEvv7/fvFiFCJNIV+IX/V+z
 cMY4AwsGKuFmpfPUy5lbOmCZIpy7lPPthr5zBHq/Q5Ce0eLu/gpCrPzTCVH7gNle
 PGEdZMQ0ssWRHenuJ9vMxNhHsZ3a6DZW0z1MeTUlgztu/pOFEKyEufPvGb8M/e9j
 08r88ix0YHPnDcl0G/kHIaWcxHMDaAoFExxeEVrn6q8cdPjEAgDNyE4lZP8Oodc1
 ei0O+RH08Rl0FUP4UjkO5AFDN9OvOhswSKetcUPVgSIdKImldoWDFXKEiyikBrV7
 +w2qi30n5vow3EIEqJajCA==
Message-ID: <6d561853-afaa-42b6-a753-397ffc16fee5@rsg.ci.i.u-tokyo.ac.jp>
Date: Mon, 7 Dec 2026 17:27:04 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 6/9] vfio/device: Add support for creating dmabuf from
 multiple ranges
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>,
 "Kasireddy, Vivek" <vivek.kasireddy@intel.com>,
 Markus Armbruster <armbru@redhat.com>
Cc: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 Alex Williamson <alex@shazbot.org>
References: <20261007201222.648687-1-vivek.kasireddy@intel.com>
 <20261007201222.648687-7-vivek.kasireddy@intel.com>
 <306e36da-31eb-4e54-8b47-afb5ae55a6c9@redhat.com>
 <IA0PR11MB7185A1C516474E6EA317F8E9F89F2@IA0PR11MB7185.namprd11.prod.outlook.com>
 <98667ef2-8931-497a-bb76-04097a2aa43b@rsg.ci.i.u-tokyo.ac.jp>
 <CH3PR11MB71774290FE2CE0532AD32FADF89E2@CH3PR11MB7177.namprd11.prod.outlook.com>
 <c18f2fde-5dae-45c5-a61a-8cade3ae5286@redhat.com>
 <87h5ioepb9.fsf@pond.sub.org>
 <3f38296f-012f-40af-807d-5979e4759015@rsg.ci.i.u-tokyo.ac.jp>
 <8fabff75-f7d7-40a0-bd8d-acef46b76530@redhat.com>
 <IA0PR11MB7185FCC607537ACCF4376814F84A2@IA0PR11MB7185.namprd11.prod.outlook.com>
 <50142ba2-3f04-439a-8af5-712751222b9e@redhat.com>
Content-Language: en-US
From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
In-Reply-To: <50142ba2-3f04-439a-8af5-712751222b9e@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=49.212.243.89;
 envelope-from=odaki@rsg.ci.i.u-tokyo.ac.jp; helo=www3579.sakura.ne.jp
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/05 20:49, Cédric Le Goater wrote:
> On 12/5/26 00:06, Kasireddy, Vivek wrote:
>> Hi Akihiko,
>>
>>>> Thank you for the guidance. Rephrasing your points:
>>>>
>>>> - Negative errno is often convenient, but an alternative set of error
>>>>     codes are used when it's a bad fit.
>>>>
>>>> - KISS: encode specific error conditions to be distinguished instead
>>> encoding all.
>>>>
>>>> This brings us to a common architectural intersection: How should a
>>> function handle and propagate errors when its callees return
>>> overlapping -errno values that require different treatment by the 
>>> caller?
>> Not sure whether you got a chance to look into the latest response from
>> Cedric (on 10/14) but I am still wondering how to break through this 
>> gridlock.
>> Please let us know your thoughts and a provide a path forward for fixing
>> this issue.
> 
> 
> One extra issue, adding complexity, is deciding whether a buffer can
> be exported through the VFIO backend and creating the dmabuf. These
> are two distinct questions. I introduced a new helper for it :
> vfio_device_iov_resolve().
> 
> vfio_device_create_dmabuf_fd() and vfio_device_mmap_dmabuf() can now
> take a VFIODevice, which is consistent with the interface. Reworked
> routine virtio_gpu_init_dmabuf() with it and added some aborts.
> 
> Please look at this tree and its last commit  :
> 
>    https://github.com/legoater/qemu/tree/virtio-gpu-dmabuf
> 
> The VFIO code is below.

On 2026/12/05 20:49, Cédric Le Goater wrote:
 > One extra issue, adding complexity, is deciding whether a buffer can
 > be exported through the VFIO backend and creating the dmabuf. These
 > are two distinct questions. I introduced a new helper for it :
 > vfio_device_iov_resolve().

Thanks for the proposal, and sorry for the delayed response.

Separating the two operations indeed addresses my concern about 
overlapping errno values. I'm fine with using negative errno for 
vfio_device_create_dmabuf_fd() with this interface.

However, as discussed in April [1], one of the reasons we ended up with 
the current interface was to avoid exposing VFIO internals to 
virtio-gpu. Your proposal keeps the actual lookup implementation in 
VFIO, which addresses that concern to some extent, but now the caller 
needs to orchestrate the lookups and subsequent operations.

In particular, we perform essentially the same lookups three times and 
rely on the assumption that the subsequent lookups cannot fail.

 >     /*
 >      * The buffer is expected to have been resolved with by the caller
 >      * vfio_device_iov_resolve(). The lookups below cannot fail, so
 >      * use &error_abort.
 >      */

What guarantees that the subsequent lookups cannot fail? If we rely on 
particular synchronization or lifetime guarantees, we should document 
them as part of the API contract.

If we separate resolution from creation, perhaps it makes more sense to 
retain the resolution results in an opaque object and have the creation 
and mmap helpers consume it. This would also avoid exposing VFIODevice 
to the caller and repeating the lookups.

That said, I'm not sure introducing another object and its lifetime 
management is justified just to distinguish two error conditions.

[1] 
https://patchew.org/QEMU/20260319052023.2088685-1-vivek.kasireddy%40intel.com/20260319052023.2088685-10-vivek.kasireddy%40intel.com/

Regards,
Akihiko Odaki

> 
> Thanks,
> 
> C.
> 
> 
> 
> 
> diff --git a/include/hw/vfio/vfio-device.h b/include/hw/vfio/vfio-device.h
> index 8472420d3fac..4a13585e36b6 100644
> --- a/include/hw/vfio/vfio-device.h
> +++ b/include/hw/vfio/vfio-device.h
> @@ -323,8 +323,58 @@ bool vfio_device_has_region_cap(VFIODevice 
> *vbasedev, int region, uint16_t cap_t
> 
>   int vfio_device_get_irq_info(VFIODevice *vbasedev, int index,
>                                   struct vfio_irq_info *info);
> +
>   #endif
> 
> +/**
> + * Check if the addresses stored in the iovec array are mappings
> + * of regions of a VFIO device.
> + *
> + * @iov: array of iovec entries associated with a buffer
> + * @iov_cnt: number of entries in the iovec array
> + * @errp: pointer to Error*, to store an error if it happens.
> + *
> + * Returns the VFIODevice owning the buffer if so, NULL
> + * otherwise.
> + */
> +VFIODevice *vfio_device_iov_resolve(struct iovec *iov,
> +                                    unsigned int iov_cnt, Error **errp);
> +
> +/**
> + * Create a dmabuf fd for a buffer checked with
> + * vfio_device_iov_resolve(), translating each iovec entry into a
> + * VFIO region offset for the VFIO_DEVICE_FEATURE_DMA_BUF
> + * feature. Aborts QEMU if the buffer was not checked first.
> + *
> + * @vbasedev: #VFIODevice associated with the buffer
> + * @iov: array of iovec entries associated with a buffer
> + * @iov_cnt: number of entries in the iovec array
> + * @errp: pointer to Error*, to store an error if it happens.
> + *
> + * Returns the dmabuf fd (>= 0) on success, or a negative errno:
> + *  - -ENOTSUP: VFIO not compiled in
> + *  - other negative errno from the kernel VFIO ioctl
> + */
> +int vfio_device_create_dmabuf_fd(VFIODevice *vbasedev, struct iovec *iov,
> +                                 unsigned int iov_cnt, Error **errp);
> +
> +/**
> + * Map the dmabuf of a buffer checked with
> + * vfio_device_iov_resolve() into a single contiguous mapping,
> + * one segment per iovec entry, at consecutive offsets.
> + *
> + * @vbasedev: #VFIODevice associated with the buffer
> + * @iov: array of iovec entries associated with the dmabuf
> + * @iov_cnt: number of entries in the iovec array
> + * @errp: pointer to Error*, to store an error if it happens.
> + *
> + * Returns the mapped pointer on success and NULL on error. The
> + * caller must munmap() it with the total size of the buffer.
> + */
> +void *vfio_device_mmap_dmabuf(VFIODevice *vbasedev, struct iovec *iov,
> +                              unsigned int iov_cnt, Error **errp);
> +
> +
>   /* Returns 0 on success, or a negative errno. */
>   bool vfio_device_get_name(VFIODevice *vbasedev, Error **errp);
>   void vfio_device_free_name(VFIODevice *vbasedev);
> diff --git a/hw/vfio/device.c b/hw/vfio/device.c
> index 4f119596336f..60914bdcadbe 100644
> --- a/hw/vfio/device.c
> +++ b/hw/vfio/device.c
> @@ -667,3 +669,189 @@ static VFIODeviceIOOps vfio_device_io_ops_ioctl = {
>       .region_read = vfio_device_io_region_read,
>       .region_write = vfio_device_io_region_write,
>   };
> +
> +/*
> + * This helper looks up the VFIODevice corresponding to the given iov. It
> + * can be useful to determine if a buffer (represented by the iov) belongs
> + * to a VFIO device or not. This is mainly invoked when external 
> components
> + * such as virtio-gpu request creation of dmabuf fds for buffers that may
> + * belong to a VFIO device.
> + */
> +static bool vfio_device_lookup(struct iovec *iov, VFIODevice **vbasedevp,
> +                               RAMBlock **first_rbp, Error **errp)
> +{
> +    RAMBlock *first_rb;
> +    VFIORegion *region;
> +    ram_addr_t offset;
> +
> +    first_rb = qemu_ram_block_from_host(iov[0].iov_base, false, &offset);
> +    if (!first_rb) {
> +        error_setg(errp, "Could not find first ramblock");
> +        return false;
> +    }
> +
> +    region = vfio_get_region_from_mr(first_rb->mr);
> +    if (!region) {
> +        error_setg(errp, "Memory does not belong to a VFIO device");
> +        return false;
> +    }
> +
> +    *first_rbp = first_rb;
> +    *vbasedevp = region->vbasedev;
> +    return true;
> +}
> +
> +/*
> + * This helper looks up the VFIORegion corresponding to the given address.
> + * It also verifies that the RAMBlock associated with the address is the
> + * same as the first_rb passed in. This is to ensure that all addresses
> + * in the iov belong to the same region.
> + */
> +static bool vfio_region_lookup(void *addr, VFIODevice *vbasedev,
> +                               VFIORegion **regionp, RAMBlock *first_rb,
> +                               ram_addr_t *offsetp, Error **errp)
> +{
> +    VFIORegion *region;
> +    RAMBlock *rb;
> +
> +    rb = qemu_ram_block_from_host(addr, false, offsetp);
> +    if (!rb || rb != first_rb) {
> +        error_setg(errp, "Dmabuf segments must belong to the same 
> region");
> +        return false;
> +    }
> +
> +    region = vfio_get_region_from_mr(rb->mr);
> +    if (region && region->vbasedev == vbasedev) {
> +        *regionp = region;
> +        return true;
> +    }
> +    error_setg(errp, "Could not find valid region for dmabuf segment");
> +    return false;
> +}
> +
> +VFIODevice *vfio_device_iov_resolve(struct iovec *iov, unsigned int 
> iov_cnt,
> +                                    Error **errp)
> +{
> +    VFIODevice *vbasedev;
> +    RAMBlock *first_rb;
> +    int i;
> +
> +    if (!vfio_device_lookup(iov, &vbasedev, &first_rb, errp)) {
> +        return NULL;
> +    }
> +
> +    for (i = 0; i < iov_cnt; i++) {
> +        VFIORegion *region;
> +        ram_addr_t offset;
> +
> +        if (!vfio_region_lookup(iov[i].iov_base, vbasedev, &region,
> +                                first_rb, &offset, errp)) {
> +            return NULL;
> +        }
> +    }
> +
> +    return vbasedev;
> +}
> +
> +int vfio_device_create_dmabuf_fd(VFIODevice *vbasedev, struct iovec *iov,
> +                                 unsigned int iov_cnt, Error **errp)
> +{
> +    g_autofree struct vfio_device_feature *feature = NULL;
> +    struct vfio_device_feature_dma_buf *dma_buf;
> +    RAMBlock *first_rb;
> +    VFIORegion *region;
> +    ram_addr_t offset;
> +    size_t argsz;
> +    int i, ret;
> +
> +    /*
> +     * The buffer is expected to have been resolved with by the caller
> +     * vfio_device_iov_resolve(). The lookups below cannot fail, so
> +     * use &error_abort.
> +     */
> +    first_rb = qemu_ram_block_from_host(iov[0].iov_base, false, &offset);
> +    g_assert(first_rb);
> +
> +    argsz = sizeof(*feature) + sizeof (*dma_buf) +
> +            sizeof(struct vfio_region_dma_range) * iov_cnt;
> +    feature = g_malloc0(argsz);
> +    *feature = (struct vfio_device_feature) {
> +        .argsz = argsz,
> +        .flags = VFIO_DEVICE_FEATURE_GET | VFIO_DEVICE_FEATURE_DMA_BUF,
> +    };
> +    dma_buf = (struct vfio_device_feature_dma_buf *)feature->data;
> +
> +    for (i = 0; i < iov_cnt; i++) {
> +        vfio_region_lookup(iov[i].iov_base, vbasedev, &region,
> +                           first_rb, &offset, &error_abort);
> +
> +        dma_buf->region_index = region->nr;
> +        dma_buf->dma_ranges[i].offset = offset;
> +        dma_buf->dma_ranges[i].length = iov[i].iov_len;
> +    }
> +
> +    dma_buf->nr_ranges = iov_cnt;
> +    dma_buf->open_flags = O_RDONLY | O_CLOEXEC;
> +
> +    ret = vfio_device_get_feature(vbasedev, feature);
> +    if (ret < 0) {
> +        error_setg_errno(errp, -ret,
> +                         "Could not create dmabuf fd via VFIO device");
> +        return ret;
> +    }
> +    return ret;
> +}
> +
> +void *vfio_device_mmap_dmabuf(VFIODevice *vbasedev, struct iovec *iov,
> +                              unsigned int iov_cnt, Error **errp)
> +{
> +    size_t total_size = iov_size(iov, iov_cnt);
> +    struct vfio_region_info *info = NULL;
> +    ram_addr_t offset, len = 0;
> +    VFIORegion *region;
> +    RAMBlock *first_rb;
> +    void *map, *submap;
> +    int i;
> +
> +    /*
> +     * The buffer was resolved by vfio_device_iov_resolve(), see
> +     * vfio_device_create_dmabuf_fd().
> +     */
> +    first_rb = qemu_ram_block_from_host(iov[0].iov_base, false, &offset);
> +    g_assert(first_rb);
> +
> +    /*
> +     * We first reserve a contiguous chunk of address space for the entire
> +     * dmabuf, then replace it with smaller mappings that correspond to 
> the
> +     * individual segments of the dmabuf.
> +     */
> +    map = mmap(NULL, total_size, PROT_NONE, MAP_SHARED | MAP_ANONYMOUS, 
> -1, 0);
> +    if (map == MAP_FAILED) {
> +        error_setg_errno(errp, errno, "Could not reserve placeholder 
> mapping");
> +        return NULL;
> +    }
> +
> +    for (i = 0; i < iov_cnt; i++) {
> +        vfio_region_lookup(iov[i].iov_base, vbasedev, &region,
> +                           first_rb, &offset, &error_abort);
> +
> +        if (vfio_device_get_region_info(vbasedev, region->nr, &info)) {
> +            error_setg(errp, "Cannot find region info for dmabuf 
> segment");
> +            goto err;
> +        }
> +
> +        submap = mmap(map + len, iov[i].iov_len, PROT_READ,
> +                      MAP_SHARED | MAP_FIXED, vbasedev->fd,
> +                      info->offset + offset);
> +        if (submap == MAP_FAILED) {
> +            error_setg_errno(errp, errno, "Could not mmap dmabuf 
> segment");
> +            goto err;
> +        }
> +        len += iov[i].iov_len;
> +    }
> +    return map;
> +err:
> +    munmap(map, total_size);
> +    error_prepend(errp, "VFIO dmabuf mmap failed: ");
> +    return NULL;
> +}


