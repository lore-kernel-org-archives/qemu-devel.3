Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD78606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e3R6eGgr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UHVDwVOn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdk3k-0002uL-4o; Wed, 16 Dec 2026 03:08:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdk3i-0002u4-TO
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 03:08:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdk3g-0004M6-W7
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 03:08:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797408498;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=osHOQSpn7roqObPRGQQKAR1JDAn9wD5bNeopnS73bao=;
 b=e3R6eGgrt+URGi79fsTUN1hUKnSCyxgdWTR3ZY9a8/0Nnfz/Tto/C95eFW9ZOPyEBBPRdK
 +GNVuSLZGRXQ2zofSNWxwDCF/X5pUq+3zIsQDZOXPYFzYTfX4YMCDhjWVhLa1r/xwaWCOp
 0fxQ/y74XZM7WCZvgcNS20JGT8QbIEU=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-62-Yn3HEKpnPwmYQ1031r4Zhw-1; Wed, 16 Dec 2026 08:08:16 +0000
X-MC-Unique: Yn3HEKpnPwmYQ1031r4Zhw-1
X-Mimecast-MFC-AGG-ID: Yn3HEKpnPwmYQ1031r4Zhw_1797408495
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4c42d1a8d38so1113253f8f.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797408495; x=1798013295; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=osHOQSpn7roqObPRGQQKAR1JDAn9wD5bNeopnS73bao=;
 b=UHVDwVOnH28GLAAtYcrkViGociHhRmX96Kk5II+mbwID0Gl70fHfGnpbQtYoDz3rmL
 rwW7YSLGvIYw0n+IELAyQ7Nx/GUTWpkDDNjc5BTIc+OkI/YEac3PfCs9Ogsd/cW9cV5I
 M9TCRvHyEUO8L5d+MXVXwtqU/d5vi4PvBjcE2lc9fVVabJsQNWn4D+I+RASdV1ptJhfo
 ShSwDY5hHhyqZp5GMIwREOker112cyRleV2WQD7kQb9yKQB/IQr3n7pCDZc16M5EJdpq
 nFErO3iDOwD11nc45+M3m+I/aoeZ+z+EP30UK+GPePd7psf91bHD0imy9A4qd93OePHF
 24wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408495; x=1798013295;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=osHOQSpn7roqObPRGQQKAR1JDAn9wD5bNeopnS73bao=;
 b=QGogoLgXv5DBB0FxkUiMytCvlfe6oraDI3F3fU+w+UGs9LWHcltpwd6iHRIShvDWvJ
 aGgSWZp++Qgp77i7qSq7Vcw64x4rXRFhPOdUoejztIfy9FrA6pv/bucaVB5g28xi5cAo
 J73Cj1nQQSURBSPReMGfJH6jaZTkjYsU4haWf9lyydu5CTEZocOV+sEAce8Ppjf2BOW7
 UZCt7wxfIhFdXWC1R0cLzj+Nj6z438+BIAddJ5hXAumIFWaDDpR7VceG0uDoAqD9YKcu
 4S1jTjerYXiw8c/MJR0M6gI6JcEZ1H+r2nXADN4yxVZ72sJHyHDKGYD5a/F1clHIrhx3
 HQhg==
X-Forwarded-Encrypted: i=1;
 AL+hErEHDrd9cWVbhW1hx4j/QiW67dYvqdHYCTsN2g1fYm8dPvwuTBsHHrmAJi2x76oXu/LmK7GATCm/mV9Z@nongnu.org
X-Gm-Message-State: AB4q+uGhfN9UzmEMkZpeOwd8Q+a78Dz6WjLeLGa5GHEucIVAkpAGWeyI
 Kzks6Xq1w49qq7GkxM3GK/QHPKj+SiqpLqCy4yEQ56Nn7KByWAQwE7f2sV6Kf/xM+jbx6Z3N1CB
 ZR4rapqrSa56RCo80olk2dIK+vU4bxWY/+NnN7Ym7J61VQxw3lROKMXMM
X-Gm-Gg: AZFdTZd4XuAeB+i5xDUkVVcRFXG8Mwg5SxmIrk4ZsiXpPQg3KLrLZiePyeWEO50Yl/b
 C4R6rc/0h/PuumJAVR3WXOtO7NyXMNJjJDVzhXGuw81r0E5uM4/DGRDZOYN7Kfisd9Osb1Ag7RL
 f8btD7/zm5pXMIqU2FxDHeuOE2EL3leer9JCIS1gGcluuiVhdznACwZs2n0GO/YSoCKxRkhguCf
 LcG0rZTiIshljH02RpY/52ZkUkwLT0YfHfWGABasOLVAi5DqRTyJvMIUHuN4DdErJ2KsylXpFxu
 /dZ9vrUTseppAww8zPPu7f+tcuovvo6I8DyO10Y0tAVI+7qAO3LGlPsiEBn/mRSc1b+oBAtPyvd
 D57QtNiYahhIvBcsi5UCSFSK02+68Wge7uLnx6pq+aB2/nZ4NDzKaDh0=
