Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46563606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M0+3KsYL;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Z8qjFBvT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYIcg-0004G1-93; Tue, 01 Dec 2026 02:49:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYIcY-0004B2-Rs
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:49:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYIcU-0003vg-Uy
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:49:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796111386;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=8yUA7hadJr2CKZqqDaOVKfpI0/muqYJiSKCgQoLVk+M=;
 b=M0+3KsYLAbK4d7JkWfOs5YsiyMNEhDcSPotbJ5awIILdWbaZOZSxK5wD0qa7ZYBG9C7IqF
 Mu0aHh2w4/ark56I5haRzLBtL+V51hMRv4bHM4p5bROFs11s0i0D4Hc9vmr0krtwUnWZot
 O1tnzGoOoDHH4jdTm4JUxgHuV3iA6Dc=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-622-T-7qRG3HOnOp20BMiAob1w-1; Tue, 1 Dec 2026 07:49:35 +0000
X-MC-Unique: T-7qRG3HOnOp20BMiAob1w-1
X-Mimecast-MFC-AGG-ID: T-7qRG3HOnOp20BMiAob1w_1796111374
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-49febef74e3so80988075e9.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 23:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796111374; x=1796716174; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8yUA7hadJr2CKZqqDaOVKfpI0/muqYJiSKCgQoLVk+M=;
 b=Z8qjFBvTR4+sXqwlOZN5XC4ejgwMpoxq1d81p76ceAt0kZQudT0Gc1VcfXssntzQ+j
 bPwemozGAUjRIZHPMDNJSSjDj+H1A2Rt/BIrX/+uYSjGce68pcOnQO+xV4y75IkkVo7f
 9/T1xfu1b+XgcMqZ3jybcU4j1MASrh31AwnbKCRM3nbWS+xblvV4+dHSjrk0Pu2yXu2Z
 7H4zrPKPQhtVo5+rxT1jQeiEY1Vmw2bYbdy0ey8ac68laXZM24bUTxBr7LmDyBY9EJsT
 /N7xOOTi++3ahztQcFgtWsc+18ZJfBBl/C1kCRKlcFaBPxieFn48DvkoIoSIvE3nJ5qh
 laTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796111374; x=1796716174;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8yUA7hadJr2CKZqqDaOVKfpI0/muqYJiSKCgQoLVk+M=;
 b=E+yLZwXFtKPV9baidWiqIbIwZn50oS7iPQXWw2K4Ia6oAPYhyM1wgeaHZ63sYrOmD/
 MHSYEKGwFK2CNBnfACkTKj2CHiG5mQQDft/E5Je4swAsUFZ6gjCLTx+3POvcVixzVzZ5
 pMUBxTdXh6O/Y7QOPEMwTf6rnIDrMQuQcUSJMS01dfQM/IoHSbWFqZfNp7kilm5JuiZu
 Pa8yYGf5uQs1VjVRzkfiCY1wjOG44k66pjjZXBRqsuTW8YwZXwSGpLXNv17yIUcFDmbH
 5EQ+TechidJsuJZGhzOFfLAQw/vaMvafVcsiBc//QqTDSW7XB/OwDnnoFOxRaZ4eiZKC
 Vbvg==
X-Forwarded-Encrypted: i=1;
 AL+hErHGU4Cq8Z/UvY0XvqI5Uy/v0GXS+HGjIs829DtOjwy7rR2EQHU0aFKrna0HCTumP5zscL1SQy/b+yW9@nongnu.org
X-Gm-Message-State: APuU4Z/sLyj0QwmaMV+ct6gklDgrGgnmiZjeusxP/Pp5A0Y6Qoftc+Gm
 ID0MnZPizDNJVDyCOBQep1uM+IHRqkPsOjx/7V/bp7VqQo2/0WJHfjPDtthIG2ilbrZ37D7Vc/h
 AxpkJRjeu0uNgRpHowTzZtWj7jWDw2KB2mxeHoHg116jIoolZ9fIfwPa+
X-Gm-Gg: AZFdTZdnlYB7qCv4PNHcM7mssv7jr9DPZZD2fl+rkuadPglxdAEu/Py/cMjaFwNzP8/
 /1aCBiH1v5Qq4WqeLYMp0SgDtGjvPfJVddC5t9q4CRhAmMHGGXyEhEqfwvtWe+uYHr+sgteZ3g0
 2IBDdx0sIGda78kxbKkG7ADqhtT1wb7jOG6o65yGZYXt1Al26YhL8C1/Ze0CMHNRZjgg/oFoa+S
 Hfzybi9jml7H4oFk4ZktHZPmUu7FQcr2cLmvfpjGy+Zl4Ox20d9VKYBtnonAsoPv6o3rglz8V8E
 qEAi9laG3S+FDhlHwMW+MSX3hP7Z80MVsxX6KO+5WGins2HX8MFmt3zYOlPl13Gu27zhwfhTdVa
 7dGKk4Uj5D7oiDqsU/TO2/X5KVOED5z0DNgfNUAoXFiEdrrwrOmQGVBZ9qSueTDAJZx9rRIhH8z
 LwvWnIkSdB/Z0t
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id
 5b1f17b1804b1-4bb94573c9amr500496635e9.2.1796111373815; 
 Mon, 30 Nov 2026 23:49:33 -0800 (PST)
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id
 5b1f17b1804b1-4bb94573c9amr500496345e9.2.1796111373338; 
 Mon, 30 Nov 2026 23:49:33 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm277364325e9.13.2026.11.30.23.49.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 23:49:32 -0800 (PST)
Message-ID: <8cdd4aee-6b78-42ff-bd04-653c1f907d80@redhat.com>
Date: Tue, 1 Dec 2026 08:49:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vfio/region: Skip IOMMU mapping for BARs when dma-buf is
 unavailable
