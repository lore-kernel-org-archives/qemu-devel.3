Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD17F606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=c2dGkpa8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=PvHjwqRYMXV//l+IIuOhhG2F5YIv1EIFuWP6BBF52nI=; b=c2dGkpa8EBYaXVb3k2E3NC
	xrPB53FWyneZE/GYuarx4hp0ab2tcQfmwqWilC7LGTyGLD+5QyqtmlVKlaEXKe3vm3h3ZbTha+u7n
	a3b3CEtHJK6I9IEjDkwgAzWybVrdd5XwJVMUUlInakkDsvOg0KLtYoxMh0HFheI7ooxCa8Noj1V11
	xysjm5Z2ZQG8BypEya+kRzNt3KOJGEuOKqbpSoAoGiKyOGDmg4n7h2LuAxhK/ToSINnZvqvBs7R7f
	WYbvLPmoLhMKw9qnH1SgHViupMNfDU2rUC50ezboZG7+/RfHoeC0I3+8DyN7lASZCwyjkrTlnLdNv
	7tH/vFufOodA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMI1-0003kH-N9; Wed, 09 Dec 2026 13:21:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHw-0003g0-Ak
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:12 -0500
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHu-0003eP-OI
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:12 -0500
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so8368245e9.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840469; x=1797445269;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PvHjwqRYMXV//l+IIuOhhG2F5YIv1EIFuWP6BBF52nI=;
 b=TrqHXfIHWNABgAjOQ7JF2smQKDfeStGon66hslexpdxYD3M0IPmKPJoV0rJo3la/hX
 nbpCAtReX3fkBs7aT1V2HpVv8EmtznTl/a1YFY6LS3Z/lkwzCePwYDbVdCHE5zZGEd15
 eRZJKWCpaIAXRkZpQMhCW0w/23aOICeIVZ/q/mtAI+Oe6lZfNnZGN6wQT/8m2FAQVnYP
 jduidpLjKBspEMXcxDMOJ+LpktxAqZHGKLVVMjoe36GGNua8Zzha4sWYX6D1utnSYli/
 frRVUNSNYV6T8eL4Jywju0C892EsJ4/1vpsIPpb3jMkHP8iXEroxlVMTB64ueSQFhYg1
 7HVw==
X-Forwarded-Encrypted: i=1;
 AL+hErEzKEfzJCoUHs5jPWOGclZvEJeHc5RoExkh5cmHEJKEVokj/0lQSbFcs19ehzqPZLLkrAXkSGSEyf7J@nongnu.org
X-Gm-Message-State: APuU4Z/KElv+UDMJy8nyhDm6KMZoOO7mUnrEl/lgIPto+HWYmnI2Tb0I
 QcPN9URT3V3jX5Jsq2UVcmSqH+P0jfJRScs1qAK/MbQ3UBEuah+Y27Rj
X-Gm-Gg: AZFdTZfoUJ5CCGyjOZwzBGcIL/EOSIYJX2PGyF/Lh0QXVl2i+FiMV1H5j/dvUIDMF7j
 mFPl/qdn+f6/QHs/uORAsAMH+MXX354acXcNfgTXyx6yQVnFrFwGUBQNKEBRCWkvB5w+FT/hrbN
 9UZ1EhP+fvBOQ6EO8KS2w9A1k/O7RXvk+8e6rv2cQ79dPoGF4LIqUl2a1Xs+6ZZd7+ud4Twqi8U
 R5BQxJFtV5QD+eiAW6hSLbebVGNseaJN+YbRH8EVjABfO0+FLb7uTKVRjBh2VPaOVFgG4JhUvwF
 zoUSrtzhNZ/h6Cm3lbCZ115IxmmH3axcw7iEnW4AJcGa6zJnLuI2IgEcB+nPZ3DVcIxL0CL3gUn
 9WFbw4RWrY8WhB/JZ0H1zi4gaUEDsNizeGRBucSJK7GmZxWkvO9GKmMX+gay8yFUAiECWLfSd6B
 qmhy/zfkfMi8UQB5IRhXNa0j+7845qPDsWkG82TYetmFK8SoiVuRht5Dn6NdnVWWHZBhNZxrrSl
 nckj5nIVowNGWJxcOjOS5Ya3OzpZ8RmGoCcEDVyKYkUIQwBHHbFyzveV3+Mx+fzsI+wTgxJ9o9U
 OBcirmte/oLFudSquLHjLUzphgtHcMATe4KPkyyy2L4kvXpIxsoRnXTfhJhB3rc=
X-Received: by 2002:a05:600c:4747:b0:4bb:6d61:af7c with SMTP id
 5b1f17b1804b1-4bc0ed3e106mr77509725e9.35.1796840468949; 
 Wed, 09 Dec 2026 10:21:08 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed116e1sm47848665e9.1.2026.12.09.10.21.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:07 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 10/27] hw/gpio/pca9552.c: remove dependence of
 pca955x_cmd_reg() on has_led_support
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.534516000.40792.20@free.fr>
In-Reply-To: <20261208170322.2021845-11-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-11-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.54; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f54.google.com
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

On Tue, 8 Dec 2026 17:00:07 +0000, Mark Cave-Ayland wrote:
> The register mask in pca955x_cmd_reg() can be calculated as the next power-of-2
> from the maximum register minus one.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index 6852cf2826..84a9eeb053 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -296,7 +296,7 @@ static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
>  {
>      PCA95xxClass *k = PCA95XX_GET_CLASS(s);
>  
> -    return s->pointer & (k->has_led_support ? 0xf : 0x7);
> +    return s->pointer & (pow2ceil(k->max_reg) - 1);

This formula would fail if max_reg is already a power-of-two.
I think it should be 'pow2ceil(k->max_reg + 1) - 1'.

Emmanuel.

