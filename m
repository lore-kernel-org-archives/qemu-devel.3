Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910C6606A323
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=wX4ASLeY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=UypbJWBAKZAAI/iPUyw7HVJ9EfGudvcSG7OS423SteU=; b=wX4ASLeYMx7zNGEooKUWz8
	WvhHcs0NCZWrChOXW0UMbK/iuKv7BcW+NBy2Pf2Nyh7bzsKW9sPWQuQ2RKAIIX57Gq0cxdGzKgwR1
	3S1TdC0FMqNTpOsqJX0WkG60AiH7DD4+uCDHtxaB9rdGeCKJk46/kCOvxKg/FpCyAKCyYsPoTC8NB
	CG3Xa5q/mq/PezQDPFHMJYrfos5mrh8LpHSjJ65WOJKsPYMHTEj+U9kJgfzEXGvXu1X5FCZ3jEpoe
	p9oSPwpNEj2dyRg7vC6fJBvetyV0vMWbfEgUkKFvirVc6mqeSXyW2jl1nZvW5jLnhtIaX8PRltxsR
	ZGb1Jih2TCFQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMIr-0004Ea-FY; Wed, 09 Dec 2026 13:22:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI0-0003jN-1G
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:16 -0500
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHx-0003sc-Ou
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:15 -0500
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so1054203f8f.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840472; x=1797445272;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UypbJWBAKZAAI/iPUyw7HVJ9EfGudvcSG7OS423SteU=;
 b=JHph/U/NMaYYH98i4t3Ag61pqIGEjr4KKNg5mlv7OtUFGXQNePAQ0S8lmrJpAkLx3M
 Uwh2BqgLKKDWuowK5KOg4nSm+aoqSjw8/HDVlJ+2P7qsllHsKbbo/AYrsV9q8f8HtxA+
 dvVpvCGShRQ+fbs2QzZSzNqlFFE3YS/j+DcgxJkK9ceQpLX+wa6h32CCgv+Ab68iGBGH
 X1P400B8wAHhYqDF4TxiOACDw9Xfa9zycwMXXsxcD8sJFNuOrftASVcrptJwL7OS6y4f
 ReNQGEBZSY7fnb80Gkv1IFy+A8IaF4hJdmrFvcHP0ZsT808b+T4fvPqv7ONOrkJAevDr
 8mIw==
X-Forwarded-Encrypted: i=1;
 AL+hErHveIypewf/vWWY0X0W/Gw37QwLWburzl73SEZLIrHBRoSSJeAki4BVlXMHF4DmHhHygLnKh2+qhj9p@nongnu.org
X-Gm-Message-State: AB4q+uG44eCxmgbAiHrGOQBF8uoTQiEHqaqy9/Acr+l7pVvk+kWdbwuK
 ypo9cr5P22wc0VcwS9KNwfROjb7z7lpNAk5FbHFdvrqBCrvon1whoCox
X-Gm-Gg: AZFdTZfRmtjYEYHt+kuMdLm+RxHnBbocT1y9wFnf39kujGCRAkS6EysWaDshr/JCiVt
 uUhV/vc5iffCGmX+Bej5vxGu33Vhi9Vkwt+h2L5lr2OYjwyO9Xf8UKinWFhXpcQN1Oom0MVske2
 rV/75an/hoUbTn/6vsh/lKWeeRWaomGk1+JthzwqDNwp264bS0Cy0gHONt6T7Z+o/7Nw5rtVTE1
 XYHUODQ7Szqnov7YDaIrRCluYUesg6/IXxTwfIMg+LbaebmuL/dDThbeyKBYLRK6XFPKsUCE1Ri
 ovGIyjDV472iZJPkg8dhzI5GyoZwrnEExxvWEkqK68LTwYzpWEUjaAyRJOZpiwpsXR7yO5GeGsV
 N08sMDDw3VN1cjfai1iiJCgjbcrwpeOYlag8LC0jSFTHoZ4uHSUz0iiqTrU7DC7Y8d9hAI0Cq9N
 ByK4OBk1jpywe0QRS04QLViHCYDuTX3Acggt2PZtEREMQF9M5xyDnh8rqh5pI+TrwMI2LKLOZcv
 G09ek5jFReObdFxh1BUjzNUIW1ygai+TOTJnzyPB1My0x71myV13l9vWVZDo03XWGi5L9okeI8U
 0jTsWG4N9nxb4P2Wjid7nxewmzM1AaMgNEmCRNasBHE8a3Ath2hVAWyaC6f8ja0=
