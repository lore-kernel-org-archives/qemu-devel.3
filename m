Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861F8606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=sm3hH17U;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CaO0DXFw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdI0w-0005nJ-NY; Mon, 14 Dec 2026 21:11:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdI0v-0005mm-JG
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:11:37 -0500
Received: from fhigh-b2-smtp.messagingengine.com ([202.12.124.153])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdI0t-0005ee-13
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:11:37 -0500
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 58AE57A0493
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:11:32 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 21:11:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797300692; x=1797387092; bh=tngX8loOsSd2mklSg8BEWjZsdBeUbUE6
 hCCqmOtRz0A=; b=sm3hH17Umsr+VmcVYSynHyDKoN4ifhs8ATNbQxH1jNBWcuBb
 X8WkyA4wu53ftPWqBhLnKHz3oe0Z9R2OngbPEmJA7d/FBjWhzPrszKmmX/nAW1MM
 xmzJuDr00cgcnmuL34EO+pnDQkOsqdjFB8kij+maVU85dFLQa0WwtSqKwGQOaDJC
 Ur6v/1YBQIqypOkGDA5E2zhjkB+UCFkRBvzaJt8ajVFlzwrvkbDGLO8X2oUZOaNg
 5wYBRZQqDSVljWlq+AtJ5tKiCyKbiddBVMqdW00AW5OmX6+K93dbtfC26GiELjxy
 M2IUkuI4o76Dp+G7rHsClrcufko55DFKlGuEPg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797300692; x=
 1797387092; bh=tngX8loOsSd2mklSg8BEWjZsdBeUbUE6hCCqmOtRz0A=; b=C
 aO0DXFwe2ao4OUa5oFKaZQhJELFZHR4BSi3IQvwhXlwoOLDS6B/q3HFSDSPlrL4l
 7r++Jj0kkuSo/vvYEVvhoFDyO83C+kkIissTGVaoABUK5z0CKfOyhWwGbIyYEO46
 +jGCtabfoI/o2AJbujHo+Dvfihx2gJaHhOQs5d02AvGKKcue31071fIGen51cTex
 Tmqab0osc8YjRTJ7f4aA8ClAysvdwt0jlFjmSO1o8bQtqbM689hp7dR9SEKfmtFM
 1fN0B91+EgTAPb/WGkO3RPGg3Ns9FyEp4Y1yYENZrSxyFQZYKxFB0Ow8gjDQ04L2
 4qQ4AASKF0ZYBX8NAHkBA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797300692; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:wplWD9QQIVxKYl+ToW9NPRVM/DFa2Ym73ujXbvQEYiMzp/J
 3NpPwzv5mtW7UJEzqByuTmEhOxmU9YUg/1oWmTIu/lmz3aWaSNyYH9V8nEEt+lYJ
 N57oNoBVpWpZd8wwkZpQjqN0qJo0TdZG+Owscea4YRO/DQe8UzwatBsHLLrmjOjI
 yr6uclFjGK/FUcRm1VNQB2AKoWxTSdmY7SbS7/Ii3Sn5ufHJunKXyZx5QWn8FCo/
 qOmMQjsG0pV6wYosd+I2DZsFtDTv5xZIxBxa38D12dkyDbUus1j8GmKArgkycPcD
 Xl2kckIDgQ4sNWJJuqOgAWXmcQpTZY6Uy+nWBFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:a8mrs/f/+nfd+FrRoI5a6lQB/64vvkkwxc1vG+062e4=:tngX8loOsSd2mklSg8BEWjZsdBeUbUE6hCCqmOtRz0A=;
X-ME-Sender: <xms:06Ega2wRWPinTkaYgyzK3yUlAra-w1j1ShH_9ZHrmFkK0w4npUWbWQ>
 <xme:06Ega8SQnwlKSvBV7wVrD1WLsRzJVo7dDWfJAALreej2YLIQYwgXxfKkJ-_Xn6ZJZ
 UpeuqWM_rLvnHw-wq_KajFBplnyBaZnbC5KXFz-Ko099o3CCPRBgixG>
