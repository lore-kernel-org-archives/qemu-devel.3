Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10612606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SuavQAIw;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bdp49Ows
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY6VX-0006OI-GP; Mon, 30 Nov 2026 13:53:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY6VS-0006Nt-64
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:53:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY6VP-0002j9-RC
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:53:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796064819;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=1VbYpquOy9q3OIQyP8ii+H5KBzamBK0uxlWAlbg1Sk8=;
 b=SuavQAIwdb+Pw06kowiNDfsUwVYfSeolPAVz1xVTHyOy8HK3unctry667a61WwpY8XpWCJ
 HsFzwqEz+hP3pmFUBqD0A7y/E7+mj4NyokaKxpeTnX0AxZ1Ghmi7xvzSBv1cjIis1HHxtK
 DIkc5oVpfgX7EicQbsZAwYfGUfcXtRw=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-379-QvgY4g8gOz-fr_uk-8Y9wA-1; Mon, 30 Nov 2026 18:53:36 +0000
X-MC-Unique: QvgY4g8gOz-fr_uk-8Y9wA-1
X-Mimecast-MFC-AGG-ID: QvgY4g8gOz-fr_uk-8Y9wA_1796064815
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4a82fb7e71eso6083405f8f.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796064815; x=1796669615; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1VbYpquOy9q3OIQyP8ii+H5KBzamBK0uxlWAlbg1Sk8=;
 b=bdp49Ows1yRUiNcpp+FOO46ybMGoVFZBo/KzpbADsNjHGRm4WGGNOSMFoQgFRDzV+B
 SR0l26PO1mRFHdHuKWxtl3pyjfKefl3zEiS9nt24G638AqbfZwulOu+J7ASbpjDQ/m22
 gn7UXGQAe3FZxgFHTDyvFYyhbtYvEvTn+lfX6duTcv3tdmwdk7UiygNUqnodOM5uaiGZ
 XZKEUFY+yGhIxu3RUr9Okr6pU1wdy/GQFDMPg7Iwbbh8D3n/gi0AqcX7StRkXYDO1iZA
 08WqiQbp+0iGH75Vm5f/nNouH9LIE8PPPfQcmLvwg8dg5mEOIw4vF+M5byqVYZcFBSZj
 TWbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796064815; x=1796669615;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1VbYpquOy9q3OIQyP8ii+H5KBzamBK0uxlWAlbg1Sk8=;
 b=BkPCo7ZBVtdGVErgi6S69034dvIyZly5uognWClcXBIPcnaPNMjaPDsuJwZrSGEZ6y
 T2mAzJigXoOm+i3Evs7oQivhDYJgRbmhDLUMahD2AFk3fN/2kAfW6qpea20O8/J+c8dn
 Qa8c+Od60wUtyPzXpuuqZlNmZKVBFv+o0ZPK18f/X8tCSIhJmp6mLy1e9q2/pErgkvX9
 V7N/u2f9s1L/B8tBshMjQskIITWD6YUc7IyG3uvF2N2A/BzAVlH2UoyntajOV1vBxAsn
 Sby0pdtaEJLesi2atoJ9ftvXsaFXmnX5HMY7CQJnuCPL1tpQEL+M3+T7k2hbd62DUk1i
 TVKw==
X-Gm-Message-State: APuU4Z9oXQOgT8NJqFxwrg1QtcCz8AePsW2mJ89AQ0y/S9abVglqpRJy
 YhrXAcy9/42vka6ddS0JdcPpHdbj7ocHm0YLSCWVzWB7ojewIdzSMm7+oZZgMk8LXRLFPOJHzsa
 SIycsFLgkeBdWfA78qFuPjfIwCSLaFBaJUrOQl3Oc0a+XiJTWvpIsI7kOcWZlHBgl9bds39MsGG
 xAoQ5lCeAUHTAk1o4zQPC+H0IgLptMTOct3w==
X-Gm-Gg: AZFdTZd/HtM79fCmY9KOKdzx9mTSUJYGBzwfbR/AvJIasHW8MUUsQpfc516ZXRYgfip
 uzhj610jpdd8M7E7RZ5tn1pFSdHm9QewTt0SDs25KWwW+tOzO37r7TWhDZv4j113qH+D0tZ40+2
 1UohfhLGxtHuobTdqyS5MZzZx+sFJxGhaM4ocvwYS3m0At2Qpnc2k2mx7i6mA0UIok5KeJWaT4v
 Wrqm0o8SwR0Cboa+zAJfYDKeIlFeHEXRDd3dxISyAlLGZcx1346q3q+adZBOPrLCmWrUYpi5C4F
 n4BByZh0i2ueGwWp+Xy2VPxRCeUiil8JX4lY6vnI+RQQlYAfo7kUHrkAM343p2Oz//Uu6rl0ln+
 90MNJxFSryAZW3bJGb/2HYddSqm21mtH0It6HUIx0UPccOm7Nu7j7SAdK2voEa/ISnfjA0dIvvI
 I1jiyeZRCRSOkFOQ==
