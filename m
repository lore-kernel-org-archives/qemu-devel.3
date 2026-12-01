Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A0B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cEpkqSGt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YtSbGEPC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYIcg-0004G0-8Q; Tue, 01 Dec 2026 02:49:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYIcY-0004B4-SU
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:49:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYIcV-0003wO-2X
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:49:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796111380;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=ZqnTrWbO32OH1+T2cTppmxKKoEF30eXsD7sprYxFnAg=;
 b=cEpkqSGtb+xJaaVX4XtSdvHK3sZzPxL14g3KwwJFpc5zm1k/KuQRLtMiDDs0nWF+4PZZpa
 I8h9mDUYr2EuEOYnWoWUr6mnIuEQmnmh/YbOfTIn4iClXOrIyJSCgpBd7uE5NwxbAKVW5S
 NPn5PXyEppHJg1yNzwkhnMojdx1NqSs=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-91-Nc623u-BPjuvIbZg-48Eew-1; Tue, 1 Dec 2026 07:49:36 +0000
X-MC-Unique: Nc623u-BPjuvIbZg-48Eew-1
X-Mimecast-MFC-AGG-ID: Nc623u-BPjuvIbZg-48Eew_1796111375
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4a009f82bedso80481565e9.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 23:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796111375; x=1796716175; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZqnTrWbO32OH1+T2cTppmxKKoEF30eXsD7sprYxFnAg=;
 b=YtSbGEPCgBjMVeK+rb37lHguo0acKkDythjmyV6SMoAxbF8QZ/Mo0Nhxl7mSAK6RZ/
 2spal/qSEuRA7FbposDl2xMUYg3vLilYrXvLFmDjMHlO6pOqGBLgCSnPtFHSm9NuMasl
 f9ho/+Ij5k0FAZ3L/w4StB6zX1yjZd8zu7+vh0XmoHMQ2y8+kfQDEizVgEtgtG+t6UQ8
 8rsuXORGd/YHcqZFH2V8eMf2SiFAFRLvUF+aVe/xBurs8KLv3vSY3VvEGwsQH+zUcba/
 cJyFwhgoaiom0zwVBdGBl5vLOtMdR4whHS+lhnpkzLbDvRHXIp89WOCYNKHT5QU7FiTk
 AOrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796111375; x=1796716175;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZqnTrWbO32OH1+T2cTppmxKKoEF30eXsD7sprYxFnAg=;
 b=NP6ePvs2nP3XtLq7e3E2WotuPQlqgipOBX2cVV/wDks7zi/BvmOBQTHip1SVMN3AQV
 GwsabJUSAef7cozLHRgl84VMOnAqkLOagPP8jawKKE5Us/w1yJRlwA8PYzPvyRKb8S/S
 w/hvjt7WLzmVDIh6S0IqM/3JpfYUY9XmZ6vVcfTCBYi38Ax0ckgBo0EGSn8XhYzJAPhl
 ox0YrB6a+ZNIZREC9tKVkL8Bwy8vLiwX5zV80F4qPnealLjAHfeWJI8s5rxYvfzrzjlj
 S+uXBAu3iIltjt8G9flFxqgrbaOOJSYtxoz+DV3YyTeb6tFKX2yqwgr0sJtlx+L1mqYm
 +E1g==
X-Gm-Message-State: APuU4Z/CC+LyI0T/ZPC6XSyV+NrTQt42GCL9dB8ji8IAmQlxbtjA4bM0
 o2XR+A+273luMUD7RLjPsirgwlMFVOfbK49bZOIk3hnfibIjMgFTSNHKb2YvqTEDQ3AvjPhElqe
 WCNsQwvt+tXI7oMIQ5e1U1jcUDyDl3hpzZfFJji7h/wSZOSisW2FRK00K
