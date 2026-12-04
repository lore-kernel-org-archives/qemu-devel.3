Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E22E606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lVBlRuBL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZZfd-0006Bs-94; Fri, 04 Dec 2026 15:14:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZZfc-0006BH-11
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 15:14:16 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xZZfa-0008Cf-2p
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 15:14:15 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cdece95eca4so663363a12.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 12:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796415252; x=1797020052; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=X8DRc6JzCaoSCML1/6MtJzTV7gw7YYN0jN3uRNneqfU=;
 b=lVBlRuBLxhwNEd030tmjiA8vSNIcfvXH1/mjO3vD0lYXzYaEIKAV+M6iuiuf4PUdsL
 w+LfoZDH8CgcR0+SGhKdCmgwNG2FwaG1F198d4FArHq8FlfRP/Jwp5zitZnl5hiIUGkq
 0s0s4z2+MRcb2ARQieIHlQz2A1w6hiCi6awVYZjT+xMhjNy70yibi9h17O6kRceSYrsI
 9UDQ++AkzpOwbKCR8fntDIxtTcKnZ6vRO+qrUOWnatqMZzJ6MQ84CU3byIZxUsnxEUjc
 ycQxHnkVNjXYgKpRX87TsiHEaYrkDDwZfcAb0Hq+9XCmAzjjJ7wjSEnWh5yWq5NPSiNa
 aPOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796415252; x=1797020052;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=X8DRc6JzCaoSCML1/6MtJzTV7gw7YYN0jN3uRNneqfU=;
 b=HUQRmYHZ3CjL658ch64LfClB4D64zeTUBnPZpqHA2DyUBdNC5yyZ4OlJGtldkLTspL
 mV/EMQIEzl6XdHy59t2dMju55349bSbw5PtWw5jZGzS6D5Er4U+LLnhbV+NNQqxtb3cP
 Pw+VXhz7AKtXqPSE1JqaoDN8H9fhN2we2Qi1PA1lfDLcJh4ELN2Al73N5R2e6UajDct8
 2cyRUCKjwOuQivPMgnerGpWvBD9cGYqMA1I3hYBa1h7KutEV2cfj7tScw9P7K3sSWfJH
 e8VHL8NRuhCNgmWABGmWisAMGGp/Um93wKffkoxScEkCrMCcO2Aj73c6IGbiBVTSObdS
 55iw==
X-Gm-Message-State: AB4q+uEpz5zlwUZIAYcVJJmSUDm/Fh0zJn/cPqK+AIaJRzuuQ3kt7ZdI
 f7KKjWdWCB7QiPoCYqiZp/XSNy23S8Lf/HwYGZzlFkriq5Yft5mvJFTyPZOOlcHA0axb3D/ZIlf
 KQBdB
X-Gm-Gg: AZFdTZeTdILroZ6gDZDFXbpSMrgQfdKIFClDgJlQW1v8ctnwuo8VQdxmMGGskSNO+jt
 XyHvU/bq7vb1xn9YYWGsuNEAsztOyzBAKKSayWdoSHUFA71NSBC23TqIIrQY8UbmI6kiUpJTkH9
 yQcrZMspNZdiszPEvkjYt9ykFZvuf2V+dnz6/FoPvucF763DUZHgq9NiRphvQ6R6GGWN/fgu+bP
 bjaKFxeOAIMh3cy5CD0GYghVabQuidpFmOWTLXB1AE5+j5FxE702g2NgRoi/ltOGFsPm5nht+l2
 aHhYJch0liCC7M4BLU+WUnjIuT6KmqRPvjXlM+RlyRNg4ZERblbsUgFsxG0IlTijy4BwLUdPlgx
 VpozlipxT1cy3Q1E63yH3ILXd3+9FmERhKsG2kyVkNvqNXe1iuRD7qm6PwJziiCB4HOObyIcee5
 J3lSkqBRHrEGDmWsfiG8nH9GAO4tfLZSamlVkNfpw538XRPtKXbDHiEEl4XtXea6LTsNuScnnSa
 gr48VL5UGIo5NJadi528VlkRUpaW6veoLjAx+nikGm1bWfYiwHAUPlHgzVBEi58ITXQIaJOfVjI
 W13miNKyPo8AHN3ldxn9mSPKsw3FmNg3OM8lNgIMUmvmC3Zc289LNphMY+7kkpifOKjrSA==
X-Received: by 2002:a17:90b:274b:b0:3b4:d22:85fa with SMTP id
 98e67ed59e1d1-3b5e0600e4dmr2537696a91.14.1796415251719; 
 Fri, 04 Dec 2026 12:14:11 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce123461206sm1974124a12.2.2026.12.04.12.14.11
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 12:14:11 -0800 (PST)
Message-ID: <dc9da5c8-e53a-485e-8f43-03a5d7ed4df6@linaro.org>
Date: Fri, 4 Dec 2026 12:14:09 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] target/arm: Implement Outer-Shareable Stage-2 IPA
 TLBI instructions
To: qemu-devel@nongnu.org
References: <20261204173325.2007500-1-boxzxd@gmail.com>
 <20261204173325.2007500-3-boxzxd@gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261204173325.2007500-3-boxzxd@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52b.google.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 09:33, Xudong Zhang wrote:
> Commit 575a94af3c11 ("target/arm: Move ARMMMUIdx_Stage2 to a real tlb
> mmu_idx") wired up the non-shareable and Inner-Shareable Stage-2 IPA
> TLBI instructions to invalidate ARMMMUIdx_Stage2 / ARMMMUIdx_Stage2_S,
> but left the four Outer-Shareable variants (TLBI IPAS2E1OS,
> TLBI IPAS2LE1OS, TLBI RIPAS2E1OS, and TLBI RIPAS2LE1OS, plus their nXS
> variants) as ARM_CP_NOP.
> 
> Wire them to tlbi_aa64_ipas2e1is_write and tlbi_aa64_ripas2e1is_write
> so Stage-2 SoftTLB entries are invalidated across all CPUs.
> 
> Fixes: 575a94af3c11 ("target/arm: Move ARMMMUIdx_Stage2 to a real tlb mmu_idx")
> Resolves:https://gitlab.com/qemu-project/qemu/-/issues/5093
> Signed-off-by: Xudong Zhang<boxzxd@gmail.com>
> ---
>   target/arm/tcg/tlb-insns.c | 12 ++++++++----
>   1 file changed, 8 insertions(+), 4 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