X-Received: by 2002:a05:6000:40de:b0:4a2:dae8:ca5f with SMTP id
 ffacd0b85a97d-4e048a79527mr6983438f8f.36.1796840472018; 
 Wed, 09 Dec 2026 10:21:12 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02a338ef7sm8265599f8f.57.2026.12.09.10.21.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:11 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 18/27] hw/gpio/pca9552.c: prepare
 pca95xx_pins_get_status() to accept lower pin counts
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.535021000.40792.23@free.fr>
In-Reply-To: <20261208170322.2021845-19-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-19-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.46; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f46.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
Reply-to:  Emmanuel Blot <emmanuel.blot@free.fr>
From:  Emmanuel Blot via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:15 +0000, Mark Cave-Ayland wrote:
> The function is currently hardcoded to assume 16 GPIO input pins across 2 8-bit
> registers, but this will change in future. Introduce the supporting functions
> pca95xx_get_regs_stride() and pca95xx_get_regs_offset() for use here and soon
> in other places.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca9552_regs.h
> index 5a6bb03396..01636937ab 100644
> --- a/include/hw/gpio/pca9552_regs.h
> +++ b/include/hw/gpio/pca9552_regs.h
> @@ -9,6 +9,13 @@
>  #ifndef PCA9552_REGS_H
>  #define PCA9552_REGS_H
>  
> +typedef enum {
> +    PCA95XX_INPUT0 = 0,
> +    PCA95XX_OUTPUT0 = 1,
> +    PCA95XX_POLARITY0 = 2,
> +    PCA95XX_CONFIG0 = 3,
> +} PCA95XXReg;
> +

I'm not sure I understand why PCA95XX registers are defined as an enum,
whereas other registers are defined as #define'd constants.

> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index 1d8fa73b9e..f1dc7ac9a1 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -82,10 +82,34 @@ static uint8_t pca95xx_led_pin_get_config(PCA95xxState *s, int pin)
>      return extract32(s->regs[reg], shift, 2);
>  }
>  
> +/* Return the stride in bytes for each register */
> +static uint8_t pca95xx_get_regs_stride(PCA95xxState *s)

pca95xx_get_regs_stride computes a constant for a class constant;
however, it is called many times in the next patches, and it relies on
PCA95XX_GET_CLASS(). I think we could save useless CPU calls by
computing this at init or realize time.

Moreover, that would make pca95xx_get_regs_offset a very short static
inline function, as it is also called so many times later.

> +{
> +    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
> +
> +    return (k->pin_count + 7) / 8;
> +}
> +
> +/* Return the offset of PCA95XXReg in regs */
> +static uint8_t pca95xx_get_regs_offset(PCA95xxState *s, PCA95XXReg reg)
> +{
> +    return reg << (pca95xx_get_regs_stride(s) - 1);

nit: reg * pca95xx_get_ref_stride() would work for any pin_count, not
only for pin_count<=16.

>  /* Return INPUT status (bit #N belongs to GPIO #N) */
>  static uint16_t pca95xx_pins_get_status(PCA95xxState *s)
>  {
> -    return (s->regs[PCA9552_INPUT1] << 8) | s->regs[PCA9552_INPUT0];
> +    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
> +    uint16_t val = 0;

Side note: I think the realize() function should use a g_assert to
validate 0 < pin_count <= 16, as several locations in the code hardcode
16 bits as the hard limit. It might be useful to consider using 64-bit
bitmap type rather than 16, as compatible I2C GPIO expanders are
supporting 24- or 40-pin versions, and we might add them at some point.

> +    int i;
> +
> +    for (i = 0; i <= (k->pin_count - 1) / 8; i++) {

nit: This is i < pca95xx_get_regs_stride(s).

> +        uint8_t reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) + i;
> +        val <<= 8;

This seems to reverse the byte order compared with the old code. With 16
pins, i=0 loads INPUT0 and then shifts it into the high byte, so the
result is (INPUT0 << 8) | INPUT1 instead of (INPUT1 << 8) | INPUT0. That
breaks the "bit #N belongs to GPIO #N" rule.

Side note: I think some new unit tests are required to better validate
16-bit support.

Emmanuel.

