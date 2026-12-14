Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3B4606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=whzTNyJN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xczZZ-00007y-Kj; Mon, 14 Dec 2026 01:30:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xczZX-0008U8-2a
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:30:07 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xczZU-00078X-OV
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:30:06 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b532f8a51eso1463377a91.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797229803; x=1797834603; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cCN0D4mdLW6cNof2L/icVMFXpov3EVaStxqayKNFnkA=;
 b=whzTNyJNVSiUPPAuBlH9PU7tr8a9P1+v0N4AX9Gwr9qQle2l1hkhMIKvYb9v65mzWY
 J14/JJkVo/gZTgafYI87XFMgowKUX7iKw792lodyUtxFydTqZklF/5g9hUqZ8Y3CJYlQ
 jv9HD1/vHbZ47tEIwajKVXulzJdjRMFcSnuo3WMzAGJGVRv3DjQARCkpLGJp3+c3dTRv
 vpUXSPgHtXO3vyjl8KRdTDOa6z/GUi06HMMRt3hoRIzCdBdhwssFcedGUxNcAGHHKGWM
 UXHYA0og3E5jL4j5+fmWxJhvYRD3SZr7Gb5ch0oVLce2g/+/8nQOfJO4cZ27+BIFs1vA
 yTEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229803; x=1797834603;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cCN0D4mdLW6cNof2L/icVMFXpov3EVaStxqayKNFnkA=;
 b=BDVlusySYPWs0b9smOMwixlXpBWGkvszGW27gq2fg1XBVljn5gk+qr1hit9+A3XDcu
 dBAyGevyEMB0glhh29q7bjlVQhWSC2RInPAw8esJbfktObwmPdcMxAvsPoUFTaRSkXSh
 EIn0uH4PhjKUAKS7GfiDLl1oPrvIhA52yRLZ2EQ9RN6z3t2w5jKmfJB3n1fpGnlqJiwg
 04MF78SRWYgznM3WLZla88W6NefQPLBQ4c2OQMvm45qq/zTWLvebJmiZ9r4iPsR9yYbX
 R6bItrkwS1DRWMVyY5GaqhFOQOf3rGgV6+eNVtyebHt3JB8uZWKmEv71aMi0khCaIh+m
 C90g==
X-Forwarded-Encrypted: i=1;
 AL+hErHlKOwCkpu4uy7xQT7L4Qc+kRtq8o5xU70vl1zkeh/gXhgX0jX5qV4sxWsm8zATqtzJwJhXnl6nzNWw@nongnu.org
X-Gm-Message-State: AB4q+uG3ZxnaQuCinCFTiKsi/PT91iLaYQxwLYTmVJtXsn9agAPZEzzZ
 1BPGxzrEQBEycSFzD7S+jabewTMWrLQqyFw5eCPcBit+J+hoHTw9+UJvgGX0/0t8/Mk=
X-Gm-Gg: AZFdTZegq9EmGgLVEPsU6wbEvReITmC2HozxZEK4tSRo4XCW1dpzGHWl3t8cLwesU0h
 r3CjA5mN4oHGUKqat1OGkY09pAPhAwmiSduTKBrl6JqGRTxM3YiHFz4vFkMTdyeaEtIcmWtdezS
 j/zXrVhM4pdgz8zsMS+49rIDIi1YolGZq0ZlVb+xvsjr1xVNDyZ8ncxLwt8n3jF3GuSUye+UieX
 llslUro/GAbtuN+eqUL9UgpXdBprocTZrPvdY9OmgzQKH7mghfHJojEe0/cEbdE4MhKnZq9rNde
 lUGHfX7ahY8QigKu2+h9cZFQ+P1nPE+iL3a/iNONPFuolgCvRIYo7V/lHJ4wFZVoovp0mZAKHFo
 8F5hLD3Du8pIIjUsORHqK4pbt115pOmyfIwbYluf8dDVfbzNZ+egBhXqxzf48nfld/XGZqiaUD5
 wXcFCV8UTgd5lpDcEeUo/sc2SLzYjD2ZReHXraOmOi3FoTxVQJFEflAimt5SAXsgYSaKSkjS7XA
 SEwntz8/Rzs/00AulV28IX/4IfuuETq5WYjtbLm56v47NAZ8lJ5pi0rAIzGLg3qxBGp2TnwLJ9T
 M2Ju/6CrjpXNhfDL6gy5RDoujZPl289vDZ30p1CGAAClBifotyPfxWaO+MKfokJFCtv0aCLj4mz
 U3wsHsX2l
X-Received: by 2002:a17:90b:398f:b0:3b3:c3b9:7de6 with SMTP id
 98e67ed59e1d1-3b8ea00ed9cmr4372854a91.13.1797229802651; 
 Sun, 13 Dec 2026 22:30:02 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf0c5c0bsm15340709a91.16.2026.12.13.22.30.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 22:30:02 -0800 (PST)
Message-ID: <87cb0402-d66a-4832-aae0-4b0d15250318@linaro.org>
Date: Mon, 14 Dec 2026 17:29:56 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/arm: Fix GCSPR_EL3 fieldoffset in gcs_reginfo
To: Wei Zhang <q1969730106@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>
References: <20261214062622.5172-1-q1969730106@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261214062622.5172-1-q1969730106@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102c.google.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 17:26, Wei Zhang wrote:
> The GCSPR_EL3 entry in gcs_reginfo[] sets .fieldoffset to
> cp15.gcspr_el[2] instead of cp15.gcspr_el[3].
> 
> Because a64_translate_init() maps cpu_gcspr[3] to cp15.gcspr_el[3],
> writing GCSPR_EL3 overwrites GCSPR_EL2 while leaving cpu_gcspr[3] at 0,
> causing EL3 GCS instructions such as GCSPUSHM/GCSPOPM to fault at
> 0xfffffffffffffff8.
> 
> Point GCSPR_EL3 at cp15.gcspr_el[3].
> 
> Resolves:https://gitlab.com/qemu-project/qemu/-/issues/5172
> Signed-off-by: Wei Zhang<q1969730106@gmail.com>
> ---
>   target/arm/cpregs-gcs.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

