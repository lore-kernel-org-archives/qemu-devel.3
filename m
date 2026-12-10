Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA4B606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=rNIpyr1x;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=N2A3eqxH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbVbC-00011y-8p; Wed, 09 Dec 2026 23:17:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbVb7-00011C-M1
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 23:17:38 -0500
Received: from fhigh-a5-smtp.messagingengine.com ([103.168.172.156])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbVb5-0000FL-Lm
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 23:17:37 -0500
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 1D4911400253
 for <qemu-devel@nongnu.org>; Wed,  9 Dec 2026 23:17:35 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 23:17:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796876255; x=1796962655; bh=xnYu5FfnXnExik849LFimDTYinZ4vud1
 DddC+cDtO4U=; b=rNIpyr1xZvF1cTREdHqeG3103iZ78DZwCcSTztpXqzZoWj4Y
 zDDfXECVBCeCacmUaF1DpytGy2HghG87nOk5H35krWwYiD64OP3zZLX4IZWD1u7X
 ltHdatt3eRX4YSPHMhShQf2/WB/N49BkOyisRU3dfc6m1A5Q69RNzJnrsRv9luY/
 SIwCQvX1oNSZyrhSfe9NaEJroWp735ArKNMpl5FOsNT6jAzSTRrLohvQ8vL20Mak
 l8vHsFfv7FEmhXyQzOzzxkCrkwuXsgcHQrmq/IHuyYMXCm2Xrpi+bHYq8EZArvRz
 NemsfBs7lOYo2LIoV39uDBH8Kc5fd0/iqJYSeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796876255; x=
 1796962655; bh=xnYu5FfnXnExik849LFimDTYinZ4vud1DddC+cDtO4U=; b=N
 2A3eqxHTNLOddb41p7qKF4Kba9o+VM+x5iBB43yBlBX+vKBt1hFgboqvGM+vxDFN
 sBx+mop1ToxmC/Fkp/RVngG5+T/WDsXHgZpYO3XuhQtgzac8cEIWwWkVoVy4RrBL
 UaVoJpEv7TpyWx2DmWqvqsK0TzOfg2bWFFUL/0NhHkXWwZsckRbSI7etUZnmGq6V
 qcR4M/EVMj4l/eX4ND+JMNsb1V1KLve+qhS1vWHagFmImOLHebgkKlJP/NM7hK4p
 NbWKExoeV2yeLF5GwH/XKL8wbVKr4Pu+Th+wfoto0kDQoLk4tiiCcY/DZwmcmJBO
 so4DO4bZ9KNmOij66o6oQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796876255; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:VMNrYrkeAVy7zRCdv23wU2MCO5ELEghLTKxFRQNYZYmbMeU
 KikJHOro3yGeHepHncC3YcTojIl8Bb0uWWcKoK9Xw+35DkfQQjKIFiyvtKsV1YOY
 RkN/tkJ6Bgd8yEKEPw36Hl0yqMgdXJBDuzzOTq41BTy2dKDebe86x49qOR/6j+TR
 Ux6kFKPISMuG/y0H/lHZFZmF40xYJf/md6x0R3I88iGgLc0OQiT1nAIYxu6X/bzI
 GJfKGhYo86UrZl6BQnJSx5jgr6XcU1+QHL+9Ffwz+RMkj6J7wVe3xFXfkicx3PSc
 DccqVAQZDVrQQmcxzn0ZdzYF7WfLgZiJqlruI5g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:915z8OA0jAbLC13uky3QA0D9By0h4nhuLFhRDoWWK54=:xnYu5FfnXnExik849LFimDTYinZ4vud1DddC+cDtO4U=;
X-ME-Sender: <xms:3icaaziI6r_A17WbBfceFjQG_M4DmwmbBoqJNn3aLe-9HXgxp4bBPw>
 <xme:3icaa6BtxwWgH_euf847PfZG5blpU1T4yl-97MAP_EzsdfiJnRGI8VRgDHReVCgxA
 HnSMjxEz2F0SCNvxldj9YDbckNwbbS4xKZhCGCh8flN4cK90n0NKClc>