X-ME-Received: <xmr:06Ega-9J7wmuiiA20uflCRzhTpPJ9AOJdMc_5M3yl1wdfQfvu0DbNaKLY4YCURj178EOnYMbkf1qzCmYuDukrzMoafI>
X-ME-Proxy-Cause: dmFkZTGQKXs3gYX5NVEL+8qOMOiPdKuSzUK5WvRHv1IC1L4MrjQfbkntp72RV0LYiqESdM
 Ts/xzMAfXWItABKZtwagxc60pd+B6c600fnJpzm2apWS9SPl/3wrDcTFw4AS96uDUpOHzO
 iuJnWVsZGnWtvIRqJ9GQNZYcWy3io7gClDpFCyitCo2AqCIHNcUpJwDEblS2gNJsm6fyfX
 4GsK7kmrWKTPeJOBkDJSDatQ7+lZTMTwvr+DsHy/3y5xRnYPi5IZOzcIaWnSiFwxsY9JnU
 aJMGuSsbdyhgRhHHftyhYMkIByfxxoTI2YhWM3g+H5uits1PapO8WZOvyQk1BOvDq4FDjR
 i5UoUUxrhEm2xxKv9MnFqzRSWK5g/vjjK2jy9+jrPJZflZgJuqhgRYiAGjtDRgmcQyxti+
 rn7hOcqFhA9qO6mcZKqKOPXtlDFqvdTA2UP12LP0Mbe9HjR2Sg+fKdbqHK4SE28Lw5jV7s
 DIj1oQZbM0VTUqGnkYvYsqrcdFNpN+JzCz5up9hGUIp0yi4wqqRC7hc8B3R1nnooCiWHOB
 JfO2ON6ArnI+o4G5zys7oi/co2wUAtxoQLlvnRsrCJ3eP9QZKbJu9XrLaaPE19azKASAkR
 UBMw1B/nvXjhiCrYKpCp++IpxyspiBoBwLEeimOcWJbY7CLrxDeDirh3LX6w
X-ME-Proxy: <xmx:06Ega6syW4IcrnaDOD0Ubntk53Yap74UlamsrsenFwwygY_Bcroo9Q>
 <xmx:06Ega2OFwfLF-WEiw2G6amtIoTu2itSx7Dg3qRpIzjUA9xK0t4Vz3g>
 <xmx:06Ega3idND7Arm35m0Jo4yK2fthxDxRU3t0XvDb9o58GrVwL27iqTg>
 <xmx:06Egaw6xnoMexjKZdyMopzVrnCS815BkDCXdoTgm6sqNhvvst0ywgQ>
 <xmx:1KEga61kZSs7m0tiyqITDM9wyPB3QKlFmgujupeuRAefSaLTW06o6pPC>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 21:11:28 -0500 (EST)
Message-ID: <38a9372ca89d4ffce1b2e51b90935fffa3b8d7f4.camel@alistair23.me>
Subject: Re: [PATCH v2 06/11] target/riscv: check excp_cause before using
 env->guest_phys_fault_addr
From: Alistair <alistair@alistair23.me>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, Palmer Dabbelt
 <palmer@dabbelt.com>
Date: Tue, 15 Dec 2026 12:11:26 +1000
In-Reply-To: <20261214162923.3653-7-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
 <20261214162923.3653-7-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.153;
 envelope-from=alistair@alistair23.me; helo=fhigh-b2-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-14 at 13:29 -0300, Daniel Henrique Barboza wrote:
