Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD46606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fMeZNiYX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Bo3mDhka
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlV1-00013z-PJ; Wed, 16 Dec 2026 04:40:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdlV0-00013p-Lv
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:40:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdlUy-0005di-7O
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:40:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797414034;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=JrBVNZ2npHMRqOJ7sdA15MDVIqeroVi8QlFgDN8PKwM=;
 b=fMeZNiYXPdWOIxv2r+M/WZs6YYYA+BLxLliuUjmOknJmRL4ZFSLsnw++yL5Qtn8wxHSjZ+
 zj9qOw9dHQHOVddnWVor7Aa41l4LRqtcMcwLgUn+wa2H3pQPEkMcyBkPXjY/fL5dfdKfIo
 Eg/WSW+VpqdhpBbduxXpe+niWxkcmqw=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-330-M2SLmN2HMKGFnDsZc0Llng-1; Wed, 16 Dec 2026 09:40:30 +0000
X-MC-Unique: M2SLmN2HMKGFnDsZc0Llng-1
X-Mimecast-MFC-AGG-ID: M2SLmN2HMKGFnDsZc0Llng_1797414029
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bc3706863dso11900085e9.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 01:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797414029; x=1798018829; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JrBVNZ2npHMRqOJ7sdA15MDVIqeroVi8QlFgDN8PKwM=;
 b=Bo3mDhkamOOI2+MPH+DuO3FYCxkDprX+krBKvpGr4EoQTtgcQucmVCSlfSiOsXXPgc
 tSJ1Efu2F+OZAo2DogAeL+2ZzDaaEa6si1qvjcUbhQj1H1mfbfT8OqoZpOw0FvpX8C7z
 jh1DXoCRw8xKMOMm6cpiD9/gvmC9cu7fUdyMpv7MLdiG1qblBIyx23N3XAUk24GORp/w
 iwNPBg1w8FISGDe9gdgKoMHFJ6Mu+UsPGJKxJIqPP/vwq36I2fbicA6utkrsO7GqPANJ
 Vc1XV8S86/fVD+XDL0V8yadSaFxQmPx9lMY81EyX53YkNY5YJIhjpuG/Vp09i1QfDYl6
 swOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414029; x=1798018829;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JrBVNZ2npHMRqOJ7sdA15MDVIqeroVi8QlFgDN8PKwM=;
 b=VeWjSf8jL7/HLc3ABg3YUz393+kAecNR25e3SNhjD+8NXacTHRMiCcqjy9IfegFDKn
 TFLWkvmO/DyZ5vNcZbOwvbNchzBIXt/4LtE+GEFv6LRPb6fDfw59LixQn1JkgFru1MT+
 tb1zzaK7adMaHPat/W73dBrkaA5lkoRAt9sDgWvywgzxu6fHNpdWKNKuiq5qC15cQRdJ
 kaPD/YwOZTbdMzf0HzsGrkVNV+8X9VUL+FA3XOhBEKwMJcHLpIbvnchYTc0xcrMtnRmo
 sOm4CfBXGTc2osw9IXf/SqyxHe9xvM1IbvvN1QiFnpB0zDTmcGRSZPFXwzlDkB+N2huh
 IIHw==
X-Forwarded-Encrypted: i=1;
 AL+hErEg4vWzQr63WRCWq5452XuzAF8NZQRZriNKQghpPboya2P36B2oy8uDQISR+ONoJD22ppApF5lk/CTE@nongnu.org
X-Gm-Message-State: AB4q+uGM8RUh1dt5bDpcTQZEb0Cz90/JY8fN3nYo0mm3/TAz9phL8jT6
 4cgsKYTAPOPQryVSdu+59PT9wnGHO72PP24pEh+NAnVcEmp+URhsYj2GuA1+TsyWaKCtzx/wKBq
 XLlrRAxk8naUxEQH5LQklBntDgTpgBllGiNdyn5qSM5dQt39YM4DqFFun
X-Gm-Gg: AZFdTZe0d99VJ3gdnlwhVAobHQnOYHFe/l3oOuwl1yRBZAk8uKo3ZhQna/kwoQl5Qru
 obL1PEgY5Yln1gTLEjiC/MrzDQu87eu/MeR4VQ5OjemMzrQtHokzxkVyK5E+9XeZz6YXeIP11iH
 a/iByJJt3oUeqDwGErPgg3St4jMVvZmJ5l7QFBZDs+AGladLR/v7n8fsBd2Y2Iu223pM7WS8o3V
 jM99d5ypS5zLTT1MShEUl35Du1JIo+z2FCIREohTe1F9X2wMDu9+fwBnqJSa5beUfEwKO+vZedS
 UjJH2l9nPsWm6CNi3L2wHsObJyAJRoNFrRGYqFjkSaYHZjecQrbaBFYVvRJz5V1le6lNoV4lC3R
 OFxgUHfFfCstSYSCqqBLMer28JFqRnGv1IoIIdVRdYpgXzhU2z7M+78u2XmF2TG/Q1fX7XPqVgo
 5MenXeodASalKk3dMNgortnucj
