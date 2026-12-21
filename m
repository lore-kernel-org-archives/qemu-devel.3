Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B9F606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LthiQoly;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=snoTn+YS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfZdw-0005BJ-4l; Mon, 21 Dec 2026 04:25:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xfZdu-0005Az-Ea
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:25:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xfZdr-0002nh-NQ
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:25:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797845114;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=9Ai/DZVAipxop9vI3t9Btbl0vehBDEx3QRfi4EBi54M=;
 b=LthiQolyT24jRSC0jLS/e6SIoCtC9hEqZiETM+Z+aijvdvTUs63I/QvVhlZXVMQx1mDtFY
 du1f4JNqIUooU+5wV7Rg13Nmc02pEuCecYLa/cKPM5HDdKP+M5JAiirsctFe1yJBog/jm7
 k80bodQilCw+Aw1pnd1qo0SY1zen/rk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-141-du7QbEQsNfy7Hzd3UBzG9w-1; Mon, 21 Dec 2026 09:25:11 +0000
X-MC-Unique: du7QbEQsNfy7Hzd3UBzG9w-1
X-Mimecast-MFC-AGG-ID: du7QbEQsNfy7Hzd3UBzG9w_1797845110
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4bc0a182ed9so35263165e9.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 01:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797845110; x=1798449910; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9Ai/DZVAipxop9vI3t9Btbl0vehBDEx3QRfi4EBi54M=;
 b=snoTn+YS7tMcVcvdEQAb8X5g4cmTEaE+BnnDdBYf3ZavnJxn1OgmX11sZhaOcgGNL+
 kuMQRM9GKnmJI3YHRHa64JUpgAM//71HGpI9yrinLYjjnJLr0Ia3A2JCKla2KoQZ+z7T
 KmCs0z7BzGF7lip2vALUNK7GEXTMMlfLvklBWFvjxWujIjOGFarOgQpvXyg/j6Uj33F/
 6gQAEZwWycRUk9kKN1L4M15TrrDX5UrXnYpy9Zok30gRHhTSkni6CsSK1k6zJhh9zhsG
 WuzX3/MwkejTXHZ2SZ4gyuE7iiz9qN7VxE8B7dTHl7rewnbV50m+Bb6V8ikpj6G51lsN
 +WaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797845110; x=1798449910;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9Ai/DZVAipxop9vI3t9Btbl0vehBDEx3QRfi4EBi54M=;
 b=pcTeteDaFsnLtf5b7wsmek8A2VL5gOLmasnPpJACP7GuY5F+lENrziTke8KfA9lYTQ
 QVo5FARc1IgBpFpZgB3H+G1YrHtqxDZspeSrK4z/R2JOjBx+SmYQZKYvuiRGtbk4AT2E
 XNbuZeO1hyohohitZlb2A+R4A3MQIlItkxSRtrX3ntl2jLivitNtnnHedHzVgDzKDVlv
 xfCAdEXgTrDO0eGuWn9896NtIvxojhfVG1YsR8QvrX6PnW3/FtQK7TUCN1nVd0vv21Na
 EcyGCC1LxZRAsHCLoowy8KwSYOT0INhGKYTXs1lA04KFv0U6XKriqrvxvjkRuPOSU09Q
 btvA==
X-Forwarded-Encrypted: i=1;
 AL+hErELLnKn8mUT9BCZDw1D/IJm9O+Kx4nEayaw8/dplgbF4mHFURdd64TqkRlqs+ePyWUeKO7uYVM47pwa@nongnu.org
X-Gm-Message-State: AB4q+uG8Dzp9EUaKBJQeRcRtpNTA4EfAigf3q/LUok/x6yOqOZLSEIr1
 4OHjxqHQubB3Q6c40J8Ud1YnCsGjVKOALzRcvyfbXnnyjVcY5vwo9JWlHLsyE1XFLSsEiVJojuQ
 dM/cAFiVuh41WIy4UXPLhWWwlzAVg1cz3LjdM1Q6ZNt3G4deNdR/p4CJi
