Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961A8606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IG/QltDi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeCHQ-00049z-91; Thu, 17 Dec 2026 09:16:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCHK-00046o-5J
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:16:18 -0500
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCHI-0001TJ-DF
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:16:17 -0500
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-8b51389f58cso7110077b3.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 06:16:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797516975; cv=none;
 d=google.com; s=arc-20260327;
 b=jL+f6V+YMO0wZnCZQEJi7JwEgqBgjTvF6QFlGgQcfUigb4UwLyo+EGFzGL195W4nXg
 HL02LKtxzczTPbDGZ06WrB2n1HTXcavW4/GKVqLGY/9R/cYxVEs00Jq13ibdzCD2ulcd
 iX0Sr3qURr2e53keuTFNpEkoDFg59rGfk/N6YH0G60SuM0lZG9s8nhmWrN6GDkHgA5pL
 xseU8VhfGH2Nvs5mFN4QNUqiLYo4enaGeBoiGZ/wp2HpqYUQL/RM4fChw9/f0WxWzvMM
 t+QDZVBOedty+J18RtqNuy/hj9XdJ6bVXUOm11beAetrT9atOmd4BnLntlDqFLaRbjNd
 bbsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=MRQp+p7A1y7AYpdOUxUq/17z7088o/Qs4vzP1+AM9io=;
 fh=I6lhytW0Mfrhj42dpWhqGMNlAfVrQVsFg4WbM0mp9ro=;
 b=nbsNx08Fp5X1xPuZdwZDLwzyvroVFO4geCzSJerMadC7Ys4FT4Xn6kpXYmdDZRlZ/b
 w1spIReytZceqfxtd1d8+BVLQSB9tz/Ap1bssLlwsLDbj4QsLGHSmOpfyt1i1QcXPFG9
 80MHd0fRPFQ+EVdHHc99zEQd3YPFc1vFayvKdBqJJwVbrs7dkY8U9EM2RdQp28f1XqO4
 kM1TyPU8WI+legCybAPvuJBUbjafotD7lv9EZO8lrulRBE8E21VkrBxY0Czg7H4T4Ldm
 DD0yPSz3nJevF1mcwXtWh4bbUO1pvTyIYWP0pi41JMmumLvvgcXKtJyocz0SMpwauada
 629g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797516975; x=1798121775; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MRQp+p7A1y7AYpdOUxUq/17z7088o/Qs4vzP1+AM9io=;
 b=IG/QltDiHD1SSrt5LIVGPwd1he2+3MrfgpFIQG90gDSCtkBgwoIqMlciko36A88pWq
 FbyUM+iApoHnoKHdRUekBE7wYK9oaWTP39jcD8UJXCpVZe2t9uShrcRbrRdRcry3dnrT
 VbmFff0FqpTjeGgvPjyo3vo012R4XjmPK1eUCAT2nmjlbCsOukzmUqjqOfzf7YfDHP8W
 rSktH1wLnCkHYCRIkLiAGmgeoAEuvwo8yWYuPL4b8f+25pJ4MVOfQxA4NE6vMRvPwj3M
 MW+M6gGtBEuLWl7FOr2g6X11CZJH+iEWeo70ikHRjum0XjXSXcgDg1PbylX1Nhj2PHvL
 2bEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797516975; x=1798121775;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MRQp+p7A1y7AYpdOUxUq/17z7088o/Qs4vzP1+AM9io=;
 b=1z5LRBHkrEc1ErUX6IQIPbyHvmvZvSu5nGLaE4MUL/QN7NLnHk3gfh1mmCwzX5cy+E
 RxAf3KOwapZnJYIkTI+xFUNrufoj15UC6R+fg+eUZ9PtVvJqMpVxsLep0P/3U883sFhE
 ioQ2k2a8dtAQOhax7gJddEFX2a3qui7++j4R2Ov7InfptKSb1uoC1l+3mVwy+LnnJSRn
 UN1n5vt2zCiIjL6onBTEtmTQpHJ5cMBs+Q9ZSkeQ0FkobuRxD3vxTi/K3oWjgDQWdgYq
 +jECjMRqxts9hlTnCO0JiUvL51f/KAYl7NuXQ3gs50Io0x9LomEsrVDYCs1KkaYMoBMC
 A5wQ==
