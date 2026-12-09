Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DAA606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F6MfJ1SV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbGUQ-0002eq-PW; Wed, 09 Dec 2026 07:09:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbGUL-0002e9-3k
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:09:37 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbGUJ-0003Ap-IO
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 07:09:36 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so10772857b3.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 04:09:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818174; cv=none;
 d=google.com; s=arc-20260327;
 b=hhd9o3KqCseV7vtDGZBhsXC3ey6foMdXsyhrnm8iZ/Ql14SEmyVNR7wjQJS/GV6Rdn
 HOVkBF4p0pIdt+eLw42RjTNnp4xqB4vHY1LRtkZE/0PWmFBPiSzyEc5WIIXlomCHbZYz
 Pk2epHfSmFssxrTYnySA90g5rleHrm0iQOmawtY8O0DsVqsTqHuj+1cEuTZMu/Hx9L7Y
 wb8YEwsXP66Ik8dEY9oIj4XrkGbdMfhRWIDnts5EYAoRKsC/LAQ010c2Y3CCEpsg99mA
 K3utg5xuc98VvJt0arco0QhwGS70+9HwAkRABV3BN6PYqsOLWnOy9Hg1phll1wsd9vtz
 bWoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=rHacSGHOeUlm0EjA6cHPdN2W0KvTmKGQ0VeA9eIlWJE=;
 fh=x7Bcv+m8k5ns1PGimLTVCmBe6MbtQLvTw6a6SOgSXCs=;
 b=lpLrMa8U81p+ogH4pxxIiiV4JIarkl6tYmOPdo0AbMWV3U1EUD7bci51IJ0JCgwxca
 rls73BXjhjUW0CpU18ylfADPjhKCH0vcxDnPgECP11gvQFBxNv+kMHpAith3cCpx0RUW
 YNdo5kW4ms8FZP/O8eQIb1aIm3FRCm5Ch8NDD4q5ay/lRjvFCD61o3zxVgum5JhP4vak
 V1b96CENnH2n+XkRxczxO8grpkmS6XIQuZnUOOqPuVsm9EiwsjQDUGvCMXWyxwnmWnfn
 Ac5NcRI8WKAglmPhTqiMOZHJO1vTBHyvrfk/27OZOFEOjwFaWgaX0gKUs7RRlsh3iJ90
 k18Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796818174; x=1797422974; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rHacSGHOeUlm0EjA6cHPdN2W0KvTmKGQ0VeA9eIlWJE=;
 b=F6MfJ1SVQlR9BQqT+e1xN5NoDiQUh9U27tcsmRfCclVUEr00TVx+JMK/8tQYn93yTr
 iTcJQ4cem5s5jWG6fdtetAYHH9Uo1+4ALCbz1jomvDKbKGRQ+L3+hbSqyqhZRj98eZcR
 Q9+zb51PJgTte5D0P0ksDiSjm3swOTa8jS4I2XGy4Qt524/R2xd0mmWYKaRimlgG4OGL
 NgpJy0E1ejePegr4eG4JSHh7ZK2Q0v9eYUuulik3/C8nziPgMDazN0BycuzrhRZIm4Hy
 TAge2KkOqgiRV3U/ZdUxXSBrZDD2fj+sBPeUTLhG4NzNlfC+Rp/SzJZWUjYWOq33h53G
 jLOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796818174; x=1797422974;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rHacSGHOeUlm0EjA6cHPdN2W0KvTmKGQ0VeA9eIlWJE=;
 b=ZXAiZWJB2hiN5ZG9DXZ3Q7IvTC56zgjohk3LPlCBz5gUlFvR7maMZYraD9yiKfBwM8
 E55eU0Q/h2F6W0AZ66ty6SZKnC6D/rn0n2WxN1Esu82Hvx9H3nno+UWei/RuCxrSQYrx
 FgzrpLrrVJu41FE3VIIBZ0ZhqRgMy45neVn8YRclq7JBDqNV/XfRVO3ucFEebgw8AbKN
 YhVoqTUVPcBuOEqytbh2ysCjm/lDiON1Vrx/hcNP/8LgFHl1B0hZ1EJjjUDjl0iOq8e7
 YU2PYchOvcnEFmrjXeOo7XmfsugjTJ78kz21H/QijgRqiKHxIJsPWIFKWgGjt+tTKpT3
 RHUQ==
