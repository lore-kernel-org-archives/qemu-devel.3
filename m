Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EBA606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l++0m38i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdQb0-0007h7-Id; Tue, 15 Dec 2026 06:21:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdQau-0007fQ-VU
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:21:22 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xdQas-0002RX-Qd
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:21:20 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8e32ddf6faaso365817b3a.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 03:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797333677; x=1797938477; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RircY5B0WpvMwOzUlJCgBG77DfERPyt8JFvklz5FUvI=;
 b=l++0m38iIflquSFc7U1t90XwNQ7X2X6qcXE/PVhpA6BxBa2oIsPuAaVZOOS2YiCdw8
 Dro7kPWDU2r1OaeIVx3t7E2WfdZEyvxkfwu4nbqsL7rDMpJX1aADYtHf9+rSEjRz1SCp
 hNRXmoiZVMdKqeRQ+yiD8ire2FrYODjXeYdwJXT8fI/Z4qk0cCHx2MhJ0ueNnS3bIyzM
 rhI6b3uflTHIsmy1H0jyGzOCL8bcnD7SXxYllYBHCsGjyG5EfSsdsHDMV8+SBOrZaQTD
 Vk/6O9ErfwuOGdJxYUg996SpYBiiANYSy73gCrE7H7deGydvEAzP1xmU3u23ZPBLf2dA
 u4jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797333677; x=1797938477;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RircY5B0WpvMwOzUlJCgBG77DfERPyt8JFvklz5FUvI=;
 b=hjB3+0H3Al3YZa66WnxwogRcFUrSS89UqdWXoGcsHnZ+mm3SI6K4VnBK3CTSRHQt63
 f9KBBKBVSwBlrltQJBB9tba4ktWZze2rgdKi2SE0qKvU4lBI1CrxCt73pMpk7tQo5g3m
 ub2WmI3ryKRjIZ4dQ3sSwx4yU6F/U9lMtKDqSZKU2q9j1eFD10r4Edd3eaEPey6PIvSs
 81xGbwNClx/O2gAnxt8amlMqeAWNVLWSnC/Ulw6heMGZge9w/S6THuqWYzf0cqk5eMoK
 kPOMkfnFUS+0kki5wKTW18loTT/o82b1O2QGOSq3MmBjuTOOF9ECMRiHyr21EPEzqy45
 mO5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH+OXK28hDkPKu8efHQjxkeHlSarSYLCIohjkCM/7L6Q1E0YdHJHr9mMWw0VDPuxTQygFbtg4tgoYAp@nongnu.org
X-Gm-Message-State: AB4q+uG9373ZxWX1QmqA/NqCLA8qQLlRZJh9QR8r3TaXxtq2pmqUjHfe
 pkwKq2SXDuWkRskI25p8AG9xKtLaLspEjTO+f4fpXwf4Lm/re+7R5LBx6v4X/UJHw/Y=
X-Gm-Gg: AZFdTZdhsxGdhP2SoBb5/S1TOLlgdcNdJdyL9Paf8OlslVkGLr3v44+1lGtxCSrLOWD
 lOa1vqrGlnvbbatQUtFPygw6fmng/CaTIZXiuJgoX9gIoWSpvpky0jkdB9b6vj3mOoXSVArf8iz
 Y2WW09IFSYsNZ7+NlNWx9f+OHUL3AgMxE6T/TjA6JPNeC4kjbG+QfqzOpALXAtjajRSY4CR+VL8
 coyEuLdIXjSDuhA5OOccaoSsgR7OSa5J8W6oQ5TyGxjUQEgBRtWCVCn5PSeNT9R/kMEh0Fvcbrz
 /Qw0COPG4qd2gu8ebHHp/FWOQqmxdxBQH5JE4Be5phbI6imPqO9czCiLtJrhUCU0hi4lnXjwQAI
 vB2dAwtCQw76/cSwKeEpioabzVJrEFad3rGancL3AX6EvNloBW0yxcsfSoz+M4nea8Aa2DA5IA4
 ntlQjl3e50lQHD3wnwoqoD8J4LjK/IURtKhuYX1bA10iI9ZdLSARZ62H0DNSwVL3IO2OUvO/YmO
 FlJgfmi8dt11Hy0txyqXDjiOUYwe1mSnJO6QcDN/jWtiRacq/YLXbZMbLJfPhHJIuEYgsfgq+LY
 AAv9MX0to5iNHvwJW/JHItXVtvUFI1R9eUpaqAi0Llgmfi8LeInFLA+lxcydz1jsD1rcAKpm
X-Received: by 2002:a05:6a00:3019:b0:8a0:5eff:ad5b with SMTP id
 d2e1a72fcca58-8ef3d340d3emr1205430b3a.33.1797333677121; 
 Tue, 15 Dec 2026 03:21:17 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7970579fsm1799013b3a.20.2026.12.15.03.21.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 03:21:16 -0800 (PST)
Message-ID: <692db59c-0770-4f3d-ac42-d5609a511e24@linaro.org>
Date: Tue, 15 Dec 2026 22:21:11 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 7/9] target/alpha: Flush tiny results to zero after
 rounding
To: Matt Turner <mattst88@gmail.com>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
 <20261214-alpha-fpcr-status-s-v6-7-01a5c85b22b9@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261214-alpha-fpcr-status-s-v6-7-01a5c85b22b9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x435.google.com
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

On 12/15/26 15:36, Matt Turner wrote:
> With underflow disabled (no /U), or with FPCR.UNDZ and UNFD set, Alpha
> replaces a tiny result with +0. qemu does this with softfloat's
> flush-to-zero, which decides before rounding and raises no exceptions.
> On an ES47 (EV7), in round-to-nearest:
> 
>    mult 0x4p-1024 * 0x1.fffffffffffffp-1
>      hardware: 0x4p-1024, inexact          qemu: 0
>    mult 0x4p-1024 * 0x1p-2
>      hardware: 0, underflow and inexact    qemu: 0, no exceptions
>    mult -0x4p-1024 * 0x1p-2
>      hardware: +0, underflow and inexact   qemu: -0, no exceptions
> 
> The first result rounds up to the smallest normal, which the hardware
> delivers. The other two are exact denormals, which the hardware
> flushes with underflow and inexact.
> 
> Flush after rounding instead. With tininess after formatting, a result
> that rounds up to the smallest normal is kept. This resolves the TODO
> from commit 28f13bccbe ("fpu: allow flushing of output denormals to be
> after rounding"). softfloat keeps the sign of a flushed
> result and raises only float_flag_output_denormal_flushed, so for the S
> and T format results that can be tiny, replace a flushed result with +0
> and raise underflow and inexact.
> 
> On Linux, the kernel's software completion of an operation with a
> denormal operand ignores UNDZ and flushes only if the program set
> IEEE_MAP_UMZ. As with tininess, linux-user does not model that.
> 
> Signed-off-by: Matt Turner<mattst88@gmail.com>
> ---
>   target/alpha/cpu.c        |  8 +++-----
>   target/alpha/fpu_helper.c | 46 +++++++++++++++++++++++++++++++++++++---------
>   2 files changed, 40 insertions(+), 14 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

