Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F83606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Wo0xMivh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY14S-0008NC-Ok; Mon, 30 Nov 2026 08:05:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY14J-0008HG-K9
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:05:21 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY14H-0001mo-Es
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:05:18 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67c24619b19so8872957d50.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:05:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043915; cv=none;
 d=google.com; s=arc-20260327;
 b=B9a4+ViUpAodhqsxHPSgxzCm0AOibViCJUyXyXDZLRfVZAFnr6LwnjXaNZIc+5IuNB
 EAv90vUKR4A06lgEYZf6bTeppi+DqLw7TpXAEskgwUSufnKqRGt23Ts9daPslk7hQ2Rm
 wHdluX6wkDHZtV2WKEJw2yx20cm0+SBliG+wXtffETU29S0mXJSCcxvAKfrAf1xkWVR6
 NY+ymGR+oN+Ma6bZz/5a2C3fHi0y8jajsquqcuAcMgk/KGwtICBo+VenJGSt/5K3JtVr
 7+hDqkbkI9KApktDVhXtIICs+/qXj1JlvzUDnbpGDcVFmFBO620ok996pWEeCSDB5m3u
 o1Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=eGl62zrKg7YIrEtLTGLFRZ6O5fqISKKzcPtGTyvTACA=;
 fh=aj5R1xLc3Yjjgdjx2vRWPoVixgITL43n8nI/C9FbjtM=;
 b=DAerdlRDvffceRaYOAHrdNwFihSnn2B9uPWMO+xaPnIorbXtGHMGscyIV6KKzmmp1m
 rjgl8Tv+e77e0cVWysEm/xdl41BxfuA3s5u5MhHq1qHW3E1NfTE4EcWS/eI8I5r1vcs5
 pTniPncbGuZCXN0MFGZHr0Kh315wQiz9D+yEWWZfWKOqubvuS02EqksuQEqatsYK5ZgL
 2RH6Ggnc8+XOqpv2ck5xq82Enk7TWbuDTHpJp4kd84yYMB1u3ZAbyc6KKepMIfVnOMys
 BjN3n/6lh0cxlKwwHT1o44UyKqLrFNaKoKBm+Cw60sC+oSABwIBHqBxebK9K9JnBP+cP
 bupg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796043915; x=1796648715; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eGl62zrKg7YIrEtLTGLFRZ6O5fqISKKzcPtGTyvTACA=;
 b=Wo0xMivhGzpvDfecawJd7ASvfVy6ZlZqsMx0Z5ir0SQZQTjXG+Oa1gp65kOR+8aovF
 Rhm2v//BsIotjAhJfZWDXv1UplDp5xkuxm2uFQFXfNf3UzjTvNdrodECbnh92s6FcmdT
 IoZhOhs+cY0V8Rlgxp2wQPVg0en1jOB7DM2JtKC/MSRFkBPitDoQbc6Zdpann6EwalXo
 p3UdlvYspWdddcMSQjA2toU3C2SEwcGvVy2meMRNLslsVNA/x4b18/4gCfi26amEZDp7
 E4usQNYaLvw9gpy+6Xhizw2bo6fWViKyYweOzpdzXMFkTkaC2U/H03+9M7SuM3P/PsAG
 VSGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796043915; x=1796648715;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eGl62zrKg7YIrEtLTGLFRZ6O5fqISKKzcPtGTyvTACA=;
 b=ypW2ayGGxXc+kgImVsArmQWfmHzQpDqx07v22w3AVtNDDLSPQzpfikUkxikSwMfZDL
 R8Ai0kXckXp2Rp1M056/5ti3g2yb45yqCPBx00oujjpvTPdAOQVWabY4VErflXjN9maI
 nTd4FqS1ZX4c/Std9mGw97lT1Z2lkJMD3YMfiH2No6oaNJ6EaHUB4ZAc+ShUFAMlE4SS
 rPZKEW1YNIuXpImMHiplUpWjljRpaLV8PsdwyZhrHK/F+jOj5gxtSKVk8lLzH5HnT6eV
 kD5T+sBCNFPatFptzF8Hm5bG0vPa6fXsOo0bcwQ3eNih1kkEr00Q5VjimRX6sHBrRAc/
 MG8w==