X-Gm-Gg: AZFdTZewxGByu1rEQw2ElTOsUmbr0LP+r2N/7WYgDrp+JNYG9y0+J7YBfuD373+FOge
 Q6ODl9X19+tr6Qr8MgIuZp45f9DU9A6x/Kj6tS+H7lmmH8qOCX6QAUKYQCh57V1V0bjguLa8a+z
 z7mCwVjqRDfRErJAQqO5vnyHxsbq4xTNA21evKq+h6f9wW7EF30UrOumO8Bbddjm768lL2QXcLs
 Xh/2MrZVPhesU1V+MQC9Mrx3paOevx22kls+K9HdcWtwAztXbwq3ZDR+sCW8jffWiQ5O4+Xklz1
 JOMrsEIbp2AydJvrQk9misneX8NtA3P8l7s+g04+4wHHcDyJnPvcljmxBQN/v2EoaU5Qn1oL7gL
 rWiUGEkG1AmJT+MPp1YscJzD/B4J4eWjvhgdFs7D++naiwD/4WADHCB4fGUcr2hO3qt0tAts9/N
 3xIYMX54e+Me9s
X-Received: by 2002:a05:600c:3b88:b0:4a2:191f:7cbd with SMTP id
 5b1f17b1804b1-4bb888078a8mr782924635e9.11.1796111375218; 
 Mon, 30 Nov 2026 23:49:35 -0800 (PST)
X-Received: by 2002:a05:600c:3b88:b0:4a2:191f:7cbd with SMTP id
 5b1f17b1804b1-4bb888078a8mr782924295e9.11.1796111374780; 
 Mon, 30 Nov 2026 23:49:34 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm277364325e9.13.2026.11.30.23.49.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 23:49:34 -0800 (PST)
Message-ID: <c80e73db-ac31-4d94-8d25-b21f1722a18a@redhat.com>
Date: Tue, 1 Dec 2026 08:49:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vfio/region: Skip IOMMU mapping for BARs when dma-buf is
 unavailable
To: Alex Williamson <alex@shazbot.org>,
 Shameer Kolothum Thodi <skolothumtho@nvidia.com>
Cc: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "qemu-arm@nongnu.org" <qemu-arm@nongnu.org>,
 Nicolin Chen <nicolinc@nvidia.com>, Eric Auger <eric.auger@redhat.com>
References: <20261106145144.1352917-1-clg@redhat.com>
 <8e68a94d-a559-41ae-835d-98c699e583ab@redhat.com>
 <LV2PR12MB5410252DFFAED76FE8DE32D61EAB4E2@LV2PR12MB541025.namprd12.prod.outlook.com>
 <20261130133247.204c6c44@shazbot.org>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261130133247.204c6c44@shazbot.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>> vfio_region_create_dma_buf(VFIORegion *region, Error **errp)>>>>            if (ret == -ENOTTY) {
>>>>                warn_report_once("VFIO dma-buf not supported in kernel, "
>>>>                                 "using mmap fallback, P2P DMA will not work");
>>>> +            for (i = 0; i < region->nr_mmaps; i++) {
>>>> +                memory_region_set_skip_iommu_map(&region->mmaps[i].mem,
>>> true);
>>
>> This will affect the legacy VFIO path as well now. I can't recollect whether
>> that had support for mapping these regions or not. Please check.
> 
> Yes, and it seems to go against the whole warning.  If dma-buf support
> isn't present we fall back to legacy VFIO_IOMMU_MAP_DMA when we're
> using the type1 backend.  That can DMA map against the mmap, but only
> if we let it by not telling the listener to skip the mapping.


Right. To recap :

* Type1 devices export the BAR dma-buf fine (since v6.19), and
   QEMU stores the fd but doesn't use it (no importer). The DMA
   mapping uses the VFIO_IOMMU_MAP_DMA vaddr path, which works
   on MMIO in that case. P2P works.

* iommufd devices have the BAR dma-buf export, and an importer:
   IOMMU_IOAS_MAP_FILE + fd, which is the only working P2P path.


The fact that Type1 devices export the BAR dma-buf and have no
importer is the confusing part.

So, a v2 will need to skip the IOMMU mapping for iommufd containers
only.

> 
> The existing warning is also misleading, falling back to mmap is a
> perfectly functional option for P2P DMA to work in a legacy container.

Yes. The wording in the warning needs adjustments too.


More work is needed. This is not 11.2 material. For 12.0.

Thanks,

C.

