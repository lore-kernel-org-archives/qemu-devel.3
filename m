Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4CA606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Zro8pfnA;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aihMlUzL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdkEq-0005tz-K5; Wed, 16 Dec 2026 03:19:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdkEo-0005sO-Fj
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 03:19:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdkEk-0000Pi-Uu
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 03:19:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797409185;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=zysHEPoUsmQSc/FHogdJPWtnlhsR0Mvp/39fYeQmFVA=;
 b=Zro8pfnArrdJDLwwMKnjmxnbEXDrs8ciJJE0+qb5JBjvnQnKoGBCa3a3aznEqYkn9G/n06
 y0OKpx0zhl+J/2SkrI/mkM9uVZfhHSK89gheEa9C77aTzK2aqOTxgDJSPWXVR17C7jJTPm
 LXF8GtJAK6mN+9XGtxjOYVvbPj8KzP8=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-557-6K1BgiAaOdeykH6yic9qOg-1; Wed, 16 Dec 2026 08:19:43 +0000
X-MC-Unique: 6K1BgiAaOdeykH6yic9qOg-1
X-Mimecast-MFC-AGG-ID: 6K1BgiAaOdeykH6yic9qOg_1797409182
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-48fcb657f32so1155404f8f.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797409182; x=1798013982; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zysHEPoUsmQSc/FHogdJPWtnlhsR0Mvp/39fYeQmFVA=;
 b=aihMlUzLq6hit2zIMktSXCdB5zctv+0mDwFEkv251/pWCUHWSKs+5VXKPzzZdcd8bC
 gfhyGlXpItt8U4N9C3t3XwbxzYaOUNS2fWhU6E2wC4LLE4vPL3+L0RxM/mxfh8QjMZty
 2M8vS++ykRWBg7LPd3vp8gCJNX3NXMUqDFlij1MonvvhJCm6aL8GVviqHat5Fsbm47Rq
 /FXNZCV/PeexBB2jCW4UODGypdn65/jRm1tC+zCjup/paGp7MCo7ZzxZYeHvnVJvRf5a
 YQEAjMee78uHYt94dP5p167p6U5E10Eg0dT7jSneBZo0lTj8Cu+ELgMpey3MAYEvX8s0
 QbzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797409182; x=1798013982;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zysHEPoUsmQSc/FHogdJPWtnlhsR0Mvp/39fYeQmFVA=;
 b=wskt+ecVl83wIEVEvFucDkW9OTX+cwMeTNnQxYAfWsyfV+jkHA0rPYwUaKAC4LdoeM
 ZzMKP78rebayvwdGoaRUF+8trb+XEB/Gxr5kTvvQc/4DLruzymK9PLg2EH24CXy2D7Yb
 RfJSCzPnMe/yiVLCaDIXbgYwsEgl20CqS+aEzULioh87wikJFq0pTfeiS3bG/qqDtbNi
 MGX0IdLOFUU7BUpjJBo1TYOuDaw57SxtJf2EkqZeUD6+AVTTms3DMudGGFXyLC7gCpAr
 sviRj6tSGEGU95oiAd9tO7OAtwK7IGBZaVODv2XsXmkIQGdO/jggu0iM5fpHxU2p54Dp
 kGvg==
X-Forwarded-Encrypted: i=1;
 AL+hErEAiVIvpeCu8H9CZr+MgzyiJOBr+CBhK7cDhGMglj+GF1s9+SewFAUYaai5deU4Hiw2E2+RAPLua4bX@nongnu.org
X-Gm-Message-State: AB4q+uG4/kbiCI8XETR7niU+CN/vOdp3+HjhZ1HMkkcX2KNZIKIwjDLS
 zzo/y9pzzlIte3Ir1xvSCBnBiyRr/qZAKwagGcCt0M/X1Hj90DTc4B3vog59M5+AmWg9IvNcUU8
 /H0lbYwAKATZw6LYCeFpc67MYgp26GsOnHq5R9+uw+sjJnL0ymLnVdTVx
