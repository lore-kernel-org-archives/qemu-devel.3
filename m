Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636FA606A331
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bUPYJAF7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbjT5-0001KB-JX; Thu, 10 Dec 2026 14:06:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbjSn-0001HJ-CI
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 14:05:58 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbjSi-0002Xc-Gc
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 14:05:53 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so60981a91.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 11:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796929546; x=1797534346; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zrTsy3zYQW0TOkp+ceLaDk1yJU+vJ8W0Fvg1KMJ0XEY=;
 b=bUPYJAF7pendKiv5YVTX8LqO6epqPiydzclyFtIzQk2pCAPFN9VFaCZICtAVmGzWiR
 rmRvoW+OahmDZ+TPHUPdyhy2mTibpplaYfyI+PR6gj9mYKt5WlJzxiXK9kA0X+T9ANdV
 2O5KUKQviWYLXjnPSYpARiQnH34bmFvsSQkj9WR+thJe8ybpDODLF9OPi2KIbbzFVwiD
 8opP25KIKiooTRurSJ1WW7wpxRprO6w0Mj35Wx4ymGrsZWAiMUXAb9hDfKu5mE0e+2vk
 sXfUfKCB/Q58lr3eTBYTbHv63oPrh3jJ4pFw/RPR6vPvz2rUzsfWNZLcWDBrTZyAcrN/
 Eaxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796929546; x=1797534346;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zrTsy3zYQW0TOkp+ceLaDk1yJU+vJ8W0Fvg1KMJ0XEY=;
 b=n6FNupw/AhnMAEdKTlHHyENfxgOYOBP35UC20qwDqnL7OEvgwIy2GbLFlgcnGSobCn
 Rsm4JrZ5OPxK9rX2XvIFrU2D5YUskJy5WzIOfrRmKPfU7LpmWsZmm3+KGexnRXbn1ONv
 jRfW/UnLgWqYGI8tCCEiTIKmQxX8YJAqntnNDIFDwOrY5/GuDxPeJEvYeqNslDsCsnBM
 herpb7vjMzoROhv1x4f4O/Hc7bXQHTH9RFOO5F5cc7PPTNAXs8GFNynFKyiinvVBXykn
 xw5waWp6eeFvowuUKpN7jmhIQOH0MEsAFKqobV4IF5gVfU+q+bmf6lGRiByRN5gSTtQF
 NOpw==
X-Forwarded-Encrypted: i=1;
 AL+hErGMY5zdfpdoQVM4V12UvdDkc7Z5t40zXrJeEG65y1XbpA19jVycOZAaSNPlWaml1JX64nTjuXOYuquK@nongnu.org
X-Gm-Message-State: AB4q+uHsVtecIy+5zacAFJKblUTgs7LJc5FS3SzMcZZ1HfM/vuaiqNMi
 cItj7wxkhcT4XlLfroyTWG5fikALV3kdN77NDj+zEayXu60z0+sHD+PQ21rS29pWwLY=
X-Gm-Gg: AZFdTZfI5qy1xNNh4vupfG5EPiMPnwbzXSPXWtj9pKfpm37ofOCqdOp+CslIfNULojj
 4+Vuh+eA7EsTdGXjnPFtnwW2M9jHWTFQAwGGILoCtV8FhkM3wIfL7xI3iFpQpep6iYpbropGj9p
 XLXdu+pa2ZPv1Kbq2zW2OW3n9wg4QPa8HgtQ3MSZsLDjxt+xffOFHwvcUOc9caU3q3vfJUTN5fy
 TVUqPWVcmTQd6p3Np0+tKGJ4NVow8JFoXiPxK4be1I7K46ajbcWTloG+hk/a4l9Ig5ZSJPaZkQe
 ZRnGa09bRrPdijdF0xVuSa1bxlD21V8dhdKHRXIddLO004rjNIfPTF7H3Glj1e1TbNq6MsY6cWf
 wSkG3r73ZabqEEGVeY+MhKNmJWpxm4UbqHz8UDt30PYKM7JRxWXPEJWnESSo9xgUhmlTv/0pMEz
 klf+HUkpsi/0EkN373cpDhGzCe15NfR3pOOqE/EcNA6nIcxCJGER2YGjf/QOxigt4YZdX8jWyi+
 uihDtQnHFPMn5Hqbk4wA2YDoTb4QSyeZlBpUk/XYo89ddO1eNSX73ELG04lN5UlAfmv4Ew8CIJo
 KfhEmwFa/eS3sHFDQKSZ34zRTvCeuAFEVA4OAgcsaZKhDhMV73V4UlDJj/RCMKk75Iv9oDj4OGg
 7crhbEwE9
X-Received: by 2002:a17:90b:3bce:b0:3b8:a67d:ba5f with SMTP id
 98e67ed59e1d1-3b8ba6e1024mr27118a91.15.1796929546413; 
 Thu, 10 Dec 2026 11:05:46 -0800 (PST)
Received: from [192.168.0.14] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8b90bf222sm208970a91.2.2026.12.10.11.05.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 11:05:45 -0800 (PST)
Message-ID: <e0531bd6-df43-4c4a-9ed5-0e085c392436@linaro.org>
Date: Fri, 11 Dec 2026 06:05:40 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] TCG test riscv64 fix (native cc ubuntu 26.04)
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, peter.maydell@linaro.org, pbonzini@redhat.com,
 stefanha@redhat.com
References: <20261208230603.59341-1-pierrick.bouvier@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261208230603.59341-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1031.google.com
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

On 12/9/26 10:06, Pierrick Bouvier wrote:
> The following changes since commit 7223ad1c9ba358d5ead37c5b536061dfe2b3257c:
> 
>    Merge tag 'pull-ppc-for-11.2-rc4-20261208' ofhttps://gitlab.com/harshpb/qemu into staging (2026-12-08 07:28:48 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/p-b-o/qemu tags/pbouvier/pr/tcg_tests-20261208
> 
> for you to fetch changes up to 5bf8abee3f962a23a012bd4d9d438b4eea138e53:
> 
>    tests/tcg/riscv64: use rva23u64 cpu for some tests (2026-12-08 23:05:12 +0000)
> 
> ----------------------------------------------------------------
> Changes:
> - [PATCH] tests/tcg/riscv64: use rva23u64 cpu for some tests (Pierrick Bouvier<pierrick.bouvier@oss.qualcomm.com>)
>    Link:https://lore.kernel.org/qemu-devel/20261207163459.2142275-1- 
> pierrick.bouvier@oss.qualcomm.com

Applied, thanks.

r~