> Gitlab 4955 [1] reports that htval/mtinval2 is being wrongly set in
> two
> cases:
>=20
> 1 - access fault raised during a G-stage page table read that hits a
> physical address with no memory;
>=20
> 2 - after setting htval/mtval2, traps that doesn't go in the tlb_fill
> path ends up retaining the old htval/mtinval2. E.g. an 'ebreak'.
>=20
> To fix (1) we could tinker with get_physical_address() and
> riscv_cpu_tlb_fill(), i.e. the two places where we're setting
> guest_phys_fault_addr, and try to not set the value when we're not
> sure
> we're going to use it.=C2=A0 This isn't trivial because at that point we
> don't know the exact fault we're going to throw. (2) can be fixed by
> going after the ebreak path and clearing guest_phys_fault_addr.
>=20
> We're going for a more easier and robust solution: set htval/mtinval2
> only for eligible exceptions: (INST/LOAD/STORE_AMO)_GUEST_FAULTs.=C2=A0
> For
> all other exceptions htval/mtinval2 are cleared, regardless of the
> current value we're storing in env->guest_phys_fault_addr.
>=20
> This fixes (1) because we're not setting htval for non-eligible
> faults
> and, as a bonus, we don't have to worry about address translation
> setting guest_addr when it shouldn't.=C2=A0 It also fixes (2) because
> paths
> that aren't clearing env->guest_phys_fault_addr never triggers a
> guest
> fault that sets htval.
>=20
> [1] https://gitlab.com/qemu-project/qemu/-/work_items/4955
>=20
> AI-used-for: tests
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4955
> Fixes: 36a18664bafc ("target/riscv: Implement second stage MMU")
> Signed-off-by: Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0target/riscv/tcg/cpu_helper.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 24 ++-
> =C2=A0tests/tcg/riscv64/system/meson.build=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 5 +
> =C2=A0.../riscv64/test-htval-zero-access-fault.S=C2=A0=C2=A0=C2=A0 | 143
> ++++++++++++++++++
> =C2=A03 files changed, 169 insertions(+), 3 deletions(-)
> =C2=A0create mode 100644 tests/tcg/riscv64/test-htval-zero-access-fault.S
>=20
> diff --git a/target/riscv/tcg/cpu_helper.c
> b/target/riscv/tcg/cpu_helper.c
> index 0689bb731e..091cff24ad 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -2146,6 +2146,24 @@ static void riscv_do_nmi(CPURISCVState *env,
> target_ulong cause, bool virt)
> =C2=A0=C2=A0=C2=A0=C2=A0 riscv_cpu_set_mode(env, PRV_M, false);
> =C2=A0}
> =C2=A0
> +static uint64_t get_guest_phys_fault_addr(CPURISCVState *env,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 bool async,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 uint32_t excp_cause)
> +{
> +=C2=A0=C2=A0=C2=A0 if (async) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return 0;
> +=C2=A0=C2=A0=C2=A0 }
> +
> +=C2=A0=C2=A0=C2=A0 switch (excp_cause) {
> +=C2=A0=C2=A0=C2=A0 case RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT:
> +=C2=A0=C2=A0=C2=A0 case RISCV_EXCP_STORE_GUEST_AMO_ACCESS_FAULT:
> +=C2=A0=C2=A0=C2=A0 case RISCV_EXCP_INST_GUEST_PAGE_FAULT:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return env->guest_phys_fault_=
addr;
> +=C2=A0=C2=A0=C2=A0 default:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return 0;
> +=C2=A0=C2=A0=C2=A0 }
> +}
> +
> =C2=A0/*
> =C2=A0 * Handle Traps
> =C2=A0 *
> @@ -2347,13 +2365,13 @@ void riscv_cpu_do_interrupt(CPUState *cs)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 env->priv);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 env->hstatus =3D set_field(env->hstatus, HSTATUS_S=
PV,
> true);
> =C2=A0
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 htval =3D env->guest_phys_fault_addr;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 htval =3D get_guest_phys_fault_addr(env, async,
> cause);
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 virt =3D false;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
} else {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 /* Trap into HS mode */
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 env->hstatus =3D set_field(env->hstatus, HSTATUS_S=
PV,
> false);
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 htval =3D env->guest_phys_fault_addr;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 htval =3D get_guest_phys_fault_addr(env, async,
> cause);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
}
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
env->hstatus =3D set_field(env->hstatus, HSTATUS_GVA,
> write_gva);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> @@ -2393,7 +2411,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 env->mstatus =3D set_field(env->mstatus, MSTATUS_G=
VA,
> 1);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
}
> =C2=A0
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mtval=
2 =3D env->guest_phys_fault_addr;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mtval=
2 =3D get_guest_phys_fault_addr(env, async, cause);
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
/* Trapping to M mode, virt is disabled */
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
virt =3D false;
> diff --git a/tests/tcg/riscv64/system/meson.build
> b/tests/tcg/riscv64/system/meson.build
> index 3eec2cc6d0..ecf518d279 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -191,6 +191,11 @@ tests +=3D {
> =C2=A0=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> =C2=A0=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> =C2=A0=C2=A0 },
> +
> +=C2=A0 'test-htval-zero-access-fault.S': {
> +=C2=A0=C2=A0=C2=A0 'cflags': cflags + ['-march=3Drv64gcvh'],
> +=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> +=C2=A0 },
> =C2=A0}
> =C2=A0
> =C2=A0if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-htval-zero-access-fault.S
> b/tests/tcg/riscv64/test-htval-zero-access-fault.S
> new file mode 100644
> index 0000000000..516eab2f3d
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-htval-zero-access-fault.S
> @@ -0,0 +1,143 @@
> +/*
> + * Test that htval/mtval2 are zero when a load access fault is
> raised
> + * because a G-stage page table read hits a physical address with no
> + * memory.=C2=A0 This is not a guest-page fault, so the CSRs must not
> + * carry a guest physical address.
> + *
> + * Reduced from the reproducer attached to
> + * https://gitlab.com/qemu-project/qemu/-/work_items/4955.
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its
> subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#define LOAD_ACCESS_FAULT=095
> +
> +#define mstatus_MPP_S=09=09(1 << 11)
> +#define hstatus_SPV=09=09(1 << 7)
> +#define hstatus_SPP=09=09(1 << 8)
> +
> +#define CSR_MTVAL2=09=090x34b
> +
> +/* No memory is mapped here in the virt machine. */
> +#define NOMEM=09=09=090x2000000000
> +
> +/* Start of RAM in the virt machine, see semihost.ld. */
> +#define RAM_BASE=09=090x80000000
> +
> +.option norvc
> +=09.text
> +=09.global _start
> +
> +_start:
> +=09lla=09t0, m_trap
> +=09csrw=09mtvec, t0
> +=09lla=09t0, hs_trap
> +=09csrw=09stvec, t0
> +
> +=09/* Allow S-mode access through PMP (NAPOT, RWX).=C2=A0 */
> +=09li=09t0, -1
> +=09csrw=09pmpaddr0, t0
> +=09li=09t0, 0x1f
> +=09csrw=09pmpcfg0, t0
> +
> +=09/*
> +=09 * G-stage root table (Sv39x4):
> +=09 * - entry 0 is a non-leaf PTE (V=3D1, R=3DW=3DX=3D0) pointing to a
> page
> +=09 *=C2=A0=C2=A0 with no memory.
> +=09 * - entry 2 identity maps the 1 GiB at RAM_BASE (our code)
> as a
> +=09 *=C2=A0=C2=A0 leaf with V, R, W, X, U, A, D set.
> +=09 */
> +=09lla=09t0, gstage_root_pt
> +=09li=09t1, ((NOMEM >> 12) << 10) | 1
> +=09sd=09t1, 0(t0)
> +=09li=09t1, ((RAM_BASE >> 12) << 10) | 0xdf
> +=09sd=09t1, 16(t0)
> +
> +=09srli=09t0, t0, 12
> +=09li=09t1, (8 << 60)
> +=09or=09t0, t0, t1
> +=09csrw=09hgatp, t0
> +=09hfence.gvma
> +
> +=09/* GVA =3D=3D GPA. */
> +=09csrw=09vsatp, zero
> +
> +=09/* Phase 0: the access fault is taken into M-mode. */
> +=09li=09s0, 0
> +=09csrw=09medeleg, zero
> +
> +enter_vs:
> +=09/* sret into VS-mode (SPV=3D1, SPP=3D1) */
> +=09li=09t0, hstatus_SPV | hstatus_SPP
> +=09csrs=09hstatus, t0
> +=09lla=09t0, vs_payload
> +=09csrw=09sepc, t0
> +=09sret
> +
> +vs_payload:
> +=09/*
> +=09 * The VS-stage is Bare, so the G-stage walk starts right
> away
> +=09 * and reads the PTE from NOMEM: load access fault.=C2=A0 Use a
> +=09 * non-zero GPA, otherwise a stale htval could not be told
> apart
> +=09 * from zero.
> +=09 */
> +=09li=09t0, 0x1000
> +=09ld=09t1, 0(t0)
> +=09j=09_fail
> +
> +m_trap:
> +=09csrr=09t0, mcause
> +=09li=09t1, LOAD_ACCESS_FAULT
> +=09bne=09t0, t1, _fail
> +=09csrr=09t0, CSR_MTVAL2
> +=09bnez=09t0, _fail
> +=09bnez=09s0, _fail
> +
> +=09/* Phase 1: delegate the access fault to HS-mode and try
> again. */
> +=09li=09s0, 1
> +=09li=09t0, (1 << LOAD_ACCESS_FAULT)
> +=09csrw=09medeleg, t0
> +=09j=09enter_vs
> +
> +hs_trap:
> +=09csrr=09t0, scause
> +=09li=09t1, LOAD_ACCESS_FAULT
> +=09bne=09t0, t1, _fail
> +=09csrr=09t0, htval
> +=09bnez=09t0, _fail
> +=09/* We must have gone through the M-mode phase first. */
> +=09beqz=09s0, _fail
> +
> +=09li=09a0, 0
> +=09j=09_exit
> +
> +_fail:
> +=09li=09a0, 1
> +
> +# Exit code in a0
> +_exit:
> +=09lla=09a1, semiargs
> +=09li=09t0, 0x20026=09# ADP_Stopped_ApplicationExit
> +=09sd=09t0, 0(a1)
> +=09sd=09a0, 8(a1)
> +=09li=09a0, 0x20=09# TARGET_SYS_EXIT_EXTENDED
> +
> +=09# Semihosting call sequence
> +=09.balign=0916
> +=09slli=09zero, zero, 0x1f
> +=09ebreak
> +=09srai=09zero, zero, 0x7
> +=09j=09.
> +
> +=09.data
> +
> +=09.balign=0916
> +semiargs:
> +=09.space=0916
> +
> +# Root G-stage page table (16 KiB aligned for Sv39x4)
> +.section .bss
> +=09.align 14
> +gstage_root_pt:
> +=09.space 16384

