Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5536606A32F
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VwUaj50y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ99u-0002dp-M3; Thu, 03 Dec 2026 10:55:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZ99a-0002Xd-Q6
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:55:29 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZ99Y-0000QW-Uh
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:55:26 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso25225ad.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796313323; x=1796918123; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LeDeJdwdKIXrZEpGT2T9IWCiFhHvlXgopBnukw73DmE=;
 b=VwUaj50yTLSX4k00jE6zj0CCrH2e8qFr4gsHGwj2JiiywScJBOCWZF35DwPlazUme9
 PUPvGshf7qWbW1kakGxOeWUKv6e8zZmMbMREM9WqkSDPRL6+mssat23D/Q6KeTZvyYQP
 2OF/q8XeyOByZwbsr8rxjs0qijvqEGmuYGQvxnOo6czdbzMfnpeDbl9Dm7SzxGe3yp8+
 JFKtp/vT6COZ1DCdTitjGOfwJMOF0oFQxVNr8xjITD/yOuQAO/oIABPBDpICgtGptCzZ
 DcYq6ckMc346x8XW9q+xKgJHsdCdoHNneIk9HUowM4IByGjOsAeI9SyNPXASi+AfvGGW
 cSDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313323; x=1796918123;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LeDeJdwdKIXrZEpGT2T9IWCiFhHvlXgopBnukw73DmE=;
 b=G8eYmjP/QC2Y867CHI4jr0iqJ/ScANBLaNz44Hbd3DijdLXoUDmYZkldHoIf+c+0cC
 HmNcvWodeWK65zWeoZ+1gitJiBEG7SgBx4xp4XbLPhiQJUbldwPuPk0ox6Mv0TMKSFzw
 bGOz+pHKhLGe+M/8RtuiOnLcR2z1W4jrwCWcOzOR7wR2csWLoEnCuRleFzVWBFGkSfYB
 Snph1W851vkGsscVtZRXJXhu4lpFKRNQ0Jw60m+mSMrE8uQdi/vI7rXceQ7+nkcY0LkQ
 w9noQ3TFXYvUjXhis6CUWS3PYjufJzRmbHOqzDsZ9puD2a7NIDTqiviXh8zBMT8TrOp2
 nljg==
X-Forwarded-Encrypted: i=1;
 AL+hErEvbdmey+BhRBsKAnmkvV0mG1LXnZDCLA0Lu3j5AsAcqhnMPK6Sjtee0iyW836JJPJ8f1/K2zHdzbb0@nongnu.org
X-Gm-Message-State: APuU4Z+5PMkMuvyQAWyd+ujr6b7I6LZI43oa6w5j14TunQ6vOVnk/cLC
 eXIs4mZ1FIJifnndd74+R31frgJBUHEFUXogfw3XeEmuFPkHtZs2DOJXALXOFMAb/qZPAKy9Mqc
 K0OIW
X-Gm-Gg: AZFdTZd9zOg/VOk7p1NktKZzrfyRFwjM/F24033Li44Z8nF3V7oEKdpoeR+meziEFQN
 8PJyxsPC+lzDiyuTfwf0VUUsSBAkFZeUFJ4SEe1E3E/KNedLOYh5evrf7YJpYse9YxVFr7mqtbr
 pr3Nt7OdpTaE+fdyee2ZMnAATz2liF4ek6BWFxLED/o0Avrr3un/xWomuTSsm8w/nWvTDeS1a5w
 O2hKh/9XplrY4tmPKI0i+Tj4vy8zVW6hNj/UHDW3U0E0jiQ9HvXW8B+nWxISEj+xMkOC3gck+3c
 Ii3xkh0nRKEg6+ViKmwkh8ExTBatbWrsWq2Ls60jfpNxYugpwEO4L/J4R5DQyOhvHtcduC7CZNy
 9ETJYYYrrwDGqC1CExKYo5M5aqq6qHXpZXRrNnTLLG0fHCE9xM0AAIIVcCx96BJg7ob2fH3lKZX
 3oMOKSiR4z4vATmXaSbpBy5uPUETYZ89Gv3luIfiszQK/ldBF+buXVwkw9L9HNyZOzfShXO4Cr5
 DJ4ekaRZveLxT1Vm+KYz5TjM9V4bA3qTMNv14wnV8V/L1//XaYzGR2DFoHDN8GKRxdeU1yJMrWN
 pprpk+L/brjgutVTMoltTptQ0rfJ+M+FXGPq8yYOHeXqV/+re0QdBnR8zoXGm4z1DnQ7pQ==
X-Received: by 2002:a17:903:32cc:b0:2e9:4175:3079 with SMTP id
 d9443c01a7336-2f03f1cf4b6mr504857315ad.21.1796313322715; 
 Thu, 03 Dec 2026 07:55:22 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0b5647b94sm173235975ad.14.2026.12.03.07.55.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 07:55:22 -0800 (PST)
Message-ID: <da4b3b1a-a696-4767-81ef-cb40b06b155e@linaro.org>
Date: Thu, 3 Dec 2026 07:55:20 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/arm: Implement FEAT_HAFT
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-arm@nongnu.org
References: <20261203-feat_haft-v2-1-dca67710a28e@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261203-feat_haft-v2-1-dca67710a28e@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x634.google.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 01:14, Manos Pitsidianakis wrote:
> We already have hardware access flag management[0] so it's just a matter of
> get_phys_addr_lpae() setting the access flag bit in the table descriptor
> if necessary.
> 
> [0]: added with FEAT_HAFDBS support in
>    <20221024051851.3074715-1-richard.henderson@linaro.org>
> 
> Signed-off-by: Manos Pitsidianakis<manos.pitsidianakis@linaro.org>
> ---
> Changes in v2:
> - Correct TCR2_EL2 case (thanks rth for pointing it out)
> - Link to v1:https://lore.kernel.org/qemu-devel/20261202-feat_haft-v1-1- 
> eda8a1a90816@linaro.org
> 
> To:qemu-devel@nongnu.org
> Cc: Peter Maydell<peter.maydell@linaro.org>
> Cc: Pierrick Bouvier<pierrick.bouvier@oss.qualcomm.com>
> Cc:qemu-arm@nongnu.org
> ---
>   docs/system/arm/emulation.rst |  1 +
>   target/arm/cpu-features.h     |  5 +++++
>   target/arm/helper.c           | 10 +++++++++-
>   target/arm/internals.h        |  2 ++
>   target/arm/ptw.c              | 17 +++++++++++++++++
>   target/arm/tcg/cpu64.c        |  2 +-
>   6 files changed, 35 insertions(+), 2 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

