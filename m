Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD5B606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aKpBQn+n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKKf-0005u9-JE; Thu, 17 Dec 2026 17:52:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xeJ4p-0008LG-An
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:32:20 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xeJ4k-0004sY-NZ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:31:51 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8e292a53ff5so607856b3a.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543103; x=1798147903; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qGv6zlG/uVn6gfDZg0u3QibPp656UCCiCe4Fhkg9+Vo=;
 b=aKpBQn+nnwYT8CqQlhgTebQmvkuJ4aH7a1NZkgFbR0asuB4kliv+kPOm9kIGx5rInt
 oD7qR3Lh5pel+gOlWlgeNrHSf8TmqpwmLd24FlXohzrdI3R3felySBnoAdGmBXky8X88
 7tSnvLiKNfcUacaH6Az3n4Ac28jwTxACV0y/sHL7qOdRnoA/I3dWZ0ihfEyexo0/AkXy
 ZbVPIRfb7XqDvEbXrgcl20PksYhTq95oZipLfX3Ycn4B8HOLUO4J0ma/+PrZYzc207aM
 vs2rOJYe5/Ixle6fjuT7rRf+Gu2HnUO0hwcTYrdQZrxzAfAlCziQb7Jbr+m3Bpi+l73a
 WdwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543103; x=1798147903;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qGv6zlG/uVn6gfDZg0u3QibPp656UCCiCe4Fhkg9+Vo=;
 b=vmvhkIF+H2lqxHFgjnR8IfWgJPB8GQqXiBR3J5PA1e4ymmF5BC/if9p03dmlCRgL5j
 fXfIiHUHBgrKh37h++82YJuvQLgHaQjIrvUjKZBeiQLpq45bEGkZ7M5hFkTxQnloHomh
 e27KXHJ+rXidlJ41HqJT1FAdP+NFNEMoAOxflLNpEFH428VZChHUpWrc9zWSjr9oR7gX
 qT8LYzxLSw5o0VGdDumOAMoWEK9YxwFYvXUXq/74X6M82jupX1QzMP0TKmU07TKpRaOc
 PQIbuG0piC7jxIsPWJR54q1niSpZcH1aO02TDIy4Q/e2/q/o2epJG4TwKgGyOfXcdDQS
 XQHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHPeR8gcTLm1P6MK/dhCvpmVJgZ0MhtTAVlwHggmoM6DGNb1A6FUjymQFDBCfZCpUObaZRwK3RbxPnC@nongnu.org
X-Gm-Message-State: AB4q+uH42q6ooLD123N/2GpUjxRObopRjY/UjSJ54BwxV+9h+1SqnDcQ
 2X5g6TGpyb+0LFWtGecp+tt+zrR3QHrJF76uHFPTcZE2p/pG/n6oaSpcUfvjs5/ffcU=
X-Gm-Gg: AZFdTZdnvZEqL1ypTMv84d5yWmkA+ENjMxerIeeuQtgTisjWWjY7HaLkHH+E15sleas
 qOuhS6f04hOsCjp2ArrGnfCW3lrpJguLO0VoiwR4ebTCGkpee7Hkt10W4duZQObikk/hNy4c55Y
 YPU01WuWhcVXqQQirgO7/ykAreEFFM16iJeJJehFRzccd+FX0pmZ5ilf0yM7KItg2PBUg6+T+Hp
 dAH9k+aLhBkftKvoGiEXMlODoXcQpU0mE+OoR1mmxSiLw9nGpttMqpnZ9i9XUjVGiaz3j5MFoGn
 k66GuJ/PwawKg2URSVuJV0C+MhK5jc973ekvGJVD5k3I0r+9R86ETs6f3XQ5VVnZmjKts3ZZUhq
 yp1CunEvMPLqQBMTJDK64ib9rkMwD7aRvQqSeUXNMVed+oHHk8BIf2ZPRjbm3FR2hPGDuXKXwqC
 P0+EGeNEG9c23GJAxvU7de59eJkzvd/3V0RCPLhNs8saDKtPiA1BRxB8Vngf6d7tC139ac6W/k5
 R1i+1rtpnVPBE1Li71SBAu5HlAHEZcWEy7Uimp6IYrUR/dIjAorhSynsR8BJqPJJjuuZL4C1tQg
 GiVMuGD8p7Whp6UQEv06KT2dZasboWjlhlFmEUIajLMlTtR76KPIGGKXxcYsl2/nVNymsLA+dpD
 RkW7nSBjbMfb27zTkvg==
X-Received: by 2002:a17:90b:3b8a:b0:3b3:be94:8ddc with SMTP id
 98e67ed59e1d1-3b96fe5ea41mr2685472a91.12.1797543103209; 
 Thu, 17 Dec 2026 13:31:43 -0800 (PST)
Received: from [172.16.7.11] (wyn3556827.lnk.telstra.net. [144.130.175.110])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b951712b8esm12009679a91.1.2026.12.17.13.31.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 13:31:42 -0800 (PST)
Message-ID: <246836de-31bc-453b-8e45-c4b47f12de5a@linaro.org>
Date: Fri, 18 Dec 2026 08:31:37 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/8] 9p queue 2026-12-17
To: Christian Schoenebeck <qemu_oss@crudebyte.com>, qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Peter Maydell <peter.maydell@linaro.org>
References: <cover.1797505880.git.qemu_oss@crudebyte.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <cover.1797505880.git.qemu_oss@crudebyte.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42a.google.com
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

On 12/17/26 22:11, Christian Schoenebeck wrote:
> The following changes since commit 7d4a0db378a08964c9926612835471bc32e33b29:
> 
>    Merge tag 'pull-hex-20261216' ofhttps://github.com/qualcomm/qemu into staging (2026-12-17 13:17:06 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/cschoenebeck/qemu.git tags/pull-9p-20261217
> 
> for you to fetch changes up to bf932622d81a129280b554dd989d0a67f7b53df9:
> 
>    hw/9pfs: reduce contention in v9fs_co_open2() (2026-12-17 11:26:10 +0100)
> 
> ----------------------------------------------------------------
> 9pfs changes:
> 
> - Hardening against export root escape attempts (as follow-up on
>    CVE-2026-93834, already fixed by fe9e30899ff).
> 
> - Optimize CVE-2026-93834 fix fe9e30899ff (by reducing contention).
> 
> - Tests: Add new 9p test suite test-9p-internals.c, which tests specific
>    9p server-internal functions by calling them directly.

Applied, thanks.

r~

