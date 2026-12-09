Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF25606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=k/vETUrF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=p1ZzyPisYhz8g9i5EqcThbYrNf8dnOlRUiXnptrMSJI=; b=k/vETUrFYplM3OK94FBP7a
	Jb4J4Y+HuFqbX2opMfsTGi7iNSQRNUivzpjnKGWHAguhQlN9lmpkpQQlLGf2irJIYki4SaYRuU29W
	XUMlE6ceEM/JFzZz1Y2N8byGxZib3q4f8HjqLK+XZcgJPz9r1rceLlAGnHJi1hkmpnyUNFOn7zb0l
	P9ZQuRxIs/lqB6lOdw4rlQBv7zARwuryGufA3qyEZm4RsthCHxZIiEUAQ0NgrSaTUddmmWMONXyEb
	QAt69QpQPeDAPF4kWxUoV7GScAeggtyM0vL1NyzglgZ3hyjyG2vJJCXPN81NlXZQch0fofUSGZ5Yg
	/OFSVLoDabQQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMIi-00043h-PO; Wed, 09 Dec 2026 13:22:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI1-0003l9-Bf
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:17 -0500
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHy-0003xc-R2
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:17 -0500
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so1076318f8f.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840473; x=1797445273;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p1ZzyPisYhz8g9i5EqcThbYrNf8dnOlRUiXnptrMSJI=;
 b=n/z3e70MTamsPxujBQxb08gtApTumKAz8cwVP4fHTey0rtzHO7/CJ7Rwhg1HuiITcB
 O/c5BYBOyMDB+4cBbdzgO02Pc1zVI/6tDAFoB9L+c4K294ZCf/9F4mLgMrPK7tFe/bmF
 sKg3Iv5vZuiskWGRQdwq+omx4Xe0qzN8i+r6ndo07j/NNMtv//6pvsYpsdqhvQcUZtJn
 gKX2tqYcIoeVaAOlBroByZskwpamtQFRXA7xPz26kCKpE3hTwbTJHrO9wKMH6IXtQr9/
 qXqbCb/7lSf4YQGyllvvCAHQNBv89AmBzTJE2VeCjJKvXwyEsAretaA6H2CX+/R0Y3ex
 1u4w==
X-Forwarded-Encrypted: i=1;
 AL+hErFIYvZ/U0wu/Q2yS+S0ZnA8R02+8nJ9CaSWLJkMmE4JNXEABLS4LJzEvoY5jU0gkQ9HhfeSFpb7G3OG@nongnu.org
X-Gm-Message-State: AB4q+uF+NSjh8MeSwoFkmI6NkNrVBgeCQ4ckXN/5X09G56fRzErSufB5
 URedDuK04OS7tBPG/GpGSSOk98ezmo4LjmkDqyPu2Qz+nDzwLNRuHj32
X-Gm-Gg: AZFdTZfF4ibhrbc0ZUIrRKr/irKOjFcyEVK9HXsMVXIyPbMDA9brfPUZou7SeDrfgm2
 A6XHIbl39techNom8QPGzPmi7Sj+FQ+2q0+1Ng0AMHTifTzB4c2S99BOisDbwFvZT6OQMtABrrt
 Ty7Q1qEMW9NaGwVfILzr/+6/8rGtl+Dd8IMr0Xz5zIebuK9vysceeDCityuKQFoG6YWi6um6C7H
 3iztnTVl0I6lxetWrb0rc3cN725fN+LviPJPrQ/icqXm5fpCfdAd7OKM3LqIrI0tCZTY1/XCtZr
 D7mwqj1DYzC7KR8UBRDqiBxkexWhpFWHtriTJJ+87Y6RPTJFKKu1ltNi+vjNHtDH+sbppcSM+B5
 QkDCREAK5MT2HbxyWkA2KnePKH8HnJPsyTFMcPuTCrwHaKNTy8LUOXnwbFEWMRLGRFBsoKsi1bu
 nE9WRaYYemqgGCBlr4GwXXJgtKF941j941Je0k3weZb9llGWX3u1eFf7l5Q4EW7KZWxoo6acvMi
 Ra8VuloioEGUdExYdHQ4nzhVUqxlXQ5rHvgtvc7HVDjum6Us0L6EbuVRjNYcdaeisUX4rSIskFg
 4lVvnoiL5zEpCtrx8VI24dSyEsPpuJiL9F4v+KOEbW6gmPaEzTj7BP/lTLP4a+a6
X-Received: by 2002:a05:6000:1cf:b0:4a6:d298:8328 with SMTP id
 ffacd0b85a97d-4e04d345afcmr4943940f8f.54.1796840473146; 
 Wed, 09 Dec 2026 10:21:13 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5a66sm8047824f8f.10.2026.12.09.10.21.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:12 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 19/27] hw/gpio/pca9552.c: prepare pca95xx_{gpio,
 led}_update_pin_input() to accept lower pin counts
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.535206000.40792.24@free.fr>
In-Reply-To: <20261208170322.2021845-20-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-20-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.52; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f52.google.com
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

On Tue, 8 Dec 2026 17:00:16 +0000, Mark Cave-Ayland wrote:
> The functions are currently hardcoded to assume 16 GPIO input pins across 2 8-bit
> registers, but this will change in future.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index f1dc7ac9a1..d6183d5f83 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -206,14 +207,17 @@ static void pca95xx_gpio_update_pin_input(PCA95xxState *s)
>      int i;
>  
>      for (i = 0; i < k->pin_count; i++) {
> -        uint8_t input_reg = PCA9535_INPUT0 + (i / 8);
> +        uint8_t input_reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) +

nit: pca95xx_get_regs_offset(), which itself relies on
PCA95XX_GET_CLASS, is now called up to three times for every pin. Maybe
use local variable(s) and just add i/8. The same applies to
pca95xx_led_update_pin_input().

nit: The line breaks are placed inconsistently with the '+'.

Emmanuel.

