Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CFF606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=D3qnLv9T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc9G9-0000Nz-T8; Fri, 11 Dec 2026 17:38:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc9G7-0000Ln-LL
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 17:38:36 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc9G4-00070j-FV
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 17:38:35 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f07a960666so13251765ad.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 14:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797028710; x=1797633510; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=obKSHBQnfq/f4FZ2Lfyol/n7gzVaV4pF3nCBEi4gb0E=;
 b=D3qnLv9TydKWcHnnS/o8+P0EIhQgeh1OC73CrTz5elfpHA3sFFl8U7MsbWX3uMVI2m
 T0Npl4kzL37FIxNOi2z2jaNOPU+VwWFj2UWMvg3USL313pZgjpQy/686CFlEYZQJcGYk
 K2q/EZ0x9hMsIVG5lXKK5vYuj4wnqKUkOh693TJIi7wi9GwES14ke8EZ2wY+exGcRfTc
 qHlrdPNcN+tDGghO21Smkc3N1X/JNvovvdr/RlS5DXmUATcyWLH32M6OPl7MwOqQy/fl
 /zmhvirAOzXLNOsLieB8TVvcGbQUr4tB84Y+l6ArOqRoU2m4VUPe4mfoXCsMEjvqTt1B
 EDWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797028710; x=1797633510;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=obKSHBQnfq/f4FZ2Lfyol/n7gzVaV4pF3nCBEi4gb0E=;
 b=Zm1tQsMnbHD92r2AOi4IXmUHELMU5RweL5pFQoWtu9jI02BgweDsbg7x4B1gSebVlz
 ejv8BzrqVMl8n4YxZ9IfRqi/LGx4WigVpGgRnETWhiS+GO8m23BTIaSEK0d+NYLHGnAv
 YbkxvEQWpGLbReVSjW+BgVKKuc97a+P0URpbBH7pg8xXmg0eIOs7OhFnwO7fPez/So1H
 3h3qxvJogd/KNNQ5NAkfKVpeH1dd8XNAEyXETEHTAGZmaR6Bgyzfe7z2LFcT9TN4EJlt
 AMX3yfOPVPvaiF11bbJg87iNPf/CLEo3nwqRsJN+ymaOgdSJjrhsyQGtJYz/70vYBM98
 d1bg==
X-Forwarded-Encrypted: i=1;
 AL+hErGJ1pexnRvAhPh8WutjyX70ODQKXjqVOuoHDBzRAj++OkEPxUQ79MjKe5gJ0IjouvfgdJ5KTSebSRSn@nongnu.org
X-Gm-Message-State: AB4q+uHJsAwOoBNzkpxvS86pdD0YWIlZmHxsJkDaH+174SwhAyDNBNWY
 WCK878SpQmCB3TMwIVqsg1OLnL8WA4C7q9ZVFIUln4eNmyjgtFd7TBgrTV37N5r5fkjQO6t51eM
 kgUuE
X-Gm-Gg: AZFdTZe8v+CDm76A3vbNflu8svinlkGmkIMk/QSDioSFM5O8uQVOA9wxdCtsJW6/m6s
 ZSucR4o8EX94QC+/qkBYEUMBKLFH9TkKL3y9aGNwC08nsLwckFtdwZtf62BCp0OvUuFjmRedq6A
 hAfaZ97hiDhB7x43U+kRWje8khSpPWBHmGoblgI6Ms3RxPqXcOQuME9LPgzeSjbHgAGLCG80/so
 /tEvLcE3qQEP6rqlH3hg5TvDYOTyunD4MdQCI3K7l48miLHH7rxRVaqhARbMZV7yCf3J5wURnSC
 RClqAPlihVeaWhhw/XLTlfEp1hNXoAJbNMlPqhWy4dmrEME+B/4jpTJsBrpwYqJhJU5GrAmTenq
 hIlNULYlmNeIkDPgJHhCYk0nIRLSry7pYFhzaOdHXm4bDuLC8lgjJzMDy7ufRbXzLgTidEaHeXO
 CK/DHkxNMYeWFoAHM9YDLOu1D6vBjdPJIqBeKVvDXXl9X4CHW+ANA7xE+IqsWjV7alqkf1Mliw9
 V1iKAt3bQK6XTO6+LfeNggGtHKkkZh+M591oxrJUiy7WCWr6ueuDMF57AZzhp3f9f64vreTc5Sq
 wpZJBZVe2rG726Gopq6gDqORygfb2uzIBdMEQ0qJq5FwF2fHCKRL7pKy884ec83nrM7sNxqKSMj
 SRRMQZPGBXEzby3oqt9Ws7MxO9J+41A==
X-Received: by 2002:a17:903:3b8c:b0:2f4:b3:4545 with SMTP id
 d9443c01a7336-2f47b7e8f60mr39563125ad.12.1797028710482; 
 Fri, 11 Dec 2026 14:38:30 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d9a19b0sm27412365ad.42.2026.12.11.14.38.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 14:38:30 -0800 (PST)
Message-ID: <831d9270-732f-4a46-b859-1d7d4f7b2e79@linaro.org>
Date: Sat, 12 Dec 2026 09:38:25 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/alpha: Check FEN for FTOIT and FTOIS
To: Showta Ishizaki <zakinko@snowrabbit.org>, qemu-devel@nongnu.org
References: <20261211062733.680CFC92FE@bambi.snowrabbit.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261211062733.680CFC92FE@bambi.snowrabbit.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x629.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 17:27, Showta Ishizaki wrote:
> FTOIT and FTOIS read a floating-point register, and with FEN clear any
> floating-point instruction raises a floating disabled fault (Alpha
> Architecture Reference Manual, 4th ed., 4.7.2).  These two were the
> only ones left without REQUIRE_FEN, as ITOFT and ITOFS already have it.
> 
> On an OS that loads the FPU state lazily, a process whose first
> floating-point instruction is FTOIT read the register of the last
> process that used the FPU.
> 
> Fixes: 9d14a0428012 ("target/alpha: Honor the FEN bit")
> Signed-off-by: Showta Ishizaki<zakinko@snowrabbit.org>
> ---
> This goes on top of "target/alpha: Report the FEN fault at the
> faulting instruction", which I sent on 9 December; without that one
> the FEN fault would skip the FTOIT itself.
> 
> On NetBSD/alpha 11.1 under clipper with one CPU, one process kept
> 0x5a5a5a5a12345678 in f1 and spun, while fresh processes ran FTOIT
> or FTOIS on f1 as their first floating-point instruction.  With only
> the earlier patch, 48 of 50 FTOIT and 50 of 50 FTOIS runs saw a
> non-zero value, the FTOIT ones the other process's pattern.  With
> this patch as well, all 100 read zero.
> 
>   target/alpha/translate.c | 2 ++
>   1 file changed, 2 insertions(+)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

