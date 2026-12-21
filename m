Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8193606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 20:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sDq+snVc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfjeo-0003BE-JK; Mon, 21 Dec 2026 15:06:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfjek-0003Ak-N9
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 15:06:50 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfjej-0000AM-1e
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 15:06:50 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b58cdb9088so17378a91.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 12:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797883607; x=1798488407; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RssHw1HnBihF5XL7M4O50/1kwzykSmYtdQPFlumAHcE=;
 b=sDq+snVcSgGcq9v/OPK3qm6BLi/2mDaHbkwuUr5GAxK0TA2pOBwlc9fVGPLwhqbq+2
 WTwW6CF8UbMQxq7ifQS00wU8EkmOOTwtNN9z0G6OrWh0NQxsBWmTknQQkOq28Sfc1NoU
 4pp+eeX87cZzxMAtdBeqtuQvMPBRhBsaDQjCUVH5Y84y7D7F/PvZaTZHkfd19JTgugI0
 A/VINR6pYP4jHiyzY/10n3wuoQX0uiDN736B/HYkVW8hfju2JYTaDuxbZ+5Vl9pdxXFO
 xoTcYeCMTT0x1TYUrQyZzL2ITpbjD/GO/xlfIxT/v5IX3bd3r4aqs6bjdEIAacLEd2u4
 HYYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797883607; x=1798488407;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RssHw1HnBihF5XL7M4O50/1kwzykSmYtdQPFlumAHcE=;
 b=nN0/M2LUuksXtXz9TQOono4OE08xIl2ZsIZlKZ+dXVhsyKUpkzVA6C7rAlaRdttcGO
 CqnW17u++IfQYZd5Shcs2/inPf/zcB58oZcQbdiIIc0Vnh6aZZ7iiPyzqD3bHfLcbZwJ
 ePLX/WbQ+5vUsItBDt1BNAyL2mg3sfAgb7RjKGxk3TBIODHXlnqM2VmV4IcGoFXMwUr1
 WdfIyDsxvGZbAlbkH1MjJfwlJXeVUyK5a2rUfWjSnX08huaT/z/t9SMIxJwChVlN+07K
 lRFmNvY6QQfwzojBQXt1QMLDJ+zalkB09HbHof1kD6L7z9SrDr0VuaayMIgim9QUeiaS
 oHYw==
X-Forwarded-Encrypted: i=1;
 AL+hErFNVPfM01O3JcoT0z0ZgLJvol0SOsJnkyp6H0EjzOSYBLCzbcPBUTt3jds17vDkxrmf7xrdrNxm5N+B@nongnu.org
X-Gm-Message-State: AB4q+uGTvn2jK7RCxJqdBdUQi48Ial4yr9b+Xz87Q74EtoHxSNqAs+H6
 XrerOsUGQpUI15oR8o4bEfEqRN19rK+KoypSu/U6Wn+feRlUD/58nIq+wR4GCxMcwN4=
X-Gm-Gg: AZFdTZfC10i/ctRoXqsY8ZN4Q8HrFizQ00JFi7CJUfUTtqwZUkyfe8pqPaoqT+LSETu
 6qLp42lB6nEDQqmeMrULBlLEv8TbLH9lnrmFGaVUzltS0KeMq6hVsJ3oAPwE8YmceUpDVLpEdnm
 KTUjD9q4p9hlmHQ4mUwNcps0TMAdcZjKWj/Z3hQyH+P7MA6loBGOG8whfasnHfq1uNzCQYztiBF
 3cWXO3LSgpZDcY4kaEOHG9sFTOexSP81bQj/0+8O7PU67F9Izsbw69LmqjT6VzbJKmRBNwuEJtz
 YDz1bkhU4tIHZeU2Bh3I4SObprBvA09Lz+pgiCLY+59ifEOBx8p0p3BtQaEUR/CvsHVrBBVASuz
 Yhp5YwLNseE2IKzLG7NJKHMfmq84xHWZLhqLJolgpy2NCZtnW98qakeArjt4lb4IOXVfjeHQwjm
 i/N1OSNTzjaIiYUVgkjDDoV+se9bye21U7cfsaWR5SNl6qwZGa/hXZvKeEuJvOhlL1faYai1pET
 B+/aWTh4JXiIFxVwJSqc0H7PVn4/FZwZIJVITW4gTGi5ry2vj+oEUzREZc11L3jR+jvb6NljDdz
 3BqFcxqw62kK+Wg5v6hVWkPEfHNavqvIQFxbPCc0zDttPFW0BFH7+4gzkInQYXxGr4fpVg==
X-Received: by 2002:a17:90b:5107:b0:3b9:744d:1f5a with SMTP id
 98e67ed59e1d1-3b9b41c8897mr5254654a91.50.1797883606997; 
 Mon, 21 Dec 2026 12:06:46 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb8c08bab0sm3427574a91.3.2026.12.21.12.06.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 12:06:46 -0800 (PST)
Message-ID: <0ab546d5-b971-4fb4-b79c-bd57755dd3ac@linaro.org>
Date: Tue, 22 Dec 2026 07:06:40 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL v3 00/18] Linux user updates
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, TAKANO Mitsuhiro <takano32@gmail.com>
References: <20261220175217.13751-1-deller@kernel.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261220175217.13751-1-deller@kernel.org>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 04:51, Helge Deller wrote:
> From: Helge Deller<deller@gmx.de>
> 
> The following changes since commit 88504569ca0b866453260fbc01f7990bbbf40b47:
> 
>    Update version for v11.2.0 release (2026-12-16 19:23:46 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/hdeller/qemu-hppa.git tags/linux-user-next-pull-request
> 
> for you to fetch changes up to 5b583977bdf7a98c9300d5df57b0107111692b72:
> 
>    linux-user: align target_time64_t like a pair of longs (2026-12-20 18:45:49 +0100)
> 
> ----------------------------------------------------------------
> Linux user updates
> 
> Many patches for linux-user, add MAP_SHARED_VALIDATE, hppa stack- and vdso
> clock fixes, new QEMU_MMAP_TOP option and modify_ldt ABI fixes on x86-64.
> Additional parameter checking in setsockopt(), a target_time64_t alignment fix
> and some more syscall locking fixes.

Applied, thanks.

r~