X-Forwarded-Encrypted: i=1;
 AL+hErFidF45esQzojtpLmhUO1SCHIu32iJyzcpdsOaHwxTou5izGZ4CaSuETRsRIOMH5JKyq4ZrUbMvQGkH@nongnu.org
X-Gm-Message-State: APuU4Z+214bqxp3gh8aJQ5HAJBh+VSwHBfradczJWz8TUVQMRuVHxpZn
 Qv216SlnI3LCsIG15S7XzqxOmppEkS+KX8M38Q5I83Q8+bmsJES52SU0N4ojg0cXRtY6Zv3fl0v
 VZFLnmLTKgYoiQyFGLsHR0GiADrXLkc76GCAF7Mging==
X-Gm-Gg: AZFdTZeWtNoJDJFYiT9r33xferc9UDxrt1jadddgsxQHtftFFCmnjibk8AE6w0+jukk
 lISxtNUh/Lk2aGWYEsbasLpYrYUvcOVXs3ckgm0+cu7ZLMQTLyTlKot9cyjW0ZYiwbqNPeNYiKe
 uY8EMPZ1EDbaZsz2+V3V6mINyO4oqPHaampAjQ/SMP3/6hplzgLP5CUDZKSa1nvuyQTVu2tLgKO
 GIuIBOXXqUg+3e+8T17iCkAfwMT8RTJFD+jWOUSPQNfDISo3HMuSt3AaVme20dJdtYQo0mY6o8D
 wOvRMuW5ltZhhH0ptI0Hy8s01uwTgIU7056HU+F9mk+sMouTzktEj5mAHox3YYqTnqjZFMrl5dS
 PGxZyq/tq30dD2DRXDjqX4FpDYDP0TAGdSI1CMr9385vctv618ExfevIbD1NsCSUQATBja8/MzY
 0Gf89Mc4NOfNaDgiwLBwyKmbsfjAjQMGP+oZLFUXrtJ3M=
X-Received: by 2002:a05:690e:4842:b0:67a:2a79:deb3 with SMTP id
 956f58d0204a3-67df44dca0cmr9863986d50.90.1796043914365; Mon, 30 Nov 2026
 05:05:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179598212256.40590.12329204514708436028@burd.me>
In-Reply-To: <179598212256.40590.12329204514708436028@burd.me>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 30 Nov 2026 13:05:02 +0000
X-Gm-Features: Aa3M54rdEAwPaXN04rbDfWtIAf6lIufaYJ6WnSIu86TUOBRWl-uRQWqILtE67MY
Message-ID: <CAFEAcA_JOFf6_O6=w1DJOw_JCHSogzX0mhQKbnJFnV75Ziv1CQ@mail.gmail.com>
Subject: Re: [PATCH] hw/arm/boot: add NUMA memory nodes to the DTB in
 ascending order
To: Greg Burd <greg@burd.me>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb134.google.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 12:26, Greg Burd <greg@burd.me> wrote:
>
> arm_load_dtb() adds one /memory@<base> node per non-empty NUMA node,
> in ascending address order, through fdt_add_memory_node() and
> qemu_fdt_add_subnode().  libfdt's fdt_add_subnode() places each new
> subnode right after its parent's properties, i.e., ahead of the subnodes
> already there, so the finished device tree lists the memory nodes
> highest address first.  For example, with two 1 GB nodes on virt:
>
>     memory@80000000 { numa-node-id = <0x01>; ... };
>     memory@40000000 { numa-node-id = <0x00>; ... };
>
> The devicetree specification does not require any order, and Linux
> reads every memory node whatever the order.  A guest that takes the
> first memory node as the RAM that holds its image does depend on it,
> though: the OSv unikernel looks up "/memory", gets memory@80000000
> while it was loaded at 0x40000000, and hangs at boot whenever -numa
> splits RAM into two or more nodes.  Without -numa there is a single
> memory node and nothing changes.

How do we know that changing this isn't going to break something
else that relies on what we currently do?

If the spec doesn't mandate ordering here then the obvious
place to fix this would seem to be in the guest software that
is incorrectly assuming ordering.

thanks
-- PMM

