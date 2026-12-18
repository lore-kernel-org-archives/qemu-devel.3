Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06165606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tbIejma1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeVsS-0006Vj-F2; Fri, 18 Dec 2026 06:11:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVsP-0006FJ-U3
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:11:54 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVsN-0007X3-Kc
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 06:11:53 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4d26094beso16295857b3.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 03:11:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592310; cv=none;
 d=google.com; s=arc-20260327;
 b=N2UHKtpVHIdBEzyw3p1dSmrwyBMefHxv2or6P+V84XahlD5hFYfK+hwP5XhRCqRlLE
 sxQqnqm11vqW489Ncsk9KoBrhgliRFLhJ2RjEfiuv3pvhQTqyZyFNm4wsoj3ha5k9kTe
 WJU9xd81FDrWh5xK1xt8XThbjOr2sKujf1o1piXM/RpSiSn68Ov2R+hpmVLUFs4MgK73
 iP6DTHMPEi3sD038HlIFdk+yOGHxjRNbLQ1Fl+JNr7cI+WjEXIiRDWNHkDh0QxqW7dJA
 /mUykUvDZu5rpvPuiDWvIsPiIaC+meiOGhZkpiwaJEw4J+ahddZgl5JsI3p0dClzrWsV
 2ClQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=qpzSCDED54qDt/jBcmoEAAHjnWgh//1vTawZE/KtTBM=;
 fh=lxI2Bx3CVR8PTZaejpEtrqtSOLJZgzKLj43weH0Zn+I=;
 b=g5Y36Lt7LgFyJmzSIKtVs9JsDe7GkPE2ODpjxNbi1juXA+w7ZK0gVGIdP7QVEpQa1p
 cr5G+OEKkMhksp39D0u4ewRdyg6DB0vIImp1HboxUEQF22cQy29xq/E+49mp1yJBeMc/
 6KJXWviZED2kZCE3gYGHQarTv8qnLNWc+FNroIh62A/j59FlCDLnKs0f/N7ccF4eT+WH
 i1OIl7pkye2BcmGuIUUE6AOjkxOp9ReLWjAWFhuMLE0Ow7OX8CU39fuv31yWEKaq9Ocw
 JrEkBdg5kpTyjFVSrY9sx9CH4QcxjJhR09EiLINio6IjvvZIKobDrfS1XHIbeljMYgKA
 UPcQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797592310; x=1798197110; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qpzSCDED54qDt/jBcmoEAAHjnWgh//1vTawZE/KtTBM=;
 b=tbIejma1DQ1O4XW3r9CMuM0yRqiWW2BF7L9bb0kGpGX9V9baLsdbpZRlt+EmPLsZ/0
 LPwXjOWyDg9tkHeBPHD4eaFd1V+MzbE9WqsH5Np8ETh9pYGpXGlC8GvH8O8YhKmTtdVW
 Yvcqh+Sn0V6VA93r/MrP+FBcOBfepooCYq9tRDNwg1xHUoGpDejF1kdn56PN8gCP0dkR
 xIQed9inDf83sMKrPQnddodUJm91TyjyNW3A//NrToYBKXZ0lDgOzjYRMpU9qRILLazy
 T1ctjHh36PjD+Q5tgZ7yJxalIjsLjrRDN2Sv650zvPFSyDoPAt8IdU9Y3jqUZAGfUqfh
 M3mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592310; x=1798197110;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qpzSCDED54qDt/jBcmoEAAHjnWgh//1vTawZE/KtTBM=;
 b=lixchsraJ1adknQwJQpPJTEEMiS+rz/qvU3GVkl/HErXBRqc6kv/7whoZZ8AnREuTs
 gCzt9Sd430OdRaO/Yes8AR6+jeiTVtmtkQ2WO9D4Qwadw/k2uNfWMnvHDIgB9ZBAiWr/
 ctet7jQpJX3lkDqK63CE5XNVAubuMgF3gaXm/An8QQPkNVl3mTFRdyKtG7o5GeIM1Xdv
 DqJgYbbpBQ6hUaCwfmQkvSnJt4Cq97MAXyykqeivYRzYOoZoAb81EdY3uOXmJyh+sOJf
 prlIo7ciBFNq3f7QufFjyC4OpudKsdqPB865tMU+L/JvxUkVm0ZwVnYeIu0GAbLBTiXN
 YYrA==
