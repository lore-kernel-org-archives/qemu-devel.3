Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5075606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hQq2p9lE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Yq2LDoLk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbEyf-000060-Qw; Wed, 09 Dec 2026 05:32:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbEye-00005T-NV
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:32:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbEyd-0002bk-7A
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:32:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796812355;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=kLcyPXvOpkUJPjy+2lP8wFg/64G7LBvSP3XBKiKhdIo=;
 b=hQq2p9lEO/5PYb7ne4l+XJia49QR0YXSkkfASK4pmeY11MCRILxNer9ROCkslpzQn3QMpD
 l5QMJqvPgRa9aXYBhE44IDLqCTN0a5jzGqbQrZM0QAikpCnarQbPKqf42TAzSpBYMaPmbJ
 /Ogj7zpckZ9Oxt9OSKTZeed5EXFb1+I=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-462-CGUR24raOk2sqTqIr9kgUA-1; Wed, 9 Dec 2026 10:32:29 +0000
X-MC-Unique: CGUR24raOk2sqTqIr9kgUA-1
X-Mimecast-MFC-AGG-ID: CGUR24raOk2sqTqIr9kgUA_1796812345
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bc07bcb7ebso4883055e9.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 02:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796812344; x=1797417144; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kLcyPXvOpkUJPjy+2lP8wFg/64G7LBvSP3XBKiKhdIo=;
 b=Yq2LDoLkLyZYREIwHTkcLf+VhM6DuXN1pX1hr87ob7sI9BGZW4tiB5DPX+hNmWHu3u
 sTtz9oEaJG7tAqhrMSNKJlWfF/thPtsDb8aKWdKkOCHQ2v01aX3janUC4mP5MPDM+NFN
 JwfzEuMBveUC4xnIv4nzRkoXIYDHafBr0Gz/R8d+3DRo63Q4WC/bTyUOI6LuuHrleWTI
 JDPjuq098hsO60KlSI/sR0A69IA32bAVIiWCqNPEEUJIjmGr3JS9fFcVPtkg9WI7rh5h
 0Hvwg8EFLyie8bw9Fz5KswC2F9XAjYssQhuQcWNrAnX/pMzJJdPcogxoc/ykpmJAB8pa
 kjBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796812344; x=1797417144;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kLcyPXvOpkUJPjy+2lP8wFg/64G7LBvSP3XBKiKhdIo=;
 b=sGpZxYU0/gjjHONLNC0Ag7Ii+8zuhpQm7KmO4R53DIi2/MxFUiGjWygztqNwvy2pK7
 gJ0B2wDRTqI4n0UNZbqL8TQR10BPIaQQ8EBXT3IgWKHZ6wU1JiSS2xRHZG0UNG0i7qy9
 7iqcEaoPA/v19J+83uO9l2J7ot5Wb8yh/vg78gBJNj+SCDUalOR6HR26Q+6U+C94lFgH
 UeAW/mKBG6lPX0RW3MQ9kOhtVlTFydAgG6mwxGHQVkEvVq6BgQJTf07/yaQYNY6iQCoV
 RSUJFCqkbV+NB38zpGkg9jdayMg6i50WW3hVPysNzIkeXjvSHGJ9boYIpnpcr1gSMUpR
 4ryw==
X-Gm-Message-State: APuU4Z9JogIyBFpbqvh81h1dMplmUIdNTckeEF3Tydh4Df/IGLSzAHmy
 scXxONo6KBzs5qRKGIU+zQrtHotLwgpixIukqqy6AL8kqTGc1UHO94OuSIqSWsl57auxtzF0E2C
 Zu+awYHSDw5yE0z3okctlGRsVvq+N0rJ01HZCLDLhQVK8TPaPNdy8xG53
X-Gm-Gg: AZFdTZfV0seRXYotZ96G20MAsG6YIWsvhADLuIme/KjraDXq5hvABxkf2d3imTqDNXs
 RGwK0DjYdoxPXiIQWmrls+iL267fcbLc1nDRd/kH+BanJ7CXegiZ385ttSxy1RaYPziFCx2MWzt
 hiqi2bb7lEuT/Nqaf2aU2Ah3dG2MZd1FOTunaZWPLuT9kcgvUv/3iq2DXeef8oUWeRxIJ/cgD3D
 NzFzktRD/n9UhpuFJsAIANREcTH1mWRdnU3j/++divAs6I+WgE4o66Zfv2MK2ZemUM4Y89IMo4d
 fa62uhBWSaqsIWBPodKl5r9lAmuErvSwQmrFYtzHo21s0nEQuyQpR341rOaRIHuRfb9A+RjdSNU
 RuWS7EWzUOrXXNrOw0L1UGkXEUyOM9QUSPFQ83a5mZm2CK6IOa1eyfGSOpuYklkk8xSguC+mXiu
 tIUN2Ib1Yrg92TpM8=