X-Gm-Gg: AZFdTZfLgLZxT4BVK+964ctn98sj6wN2KuVXZIiQMJ3N6EKp8gG0msx/lvrlT2u4wn8
 ZQQ76TFhLqSIqCpYiVM25gUQCuqO2UTV3YCeEMQELbqwBiVr1Lg6gxej7kjNF/I39mfv5O2hAmS
 PLJ6IrXpew5kE0rhlEgKPmHb7wC0SdAEdsl7B/8vCg6sWinYTapIQUFDyM71hVlVWt/tQiGCj2y
 SzZgfe7/IImkMMaQ6bmdy1G6rc2QL/4QkxaapqeRtvCCPN4c9OkZ7AH45i62DiLm3I0X2YDh/dD
 nYxAJT5Z02q42peOVlWiW7Najxq3nQsgz39W7RQomQri4od0oWBD9ZXeztiUHvENN+KhI+gqvii
 uE4gE065Wds+z2LDlOwmhw/8r7cHPFYoE9Diw5DvhABaB6bb8bSC4E/Y=
X-Received: by 2002:a05:6000:25c3:b0:4dd:1803:25e7 with SMTP id
 ffacd0b85a97d-4ea7c8517a7mr2753458f8f.19.1797409182384; 
 Wed, 16 Dec 2026 00:19:42 -0800 (PST)
X-Received: by 2002:a05:6000:25c3:b0:4dd:1803:25e7 with SMTP id
 ffacd0b85a97d-4ea7c8517a7mr2753426f8f.19.1797409182011; 
 Wed, 16 Dec 2026 00:19:42 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3280b0sm4372635f8f.39.2026.12.16.00.19.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 00:19:41 -0800 (PST)
Message-ID: <4e80b146-dc05-4759-a4b1-6310a1522c73@redhat.com>
Date: Wed, 16 Dec 2026 09:19:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/15] system/memory.c: Convert to
 engage_reentrancy_guard()
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-10-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261215190627.3850482-10-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 15.12.26 um 20:06 schrieb Peter Maydell:
> Convert the system/memory.c code to use engage_reentrancy_guard()
> and restore_reentrancy_guard() instead of open-coding handling
> of the engaged_in_io flag. This conversion gives equivalent
> behaviour to the old code:
>   * if the guard was already engaged then we will return early,
>     leaving the guard in its existing state
>   * if the guard was not engaged then we will set it across
>     the calls to the MR access functions, and clear it on exti

s/exti/exit/

Apart from the typo, patch looks fine to me, so:
Reviewed-by: Thomas Huth <thuth@redhat.com>


> Cc'd to stable because a bugfix will depend on all users of
> guards using these functions.
> 
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   system/memory.c | 14 ++++++++------
>   1 file changed, 8 insertions(+), 6 deletions(-)
> 
> diff --git a/system/memory.c b/system/memory.c
> index 56c5dd6c8ab..bbbf43184a7 100644
> --- a/system/memory.c
> +++ b/system/memory.c
> @@ -534,7 +534,8 @@ static MemTxResult access_with_adjusted_size(hwaddr addr,
>       unsigned access_size;
>       unsigned i;
>       MemTxResult r = MEMTX_OK;
> -    bool reentrancy_guard_applied = false;
> +    MemReentrancyGuard *mem_guard = NULL;
> +    bool last_engaged_in_io = false;
>   
>       if (!access_size_min) {
>           access_size_min = 1;
> @@ -546,14 +547,15 @@ static MemTxResult access_with_adjusted_size(hwaddr addr,
>       /* Do not allow more than one simultaneous access to a device's IO Regions */
>       if (mr->dev && !mr->disable_reentrancy_guard &&
>           !mr->ram_device && !mr->ram && !mr->rom_device && !mr->readonly) {
> -        if (mr->dev->mem_reentrancy_guard.engaged_in_io) {
> +        mem_guard = &mr->dev->mem_reentrancy_guard;
> +        last_engaged_in_io = engage_reentrancy_guard(mem_guard);
> +        if (last_engaged_in_io) {
>               warn_report_once("Blocked re-entrant IO on MemoryRegion: "
>                                "%s at addr: 0x%" HWADDR_PRIX,
>                                memory_region_name(mr), addr);
> +            restore_reentrancy_guard(mem_guard, last_engaged_in_io);
>               return MEMTX_ACCESS_ERROR;
>           }
> -        mr->dev->mem_reentrancy_guard.engaged_in_io = true;
> -        reentrancy_guard_applied = true;
>       }
>   
>       /* FIXME: support unaligned access? */
> @@ -570,8 +572,8 @@ static MemTxResult access_with_adjusted_size(hwaddr addr,
>                           access_mask, attrs);
>           }
>       }
> -    if (mr->dev && reentrancy_guard_applied) {
> -        mr->dev->mem_reentrancy_guard.engaged_in_io = false;
> +    if (mem_guard) {
> +        restore_reentrancy_guard(mem_guard, last_engaged_in_io);
>       }
>       return r;
>   }