X-Gm-Gg: AZFdTZf6VT82VVPWxkf6XTRlSViw+MAZLhBPqoP4lvnVCTlTA05V2vJIimg7Sh6XbDE
 zn+vGe9/D8ZxGZoHAmFS9JkUz0IkNxuPT5kRcBqJ5MZr3ntIPoene9tfpopeu61qCEn+OqnhKBr
 +LoeE+LcY21KTdjd08TQ5m9yHAwtd8dhpwUid1pSPH2G0wZsfCCE4Z/2DJFXT7QGhRC103NrxqD
 Z2zpphB5DeNXBxY0AlwGNV3AOxbhYPxD2CbZKjJFfMdj8eROhYDl4CDeT405KaW2VeFbXzAE098
 UOYGXuahoMSo1aURm3zPDZVIyvAnGH8r2L1pIpwufCUz3pp/HDbvQGpqiJfsrOOLV4+pCBiyS9q
 S8QVsYsVed8tsHefGdqwc+eW+6v9nEZIhbMgPeW3Ulzi6g2F6KkU2yaU8xQuzPQy5yqM3rVoGgX
 0GuVogGaBoNCZVwjEPPf8psTg4/A==
X-Received: by 2002:a05:600c:4ecc:b0:4bd:993d:39e7 with SMTP id
 5b1f17b1804b1-4bdb2540389mr115279275e9.9.1797845110294; 
 Mon, 21 Dec 2026 01:25:10 -0800 (PST)
X-Received: by 2002:a05:600c:4ecc:b0:4bd:993d:39e7 with SMTP id
 5b1f17b1804b1-4bdb2540389mr115278725e9.9.1797845109829; 
 Mon, 21 Dec 2026 01:25:09 -0800 (PST)
Received: from ?IPV6:2001:861:3f15:4310:2072:4859:bb20:939e?
 ([2001:861:3f15:4310:2072:4859:bb20:939e])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f96d9sm260180285e9.8.2026.12.21.01.25.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:25:09 -0800 (PST)
Message-ID: <3a6083fd-ef1f-4fd3-b2c4-063ff341a2d1@redhat.com>
Date: Mon, 21 Dec 2026 10:25:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/vfio: use object_dynamic_cast() when iterating over
 AddressSpace containers
To: Michael Tokarev <mjt@tls.msk.ru>,
 Mark Cave-Ayland <mark.caveayland@nutanix.com>, alex@shazbot.org,
 qemu-devel@nongnu.org
Cc: QEMU Stable <qemu-stable@nongnu.org>
References: <20261208125813.1929513-1-mark.caveayland@nutanix.com>
 <708abc43-469f-4c30-97ce-8f5e99d9506f@tls.msk.ru>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <708abc43-469f-4c30-97ce-8f5e99d9506f@tls.msk.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 14:36, Michael Tokarev wrote:
> On 12/8/26 15:57, Mark Cave-Ayland wrote:
>> If a vfio-user-pci device is added to machine followed by a legacy vfio-pci device
>> then an assert() is triggered in vfio_container_connect(). This is because the
>> vfio-user-pci device is added to the same AddressSpace as the legacy vfio-pci
>> device causing the VFIO_IOMMU_LEGACY() QOM cast to fail when iterating over all
>> the containers in the AddressSpace.
>>
>> Switch to using object_dynamic_cast() for each of the AddressSpace container
>> iterators in hw/vfio and ensure that the iterator loop only proceeds to use a
>> static QOM cast if the dynamic cast succeeds.
>>
>> Fixes: 5947f69b6363 ("hw/vfio/container.c: use QOM casts where appropriate")
>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4851
>> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> ---
>>   hw/vfio/container-legacy.c | 11 ++++++++++-
>>   hw/vfio/iommufd.c          | 10 ++++++----
>>   2 files changed, 16 insertions(+), 5 deletions(-)
> 
> Is it a qemu-stable material (11.1 & 11.2), or is it too niche thing
> to worry about?

I would say so. It is not a common config but it is relatively easy to crash
QEMU with device_add.

Thanks,

C.

