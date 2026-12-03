Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEF4606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JtapC4fg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEVM-0006qp-TS; Thu, 03 Dec 2026 16:38:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xZEVJ-0006qQ-90
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 16:38:13 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xZEVG-0004KU-6S
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 16:38:12 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-48e47347279so209190f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 13:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796333888; x=1796938688; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3A7wJarK8y3iUmn4z8Ji7Lt8Srqjk2/Y2IlCETPHrTk=;
 b=JtapC4fgAF593bddZ+45rsKkJduXwo2aVYTVEHkvVdAaIksG5dc3dxcPg25vpSsXs1
 XBYRNE7ghok9cOx3lIBDdVIQSU8PP+JxBjpZToK/r3JVmpbEDToVPhs9ILL5u6P40OAh
 7oxMiecmrKSdo/hiC29MfDNnQGVPg4h/FcWRZm7+Vm3mfNM3FniQNaYcQGi7a0soB1kr
 13+O1VWpG9pMsc4E07l353KU4Cm2p0jsqXbIzhredCo5lqCwYtBLk0hE468vj4Ywy7ss
 vx0UgtOPun1q54DcHAsj+lDGyJvBs/8FFHL159EwKTtG6jTa5faGz/+7TH4UGteJvomy
 cgQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796333888; x=1796938688;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3A7wJarK8y3iUmn4z8Ji7Lt8Srqjk2/Y2IlCETPHrTk=;
 b=m8KzFbTu/oey5D7YRumkwKOnAbbCny8lXoE4q8j3fLZyoTV+VelAkCiovEW3OR4bHX
 dkOFTKvuiD33VUvu+KH/ZTLH0Z7MmZR741mgRbN8FPoChEkf2dfHME18XzdCQAFz414E
 YCcZAl2Qycs0uqvCV/E8U9VqcruBxbUAvy8s9Vq2YFwyglXQBcPNO+ClHuN7dRI/hjLm
 4sDNSeu4e4jI0bjj1HZMLDwvEp3+0UNiOFYvCKN5Rj78HXw6afx+28fMBIALjRFCw4aO
 fvQmQWqCO8//XiuPWoW22RFTCt0aa8IEKlcVHYMFS+LK7POu7Rjj0fTm7Qm2JgIwclUS
 Au9A==
X-Gm-Message-State: APuU4Z8aArUZ2O4BB8rb5zy+Pgxm9jfDPb+NzJeEqKm0ARCjDVwZea+/
 7mkwRiNoqNgbtm6vDpUbpiVThE/0Zi+ALvb2LKAmbWvitqsSjMwlYR/R34cmrWssRi4=
X-Gm-Gg: AZFdTZed5bYU3KzBBI4+SNDLBJVBjf9q5XXOyWDBRPd14WXaJ0IiE88yE89GJjX38vQ
 GrSibT43Z+X8FWvWByt8g5MxaXWgVZ30qKgejroJtWt2VD4tsiyfJllKtQ/Gy2JMAVdiEESr8/5
 /ClH83p/CI2RSNh0GgWlSOJvygD0SkXf9rqg2VSMaIngxVv+VPxhwkPNQWXq+ROhVNF9qIzcdw7
 YanyJPkkd3fc3UKatCwyC8Lm4tpp2API8F5DHQ0kssyVuKkLGTPt00QjYcV3lAu2RZcLQMT9837
 x+ZanlQipB7qXQ3JcM1SFh/GGnMkMiqGjuVZ5GCz4vf3aLUJ4uzP+R54ByESKV5V8J6z/FDsRgU
 xSRLjl78HFpprTvmpg3mlutKl8zicUrRr3NQXjb8mnYZJmZWKfdb8Wcl76kR3kmMxk9j+6kHCwr
 bK4GGSP/FK4uEWGzmrfWZjt0Bzepp1Evh8r/twBsRS+zctKWaZWwTVsf7a6ePhd7xXVq684Yf7q
 YxVGXW6udSshJEQnd2lU/3x+T7XbCpE57RDiMA+mcAzviRVScfPLUX+irhWqSUnHhgVn7eRofHa
 VKQ/AXzB1o++2/gK7Tl+/AjTaA8w2A==
X-Received: by 2002:a05:6000:1a8f:b0:4aa:842f:5f78 with SMTP id
 ffacd0b85a97d-4d1ea4b3a15mr258372f8f.46.1796333887619; 
 Thu, 03 Dec 2026 13:38:07 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e27sm1325641f8f.21.2026.12.03.13.38.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 13:38:05 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 4907C5F8DE;
 Thu, 03 Dec 2026 21:38:04 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org,  qemu-arm@nongnu.org,  Peter Maydell
 <peter.maydell@linaro.org>,  Richard Henderson
 <richard.henderson@linaro.org>
Subject: Re: [PATCH] accel/tcg, target/arm: Close softmmu MTTCG cross-PE
 CMODX stale-TB races
In-Reply-To: <20261203174513.167750-1-boxzxd@gmail.com> (Xudong Zhang's
 message of "Fri, 4 Dec 2026 01:45:13 +0800")
References: <20261203174513.167750-1-boxzxd@gmail.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Thu, 03 Dec 2026 21:38:04 +0000
Message-ID: <87se0eyrib.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42f.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Xudong Zhang <boxzxd@gmail.com> writes:

> Close the softmmu MTTCG cross-PE concurrent modification and execution of
> instructions (CMODX) races required by the Arm Architecture Reference Man=
ual for
> A-profile architecture (Arm DDI 0487, =C2=A7B2.2.5 "Concurrent modificati=
on and
> execution of instructions" and =C2=A7B2.4.4 (Issue M.d =C2=A7B2.7.4) "Syn=
chronization and coherency issues
> between data and instruction accesses") across three coupled mechanisms w=
ithout
> altering guest-visible `CTR_EL0.DIC` live-migration ABI or introducing gl=
obal
> stop-the-world `tb_flush()` calls:
> 1. Defer `TLB_NOTDIRTY` clearing and re-invalidate TBs after RAM stores c=
ommit
>    in `accel/tcg/cputlb.c` (normal `do_st_*` and atomic RMW helpers), whi=
le
>    synchronizing `physical_memory_is_clean()` checks under `tlb.c.lock` in
>    `tlb_set_page_full()` and `tlb_set_dirty()`.
> 2. Protect newly translated code pages in `accel/tcg/tb-maint.c`
>    (`tb_lock_page0()` / `tb_lock_page1()`) **before** `setjmp_gen_code()`
>    reads guest instruction bytes, closing the fast-path-store vs. first-TB
>    translation race.
> 3. Extend `ic_ivau_write()` in `target/arm/helper.c` to softmmu under MTT=
CG
>    for AArch64 `IC_IVAU` and AArch32 `ICIMVAU`, closing both pre-protect
>    in-flight fast-path stores and direct-RAM `probe_access*()` writes (su=
ch as
>    SVE `ST1W`, `DC ZVA`, and MOPS) when followed by architectural `IC IVA=
U` /
>    `ICIMVAU`.
>
> Reproducer: https://gist.github.com/canxin121/34f26564c3667e2b250becdd0b5=
a331f
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5099
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---
>  accel/tcg/cputlb.c   | 156 ++++++++++++++++++++++++++++++++++---------
>  accel/tcg/tb-maint.c |  31 +++++++--
>  target/arm/helper.c  |  68 ++++++++++++++-----
>  3 files changed, 204 insertions(+), 51 deletions(-)

NACK - this is an AI generated slop patch and isn't a carefully
considered approach to the locking around TB code generation.

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