X-ME-Received: <xmr:3icaa5v7JZrjd6ufysVBI6pSTsohZKJUlbGUJpZIwqPYoEuTNLHGXMIXrx9vdoNbqIrdSecXl-eqK0d2JHOR1OXW9Nk>
X-ME-Proxy-Cause: dmFkZTFBhjcABh4RCncnKtb2VDUn0zqmIiEUCm8GFze8PbSf3B9eOlaB8m6QcHwmsEjtFV
 tyS5i3mt0cSey0JtRBHMDT1sLXoULsnR2iG8iXNxw8BEbf36STSUjdRW5RN5VKMrYCoY5f
 AMbQRq4gAmAJFTszjLBKfOjfvYbqjMtx2dRkuyHsoeMhsxROQik+7V8jU0KUPyvdWwVyre
 NNiMGnrFAjfqYeejMHjhKeMv70yyKFvGVOYa8+Ty/BidVp18+FZAa79aoqRVQvbzczSTD/
 AZes8BCdbJGlyXICwnOTG4yXHvM2BbejcFroLYRi0y8mhRabEc1i/obOLzrEHwIO34A6bI
 gkqhkNIVt8+BDQjs168THCinAxSoIXYplm7ddfuqgRR/vxiG5pGy71v98BgtYFfET4tRkW
 YyUNr58xhrncI0273G2HceG/lfzhkfGiiT2oGoFEW3MRnLnAkkqQZn2Ucc0cPl7ksF/veZ
 aO8u/oenoi1oCseCvv+fgMEhQE9nH1/4gdrTRaiTWrQnim6lzU0ydH5cC9hRYbUY96HOhl
 03Vvt6Sd1lapV71NFLXIeh+g4tEb9vh24mHatcKYe+YnMTNpXSp/1bxZaGT4eP7lxoXFWt
 Jkw7w4qqb+KaDUW+9eJpycWYDxikix04OyCff0lhPgmHHRW+DQTmo9KQxBqA
X-ME-Proxy: <xmx:3icaa-dg1f_O9IEUj81RnZdoQ6P_V2DfAyrgCgpwfy4I4bzld88nDA>
 <xmx:3icaa-8coczetOqoFaIm9o52pU9RTZNyzy4cSZIDu0TMO1gTLptkzA>
 <xmx:3icaaxTsnwH5W66r60LVs4TnCrnJUue14ud3l-6wQZo_KUpMn-ZMdQ>
 <xmx:3icaa3pRv-AZEcAaWxXxfgnf3F_2ZGsgZnX9ClJsBnkQQvCz8fxN_w>
 <xmx:3ycaa1H0uLp8W3Q83Wi5mHCkHZ5XdoP2Isl3gUPfOs-EBeepGECbQNKV>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 23:17:32 -0500 (EST)
Message-ID: <ce5f333a4ce6ffef08e68ab212dd5ddbed04cd49.camel@alistair23.me>
Subject: Re: [PATCH 04/12] target/riscv/tcg/pmp.c: mask WARL zero bits in
 pmpaddr_csr_write()
From: Alistair <alistair@alistair23.me>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, Palmer Dabbelt
 <palmer@dabbelt.com>
Date: Thu, 10 Dec 2026 14:17:30 +1000
In-Reply-To: <20261210000118.1212-5-daniel.barboza@oss.qualcomm.com>
References: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
 <20261210000118.1212-5-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=103.168.172.156;
 envelope-from=alistair@alistair23.me; helo=fhigh-a5-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-09 at 21:01 -0300, Daniel Henrique Barboza wrote:
