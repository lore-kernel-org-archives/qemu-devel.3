Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09777606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=DaV6gS/Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=7Ua5yJiOYQTP0MvI8j6nz268CvgC0B9MmI9DgzNVKwM=; b=DaV6gS/QrqkbWHRrpGQe4G
	ZBlb1O5Mc2A+BCDS/zu8nofvZVQnpjlu9b/1U5L852jCBkbijwgWTnIStC+Cu/ZUB5hV2pE01sw8z
	Jy8zC879NkLB0O7/Vt2vIwnITrgT9NyQ6Ae7yTUXDIMWp1sd/9GoL1V/tpnDVZTFP0n/V5trxfWiq
	X9ABtOT/qKfPTXd6AuGs8K0wxqhBzDYFmnzi6OBB3zJ80vF7Ib4Qm8iyaJtf5+qcWKc8AC+enqU3z
	E/icVI6HV+saQ+oFu8xCQIAdJEXvT0R7mm6PQ76v/IrDYbKnE6Ti0cmqBKl3aKtuq/N9rG6lr6DmU
	kQ/9UfRMdURA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMIv-0004Im-AX; Wed, 09 Dec 2026 13:22:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI2-0003mH-Ob
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:18 -0500
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI0-00041K-1m
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:18 -0500
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so1094532f8f.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840474; x=1797445274;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7Ua5yJiOYQTP0MvI8j6nz268CvgC0B9MmI9DgzNVKwM=;
 b=Q+tN5ddXG22zbvZVs+Ck0xj77TVAsdBKyrtl+ciWaMUGK7hiDVLjeqnbLNogEzH4DL
 WLVsVjKLup3iJQU1l0uDDe0LrXzRC9isBYDSNU37fKkQHl1vDPq/lVw9a1AGS3ndQjdJ
 H8qJfmHE9z/cXFCs1VO48nlb1HidH/P7yiZigkAw8rh7Yiq9HNyvHfiXqnOOm68MQJtQ
 QXKH+5NgCioRFULzXUTK+Idto8KJP24K2GvjTzwZ2pB6uuPTsH1HydxPZHCd+A5FITch
 NSsz8PVbOeNCUrCJ45t8T9ozMPTRMJaxr6onWMxjpiYPpjv1Wn4gKdUiMbzB9qg475i+
 6sIg==
X-Forwarded-Encrypted: i=1;
 AL+hErF0a6knCxi5e3AR/9439ZvRjWp8CQEHrklwMG2184zoZbi2bRshjIBpEltz3ose/oXFN9tyyyX0eVTb@nongnu.org
X-Gm-Message-State: AB4q+uGh5N9pWNQ03gBy8izIuwuADXLrIV38HJynvxh4iq0DEMvBiEgt
 ui+NWFipoepEnejNLWsWUEFuJvcJpaemX+mP1V9Lg3C5BegcVE+y8+LNlpZs9w==
X-Gm-Gg: AZFdTZcc45WQGNgDsmgmWUjEOakOxh0Gy698mZo2BZMoMbfrwUqiqg30Uo0/UUOHNkQ
 yGFAzPZlQP82FI+l8P92jzVWX/Y1eBDbNwylx90T107jxBKMKZTzgatp9P9cwrSr3sGTyLxM7Ia
 Mrw89HtJ0zpVYzCyqFeow6+IsGoHg0WB1O194JmC9xiiHVLGZWXuJLQTKWCTHaMMuESwwnWW8Ov
 cEZCshPF1G5UeOsyDFyM5gqWb/Bze8e7RmjAISn0csYk0JnDGwncRAuJaCotz5HE2vwS2Id9U1T
 Hn/fUMABsZNWrKiWnyqusW0NEjPsn0mnKbEP4KN36pY6uj0fRwmehbLwk3KgnItzUfgEyhwVeiU
 xMosTCmzzTbaYsEVZHa1uNF5bFjMCZfV1lj33YZ63GHDcABLf7InoHenjJ0RjqP6JYWCxUsdUNQ
 8i4lRy5UVTADUdbqyLzxsfBfLLmt06N8Gh1eFm6Wc3yQpvQ5xgmgT6RwuOcNWTm3bGKX92gFo1H
 VLlhG5h2SkoWNnbIkdTvKjWCWTt1JKaPwbb4SGjKJg0rWIlIG5BToF8ijaHLTCtzUvBXt5jXRbc
 z6n5W3Pt2JIdAT14SrAJEnN/sZ82xRa4O3CiMFCNXjm182Vg13MQb0XK47F5u44=
X-Received: by 2002:a05:6000:26d0:b0:49f:eb4b:faa3 with SMTP id
 ffacd0b85a97d-4e047ef88damr6822632f8f.9.1796840474097; 
 Wed, 09 Dec 2026 10:21:14 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671555sm7365956f8f.25.2026.12.09.10.21.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:13 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 20/27] hw/gpio/pca9552.c: prepare pca95xx_gpio_{read,
 write}_reg() to accept lower pin counts
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.535372000.40792.25@free.fr>
In-Reply-To: <20261208170322.2021845-21-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-21-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.42; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f42.google.com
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:17 +0000, Mark Cave-Ayland wrote:
> The functions are currently hardcoded to assume 16 GPIO input pins across 2 8-bit
> registers, but this will change in future.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index d6183d5f83..c40cc1502b 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -489,20 +493,30 @@ static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
> [...]
> +    uint8_t pin_mask;
> +
>      /* Handle read-only registers */
> -    if (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1) {
> +    if (reg >= pca95xx_get_regs_offset(s, PCA95XX_INPUT0) &&

nit: see previous comment earlier in this patch series about
pca95xx_get_regs_offset()/pca95xx_get_regs_stride(), which are called
many times.

>          return;
>      }
>  
> +    /* Variants narrower than 8 bits ignore the unimplemented upper pins. */
> +    pin_mask = (1 << k->pin_count) - 1;

This brings in new behaviour: data written to every register is now
masked to pin_count bits. The commit message describes the patch only as
converting fixed register numbers to offset/stride, so please mention
this change there.

nit: pin_mask assignment might deserve an explicit cast (uint8_t). Note
that there are 34-bit variants, in which case this syntax would not work
either. For sure we do not support them now, but it seems to be
error-prone / easy to miss the way it is written here.

> +
>      s->regs[reg] = data;
>  
>      /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */

nit: no longer dedicated to PCA9535

> -    if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
> +    if (reg >= pca95xx_get_regs_offset(s, PCA95XX_OUTPUT0) &&
> +            reg <= pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) +

Off by one. The last config register is CONFIG0 + stride - 1, so I think
this needs to be '<', not '<='.

The patch adds data masking not mentioned here.

Emmanuel.