X-Received: by 2002:a05:600c:8b77:b0:4bc:541:3765 with SMTP id
 5b1f17b1804b1-4bc0ed28040mr40160765e9.14.1796812344577; 
 Wed, 09 Dec 2026 02:32:24 -0800 (PST)
X-Received: by 2002:a05:600c:8b77:b0:4bc:541:3765 with SMTP id
 5b1f17b1804b1-4bc0ed28040mr40160405e9.14.1796812344224; 
 Wed, 09 Dec 2026 02:32:24 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11dacf82sm23178335e9.12.2026.12.09.02.32.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 02:32:23 -0800 (PST)
Message-ID: <08b9d1e3-0802-4e17-8e88-9a833fdc2545@redhat.com>
Date: Wed, 9 Dec 2026 11:32:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 35/35] hw/arm/smmuv3: Migrate the Secure register bank
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger
 <eric.auger@redhat.com>, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114162010.3649075-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114162010.3649075-1-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/14/26 5:20 PM, Tao Tang wrote:
> Add the optional smmuv3/bank_s migration subsection when secure-impl is
> on. Serialize the Secure control, interrupt, error, stream table and
> queue state using dedicated register-bank and queue descriptions.
> 
> Leave the subsection absent when the Secure programming interface is
> disabled.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>


Reviewed-by: Eric Auger <eric.auger@redhat.com>


> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> ---
>  hw/arm/smmuv3.c | 49 +++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 49 insertions(+)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 6a00f6b99fa..a461da8759f 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -2568,6 +2568,54 @@ static const VMStateDescription vmstate_smmuv3_queue = {
>      },
>  };
>  
> +static const VMStateDescription vmstate_smmuv3_secure_bank = {
> +    .name = "smmuv3_secure_bank",
> +    .version_id = 1,
> +    .minimum_version_id = 1,
> +    .fields = (const VMStateField[]) {
> +        VMSTATE_UINT32(features, SMMUv3RegBank),
> +        VMSTATE_UINT8(sid_split, SMMUv3RegBank),
> +        VMSTATE_UINT32_ARRAY(cr, SMMUv3RegBank, 3),
> +        VMSTATE_UINT32(cr0ack, SMMUv3RegBank),
> +        VMSTATE_UINT32(gbpa, SMMUv3RegBank),
> +        VMSTATE_UINT32(irq_ctrl, SMMUv3RegBank),
> +        VMSTATE_UINT32(gerror, SMMUv3RegBank),
> +        VMSTATE_UINT32(gerrorn, SMMUv3RegBank),
> +        VMSTATE_UINT64(gerror_irq_cfg0, SMMUv3RegBank),
> +        VMSTATE_UINT32(gerror_irq_cfg1, SMMUv3RegBank),
> +        VMSTATE_UINT32(gerror_irq_cfg2, SMMUv3RegBank),
> +        VMSTATE_UINT64(strtab_base, SMMUv3RegBank),
> +        VMSTATE_UINT32(strtab_base_cfg, SMMUv3RegBank),
> +        VMSTATE_UINT64(eventq_irq_cfg0, SMMUv3RegBank),
> +        VMSTATE_UINT32(eventq_irq_cfg1, SMMUv3RegBank),
> +        VMSTATE_UINT32(eventq_irq_cfg2, SMMUv3RegBank),
> +        VMSTATE_STRUCT(cmdq, SMMUv3RegBank, 0,
> +                       vmstate_smmuv3_queue, SMMUQueue),
> +        VMSTATE_STRUCT(eventq, SMMUv3RegBank, 0,
> +                       vmstate_smmuv3_queue, SMMUQueue),
> +        VMSTATE_END_OF_LIST(),
> +    },
> +};
> +
> +static bool smmuv3_secure_bank_needed(void *opaque)
> +{
> +    SMMUv3State *s = opaque;
> +
> +    return s->secure_impl == ON_OFF_AUTO_ON;
> +}
> +
> +static const VMStateDescription vmstate_smmuv3_bank_s = {
> +    .name = "smmuv3/bank_s",
> +    .version_id = 1,
> +    .minimum_version_id = 1,
> +    .needed = smmuv3_secure_bank_needed,
> +    .fields = (const VMStateField[]) {
> +        VMSTATE_STRUCT(bank[SMMU_SEC_SID_S], SMMUv3State, 0,
> +                       vmstate_smmuv3_secure_bank, SMMUv3RegBank),
> +        VMSTATE_END_OF_LIST(),
> +    },
> +};
> +
>  static bool smmuv3_gbpa_needed(void *opaque)
>  {
>      SMMUv3State *s = opaque;
> @@ -2622,6 +2670,7 @@ static const VMStateDescription vmstate_smmuv3 = {
>      },
>      .subsections = (const VMStateDescription * const []) {
>          &vmstate_gbpa,
> +        &vmstate_smmuv3_bank_s,
>          NULL
>      }
>  };


