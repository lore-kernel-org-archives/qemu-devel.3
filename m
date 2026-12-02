Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D67606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HT2s+TIe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYopQ-0003Se-Sp; Wed, 02 Dec 2026 13:13:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYopD-0003RY-Ln
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:13:07 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYopB-0001Bo-Ao
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 13:13:02 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so8501362a91.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 10:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796235180; x=1796839980; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=f6/0vOr/MIoOhux29wwTKdHxTStwpK1WCd+gnvuY7gU=;
 b=HT2s+TIeLe2wT7qJc6vWKypK0gg2GKLRHD0bbz0UhGh6Uyg4yRXsKUu6RkpNVj+UDc
 6v3UgNE+gMvgz/iNSTtW4F+Ld7ztQcNaM8rvIOIwOCLmG2wwpV3g2Tjg2aMKCgrliwDz
 R9lOvCrMUHIQ2mA7KowB2YQtj8wRyjkI2q8juejQVPmotNJay6b/tC0I8rjrHahjbcNE
 nHu8wX62V/HS2GrTBjY4t6ziOsG6LWDOTmvm6EBo7tEI06Uf1WPbVFhzgdpSsi+2+jB7
 beeMEQKB9o294F/MJLvOzItkmvrQqt83WaSvUUq7nPk7TR/TJg7b6/vttoJBWG93Vfuo
 1s7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796235180; x=1796839980;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f6/0vOr/MIoOhux29wwTKdHxTStwpK1WCd+gnvuY7gU=;
 b=nrRRMl3kUlok4pj/zgHldktHqq5DE8W/asQosTVvOhcnn5Q8LxRWhhGKiCtDKstOAg
 WM8VQeY5k4lgm6duDpQEhJo2THfpFYb8sqG0dLhHDwg6vpZdwAV0DfC2co6tI3ZSNHVO
 A47gfCxBS+mpffC1kdBOAz4sbhXKbRrIT+xg/7z4L7njlRyLAS4k8hl7knxQRinKixgy
 u53b6/991VUiGCYP7QgDZ6JegqboivpUAKLOV+8k5K4g47aPXrrDFIaa+Uz8B5Tru2fs
 cEFlta9BymJDyzxYIvSafuFqd43siZEAsjn6/NkMoefYSV6NAntxeW18ag19L49vlGOT
 g9pg==
X-Forwarded-Encrypted: i=1;
 AL+hErFytEx5BqTiGHQf4CsKMfoj4s0ZQTPP03tCMHnOCmOKa2MhaSOsbsf/F+fmzJXWlyEr0fGeRJMatmQ5@nongnu.org
X-Gm-Message-State: APuU4Z/qV1Gf1QpSnGm+MIsUMH9g9YzwnKE2zrnDzEkU2xzwuBZuaFb+
 Ae+rcVwA0BNB98zrTJHOt+1/JKOicLng9ogo9r6ygmDEjOGfhQPMbIPVJ8oOtKrK//U=
X-Gm-Gg: AZFdTZcky2o8o8YF9NM7mWk7zyU9q1aJN/E/l1PO9NVRZpHlqsDgwkjRKAXrK5JzNSB
 m6PzOaxn0/j8QMIs0b2eP1zBbK9oeqYkHdosoqpahGS8ON83BI+CaqfsKPiFI5/9RkpXO34aYXt
 Pf1nu/5F/YGx6Rf+yV784l8i+hnG8ToRbx9lqoyUKvwf3TH8FV69gU1RtipSorAFlr8/81b5Elg
 WIX+KGjvQvmiIKxDEKbmLA+C6hNpx7aenp7NCoZDcGgwrkvQ2u4n5Xy6F9qHuTJQjvcJCY4Sfej
 7CgSJOZURaSj6MWuovIhbPrSZKSzAbYWeoGl9EEWk4cn+27xpYFfEXO/n0bZXYJTdIJ732rp4dA
 0gOgtxdH+3E8HoVLkHUAV0A9GCM+fB71SU9IZAMpFaoHJSNeV3WjfvrVKBtuV1gAb87JnzitntF
 HcMUxDYD56LBHzS4QCyLVBUn4mD7TXadRrjQTTcn54PnTW60xYAcXBw/HBVQyPz2YIuhuJMBYV9
 XW07wX7EJvuiENh8w2b5UFfmD05b11SqRGIscIP5NbDPwVKAYjb6MK7M4ij+Ew+E8ZmTyCNVAyE
 f1F4Cm2FC3/WoNTOsNBPPCPwB2/FjJw1jgxdlR+z4jQ5KaDgAIivgVSa8c03cEz1TjqxHw==
X-Received: by 2002:a17:90b:2701:b0:3b0:ab34:afc8 with SMTP id
 98e67ed59e1d1-3b41c8d9280mr37287388a91.20.1796235179440; 
 Wed, 02 Dec 2026 10:12:59 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d002a77sm21947797a12.16.2026.12.02.10.12.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 10:12:59 -0800 (PST)
Message-ID: <ce983cf0-d73a-47fa-8b51-5f0199ead506@linaro.org>
Date: Wed, 2 Dec 2026 10:12:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] util/host-utils: use unsigned shift in divu256
To: Bill Ma <billma@utexas.edu>, qemu-devel@nongnu.org
Cc: qemu-ppc@nongnu.org, Chinmay Rath <rathc@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>
References: <20261201202514.145065-1-billma@utexas.edu>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261201202514.145065-1-billma@utexas.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 12:25, Bill Ma wrote:
> In divu256(), dhighest holds the top sh bits of the dividend's
> high half, which are shifted out when the divisor is normalized.
> It is computed with int128_rshift() which is an arithmetic shift,
> so the most significant bit in the dividend's high half is
> copied into the vacated bits.
> 
> Use int128_urshift() instead so that dhighest is zero-extended.
> 
> The bug is hit when the divisor's most significant bit is clear
> and the dividend's high half has its most significant bit set.
> A test case is added to check this. Dividing
> 0x80000000000000000000000000000001_00000000000000000000000000000003
> by 2 should give a quotient whose high 64 bits are
> 0x4000000000000000, but without this fix they come out as
> 0xc000000000000000.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4782
> Signed-off-by: Bill Ma <billma@utexas.edu>
...
> diff --git a/util/host-utils.c b/util/host-utils.c
> index fb91bcba82..7082a79a14 100644
> --- a/util/host-utils.c
> +++ b/util/host-utils.c
> @@ -364,7 +364,7 @@ Int128 divu256(Int128 *plow, Int128 *phigh, Int128 divisor)
>               if (sh != 0) {
>                   /* normalize the divisor, shifting the dividend accordingly */
>                   divisor = int128_lshift(divisor, sh);
> -                dhighest = int128_rshift(dhi, (128 - sh));
> +                dhighest = int128_urshift(dhi, (128 - sh));
>                   dhi = int128_or(int128_lshift(dhi, sh),
>                                   int128_urshift(dlo, (128 - sh)));
>                   dlo = int128_lshift(dlo, sh);

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