X-Gm-Message-State: AB4q+uHJz/dxmKas/RzaUJJ/0rE3fSknM31jglTkN8b23hKOswMQL+kJ
 ZWDWcsRRb6dlRXaDZOMATjvy/VIgVIqAY0V9Jg2ewCpYGOSTdkShrxezysTufZwhXob8V4yWYqq
 8x4ScxWdWiY6qkN6qDjNq8Lm4FEgF/X8CQHcs3SUupw==
X-Gm-Gg: AZFdTZdd3jrletcfMAnOzSflE1kogl49RAJ+TZ2b8pMrBiJorDXa01jbWsJ8lufSDVP
 y3O7NTHTnWMt9dMBXrLubWivA80MrzopKJxFksGJd4YAG2ZRDLV58Xg7XkIgEc4UU6zhB4SodlR
 goJDORVwwG+UHD00COnaITSJH3V3eVZpskkUolkfrUuCtoE3ss4wNJyYw8qUwakAmTf5B+4CFQJ
 4UkhAr/cEfok+wRHljt4LrmXpp5GudoM/4FLcIiaOxfFlgtTRxnDQ0e2Qryiow2OpYqh9rxBPF0
 9dEb2KKvJeOdlz1SDfUE4tBHlbUiSQaTaPoh+w56tMZqzzux7D3H2p3RwrZolrRXr7o2PtT5FcY
 dnu68iEo4WY6/zF8fTTfCzTi+8v02fVOzvCh2T+GwmWtK2L2GA08lxvNDHUE6GUkiWqBQ8vhjrL
 ZsvBgxld9syvhP3wu9Arf28ExOpkleKJV0yfpSvVbx7w==
X-Received: by 2002:a05:690c:8013:20b0:8b5:9d99:4ced with SMTP id
 00721157ae682-8b7d8a143a3mr3710047b3.76.1797516974869; Thu, 17 Dec 2026
 06:16:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210094649.5121-1-q1969730106@gmail.com>
In-Reply-To: <20261210094649.5121-1-q1969730106@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:16:02 +0000
X-Gm-Features: Aa3M54oJ5VHQUMNV81xP8ffF-APjSM_HpQ4L2k4f-9AgMyxdryo_iJGPhy0h4n8
Message-ID: <CAFEAcA8hA+b83w1dMm9mocU2nsUc_OPeGbt8TdF3z+NshwpXfQ@mail.gmail.com>
Subject: Re: [PATCH RESEND] hw/intc/arm_gicv3_redist: Fix LPI bounds check in
 gicv3_redist_mov_lpi()
To: Wei Zhang <q1969730106@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1129;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1129.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 at 13:19, Wei Zhang <q1969730106@gmail.com> wrote:
>
> pendt_size in gicv3_redist_mov_lpi() is computed as 1ULL << (idbits + 1),
> which is already the upper bound on supported LPI INTIDs rather than a
> byte count. Dividing irq by 8 before comparing against pendt_size
> accepts out-of-range LPI IDs up to 8 * pendt_size - 1, causing ITS MOVI
> to read and modify guest memory past the source and destination LPI
> pending tables and signal out-of-range LPIs.
>
> Reject INTIDs below GICV3_LPI_INTID_START or >= pendt_size, matching
> gicv3_redist_lpi_pending().

gicv3_redist_lpi_pending() does not have any check on the intid it is passed.

> Fixes: 961b4912c133 ("hw/intc/arm_gicv3_its: Implement MOVI")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5121
> Signed-off-by: Wei Zhang <q1969730106@gmail.com>
> ---
> Note: Resending from Gmail because earlier attempts from 126.com timed
> out against nongnu.org and never reached qemu-devel/qemu-arm.
> Omitting direct maintainer Cc to avoid duplicate noise.
>
>  hw/intc/arm_gicv3_redist.c |    2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
> index 90b238f..0ec5a1f 100644
> --- a/hw/intc/arm_gicv3_redist.c
> +++ b/hw/intc/arm_gicv3_redist.c
> @@ -946,7 +946,7 @@ void gicv3_redist_mov_lpi(GICv3CPUState *src, GICv3CPUState *dest, int irq)
>                   idbits);
>
>      pendt_size = 1ULL << (idbits + 1);
> -    if ((irq / 8) >= pendt_size) {
> +    if (irq < GICV3_LPI_INTID_START || (uint32_t)irq >= pendt_size) {
>          return;
>      }

The fix looks OK.

-- PMM

