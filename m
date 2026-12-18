Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38363606A32C
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 03:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rZHhbBR5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeP3y-0003Yi-8S; Thu, 17 Dec 2026 22:55:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xeP3u-0003YD-3p
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 22:55:18 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xeP3s-0001WE-1h
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 22:55:17 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso10175025ad.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 19:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797566114; x=1798170914; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qp1E5GrKaZK/QrQdUtXde9Csz+SRQ3IvEYa7+LV9iaM=;
 b=rZHhbBR5lOdmrECWcp44EWtRPWo6USSGs5ZvsDttiMRXLieNhka/oNYzc8VRDWb86T
 jfi0+7PZ+Rjj7bJsqLPGXYv6bdiF2HIzlonRjg2OG41czqZTu6rNRP86MsN89xZphKrt
 PjpU+CcEEpl/SmfP9ntjV3ERcRnRWoJUkJBYBMbChqkM4VFNvVYSzLzjheLsdYVWcy4m
 oc8hEwV0DDZFPJj16Llq6yOV1EjJZhozBsmYnP0HV08+BFmCpTAxNzzehuvnhgoAHbao
 Jo5CzrBAMp+l7nzQAQM4dnbdu0pc/jpXbX2d04a7dU8WE/+lNrW2TM57jLHvX9FT8o38
 lbgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797566114; x=1798170914;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qp1E5GrKaZK/QrQdUtXde9Csz+SRQ3IvEYa7+LV9iaM=;
 b=LUjYLyaxnaID+sYFDHbsh6nEySVR4XabEaNtq2HAI1HhnYB1Gr0MiFHviQd17d5ipL
 91mHDwsfI3q1qXXQ5EKAMl2Ty+YBqru982X7tFZTKJL+xf9GSNV9UJqpUpM+bP921DoT
 4RcpjgSfqYEDc0NNmGL8v2QIAbe1MBmkIn5w30ssD89DB0sdq0n354Uz//rRrTmf3OSI
 Nj3khkH+gwNky5SvgLYAiKvIbyKNtQsl/DA6Khc9RklckwDMzWIHL0CWdfu12qosAi/j
 NQkT+kW9Bc+PXB0N+Dn07hoRG8L7y5yfaDW03kURb5Y/BI0QWO+zDJK9dyltdqi32aqQ
 8NYw==
X-Forwarded-Encrypted: i=1;
 AL+hErGKW4y8s0NAT0UYp4ZFlMgEsie+yivr+srXrP+/2I9h0sGQpuoZmSSTLAoZQKbKpjB3PZhEQUDVDYAK@nongnu.org
X-Gm-Message-State: AB4q+uEuqxh0FrsD7wb8Rlk7abrflwy4V+j7TrY8cwmfDfMvmWHBvNk+
 +w8SwpEy0ecNYHN1xhmcyNimG6+nn+UxLZ5UxL1+pp59njx8OLXQ9ILmTo3yMXxg1Xg=
X-Gm-Gg: AZFdTZc1paM7kF3DXk8fZB4mI9KGKVZ5xcMn+9o4HxQ2AJ9uNaYBgDLZzyqZ02uwNMv
 9vqsnUmc27B8PGmgV8NjBJp0s4aTkmBIKntmDgyogso2mfQF1Vwio/oRnMZe1gU9gif3oZaYGuj
 hH1ua3oaAI7skmg0v2xR1wl2uoAlcXp6HQCElUXOoASkyWQtkzZTfad/v1tIilZArzcLiIEmr2Z
 iODHWcBLLuK5q/puN9OOIE+eifHQY2PWsop/YBr2KLdko3AvdWGlf/Suk0Aulv/dYRoHY62PP8J
 fhHGI4CWj8VdgGKB7hXzOEl2I98iisTlis87d1axpwhhxmhiq8zlMYRaHuym2zbCEnP7hTTZMoa
 gXz9nMCIiFCa52UR/lYkUvj4tV3wT+4ezSmDT4SMMaaTuSTas8ATSvYn5fDhzlM0QHOrhX4I29K
 +9hV82/DIB13jUDqNQgWtx4HgUjzAYsT4ThdInB8RHVewPFnX9DA3bJOYibUHKqoqSwMV81Lnek
 50OeXXXKPqr4mYMQLCRh5WCMZGSkxnVKAbwek0/W5ajYpz0VQEoon/jthB4J0IVXW1ZTiVC644E
 ZyBAUcyy1/PCZPAyzwuun17Y0pb6y4IfpZ89dvfhdB1KwOvFQ6Yp4syoPIniwRwbWQ6RgrjWS49
 TN5ojeg+Cghd41dLiwZvopo3OK+iHlOAWWj37g6U=
X-Received: by 2002:a17:903:22ce:b0:2ed:8bce:aa38 with SMTP id
 d9443c01a7336-2f548899459mr37675685ad.3.1797566114074; 
 Thu, 17 Dec 2026 19:55:14 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9cad1sm86958105ad.48.2026.12.17.19.54.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 19:54:43 -0800 (PST)
Message-ID: <f4514890-343e-4084-97f5-b26582726c9a@linaro.org>
Date: Fri, 18 Dec 2026 14:54:37 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 4/7] hw/audio: Add HP Harmony audio (LASI audio function,
 CS4215/AD1849 codec)
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Keith Monahan <keith@techtravels.org>, Paolo Bonzini
 <pbonzini@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Helge Deller <deller@gmx.de>, Mr Lalley <mr_lalley@yahoo.com>
References: <20261217210648.5270-1-deller@kernel.org>
 <20261217210648.5270-5-deller@kernel.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261217210648.5270-5-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x633.google.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 08:06, Helge Deller wrote:
> +# harmony.c
> +harmony_reg_read(uint64_t addr, const char *name, uint32_t val) "0x%02"PRIx64" %s -> 0x%08x"
> +harmony_reg_write(uint64_t addr, const char *name, uint32_t val) "0x%02"PRIx64" %s <- 0x%08x"
> +harmony_irq(int level) "irq %d"
> +harmony_page(const char *dir, uint32_t addr) "%s page 0x%08x"
> +harmony_starved(int play, int rec) "no next page queued (play %d rec %d)"

Build failure:

https://gitlab.com/qemu-project/qemu/-/jobs/19098131595#L3547

> trace/trace-hw_audio.c: In function '_simple_trace_harmony_starved':
> trace/trace-hw_audio.c:1182:23: error: 'rec' redeclared as different kind of symbol
>  1182 |     TraceBufferRecord rec;
>       |                       ^~~
> trace/trace-hw_audio.c:1180:50: note: previous definition of 'rec' with type 'int'
>  1180 | void _simple_trace_harmony_starved(int play, int rec)
>       |                                              ~~~~^~~
> trace/trace-hw_audio.c:1182:23: error: unused variable 'rec' [-Werror=unused-variable]
>  1182 |     TraceBufferRecord rec;
>       |                       ^~~
> cc1: all warnings being treated as errors



r~

