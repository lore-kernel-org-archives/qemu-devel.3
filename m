Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0B4606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GF9JFYqk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=I51Fjt1K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayTD-00046m-4d; Tue, 08 Dec 2026 11:55:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xayT8-00045F-7A
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:55:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xayT5-0002Ma-2Q
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:55:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796748905;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=3QTQ1rZo8LcSzdahbBngKql91D7EPfDJLA3v9YYTmeo=;
 b=GF9JFYqk1TnE+cbV/trJbkv642VNrLLqSpwNiHNQtnDCqrKCtpLXdSp/mh/XmPFdW61uIn
 e2pnOaeBQFGOBelSuAuGWqVj0bYjWiMebQRgDnQTytryDlCqv5jYTa0Kgv4qHPsWhvfLhl
 ydL1B9FsZ3b6DGggDQmdkubODFORae8=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-571-aHcFBtMtMOSsyfYq_h4GMA-1; Tue, 8 Dec 2026 16:55:04 +0000
X-MC-Unique: aHcFBtMtMOSsyfYq_h4GMA-1
X-Mimecast-MFC-AGG-ID: aHcFBtMtMOSsyfYq_h4GMA_1796748903
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4ba01393800so26709415e9.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796748903; x=1797353703; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3QTQ1rZo8LcSzdahbBngKql91D7EPfDJLA3v9YYTmeo=;
 b=I51Fjt1KM96sv46lxer8Fo7nRtGKnRmfn/CmL/KaLdrg8v+TZiF24FHmN5KYv2td6d
 GCEElcvy/txIGRs+6PilW20DsMHOQOO01+Ok3/5sUXIZqRorxovFFGmSU0YBP68Dga+e
 IsikE0KDRntKLytRwfgl9DIkey6dLzPe1vZx2z9bzy8QCPFI4qOQfG6XWtj68KU5KkGE
 1JrxI5nC2Va4IcRNwA+p/42EegjARQp0s8jX2jNsfpIfuOgd163YPYIOZdfn3pX5iHlc
 xr41RXJegV+bkrcCUp+5MBqOZ0YCvkdxLsLPg2I1A1/zY5y84XottQg5zmIb5nrEs3IN
 U6Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796748903; x=1797353703;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3QTQ1rZo8LcSzdahbBngKql91D7EPfDJLA3v9YYTmeo=;
 b=pH9glRO2am3OY4/9ixRxrZgrNPyABkEronGvSzgoaNR+LRfw3lzIMK9wMSqARLNZ3J
 6tAnwVUSb2cjxIuv5yq7vYK2IfaPhyffZR1/5Iol1W9WAU9vmbkTuBUY7j95fVX04uev
 1ZPLfLiOJgT7jrWOnPnUnFXbPSu7ztjuJHJIDML835BzfPnCxgwhlwTJbZ379Ri0B+Dp
 HeNnJ6czEhYJ+KyD2ZFqie/z9zoPiCaM7+u54/ynpaEkYF9jBxhcCuTHE5iC6b5JSPZr
 Fxv5u/8CAcNCQspbjNTfFEPiZl6K0E88PlqIz+0B7wet+rTexS1XyCUYhkM8VLZ+8NFh
 J6Yg==
X-Gm-Message-State: APuU4Z8ZDf4ArT0/CuWdjIQqfU8uxRJqrKrZQmrmfxWOPIa912RYg+pp
 SPqC4y6cWoqHul87kOGoWdW4/i/DD1/Q89YRT4kg7fhvTBKwhpLzoBcs7yICiwXcNJzQyefkTU2
 em/bB1zjiKveN99kG43chGUCzYH3rOqz+TwR7h/QjUHcRXPe6Wl5yYCRk
X-Gm-Gg: AZFdTZfaqWaTjxed/4jYW0x4xqajFoWIdPkqEYdzTW1iSzy7MlHe84jPbOgrBbNA6sf
 2pmHUq0lc23FWXDzHX6xkKrKHJD2nLcjAqwuzg7PN/A5uHMEAM+g7lZ/+pTVWo565hbSVhEbTRh
 cOyld/BtbdG2wcXlhoDnBa7Lixun7c3ST7Cc+DW/8+bIr1gJ2dX5aphdtkGalsv6bo/og5wkFIH
 OWe3jdjbn1BoOCPNhXRZLc1qgMEhMwgKKwSjrDd4wAD7IiRwXyLiH9H8lFlHComvWjpQuzPS2h4
 gD7xzD/kxy8R7uD7JgBIS9m03Te7RoTZuvMQCMe0QKqDb6fTj5j+oTI7VynhzqccgbLgJ6CQkJn
 etE7qGFUPKV1PsDCaqpI5ubsMCBuKz6aaXXkp6fHL8djZtY9Wlq5LCFXvrb9R/K2JVNnwq+5WNa
 mx
X-Received: by 2002:a05:600c:a55:b0:4bb:e5d9:d42 with SMTP id
 5b1f17b1804b1-4bbeb91f3e1mr299785375e9.35.1796748902778; 
 Tue, 08 Dec 2026 08:55:02 -0800 (PST)
X-Received: by 2002:a05:600c:a55:b0:4bb:e5d9:d42 with SMTP id
 5b1f17b1804b1-4bbeb91f3e1mr299785015e9.35.1796748902490; 
 Tue, 08 Dec 2026 08:55:02 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c4d1bcsm86803545e9.11.2026.12.08.08.55.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:55:02 -0800 (PST)
Message-ID: <5a2eae3a-5bb2-4783-97ea-52a9d4df5e6c@redhat.com>
Date: Tue, 8 Dec 2026 17:55:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 22/35] hw/arm/smmuv3: Ignore CR2 writes while the SMMU
 is enabled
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
 <20261114161927.3647758-1-tangtao1634@phytium.com.cn>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114161927.3647758-1-tangtao1634@phytium.com.cn>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/14/26 5:19 PM, Tao Tang wrote:
> CR2 writes currently update the register even when the SMMU is enabled.
> Ignore these writes after SMMUEN has been updated to one.
you may mention this behavior is mandated SMMUv3.2 onwards> 
> The model acknowledges SMMUEN synchronously, so checking the selected
> bank's enable state is sufficient. Retain writes while it is disabled.
> 
> Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric> ---
>  hw/arm/smmuv3.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 144993243eb..bd680375b1b 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1797,7 +1797,10 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          bank->cr[1] = data;
>          break;
>      case A_CR2:
> -        bank->cr[2] = data;
> +        if (!smmu_enabled(s, reg_sec_sid)) {
> +            /* SMMUEN is acknowledged synchronously in this model. */
> +            bank->cr[2] = data;
> +        }
>          break;
>      case A_IRQ_CTRL:
>          bank->irq_ctrl = data;