X-Received: by 2002:a05:600c:310f:b0:4bd:8956:753a with SMTP id
 5b1f17b1804b1-4bd92e46db9mr38448765e9.24.1797414029063; 
 Wed, 16 Dec 2026 01:40:29 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bd:8956:753a with SMTP id
 5b1f17b1804b1-4bd92e46db9mr38448355e9.24.1797414028645; 
 Wed, 16 Dec 2026 01:40:28 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d?
 ([2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8977c55dsm134761155e9.3.2026.12.16.01.40.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 01:40:28 -0800 (PST)
Message-ID: <d486e2c2-728c-4dee-a511-7088b35f3c3a@redhat.com>
Date: Wed, 16 Dec 2026 10:40:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] vfio: fix memory leaks during realize failures
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214073316.3307800-1-clg@redhat.com>
 <20261214073316.3307800-3-clg@redhat.com>
 <7dca4695-b20c-4c60-828c-19c1ddf066fd@nutanix.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <7dca4695-b20c-4c60-828c-19c1ddf066fd@nutanix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 18:39, Mark Cave-Ayland wrote:
> On 14/12/2026 07:33, Cédric Le Goater wrote:
> 
>> From: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>>
>> Both VFIOBAR and VFIORegion allocate a new MemoryRegion for use with the owner
>> being the vfio-pci device itself. In the normal case where the vfio-pci device
>> is finalized, the refcount on these MemoryRegions is decremented as normal
>> causing them to be removed.
>>
>> Unfortunately this doesn't work if the vfio-pci device realize() function
>> itself fails: in this case the vfio-pci device is never finalized leaving
>> these MemoryRegions still allocated when the QEMU process terminates.
>>
>> Ensure that these MemoryRegions are always removed by manually unparenting
>> them in the corresponding vfio_bars_finalize() and vfio_region_finalize()
>> functions.
>>
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> Link: https://urldefense.proofpoint.com/v2/url?u=https-3A__lore.kernel.org_qemu-2Ddevel_20261112094802.2904005-2D1-2Dmark.caveayland-40nutanix.com&d=DwIDaQ&c=s883GpUCOChKOHiocYtGcg&r=c23RpsaH4D2MKyD3EPJTDa0BAxz6tV8aUJqVSoytEiY&m=Jj9WRkp2iJy4o3hrzWXks9e8SJn4gjzWQSNF-kPgCWoxdBPoA3RTzICgDZl-bbZI&s=u736BViGxBzxEAdx8zfbVC_uOQe1NT0yUWheSOrJH28&e=
>> [ clg: also unparent region->mmaps[i].mem as in vfio_subregion_unmap() ]
>> Signed-off-by: Cédric Le Goater <clg@redhat.com>
>> ---
>>   hw/vfio/pci.c    | 1 +
>>   hw/vfio/region.c | 2 ++
>>   2 files changed, 3 insertions(+)
>>
>> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
>> index 182d875baa71..c7795fb02f0d 100644
>> --- a/hw/vfio/pci.c
>> +++ b/hw/vfio/pci.c
>> @@ -419,6 +419,7 @@ static void vfio_bars_finalize(VFIOPCIDevice *vdev)
>>           vfio_region_finalize(&bar->region);
>>           if (bar->mr) {
>>               assert(bar->size);
>> +            object_unparent(OBJECT(bar->mr));
>>               g_free(bar->mr);
>>               bar->mr = NULL;
>>           }
>> diff --git a/hw/vfio/region.c b/hw/vfio/region.c
>> index 8de26f3d9b59..93ea3b11fe1d 100644
>> --- a/hw/vfio/region.c
>> +++ b/hw/vfio/region.c
>> @@ -519,10 +519,12 @@ void vfio_region_finalize(VFIORegion *region)
>>       for (i = 0; i < region->nr_mmaps; i++) {
>>           if (region->mmaps[i].mmap) {
>> +            object_unparent(OBJECT(&region->mmaps[i].mem));
>>               munmap(region->mmaps[i].mmap, region->mmaps[i].size);
>>           }
>>       }
>> +    object_unparent(OBJECT(region->mem));
>>       g_free(region->mem);
>>       g_free(region->mmaps);
> 
> LGTM - thanks for updating the patch. Out of curiosity what is your test case for vfio subregions?

I don't have any test case for vfio subregions.

For the above change, I only looked at the code and more specifically
vfio_subregion_unmap().

May be a unit test with a fake VFIODevice (backed by a memfd) and
fake io_ops could return custom regions info with MMAP/sparse-mmap
and drive the VFIORegion lifecycle. Looks complex.


Thanks,

C.



> 
> Regardless:
> 
> Reviewed-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> 
> 
> ATB,
> 
> Mark.


