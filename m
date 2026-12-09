Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20D4606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=pQmWJ9ti
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=d4RUdlqoZHe673Hy1GRVfjjn+v8bwSZvv3WPOLQW9To=; b=pQmWJ9tiFk5uuZgJ+I4tsN
	qKDCQh6KqpI7hs1pauS7MsOA66L7hqnL9dKydLZYn3zFoV4uOvQBY/9elv4cucI5pPsfG/2bJ7q62
	qzjdDv64iQUkUdOnPwXEZwLpUv5cdP2Qni/KgZWhthr/IgHLXIsAaNHwVcrDW0HgOQAiSy9qtATuZ
	YEm/JahbJ4uGXEmopkQ5lNtKmReR60PTFu0WDn23zuz0jkm/fFurb0UL6PTz9m0XFa+oLKajDMAau
	oY0KKD6lMkHLU+Hsz/7X6teLXKdoiGh73fGl9DzZM1iS11LDvDo/94kdoLSugg+UMwj71uBc8D97r
	eFMHrE+ZLKXg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMHw-0003gG-LP; Wed, 09 Dec 2026 13:21:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHu-0003eR-N9
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:10 -0500
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHs-0003Ub-Gi
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:10 -0500
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so1189625e9.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840467; x=1797445267;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d4RUdlqoZHe673Hy1GRVfjjn+v8bwSZvv3WPOLQW9To=;
 b=FI5AF/AB3bGL+7G20Upb5WUZAi9Xh4fTu+d13oUvOeGaQCtgAs+tWN47qwAnFuKYWv
 SYXete3IGAoBLcHDiQJrrTGQP498MK9nK/lysw1PI22GL40PxbGvSM+0fDT/jG4nMLfd
 oBm3Kz+qPWzRYmy/XlCP9/1JCNyCq4BjiqdAjhJfmeFpfpoGoX4nmu938F0jR1gTZI3I
 0SvYM1HghwVNdIeCKCarBUe1f8Gm9z8Wty4kRpEDDqD1XoWPUXAyj6PlK4V/PVM9c61m
 angKJCA+bz2+w+8BZGLXNWZG4eUKP9h4VCJoqgtk5wlqK1pp+y/E7h02Wy/kGiqgU7dM
 732w==
X-Forwarded-Encrypted: i=1;
 AL+hErGBFe6PtkupDF6zeq2GaXxPpNQYFHVYg5Yp0Bi4jx2qkHeoMoruAR34J2FsVzM90Du0fUNKJ8b+XXdJ@nongnu.org
X-Gm-Message-State: APuU4Z86TNBEB+moc52mpZ1N55hjyGEqPWzfSSe5cAy92Rh4rtvSPgoj
 nLGPH/o7NnKAmRevgJ0B+2m/dTe7hjphMrmfrxULVxJIvQmEBy4Y5U7t
X-Gm-Gg: AZFdTZf8w5yr8f01CF03Dcwa2Atkx8yGt1zWzBmpSfmSz0M0oi+/k4i09/DXTLCIPDF
 bn9+qZ0bn9UXqFWt2wf1HTrr98DK0dVeMbevxO+FDLPNDdjijFE/6iOIRiRr1AcCb4WdsJG++hr
 nTvgQBJY4LBVV+KowK31rhwbj+0D09RSG+zws/eZCEyBysO9xCXt4pUqPWRrzmJc7Op+m5/vJUg
 pxAS2KUDIsQk48ME8D0bg2rQ3xBfDNMV9c94+p6U/OgchUt1jx0gRaHJx5+K3H+WbNir6RombTu
 l1cAo3Et42TPBsLzBYyLWbVIb5MobKmgl5dHgmUj3Nqqsy1iTtBpkK8V9/+8O/ASyBJgdMoViJa
 71y8YQIbuCmrCTJVMJG1R/9CM7ARakjs/iVG/h013GNYPm8+sbkUWMZuSJ6h9cgh0IbIdjDBgv8
 j4wTcHCfiEe0uxmOR25A80Z/vESUN+92ZdRZbFdx176gPHNGBlKHsHPqDjPKfE3gdReiJu3EVEM
 gqAzgFkvDWFyPLdEAF4lu1mZUff1XJcdrn/E90ZslgdjWY6iv6Mq+0ReUhykEITckQd6YUFXE2I
 /ytmhLrwJ//NpIfLkVXM+MQB+CQDa+BWIOvN2OQCBCxBVnf95aq2RbynUb5cWVs=
X-Received: by 2002:a05:600c:c0d6:b0:4bc:78e:3a81 with SMTP id
 5b1f17b1804b1-4bc19d5a37emr5742585e9.3.1796840466609; 
 Wed, 09 Dec 2026 10:21:06 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed0bfd8sm56525925e9.0.2026.12.09.10.21.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:06 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 09/27] hw/gpio/pca9552.c: add update_pin_input function
 pointer to PCA95xxClass
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.534339000.40792.19@free.fr>
In-Reply-To: <20261208170322.2021845-10-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-10-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.51; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f51.google.com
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

On Tue, 8 Dec 2026 17:00:06 +0000, Mark Cave-Ayland wrote:
> Split the existing update pin input logic into a gpio variant
> pca95xx_gpio_update_pin_input() and a led variant pca95xx_led_update_pin_input()
> and use it from its relevant call sites.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index 4fa4da2624..6852cf2826 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -141,55 +142,72 @@ static void pca955x_update_pin_input(PCA95xxState *s)
> [...]
> +}
> +
> +static void pca95xx_gpio_update_pin_input(PCA95xxState *s)
> +{
> +    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
> +    int i;
> +
> +    for (i = 0; i < k->pin_count; i++) {
> +        uint8_t input_reg = PCA9535_INPUT0 + (i / 8);
> +        uint8_t bit_mask = 1 << (i % 8);
> +        uint8_t old_value = s->regs[input_reg] & bit_mask;
> +        uint8_t new_value;
> +
> +        /* PCA9535: Simple GPIO behavior */
> +        uint8_t config_reg = PCA9535_CONFIG0 + (i / 8);
> +        uint8_t output_reg = PCA9535_OUTPUT0 + (i / 8);
> +
> +        /*
> +         * The input register holds the raw pin logic level; the
> +         * polarity inversion register is only applied when the input
> +         * port is read (see pca955x_read()).

pca95xx_gpio_read_reg()?

Emmanuel.