X-Received: by 2002:a5d:5f4b:0:b0:4c9:845e:7722 with SMTP id
 ffacd0b85a97d-4c9845e7738mr170994f8f.3.1796064814813; 
 Mon, 30 Nov 2026 10:53:34 -0800 (PST)
X-Received: by 2002:a5d:5f4b:0:b0:4c9:845e:7722 with SMTP id
 ffacd0b85a97d-4c9845e7738mr170965f8f.3.1796064814381; 
 Mon, 30 Nov 2026 10:53:34 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm72682631f8f.59.2026.11.30.10.53.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 10:53:33 -0800 (PST)
Message-ID: <8e68a94d-a559-41ae-835d-98c699e583ab@redhat.com>
Date: Mon, 30 Nov 2026 19:53:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vfio/region: Skip IOMMU mapping for BARs when dma-buf is
 unavailable
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Alex Williamson <alex@shazbot.org>,
 Shameer Kolothum <skolothumtho@nvidia.com>,
 Nicolin Chen <nicolinc@nvidia.com>, Eric Auger <eric.auger@redhat.com>
References: <20261106145144.1352917-1-clg@redhat.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261106145144.1352917-1-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/6/26 15:51, Cédric Le Goater wrote:
> When the kernel does not support the VFIO_DEVICE_FEATURE_DMA_BUF
> feature (e.g. old kernel or out-of-tree vGPU driver),
> vfio_region_create_dma_buf() returns with a warning and no fd is
> assigned to the BAR RAMBlocks. Later, when the VFIO listener tries
> to DMA-map these BAR regions, the iommufd backend falls back to
> IOMMU_IOAS_MAP with a vaddr pointing at device MMIO. The kernel cannot
> pin device memory and fails with EFAULT on aarch64, producing these
> warnings:
> 
>    qemu-kvm: warning: VFIO dma-buf not supported in kernel, using mmap fallback, P2P DMA will not work
>    qemu-kvm: warning: IOMMU_IOAS_MAP failed: Bad address, PCI BAR?
>    qemu-kvm: warning: vfio_container_dma_map(0xaaabb9621a90, 0x88400000000, 0x10000, 0xfffe50100000) = -14 (Bad address)
>    hostdev0: PCI peer-to-peer transactions on BARs are not supported.
> 
> memory_region_set_skip_iommu_map() was recently introduced by commit
> 11b9798c7b52 ("memory: Allow RAM device regions to skip IOMMU
> mapping") for the Tegra CMDQV case. Use it to mark BAR mmap regions
> when dma-buf is unavailable so the VFIO listener skips them. This
> drops the last three messages and covers both the iommufd and legacy
> Type1 IOMMU backends.
> 
> Cc: Shameer Kolothum <skolothumtho@nvidia.com>
> Cc: Nicolin Chen <nicolinc@nvidia.com>
> Cc: Eric Auger <eric.auger@redhat.com>
> Fixes: 8cfaf22668c7 ("hw/vfio/region: Create dmabuf for PCI BAR per region")
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   hw/vfio/region.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/hw/vfio/region.c b/hw/vfio/region.c
> index 996bc523edfe10bd256f5b09dec45cb5c9f543f0..4148d0ea8e35496e4c5a2bf97d1ef6974df7ccbb 100644
> --- a/hw/vfio/region.c
> +++ b/hw/vfio/region.c
> @@ -362,6 +362,9 @@ static bool vfio_region_create_dma_buf(VFIORegion *region, Error **errp)
>           if (ret == -ENOTTY) {
>               warn_report_once("VFIO dma-buf not supported in kernel, "
>                                "using mmap fallback, P2P DMA will not work");
> +            for (i = 0; i < region->nr_mmaps; i++) {
> +                memory_region_set_skip_iommu_map(&region->mmaps[i].mem, true);
> +            }
>               return true;
>           }
>           error_setg_errno(errp, -ret, "%s: dma-buf unavailable, "


It would be good to have in QEMU 11.2. Any objections ?

Still, I would prefer the patch to be reviewed.

Thanks,

C.

