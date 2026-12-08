Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414B6606A330
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DSGiw7PT;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dEGp5LNR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxlL-00053Y-9O; Tue, 08 Dec 2026 11:09:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xaxlD-00051g-Bc
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:09:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xaxlA-0008UN-Oh
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:09:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796746183;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Eb4Z3pVPJXmztlPzwrL2Kx7bRA0JwB72oS+KDPTK7L0=;
 b=DSGiw7PTUmTjINoCf5dh70t7LiKrWcZD6pdDHKbUsB4zYklQU/DlqnMgMjfpZa2B+qfo1o
 bMy69fmT3Wk/MJ5NGbpsMaecm6KsMA+AAtwjcAcG6AQyRZFbF1D9dO3a5wOiHtv8x/lJ2W
 gFGScwnQLYScIbpbnW6yL9J502sdn30=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-683-k5UqhnxuP-G247UelVc4EA-1; Tue, 8 Dec 2026 16:09:40 +0000
X-MC-Unique: k5UqhnxuP-G247UelVc4EA-1
X-Mimecast-MFC-AGG-ID: k5UqhnxuP-G247UelVc4EA_1796746179
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-49953abe51fso36982465e9.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:09:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796746179; x=1797350979; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Eb4Z3pVPJXmztlPzwrL2Kx7bRA0JwB72oS+KDPTK7L0=;
 b=dEGp5LNR2SU73/iLeVHZq/VYqWtq55lnEvi6aS/9jJ70N2SCPD4B10k2a7MQTOrHFB
 YiaEgRbJhzDc15uxXhdMBvrtCRPxTVkltTW7KIN+Wp6wnbhe2zBsQR/W8YZGZUZbqNab
 aBiZTkYegtV9G1P1y7YZOuuy5SKmldOomS2a7VfHHsvKEy10KDDjXzxA0IeDPwOApUld
 SzxrptTSedfidPAYCFxUh+8F1u1mInaTS9M38B/k9TENxz3JqRoYNCySx35fIjMXny12
 9Jenb8ylNI44MeUeOOWvlCmUBev6nm2FhuQviHMGuZrPPbbphr8ih0W4UrrlaLCtBLAI
 AceA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796746179; x=1797350979;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Eb4Z3pVPJXmztlPzwrL2Kx7bRA0JwB72oS+KDPTK7L0=;
 b=ebmeoJGkwgt/Ztt2y9ScsBbeXxuURtYA/3cvyo10IrkOPUZHiyzValSZpCchELWoe+
 4Mo8/t9086665u3ea1nABSRpTchUXJHdME/JsUcaIriAGy+qINNJdfKRn+mGnaYL1gD8
 3RoXLFKJIvS8NOyyzUcbpxiNOw9M9VQr0n8VIDf8CPAV5wzVfbqLt4FJTehJQufV9JNM
 5p1rhgtjNwayuLh26k4Vt8sSubg+tHjOwkdAVwse9BaQGcI8EKTKHZ0ff6u1p+wnXwux
 4JvZdY/WWQGbxZ0EJF6K/fKLbkmmMVKif8QMBlWPjjto4d1Ec5uHqDIMK91cc1BJFxaa
 tRgg==
X-Gm-Message-State: APuU4Z+SPLTjNeCycqI9Qts1Qoim0AXpOMJ7Sr1eti6hkDS5jZQhM1YZ
 MhRMObmefHDnJIgqvqUfgkJXGit5BGy6ajKY2d8CSLHZoCpVD018qgPZowDLpAZ0f0idwVcOk8O
 8Bve6g8nRB3WtCDAgrqED/gbLzUgJEBT15SFZ7AcvXxapfjIDmbAh8UHq
X-Gm-Gg: AZFdTZfaNkFTw7JmY4PPbBOiQ6RVp1PWygLGY3mBVnjTvnb5VXvxtm+oLBWXaDBgdpZ
 a07MDTr6zmZlqyc9P64aae0RJYEFdJnl/KeeCS6RHKnjjJuzN6hrpawu9GiwpIYsqwmlqy9QFaO
 hRLGjc+0Dgq8mkdPIv7SbzVSAraH4dUsFJOhH8a54x2gS8VAIsN4xOL5iqVt1NijNcQxGUXdFtZ
 y6MMWqbLnTqjiZNUljHWCh7gwDV3EeSiPbux5M7s7CANv66CB6mkqWuUqP8jpAfIbtlmXa4LWRh
 qGTwB0wFVIprNlaCoQ60k3Cr9lrpLjyLP7ygKgBiE/QPEPDTpo7uM1BPfu0YIUoH7qAN/Kogh/t
 kv+MtcxNAdwLJg2A5W5PzXZl8AwMgo1zHGx3YTenyIywIoSJ7kCOBLVzaOlNaOEretDrz+boEF+
 vqtJ0sM38VRh8M5PE=
X-Received: by 2002:a05:600c:638f:b0:4bb:a5e1:7497 with SMTP id
 5b1f17b1804b1-4bbeb9119c0mr297180365e9.32.1796746179358; 
 Tue, 08 Dec 2026 08:09:39 -0800 (PST)
X-Received: by 2002:a05:600c:638f:b0:4bb:a5e1:7497 with SMTP id
 5b1f17b1804b1-4bbeb9119c0mr297179825e9.32.1796746178940; 
 Tue, 08 Dec 2026 08:09:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c5ba8bsm104575705e9.14.2026.12.08.08.09.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:09:38 -0800 (PST)
Message-ID: <d0d8b342-4cd2-4dec-8f59-6a4decb6e93c@redhat.com>
Date: Tue, 8 Dec 2026 17:09:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 18/35] hw/arm/smmuv3: Fix VMID tagging for Secure stage
 1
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
 <20261114161753.3645568-9-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114161753.3645568-9-tangtao1634@phytium.com.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/14/26 5:17 PM, Tao Tang wrote:
> With Non-secure S2P set and Secure SEL2 clear, decode_ste() tags Secure
> stage-1 entries with STE.S2VMID, while CMD_TLBI_NH_ASID matches -1.
You never test SEL2 in that patch so this is based on the fact that with secure ssid for now SEL2 is unset. The commit descr is somehow misleading. > The mismatch can leave stale translations cached in the IOTLB.
> 
> Use the internal no-VMID value -1 for Secure stage-1 entries, keeping
> Non-secure VMID handling unchanged.
If you update the STAGE2_SUPPORTED macro as I suggested previously, I think you do not need that patch anymore.


Eric> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> ---
>  hw/arm/smmuv3.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index fc5cd46d1a8..93d5b900806 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -643,11 +643,11 @@ static int decode_ste(SMMUv3State *s, SMMUTransCfg *cfg,
>          goto bad_ste;
>      }
>  
> -    if (STAGE2_SUPPORTED(s)) {
> -        /* VMID is considered even if s2 is disabled. */
> +    if (STAGE2_SUPPORTED(s) && !smmu_sec_sid_is_secure(sec_sid)) {
> +        /* VMID is considered even if Non-secure stage 2 is disabled. */
>          cfg->s2cfg.vmid = STE_S2VMID(ste);
>      } else {
> -        /* Default to -1 */
> +        /* No VMID tagging without stage 2 in this Security state. */
>          cfg->s2cfg.vmid = -1;
>      }
>  


