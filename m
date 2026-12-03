Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4991606A339
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mKOhnes3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuyY-0006L2-NX; Wed, 02 Dec 2026 19:47:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYuyX-0006K2-4A
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:47:05 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYuyU-0007Ng-2H
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:47:04 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so218395b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796258820; x=1796863620; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yvwLqW0XPwD5aSYVanwW+0+KAzR4KlBDErbo/H2Fzwk=;
 b=mKOhnes3RUQFtO0FiwZwBoyZiFiWBIhdR6uMlp2/KuhsYdXK2XIXttRfzEpoOQjGxd
 0A5aXIwP4iTOpVV+qRhCOEJEb3irJ2mRQLvQeRKZgASDlCgcw/MOs97ZpAQjSTMzTRM4
 iJlK2RoZ8O7QJMO5/7+qKmNOFwi8tU6/y6zRAjGDWXa0gsJYXeV2Dv+HC00duQPnzwCn
 XgM2PuR8LHZQ+yydpGn4W+smVL6/raW3stgkxNat1SZNnmYvPzIhsvqeZVBEuZ+GbMqn
 /xmIYAJ6h1Sy+3rvUu/p1ueGRSlQjBkQ1rAw0mvkFTeQeCUMD/Gq2GqX1vD0qjtJuS6p
 OOyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796258820; x=1796863620;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yvwLqW0XPwD5aSYVanwW+0+KAzR4KlBDErbo/H2Fzwk=;
 b=Ah2Y514ciQFZ0b5q1p12R4io8m9md/X8UD0OELygl6KdXfjurG4WCbMXj2fK2JaWp0
 taRcNARvHEiCVbv2e6amE0JPOpjkG16q+Pn/iI9wSKNTdzSA6pFUmTi6XwhkD6nYfzaJ
 VRdg9gw7LwOTDT+foQMqVp7NZh7oiU4XWsz88f4chccNlLFwB+RtcFewCVfwik2NmX//
 D6JcjdK4R4P06umoi5tTjaEi2t8g3retnxnbFkoWgLGCwAqwcTrveqokKW4H9oChyJ0D
 Mq/SSQNQERe6tANjwdGSMvsj4KPgXinua9EpNxq6LVro72rOAWZbadlnYVW7RiJUZTEv
 PcCg==
X-Forwarded-Encrypted: i=1;
 AL+hErHYPloO97QmaxocO7y6t3nyJcXiDkJN+pR8Bc/ihqTa7L6FIhlQmr8QkuST3jY5S5N3r5K+Ors757tO@nongnu.org
X-Gm-Message-State: APuU4Z/2NyY3VGAEY1ZjFe8KJWjilPsfWTDygto4DBWHs4/im4ZKLYLv
 mqOWJyUthrMFWl/TuVE+oUN4KWeQdoMEscp83M1yFr+WeOrIbZbwu8PtOAxDwHYNQMs=
X-Gm-Gg: AZFdTZdqhjCRK84sTJFr2COozPMSDfp4xgNMrpNeeo+UOgzvFdwBuS87Uim6sCmvnSx
 fEFAqQ43DTLcvjjUJvZWHfaKU+NPrmETpMApGk3f4vwC7d9AqxzcGTnmqY2cCAuPpYVoEo92qBK
 PiKEnMlB2YPwNEgOWyObc9hP3FBSlfalOJjY6d7x2cC+WKP++YxDiSy5zJ8k7tyND2RMkjZyn1H
 NKobCvvFjqyWgPlQ2+U3I7GZcfMvwTwFJ/n5l0n3gaECllc7kt5b7EhOJF1hPJL6+OoDQbRcKRR
 hINI1n3fzwtJo6kk/2Ft5adIW4e3KvFW289MA918B3wGoD3SdFuRdzy58QF+6JVhdBbsD5SvRnE
 qiASgz0kPwGgW46lWd+5LLKtwIyFDtBz+Z5wNiRWMKNXI6nimW/dSObcQBmNyWi0ShHaxRzTqG2
 TtgZqV+l19jFrz260CcZcINB58v40KznS/3McvpBXuyr7d7h22qfTnxLsxYtUsWRrj/AP5c9hmj
 8rfZNB4FoSIrXZsQpcyPJScxRQZ55OyjZ8JjkXrJwg2ihBWjpvJoMj9DCc/QwFL7bX01iqlfQUb
 ywdzkb7cLqKZQpGipkDPWj5lMs0LDcPhtK+dkrNHjSxDpMk9C7Nipilp+Tfr74Kit7NtgA==
X-Received: by 2002:a05:6a00:1c9c:b0:89f:1b32:29ba with SMTP id
 d2e1a72fcca58-8dccb2020d0mr325723b3a.13.1796258820345; 
 Wed, 02 Dec 2026 16:47:00 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87285c219sm22826068b3a.18.2026.12.02.16.46.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 16:46:59 -0800 (PST)
Message-ID: <7c5e0c0c-cef0-417a-8cef-4fb07d911d87@linaro.org>
Date: Wed, 2 Dec 2026 16:46:57 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 24/24] accel/tcg: Update TranslationBlock::cs_base
 description
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-s390x@nongnu.org, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261126233604.67722-1-philmd@oss.qualcomm.com>
 <20261126233604.67722-25-philmd@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261126233604.67722-25-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42d.google.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 15:36, Philippe Mathieu-Daudé wrote:
> Describe the current TranslationBlock::cs_base users.
> 
> Commits that introduced target use of cs_base:
>    arm:        a378206a205a target/arm: Move mode specific TB flags to tb->cs_base
>    hppa:       c301f34e798e target/hppa: Implement IASQ
>                ebd0e151149a target/hppa: Include priv level in user-only iaoq
>    microblaze: d7ecb757d199 target/microblaze: Ensure imm constant is always available
>    riscv:      55b490b58fbf target/riscv: Record misa_ext in TCGTBCPUState.cs_base
>                1c88ab9e77bd target/riscv: Use the tb->cs_base as the extend tb flags
>    s390x:      303c681a8f50 target/s390x: Implement EXECUTE via new TranslationBlock
>    sh4:        4bfa602bc222 target/sh4: Handle user-space atomics
>    sparc:      b453b70bd8e6 sparc fixes (first commit matching cs_base = env->npc)
>    xtensa:     5d630cef4f91 target/xtensa: rework zero overhead loops implementation
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   include/exec/translation-block.h | 15 +++++++++++----
>   1 file changed, 11 insertions(+), 4 deletions(-)

Maybe it's less effort to rename cs_base to flags2 and leave it be.


r~