X-Gm-Message-State: APuU4Z+JkrDAXTPhl5R5YIw8CqTTiskXfzTy8M2QpZQh9mYjVllRLAvb
 p/N/ipzIuXR1BRVdxVIOmuIVE1z1dKte5RPt3iVGNkphuOriiMTBssR4RnwHqlDE3l2/kEBhpMN
 3Vkz+fL8epldNCqev70uUhNgAFWvboUIg4rIWMyia2A==
X-Gm-Gg: AZFdTZfD8zp3mjhJT55EKP8GYD3KhcWQFTWh5njc6HbDTgENyqUnpBqAzipZyJUKQuP
 YcokbDSvYaU3ncb+/M6OdLNMGjufE1xpyEw592fF2ZgGEU3+E7pSrEYtnZbnCC03FKVRQA34WwL
 WHrEBTDDdqT2hGzGfV9HQDVCIybNxKR8M8NfzeOaL9OymU0S040XH4olFM2PH0N2wOm0YhDVDG5
 rZEMH96Zx4v/37RrkoiyWE8Rj2OYQH3Mc5S0yzrQcjKb+NEKnjSYXF3z1/c6qf4skz5rMyAnM0U
 M8JbSQCBEpCMsEeG7ESZQBFz1Ru/7Zb7QsguE3/hDqNN4yjFA2DUKNNAs496NRMgz2aM4h4IqZz
 yAUZeMWJKGCBobzHxOLaIUKVYRAlGqgfxHxZa4JvOF040GD/GjthIzFROus/3mmhy1y/t2h1Q0Y
 NZ4U9222M5lRJUdoXRzBI/
X-Received: by 2002:a05:690c:e181:20b0:8b3:150b:43e1 with SMTP id
 00721157ae682-8b735a65059mr7187987b3.21.1796818174076; Wed, 09 Dec 2026
 04:09:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209020122.2241871-1-weizhang12138@126.com>
In-Reply-To: <20261209020122.2241871-1-weizhang12138@126.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 9 Dec 2026 12:09:22 +0000
X-Gm-Features: Aa3M54pPyGQJtPVbbCgKJQ88iMerUBAuLI88BXoL2M-v6G-jvSqTSPA_6jSBit0
Message-ID: <CAFEAcA-BHTKQ=ROcUELiPue=pXk0S77e56u9hvcFZX=1XOQsow@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Cancel PMU timer and deassert pmu_interrupt
 on CPU reset
To: Wei Zhang <weizhang12138@126.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112c.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 at 02:01, Wei Zhang <weizhang12138@126.com> wrote:
>
> During a per-CPU warm reset (such as PSCI CPU_OFF followed by CPU_ON),
> arm_cpu_reset_hold() zeroes c9_pmcr, c9_pminten, and c9_pmovsr, but
> leaves cpu->pmu_timer armed and cpu->pmu_interrupt asserted if a PMU
> counter overflow was active prior to reset. Because the GIC
> Redistributor is not reset across a single-PE warm reset, the
> level-sensitive PMU PPI (INTID 23) stays pending after reset with
> PMCR_EL0.E == 0 and PMOVSSET_EL0 == 0.
>
> Introduce arm_pmu_reset() to delete cpu->pmu_timer and update the PMU
> IRQ output under tcg_enabled(), and invoke it from arm_cpu_reset_hold().

You already posted a bunch of patches for these bugs a week ago.
Why repost them? If there's differences, these should be tagged
as "v2" patches with a summary of the differences.

Please read our docs on submitting patches.

-- PMM