To: Shameer Kolothum Thodi <skolothumtho@nvidia.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Cc: "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 Alex Williamson <alex@shazbot.org>, Nicolin Chen <nicolinc@nvidia.com>,
 Eric Auger <eric.auger@redhat.com>
References: <20261106145144.1352917-1-clg@redhat.com>
 <8e68a94d-a559-41ae-835d-98c699e583ab@redhat.com>
 <LV2PR12MB5410252DFFAED76FE8DE32D61EAB4E2@LV2PR12MB541025.namprd12.prod.outlook.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <LV2PR12MB5410252DFFAED76FE8DE32D61EAB4E2@LV2PR12MB541025.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 20:27, Shameer Kolothum Thodi wrote:
> 
> 
>> -----Original Message-----
>> From: Cédric Le Goater <clg@redhat.com>
>> Sent: 30 November 2026 18:54
>> To: qemu-devel@nongnu.org
>> Cc: qemu-arm@nongnu.org; Alex Williamson <alex@shazbot.org>; Shameer
>> Kolothum Thodi <skolothumtho@nvidia.com>; Nicolin Chen
>> <nicolinc@nvidia.com>; Eric Auger <eric.auger@redhat.com>
>> Subject: Re: [PATCH] vfio/region: Skip IOMMU mapping for BARs when dma-
>> buf is unavailable
>>
>> External email: Use caution opening links or attachments
>>
>>
>> On 11/6/26 15:51, Cédric Le Goater wrote:
>>> When the kernel does not support the VFIO_DEVICE_FEATURE_DMA_BUF
>>> feature (e.g. old kernel or out-of-tree vGPU driver),
>>> vfio_region_create_dma_buf() returns with a warning and no fd is
>>> assigned to the BAR RAMBlocks. Later, when the VFIO listener tries
>>> to DMA-map these BAR regions, the iommufd backend falls back to
>>> IOMMU_IOAS_MAP with a vaddr pointing at device MMIO. The kernel
>> cannot
>>> pin device memory and fails with EFAULT on aarch64, producing these
>>> warnings:
>>>
>>>     qemu-kvm: warning: VFIO dma-buf not supported in kernel, using mmap
>> fallback, P2P DMA will not work
>>>     qemu-kvm: warning: IOMMU_IOAS_MAP failed: Bad address, PCI BAR?
>>>     qemu-kvm: warning: vfio_container_dma_map(0xaaabb9621a90,
>> 0x88400000000, 0x10000, 0xfffe50100000) = -14 (Bad address)
>>>     hostdev0: PCI peer-to-peer transactions on BARs are not supported.
>>>
>>> memory_region_set_skip_iommu_map() was recently introduced by commit
>>> 11b9798c7b52 ("memory: Allow RAM device regions to skip IOMMU
>>> mapping") for the Tegra CMDQV case. Use it to mark BAR mmap regions
>>> when dma-buf is unavailable so the VFIO listener skips them. This
>>> drops the last three messages and covers both the iommufd and legacy
>>> Type1 IOMMU backends.
>>>
>>> Cc: Shameer Kolothum <skolothumtho@nvidia.com>
>>> Cc: Nicolin Chen <nicolinc@nvidia.com>
>>> Cc: Eric Auger <eric.auger@redhat.com>
>>> Fixes: 8cfaf22668c7 ("hw/vfio/region: Create dmabuf for PCI BAR per
>> region")
> 
> But the last three warn messages predate 8cfaf22668c7, right?

I was under the impression that 8cfaf22668c7 started it and commit
4b2e6505d59b only clarified a bit. You are right, this is older.

  e2c7d025ada0 ("hw/vfio: create common module")
  6e6d8ac62b5b ("backends/iommufd: Introduce the iommufd object")
  8cfaf22668c7 ("hw/vfio/region: Create dmabuf for PCI BAR per region")
  4b2e6505d59b ("vfio/region: Clarify dma-buf failure messages")


6e6d8ac62b5b would be better choice for a Fixes tag probably. I think
it is best just to drop the tag, this is not a regression and it's
too late for this cycle to get it merged (today).

It has also some flaws with the legacy path, as you and Alex pointed
out below.

> Also, 11b9798c7b52 ("memory: Allow RAM device regions to skip IOMMU
> mapping") is a prerequisite which landed later.

yes. 11b9798c7b52 is the prerequisite that makes this fix possible. It
landed after indeed.

Thanks,

C.

>>> Signed-off-by: Cédric Le Goater <clg@redhat.com>
>>> ---
>>>    hw/vfio/region.c | 3 +++
>>>    1 file changed, 3 insertions(+)
>>>
>>> diff --git a/hw/vfio/region.c b/hw/vfio/region.c
>>> index
>> 996bc523edfe10bd256f5b09dec45cb5c9f543f0..4148d0ea8e35496e4c5a2
>> bf97d1ef6974df7ccbb 100644
>>> --- a/hw/vfio/region.c
>>> +++ b/hw/vfio/region.c
>>> @@ -362,6 +362,9 @@ static bool
>> vfio_region_create_dma_buf(VFIORegion *region, Error **errp)
>>>            if (ret == -ENOTTY) {
>>>                warn_report_once("VFIO dma-buf not supported in kernel, "
>>>                                 "using mmap fallback, P2P DMA will not work");
>>> +            for (i = 0; i < region->nr_mmaps; i++) {
>>> +                memory_region_set_skip_iommu_map(&region->mmaps[i].mem,
>> true);
> 
> This will affect the legacy VFIO path as well now. I can't recollect whether
> that had support for mapping these regions or not. Please check.
> 
> Thanks,
> Shameer