X-Gm-Message-State: AB4q+uEsl29fBsg52q0tYu12uZWqaha1T6VKtpl1d3kC5fvQnFRDCnlF
 jdWc7k/57Tu68QUDmxWFIdAj/B76Nwn9zo5sV0yAOVNFQYwSC+faNqh3SUFK75a1BdOruQKDYNc
 XomfMkUpwggC7zDy825eujpTW0nd8B4p5lb3jQIHDrnn90mmkKWzu0wI=
X-Gm-Gg: AZFdTZci91EFqJMOl0cJSqWL2qU1JWx+19iYOczbyYifAUbtqLoRGMW2l7z5haUpr7J
 VtzhXu5HBfMkapvAHIld8bgHY2EWypwZjWscfGGFvR0YzTpCfvwJ8iTLcosr9s63peywSpU22i2
 oQeFJri0wWBFUrMaW3fUW/lu7afWfKTIlwYnxKbjl+EXcRVgIgpiyGjZT3T6iUDy4usqULbGo/S
 XKFyAvB1l1qluZl7yi88yOGmM+eA1t8vBEMHgRLJ4amIUqUQLcIxdok+Rp5Ca4BHoqECxQy/6V6
 jozyEsFp6/Cv8//Kb7dx/ofCFhElg7+vIlzX9dXygEb6HInETR01o2Bbi6Bohs43z6Pv75qJzAx
 4xEyADOffWrP1SnFJz5J02Id5fN+mAUdLZI8DAV08wuqg/NvNp7RQb7FzJplzAu0/RZg2rAeXi0
 D5nFwdGmQoEHibjOop1VaSqfRQYfrUTEohL5WFje3c6A==
X-Received: by 2002:a05:690e:408e:b0:677:d804:94b4 with SMTP id
 956f58d0204a3-680bd5bd114mr2131280d50.65.1797592309852; Fri, 18 Dec 2026
 03:11:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217163233.393438-1-boxzxd@gmail.com>
In-Reply-To: <20261217163233.393438-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:11:37 +0000
X-Gm-Features: Aa3M54oKma1zD7E3C-bQ5jo-9TIza8YXdnEnBziGbOQo1DCC_2lwbXFhlVTLk2s
Message-ID: <CAFEAcA9jYL=2fC_1+xUPm=eCz+dzAcFzeWjysXyu_Tj5yaj24w@mail.gmail.com>
Subject: Re: [PATCH v2] hw/intc/arm_gic: Only clear current CPU's PPI pending
 bit in GICD_ICPENDR
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1136.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 16:32, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> In GICv1/GICv2, GICD_ICPENDR0 is banked per CPU for Private Peripheral
> Interrupts (PPIs, INTIDs 16..31), while writes to SGI bits (INTIDs 0..15)
> are ignored and Shared Peripheral Interrupts (SPIs, INTIDs 32+) are shared
> across all CPUs.
>
> Previously, gic_dist_writeb() passed ALL_CPU_MASK to GIC_DIST_CLEAR_PENDING()
> for all interrupts, so clearing a pending PPI on one CPU cleared it for
> every CPU. Use (1 << cpu) for internal interrupts and ALL_CPU_MASK for SPIs,
> matching the structure of the GICD_ISPENDR handling directly above it, and
> remove the now-obsolete comment.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5089
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---
> Changes in v2:
> - Move the 'mask' variable declaration to the top of the 'if (value & (1 << i))'
>   block to comply with QEMU coding style (no mid-block declarations).
> - Restructure the loop to match GICD_ISPENDR (set-pending) directly above it
>   so the parallelism is obvious, and drop the obsolete '???' comment.



Applied to target-arm.next, thanks.

-- PMM

