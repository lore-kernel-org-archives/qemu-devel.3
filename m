Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD5A606A335
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WaD2uS1Q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYrqX-00045E-Vc; Wed, 02 Dec 2026 16:26:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYrqK-00041m-Oo
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:26:26 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYrqJ-0007d8-7Y
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:26:24 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f04b676219so73956825ad.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796246781; x=1796851581; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fmnt/r3y7FmlAX3DjVLkVwZsNleF6zeD0MWB8Up/Rco=;
 b=WaD2uS1QWGswsjFNrqVSxLPFd31jG8ef5x/sS7RYH2UMn+e780AKEECrlxZUv8YJqf
 fJeAdf5PkKBBRrsKsrBRkDjkfnlB4px41R/BfkUf49A4+GG1Iny+mZ+OTvSnNOOP2imC
 Hd1n986BFK+MG+IW+JFQdE6GjnI2elNjI1xbEyu5QOEZVHHLuuSIGTUcWg9GdWG0Q9wb
 xB3yazj9vith8BrEq1nE1lJojMV42mh9V8zSFxNFOSAUATSxpr289PoE+rg8x8TRUxa9
 50UhXpptswSn/DJwhNfjTbN+Pspb5SGLNKsPawEzC9bX1/ScIzfJ867aDYYMStZsOhCV
 HdIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796246781; x=1796851581;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fmnt/r3y7FmlAX3DjVLkVwZsNleF6zeD0MWB8Up/Rco=;
 b=MJ1msD0Pr0Z4YZJjRw+p+34CHoml6sq9UTqQpKv1NKmoHIYuu1WO9w++vpw4FWB2S1
 UUKucjHnkqFKO/rH88GPqxse5YweEP/2g2JrbmR3/5xYixzu0hBgYSrHFOxMEWN6YT8j
 kuudVn9a23x25HyspZj1C1+2hziyVgpXUMSwOF2vVdNnZ7L3TFAS82HLThGWhvahTQl6
 N14HeZIyH7WeteZzwAufZeMPOMckbCO3W8ewytdbRQkueQRx6U6cEv+/twBSBka4ws8q
 jE5Fr4eHW/tta8YXSbNhKWPeP6ocfR61P0Agsr+LfifR6ZyFW01qsI2vW7CG56R/YNS7
 qv0g==
X-Forwarded-Encrypted: i=1;
 AL+hErE5xx7j+RiQUoVB2FwZ0o3EyMVQCRS/uAIUQ80cG9MSZwL3SS64g3WKA8RIJrXv7cA6LQJ4aefsW8T9@nongnu.org
X-Gm-Message-State: APuU4Z9PNAH4JOKJhOm/71HtDpiSDOrxB1F7+ivE24/Sapi0/vuZwCk5
 Nn0RHlWlhi9FwYfv418bmrK/++7New3gP3rr1qVJndbcrd1kssO38ZgSiCuWIvdM6A0=
X-Gm-Gg: AZFdTZew61ndwkC5mgt8KP+erK1RcSngl0q8Q2XSm6tKe71kyDDxiVuXnkmqjH81Ntj
 BmYFekKfoAE6vNNohpSxWFB4nHtnJy5onQmGhWfhO3nM1ZAoL5PmrMVff2h8pUX9gdQQ2tJLAd0
 DK3hHHX7/2FBTxmZ1xPeKyJMDpHNvGdTObsjSJWUyhVUVi46C0fIvGpQAtl/QC2uwjqZMdGNABB
 Oq85PQ5oxwQt6GPBY/KWtarwxl72kAuUjDxtVXvYmU45+lVh56SUwTt5zmdARKkuohDpPb1c4mE
 K6kHqf0d9LH7ulTm/uv7MRAf5wdgC3YtsAHc5OKDbT/xoxakJ9XJYzt5S4GqGEgWO7H4xYfdVVf
 5EaSu9JiwFqVzCxfPal+mM89zzGE64pgyPcOGMpWcGwKG7FhXD6hr/57VdNzK7PbaEC4wE0qgRL
 t4N+nxEvI4lPPIUdhQ/bqyrWXSScCTD37GTqo6lnRPFCIu/4xbuRaMt23CL5592xP8r8FfYCuRa
 mKp1unx+flunuREZKzC0xcqbsjs8eMJ5SYsdBcKZ6p6BXIwzmoPJuFH1Qnyg86WWIS58hX+SKuE
 ER3FlHJIzgky44rbY7TCe1kMdakcDW3/tPdPMLKhWRjtxBzMUGCMIiTK5xQvnkxuLpq9dQ==
X-Received: by 2002:a17:903:230d:b0:2e8:18ca:5f46 with SMTP id
 d9443c01a7336-2f03f156237mr441309055ad.14.1796246780523; 
 Wed, 02 Dec 2026 13:26:20 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f17040cc30sm28201455ad.16.2026.12.02.13.26.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:26:20 -0800 (PST)
Message-ID: <7d6acb34-9346-42be-a8e1-0d03fa1bb0e6@linaro.org>
Date: Wed, 2 Dec 2026 13:26:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/6] scripts/tests: add regen-reference.sh
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
References: <20261201113005.394788-1-alex.bennee@linaro.org>
 <20261201113005.394788-3-alex.bennee@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261201113005.394788-3-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62f.google.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 03:30, Alex Bennée wrote:
> While we should verify references with real hardware we don't have
> hardware for all cases. Since the meson conversion we've made
> reference files mandatory so lets include a helper script to make
> things a bit easier to update.
> 
> Signed-off-by: Alex Bennée<alex.bennee@linaro.org>
> 
> ---
> v2
>    - moved the refs to the next patch
> ---
>   scripts/tests/regen-reference.sh | 87 ++++++++++++++++++++++++++++++++
>   1 file changed, 87 insertions(+)
>   create mode 100755 scripts/tests/regen-reference.sh

I'm not keen on this.

As you say, ideally we'd *always* use hardware to generate the 
reference.  For some targets that's impractical, but for some it isn't, 
and using this script is just encouraging incorrect behaviour.

I think we should never use this for hardware present in cfarm.net:

   x86, aarch64, powerpc, s390x, riscv64, loongarch64

Most of those aarch64 hosts support arm32 el0, so we can include arm in 
there as well.

There are Sparc machines, but the non-flaky ones are Solaris, so I'm 
inclined to skip those.

There is are two mips64, but those are both flaky, so I'm skipping those.


r~