> We're not ignoring the WARL zero bits 63:54 from PMPADDR registers.
> Filter them out right at the start of the function to avoid using
> these
> bits in the address calculation algorithm later on.
>=20
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4965
> Fixes: 65c5b75c38b3 ("RISC-V Physical Memory Protection")
> Signed-off-by: Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com>
> ---
> =C2=A0target/riscv/tcg/pmp.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 18 =
+++++-
> =C2=A0tests/tcg/riscv64/system/meson.build=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 5 ++
> =C2=A0tests/tcg/riscv64/test-pmpaddr-reserved.S | 72
> +++++++++++++++++++++++
> =C2=A03 files changed, 94 insertions(+), 1 deletion(-)
> =C2=A0create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S
>=20
> diff --git a/target/riscv/tcg/pmp.c b/target/riscv/tcg/pmp.c
> index cdcdea64d8..b41ba9cc35 100644
> --- a/target/riscv/tcg/pmp.c
> +++ b/target/riscv/tcg/pmp.c
> @@ -599,10 +599,26 @@ target_ulong pmpcfg_csr_read(CPURISCVState
> *env, uint32_t reg_index)
> =C2=A0void pmpaddr_csr_write(CPURISCVState *env, uint32_t addr_index,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target_u=
long val)
> =C2=A0{
> -=C2=A0=C2=A0=C2=A0 trace_pmpaddr_csr_write(env->mhartid, addr_index, val=
);

I do feel like we should trace the original value that is actually
written

Alistair

> =C2=A0=C2=A0=C2=A0=C2=A0 bool is_next_cfg_tor =3D false;
> =C2=A0=C2=A0=C2=A0=C2=A0 uint8_t pmp_regions =3D riscv_cpu_cfg(env)->pmp_=
regions;
> =C2=A0
> +=C2=A0=C2=A0=C2=A0=C2=A0 /*
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * For RV64, bits 54-63 of the address reg=
isters
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * PMPAADDR(0-63) is a WARL zero field (pr=
iv spec,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * section "Physical Memory Protection CSR=
s").
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 *
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * Similar to what we're doing in pmpaddr_=
csr_read() we need to
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * check for TARGET_RISCV64 to avoid compi=
ler warnings with
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * the target_ulong 'val' being a 32 bit v=
ariable.
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> +#ifdef TARGET_RISCV64
> +=C2=A0=C2=A0=C2=A0 if (riscv_cpu_mxl(env) =3D=3D MXL_RV64) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 val &=3D PMPADDR_RV64_RWMASK;
> +=C2=A0=C2=A0=C2=A0 }
> +#endif
> +
> +=C2=A0=C2=A0=C2=A0 trace_pmpaddr_csr_write(env->mhartid, addr_index, val=
);
> +
> =C2=A0=C2=A0=C2=A0=C2=A0 if (addr_index < pmp_regions) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (env->pmp_state.pmp[a=
ddr_index].addr_reg =3D=3D val) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
/* no change */
> diff --git a/tests/tcg/riscv64/system/meson.build
> b/tests/tcg/riscv64/system/meson.build
> index 44b6994281..3eec2cc6d0 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -186,6 +186,11 @@ tests +=3D {
> =C2=A0=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> =C2=A0=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> =C2=A0=C2=A0 },
> +
> +=C2=A0 'test-pmpaddr-reserved.S': {
> +=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> +=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> +=C2=A0 },
> =C2=A0}
> =C2=A0
> =C2=A0if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-pmpaddr-reserved.S
> b/tests/tcg/riscv64/test-pmpaddr-reserved.S
> new file mode 100644
> index 0000000000..d71ec95f4d
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-pmpaddr-reserved.S
> @@ -0,0 +1,72 @@
> +/*
> + * Test if reserved pmpaddr bits are zero on read and write.
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its
> subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +.option norvc
> +=09.text
> +=09.global _start
> +
> +_start:
> +=09lla=09t0, trap
> +=09csrw=09mtvec, t0
> +
> +=09la=09x8, dpage
> +
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* A=3DTOR, RWX */
> +=09li=09t0, 0x0f
> +=09csrw=09pmpcfg0, t0
> +=09srli=09x9, x8, 2
> +
> +=09/* Reserved bits [63:54].=C2=A0 */
> +=09li=09t0, 0xffc0000000000000
> +=09or=09x9, x9, t0
> +=09csrw=09pmpaddr0, x9
> +
> +=09csrr=09t1, pmpaddr0
> +=09and=09t1, t1, t0
> +=09bnez=09t1, _fail
> +
> +=09li=09a0, 0
> +=09j=09_exit
> +
> +_fail:
> +=09li=09a0, 1
> +=09j=09_exit
> +
> +trap:
> +=09# Any trap is a fail code 1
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
> +=09.balign=0964
> +cbo_step:
> +=09.word 0
> +buffer:
> +=09.fill 64, 1, 0xa5
> +
> +=09.balign=0916
> +semiargs:
> +=09.space=0916
> +
> +=09.p2align 12
> +dpage:
> +=09.fill 4096, 1, 0x5a

