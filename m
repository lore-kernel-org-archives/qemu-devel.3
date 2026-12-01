Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD575606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fpFdnA7r
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBXA-0008UH-DW; Mon, 30 Nov 2026 19:15:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYBX1-0008RS-9U
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:15:42 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYBWy-0007pj-Tz
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:15:38 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f04b676219so59792705ad.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796084133; x=1796688933; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8QLcv1OUyNSQE/IROj+RqbbgEjVx7EU4J7weLI2jGWU=;
 b=fpFdnA7rl9k/+WdAw8DZdtk5361XKejsxmq1KJfAKWNEuYu7A2V4moVddjlua09mWC
 QmI6JiNDMaMvOjXIgb2sZt+3DNWss6LEqXVYUsHcHHpocSpn/v0ONLXZfWcR78Sxz/ZJ
 AQyK2qGvLqNWxnQ5njh10oiKRWhCPro7S8D2HoIX6Svqyd74fIL496AlHF3de/R+jwvw
 4L9YB7itwANjC1USKcMtzRtsu04wuQxgSHx0h9V8at1EA7HtdvIoRoSmWsbt4vKojnUR
 gPzsdxlYfx/mJiJ649StYjHmm7mhHGi2J7DBocdd0HvHlOpJNgFrFwHbvv5GHGlXq06H
 ZZtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084133; x=1796688933;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8QLcv1OUyNSQE/IROj+RqbbgEjVx7EU4J7weLI2jGWU=;
 b=lpiasiuxZ8ddlra9+HQVHEMBXJLGhTaYOqT8YuSpv09H9H34VVzDGDd8b1NcBPHkBa
 Sf39dQ9DqtMcps4IODFVV3bPDaHeexJo3ntr51z9TY+vXKpi9zhtWo/Y2m3XF7Lo5KkZ
 xg+LNjkiUnKRmMS5BAesaL/VAdYm47mUOuVS9MTUeqzEIf8teUrl0JPYdeTttYOTXPbx
 +QK5khYlwVgyOgVIY8ab9XCoB7l1q5NxGcYuw+T1O3fREc5cFJqi4GYNxN5sGrYvrT4D
 eqnLiBoB0/geIrFTa4QAwAb+4egsGX5M1CRSHEP6YHUeyTeJE1N1vH0w8zVOGCD5PAGP
 rqfg==
X-Forwarded-Encrypted: i=1;
 AL+hErEMHR/DzO3maR740I8hSw2HQFbznLPirVdRNZ6BOxeSkkFzt8WRJHfWRo+N/O27V3FPfkfh0ycr7kUV@nongnu.org
X-Gm-Message-State: APuU4Z/92S4C2sCylfzsM6JHcOw3VT4FQrzujH2e4GKXZp1eSX0Oi04v
 +kxf7Jv/JINYoYg/iZy8tObkgK77lOufsjIjtTX0moqdublb8QrFm2Q4Y0hXrmwCXq4=
X-Gm-Gg: AZFdTZdbL7s6aB2c2hHpvv0HCBDVdhXNDOMkDHLdd9srP0g7KecJn9N1l6lAU5VZKuM
 RDYaI/ltpk199S4HvGDBCFKKMjyi0gLR8oUpwKkvQ0pLchCUa5aMDkt1c0mnt6uRRwRTQGLdvLX
 ZtPPXnHiW9LFTpmJ96HGGGFOQQlmNNShGa1rD7fVjeFJtJ46lKkyWNQpc+wesgvfuYrj6ncCZEk
 YvgETVQytBA1dAYg4iEJVtvlw6wMdX3YeHLIVkcOdOzjrhW2JXKlAPKj47sjd4vVnBi2jZHznXB
 fmauoozcuRWLjtyFnbpHAc9H2ktwjbT3QWfk+PbgaS/lcqv9sddBaNw0mfM3MCPifnznm+twmv2
 HAiAlh8h8QC3dfUArq2sD9ZVAojhQS80LmYqQFi1Lhxpkr36lMPBO0wV/gpj2gdeZBaCRg6uiTs
 w5GiYY9aTLHjgjp7dB1Vzczc5usHtkRGyuh3UXnaOHLpARJIoBB7YFXpYHt9mpc8l0lhA0/9jmj
 DaOaCEbnpT0Smg40jdoW6BW5IOVPC7SIBuxcIXHLBwPOgkurc0kVqrwBc6+9zpQohk0x7SF+8Fk
 oeqzdOwigxmqqZ3IQZ3ZXt3DuKqxee9PHXQ/r75KUkg0MqeQrPvn+aZ6aU7asX4aY9Gr4Gk=
X-Received: by 2002:a17:902:dacc:b0:2ed:3f47:9691 with SMTP id
 d9443c01a7336-2f03f18c744mr353296445ad.42.1796084132861; 
 Mon, 30 Nov 2026 16:15:32 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f0c1f2csm174129815ad.22.2026.11.30.16.15.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 16:15:30 -0800 (PST)
Message-ID: <95e12d1a-d957-4d64-a600-df3ca6e2deed@linaro.org>
Date: Mon, 30 Nov 2026 16:15:29 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/11] Misc HW patches for 2026-11-30
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
References: <20261130215401.90201-1-philmd@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261130215401.90201-1-philmd@oss.qualcomm.com>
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
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 13:53, Philippe Mathieu-Daudé wrote:
> The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:
> 
>    Merge tag 'pbouvier/pr/fixes_11.2-20261127' ofhttps://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)
> 
> are available in the Git repository at:
> 
>    https://github.com/philmd/qemu.git tags/hw-misc-20261130
> 
> for you to fetch changes up to d639f909a00ef9ca1fd367854149158e46fdad22:
> 
>    hw/net/can/ctucan: send a Ready TXT buffer that has priority 0 (2026-11-30 22:42:44 +0100)
> 
> ----------------------------------------------------------------
> Misc HW patch queue
> 
> - Fixes (SD card, SDHCI, SJA1000 CAN, Macintosh VIA)
> - Use-after-free in some migration post_load hooks
> - Remove compatibility properties for legacy 4.1 machines

Applied, thanks.

r~

