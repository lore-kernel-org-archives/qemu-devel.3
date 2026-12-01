Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2A3606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Rjy5FW/z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWoq-0005b6-7q; Tue, 01 Dec 2026 17:59:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYWog-0005US-Lr
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:59:18 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYWoe-0000yo-T6
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:59:18 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so7797946b3a.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796165955; x=1796770755; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nqFAnshDjFwFTcvxMVnAEbIl7f5k8H1GB+yNr+jq4vE=;
 b=Rjy5FW/zycyNJOg3Mg4E/m5nThCh9jC7XKMoHTHlC/wcBcnVfN1YTHILOWUqI1ZJ+K
 mmg+JEfF1u212jc+zVQ1eaZufk4VskygDHj6xoF7AvuJrNGXqlihlBJn+TtL8NhWByCo
 SCHAT8JXZT20kpCdPbtfoUUoIQ2MObVcbAu13SkSWOZVvm7xDxFgl9wzgP309BQhT/qn
 Bduoy+M4n+whiPzdU/fLvdromO2pigsIIcReU7e7kLO3PWVLAlEbL49ksjs3fuj9HhPG
 8N+ryzE6yRBOOwf2+QcQUKx+dY9EcjZn+qjXmW0HqnGztm805p+yKdcYu/ozU4DuoAOB
 255A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796165955; x=1796770755;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=nqFAnshDjFwFTcvxMVnAEbIl7f5k8H1GB+yNr+jq4vE=;
 b=qdZ04OI+nQccrGOsCYdfRjkD+kvF03src/CzM31XwzCoC2Tm7M0DTfpNxnsxYBgoF7
 e/8Mqm78Pxawi4F741/0ulW37X081eTX4pD7zVM6v9T3iaG2h3KEO7OromqX3UuVm/06
 /iWcgJxA8Bu5DYiPd8p/eFYuw/PNrZRQ9CbXQtoW5CJ/RQapADN5UcyGsTyNOVIvr2bc
 lV8csmyvBfGENECBrnhZo76DWmmfJb6uuSS5xieP+ZKjVmc8e/gHnZYOlG9NkfIH425+
 Ll8colFv/uk5kjHRnQIN9ZMoBSOKnc1TKQJcRQ7TL7KyzTKwoapRd/Ketcs6xDs+ItHl
 MYeQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEpyksM2h2vNAAqTw+OcjVH3zAy/ZBXUIk8jqf9JJowfzPvlYWBuoXHm36KENJr04H7UrNZplUkpkpD@nongnu.org
X-Gm-Message-State: APuU4Z9glaoNitWi0iRQuMFf9MCkrwJZnJPaOhTeRNrUQWtrQFGJX+a1
 pgFOvnd148JCOhsiVW1xcm4iQEpQOc7irx/yDrrtKysV9lAKhZajDVi6I6PkRnUTEAQtxkQFepL
 iOxhK
X-Gm-Gg: AZFdTZcIppt6yOup0JfHgXRDyFyBAZQDs8LjwSgSyEXJo7ueGCDNgaXePVTgJ/GDUy9
 VujiLYGmzWI9fDoFjhKINsYeKDc3TKqR+3Ka4NSqW7f+D6gXvSf0+On5AC77EjL7WdG0H8slc/S
 LGF/M/yX4eoeM2tlpKpCvT9ay8ulVtHi1QJSoeGfTBsI2GCMS9kMtcJcjmobRJA8yS46vPIjZ/I
 RZWaIaP6JlGEbtPyCunY/EXw1rYFC+ycrIPr0AfC5JiT3ruYqXrZ8k657cLlGchQxCLhwro6x/7
 ocs8Mlob4cYpKj8ZSQG4b3/d+ZDd1RhBoMVcNVrv7JAAGcbbYte/0D+5BkbH+qkAmvBvb/lMUz2
 D3emwT5iKInw5GKSivYwAtNYB48M0wB7UVuasoMS+wgpiGwWTzpboh4M7OmaYPHYoWsdUQS5Zyq
 ju9rJXfyyXXfwN5mba/1d/Xh3gaeOy2DtleG2hHb5UrL/TQuefoXaI6RJwMiZVUhRbqQBJjw0g+
 41Uan6Bfv7akk21djhWmWFXo8vnAdiOYTiCYe2ai2vPoVAgVHMguMrsjuRt+vbFhYfmI1PZrXDU
 QFqhW4+gLWdMxXvAFsG2qs3WuTO5hQnCs0fuvLvesL1e6dow0S/kLYo4rL0MwaAGhppdxTsLxSh
 6c7mTlTCUqrQefNay
X-Received: by 2002:a05:6a00:2e14:b0:8b5:a10a:a3ef with SMTP id
 d2e1a72fcca58-8c87cf2acefmr40976291b3a.51.1796165955026; 
 Tue, 01 Dec 2026 14:59:15 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87420be40sm20339310b3a.57.2026.12.01.14.59.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 14:59:14 -0800 (PST)
Message-ID: <8375b2f2-6c6d-4019-9e60-fa7f9c10ad00@linaro.org>
Date: Tue, 1 Dec 2026 14:59:13 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/2] target-arm queue
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
References: <20261201133959.1091637-1-peter.maydell@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261201133959.1091637-1-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42d.google.com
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

On 12/1/26 05:39, Peter Maydell wrote:
> Hi; here's a target-arm pull for this week's RC. Just one bug fix
> (plus its test case), which fixes hangs due to WFE not being woken
> up when used in a common load/store-exclusive lock pattern.
> 
> thanks
> -- PMM
> 
> The following changes since commit fae886567b48c672977acde6b775dd7e2d2121c1:
> 
>    Merge tag 'hw-misc-20261130' ofhttps://github.com/philmd/qemu into staging (2026-11-30 14:02:58 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/pm215/qemu.git tags/pull-target-arm-20261201-1
> 
> for you to fetch changes up to 7341f17fe3377b25984cd68909ba5e0a22fa88ec:
> 
>    tests/tcg/aarch64: test WFE after a failed store-exclusive (2026-12-01 13:38:09 +0000)
> 
> ----------------------------------------------------------------
> target-arm queue:
>   * target/arm: set the event register on a failed store-exclusive

Applied, thanks.

r~

