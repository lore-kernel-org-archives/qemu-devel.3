Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAA3606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fRVRsR18;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=otEB9g++
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfZRP-0000aO-3H; Mon, 21 Dec 2026 04:12:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xfZRL-0000a4-3u
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:12:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xfZRJ-0001kK-0f
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:12:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797844332;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=aVm/TSoaK/Ca6F/B2SUchYfEvx7p0RiS5KlLTVFmUAs=;
 b=fRVRsR185M2H44HU6Wuxy8o5f8CevCyLvWeQuJfk07SycxkMm0i/9i4T2UvYtWtlf+4aGk
 5mfCyMINKgTMdsZ2MBKH+CzK7D7Jo0EwxifLqT2ugu44o9/kvBQ9rSoFqbXHYHyytFQRHP
 xg4RFUEZBXikRHXjXx9JCVbix2z2jNg=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-34-zfVq-V2BNwuX5SqdbPFa9Q-1; Mon, 21 Dec 2026 09:12:10 +0000
X-MC-Unique: zfVq-V2BNwuX5SqdbPFa9Q-1
X-Mimecast-MFC-AGG-ID: zfVq-V2BNwuX5SqdbPFa9Q_1797844329
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bdca524a5fso1474585e9.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 01:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797844329; x=1798449129; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:references:to:subject:from:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=aVm/TSoaK/Ca6F/B2SUchYfEvx7p0RiS5KlLTVFmUAs=;
 b=otEB9g++w/qjMbwZWRp7y8Mph9QI0HuNyy82+6EXJBmz0hFK4Ax2r/JrQ3IJMDZ/D5
 MXpzblVakqUu92wu+RvOSe2YmDVZ5jV+JBvBQ8dSU8vRGLgn0+7qckpJ+g0E035bAEi4
 nJKThiXh3Ht4QgxVuycz/ujbOZrSIEWCWPtgFsn5QS+7RbmLCjZVob2+xO8Yn5H0urX8
 Q6jGcjrI/nYxUQiwE9ryYIieVCZp+eNQAyohm61RhkMs7kMqPGkuGCAuC+vZ3240FV3C
 vFI/iZEuFaJitg7RSZvUZ9wr0/dEuEsEviq9F+2XjLTbw91ZgNPxkfNfGixFEcoB988s
 J6Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844329; x=1798449129;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:references:to:subject:from:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aVm/TSoaK/Ca6F/B2SUchYfEvx7p0RiS5KlLTVFmUAs=;
 b=Mxaeo1fnjKcxt+8BjGtZS2G9+awfTOJnHizNRdd+t7ZlnX8Z5pubuK0vOsrso7JSWg
 oiZtlZnruhEYINkKFj+O35HduZAHGMOenqTGM0Pv0/OdDi2z0CDr4Wh9jqjx3Ux7dMx3
 SwmoLBNnHxRl9mBRSgf3O6Tlw/4E/ypF6BehRYtamJ0tlLXJ7vi7MKp7pjthv5390Ah/
 sXlaG9sOJbtfrseA5fKaAMIvlXWvebHLjyNrkzLdjOpcYYKIP2J95mnZFNSxQq6kuM11
 WLmmJIV3J2z6RouOoXZGp5YLiJuHQv+9irmMXcMXlXjOs9K1BQ7wMQRooW1LiammWg9H
 g+SA==
X-Forwarded-Encrypted: i=1;
 AL+hErG02HdAZmcMjtqN04BeXlxPMF1Y+OjBt2CjCpEdg2NQDajmG+cC0wtNFJr7iG+e10Zolgaj+VYUqITc@nongnu.org
X-Gm-Message-State: AB4q+uFobkXpYt6uC0NtDjVblbRQJWbFYNwTKx+7Qxk6z3aU7yUuUqCh
 apP+g4COdDTLtOW7jQ5ZfQsC5gFnwTFHj9maTC+7s81FRFMG7lX4MPNIE6JGAGvS2OBt4sVJ833
 2bm2IVQLmMD959Qf4HulEYV1P8d7Y6UX/Yw9QfqK7WvOtKbuddyHTX4ef