X-Received: by 2002:a05:6000:26c6:b0:4e3:4ebc:74f3 with SMTP id
 ffacd0b85a97d-4ea5e1def60mr3400252f8f.49.1797408495263; 
 Wed, 16 Dec 2026 00:08:15 -0800 (PST)
X-Received: by 2002:a05:6000:26c6:b0:4e3:4ebc:74f3 with SMTP id
 ffacd0b85a97d-4ea5e1def60mr3400187f8f.49.1797408494760; 
 Wed, 16 Dec 2026 00:08:14 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b994ad4sm3939083f8f.12.2026.12.16.00.08.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 00:08:14 -0800 (PST)
Message-ID: <51f5f5cc-3769-4778-97ea-384ff8e400df@redhat.com>
Date: Wed, 16 Dec 2026 09:08:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/15] net/net: Convert to use engage_reentrancy_guard()
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-9-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261215190627.3850482-9-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 15.12.26 um 20:06 schrieb Peter Maydell:
> Convert the qemu_deliver_packet_iov() code to use the new engage and
> restore functions for the device's reentrancy guard.  This conversion
> isn't a behaviour change, but it's tricky enough to be worth giving
> its own commit because the "guard was already set" behaviour is not
> totally obviously the same.
> 
> Previously if engaged_in_io was set we would not set the local
> owned_reentrancy_guard pointer, and then not clear the value on exit.
> Now we will always set the pointer, but we restore it to its old
> value on exit, so if it was already set when we came in we'll restore
> it to set on exit.
> 
> Cc'd to stable because a bugfix will depend on all users of
> guards using these functions.
> 
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   net/net.c | 13 +++++--------
>   1 file changed, 5 insertions(+), 8 deletions(-)
> 
> diff --git a/net/net.c b/net/net.c
> index 7c7fb4bd30e..528a63b4a59 100644
> --- a/net/net.c
> +++ b/net/net.c
> @@ -852,12 +852,12 @@ static ssize_t qemu_deliver_packet_iov(NetClientState *sender,
>                                          int iovcnt,
>                                          void *opaque)
>   {
> -    MemReentrancyGuard *owned_reentrancy_guard;
> +    MemReentrancyGuard *owned_reentrancy_guard = NULL;
>       NetClientState *nc = opaque;
>       int ret;
>       struct virtio_net_hdr_v1_hash vnet_hdr = { };
>       g_autofree struct iovec *iov_copy = NULL;
> -
> +    bool last_engaged_in_io;

Maybe pre-initialize this variable to false, to avoid that older GCC 
versions might complain about using maybe unitialized variables? At least 
we're doing this in timer_run_callback() already (see previous patch).

>       if (nc->link_down) {
>           return iov_size(iov, iovcnt);
> @@ -867,12 +867,9 @@ static ssize_t qemu_deliver_packet_iov(NetClientState *sender,
>           return 0;
>       }
>   
> -    if (nc->info->type != NET_CLIENT_DRIVER_NIC ||
> -        qemu_get_nic(nc)->reentrancy_guard->engaged_in_io) {
> -        owned_reentrancy_guard = NULL;
> -    } else {
> +    if (nc->info->type == NET_CLIENT_DRIVER_NIC) {
>           owned_reentrancy_guard = qemu_get_nic(nc)->reentrancy_guard;
> -        owned_reentrancy_guard->engaged_in_io = true;
> +        last_engaged_in_io = engage_reentrancy_guard(owned_reentrancy_guard);
>       }
>   
>       if ((flags & QEMU_NET_PACKET_FLAG_RAW) && nc->vnet_hdr_len) {
> @@ -891,7 +888,7 @@ static ssize_t qemu_deliver_packet_iov(NetClientState *sender,
>       }
>   
>       if (owned_reentrancy_guard) {
> -        owned_reentrancy_guard->engaged_in_io = false;
> +        restore_reentrancy_guard(owned_reentrancy_guard, last_engaged_in_io);
>       }
Reviewed-by: Thomas Huth <thuth@redhat.com>