X-Gm-Gg: AZFdTZeQkkfNCK/hndDmtCfFzeX7u9cpVbxbB56O2Qln5PPhvKPr3OMBvw5AzFsutvt
 dvJXwOSIeipSTDW7YDZqpuUdCjA4BShKB779nIqXYtxMQvEg4MuGUHxHqqs6scXozlHFV7sFrJ4
 u5JDXS+qjfBA00PDGSDBtodTyL0MxB1ap2l4XOSSvq0l9qSL+eMVyTKPC0xDhWsSM/GK8P2C7oP
 7xwUihER3Y/dwXLTHb37xLQqXX/bMHvzTvLcUovktol7btdNWNk9zaKwblj/MqOycDp+cyNcr+d
 WOAtD5b5UriH1XpY/rstP5E3x9MEFN3dyTifG7esOYADtnXXq9NRNlZqWiYdUiFN620k6HjWSFb
 ur/rtKokxgxXFqY+LlNm/IbWs0va3qq+vk6QeR1O2temBo38YLlS97IPfBiQsfON1cxFDTpX09P
 nq0PpKTSHXBazq8dpm81RDau50eA==
X-Received: by 2002:a05:600c:5248:b0:4bd:999d:9a99 with SMTP id
 5b1f17b1804b1-4bdb2575f87mr115450615e9.8.1797844329432; 
 Mon, 21 Dec 2026 01:12:09 -0800 (PST)
X-Received: by 2002:a05:600c:5248:b0:4bd:999d:9a99 with SMTP id
 5b1f17b1804b1-4bdb2575f87mr115450175e9.8.1797844328942; 
 Mon, 21 Dec 2026 01:12:08 -0800 (PST)
Received: from ?IPV6:2001:861:3f15:4310:2072:4859:bb20:939e?
 ([2001:861:3f15:4310:2072:4859:bb20:939e])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4edd25sm199558195e9.11.2026.12.21.01.12.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 01:12:08 -0800 (PST)
Message-ID: <290b1467-da43-4110-aaef-18f49d106dc3@redhat.com>
Date: Mon, 21 Dec 2026 10:12:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Subject: Re: [PATCH 05/27] hw/vfio: remove 'secure' tag from iommufd objects
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-6-berrange@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261218111704.1516266-6-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On 12/18/26 12:16, Daniel P. Berrangé wrote:
> These objects do not inherit from TYPE_DEVICE, so are out of scope
> for security tagging at this time.

"container and host IOMMU" objects would be a better name for these
objects.

I don't understand "out of scope". vfio-pci relies heavily on these
objects to interact with the host IOMMU and a bug in their code could
break the isolation guarantee vfio-pci provides.

Is it because TYPE_VFIO_IOMMU_IOMMUFD, TYPE_VFIO_IOMMU_SPAPR,
TYPE_HOST_IOMMU_DEVICE_IOMMUFD_VFIO are internal backend
objects and not selectable by the user ?

Or is it covered by a fully-tagged config : secure machine +
secure accel + vfio-pci ?

Would it be consistent to tag the abstract parents instead ?
   
Thanks,

C.


> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>   hw/vfio/iommufd.c | 2 --
>   hw/vfio/spapr.c   | 1 -
>   2 files changed, 3 deletions(-)
> 
> diff --git a/hw/vfio/iommufd.c b/hw/vfio/iommufd.c
> index 97f6470643f..90ddb54f4c3 100644
> --- a/hw/vfio/iommufd.c
> +++ b/hw/vfio/iommufd.c
> @@ -1061,12 +1061,10 @@ static const TypeInfo types[] = {
>           .parent = TYPE_VFIO_IOMMU,
>           .instance_size = sizeof(VFIOIOMMUFDContainer),
>           .class_init = vfio_iommu_iommufd_class_init,
> -        .secure = true,
>       }, {
>           .name = TYPE_HOST_IOMMU_DEVICE_IOMMUFD_VFIO,
>           .parent = TYPE_HOST_IOMMU_DEVICE_IOMMUFD,
>           .class_init = hiod_iommufd_vfio_class_init,
> -        .secure = true,
>       }
>   };
>   
> diff --git a/hw/vfio/spapr.c b/hw/vfio/spapr.c
> index 1027c434c07..42690e4323d 100644
> --- a/hw/vfio/spapr.c
> +++ b/hw/vfio/spapr.c
> @@ -544,7 +544,6 @@ static const TypeInfo types[] = {
>           .parent = TYPE_VFIO_IOMMU_LEGACY,
>           .instance_size = sizeof(VFIOSpaprContainer),
>           .class_init = vfio_iommu_spapr_class_init,
> -        .secure = true,
>       },
>   };
>   



