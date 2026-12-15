Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33943606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=R2wWsQpD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KpSKt+eu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdISN-0005hN-OP; Mon, 14 Dec 2026 21:39:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdISK-0005h2-1j
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:39:56 -0500
Received: from fhigh-b4-smtp.messagingengine.com ([202.12.124.155])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdISH-0005U1-VZ
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:39:55 -0500
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfhigh.stl.internal (Postfix) with ESMTP id F226A7A0497
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:39:52 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 21:39:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797302392; x=1797388792; bh=OENZkADgnFsmMg7O8LHhhwPYa76wPZ3o
 Ei/xU4Y6UmI=; b=R2wWsQpDzi3aPS9U951OJkpkZRQZhum9qAssKtQLDx6qkihl
 yz16u7zEYUHDYHEI2k3Yg2An85i06pGBMcDD/na9JDsKOeAwO550aL0Cki52Zjx5
 EKiZ/FeM06Kg8JhhfmHjAlpJIAiJPItwJRY57hpeEW39R+kEk7UYItKBujmZSW+D
 mSgganoq7mg73j4Phz2ly6JMPX4kb+WDxNIHQEXPuiao+OdEenQ0OyCld6k93WzP
 bZ5wB+jchc/M2nDCMfLyBBT5CpIiKTv9VYpVSU5SpqLMKsKUxk6O+YpwtHUwPec3
 2gUU5iUhyzCWA1m3U2P+b3ka8Ph8ojlUQj30KQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797302392; x=
 1797388792; bh=OENZkADgnFsmMg7O8LHhhwPYa76wPZ3oEi/xU4Y6UmI=; b=K
 pSKt+eupOIuR8Y70Po/Tu1UjifgWK4YLp1GAX7PJy7kN/zcDHKsX1xDZuyuWqjuj
 4ld07kZeIMeUWhZgEq0GBHG9w95MZyWnQq5+28W5edAnH7gMZ34epHpoKLnFeqn4
 fPR9gypE//WPafDh1KpHPqOIZ/HJZM/eC6CpGC6lrlpOLxyciXDFR+tIS7894+Os
 NKlgilImVS6KvWv7qCEA/DEvQorkcp5J+BTagBHQPdcfJSaCF1UhhwmwdoTK3qFI
 C+v+qUYpjs6WX5dliePLveBMpS8eT8D+xSY3bq7NZWP//5FaIqoVdyFYnB6VdysU
 825K0wzLq8yDqnwsOJc0g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797302392; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:Yvy8yc87V7+auOfHx1HCyZbCiY6KhpokQPt/k27H0T7KBMe
 TUuLoUpTd0gR7H5SeSj5KWK8rX12SkqS1Dvv12Bgg3scmRuHutWGPKfOVhEdb1ck
 Ri6gB7fs+wrmwe2bYCyGc2fqzAVxaY7nWg00YbTwlo+5PmsX8+ZYd00EaLNMrqP+
 GM0Cx1bdq3nejREslTdOFdfY5XbQTYxfyxgivvBpUrg2sfsGZQd9ApEGdM26uMaa
 X6tPEry7IWXdCXAtSS9Ba55Ed0L/gYZzxfIyf8TxQzqgXlHrQCdue/DYb5LPe8BA
 3HCxgkVVK/Wcst4tS6tQ5uCPOMy7hP3SWcoD2kg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:4271m8v+QNzuD8ok3CB2E0VrqCJNNWRjSfbEsiVYXLs=:OENZkADgnFsmMg7O8LHhhwPYa76wPZ3oEi/xU4Y6UmI=;
X-ME-Sender: <xms:eKggazaLA-wT1oqWNAOghnai10LwE0o9IYhPorSydLOXwVfvu8CmWw>
 <xme:eKgga8bnRUsSRfA27fEP5644tnzCAJzY_FCtDyvrluupW2T7YzwO70l7z_63B6qa-
 hn-f6ccPe8cP2Hewa_YNigDEyiFEfAMaT1p14SpTo_UDun6dOZw9Gn1>
X-ME-Received: <xmr:eKgga8khxmGDSIi5Hb0EVMxxG_w2KNhjlGBC0qU5lYce0uuH4NQ0AdSpYqxcoHWqtkD5FarujBRgXdOIfdkOwn2o38A>
X-ME-Proxy-Cause: dmFkZTFDdkJWGjUEi/1x0tWpzSGK3g22Y4bR3qrln+ZJjfIVLFoSVunAkQ8+KD6EE1W0dY
 4hAyncZpFEY6WAThFOhQlQhElcPfRHFh2iYShToiwBByKAC1g6FD2bPmRTg/9F4QzVgSgX
 gMeiovaADkipd03V4txxYBzebBNHUgyFjGdyPgUZ+DG/YdiOcdd3+BzqTEC3+G348w7V0q
 cmI8acZVq9XRAVGcVW8fAocV3/Pxolyi1Y5epQ9eipYZa16Mvc6SUVHkK5vOZfO4MmltVF
 d7bNAZNI4inOBesaarDn5QM5cYv99y8+5pzBzjiq7ORQE+7p/Nm45h+k15FhE9Lu/HG9PP
 0aOusyssm4j0jVjytF+K9GxnA9A/bnYR2uT5AJI2sn0QPkh83TjItieNUPH7RSogm+v2l+
 MtxUY2MMYKMUsH3/De1jjFs2Kech6vTSFCNTv6qhxFlEzrmGYa30HLDB2RNOgoKkwa+rge
 Xvd7n9VRDb+S5lDmLnbtGAvTpRsIXSLiYWzXJ7g8fvio8wk0GJ6gzMGZ/SRHmxguDp/pSm
 7s8KgvvlH83kq8xQHY1HlAu+o32qHoDPlZfvOKPVRY7ajkbQTKVZRQjq5IA7P3y4FXQGtT
 ipfqB7q7/y8hIn4Ons3n+dN42sVbFKIxalh6S56+htnl6hnI59EyMX2Pagpw
X-ME-Proxy: <xmx:eKgga332uvctlUbmfvDI4cS9j-BJsHoLAp-tpInfQ80sa3ae6tVbQA>
 <xmx:eKgga82RDpisrOvmPXSD5AwcqDqbS-qZE5cVyCtMouFwCtB8eVcSAw>
 <xmx:eKgga5oi4jbWkt-rVY13qTpNYr6IyMT19eP2UbHGq8ZFR8vjyMViyw>
 <xmx:eKgga4jsdIIE3HY3PUGZ3HIQ4UOsCX_Pw-XtbjqcdjSGzuL03jSqhQ>
 <xmx:eKgga3-FM4Smh2rK_SdoVPbUzzSuOTr_KO0e8FIZRtblnfek0w-fEenL>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 21:39:49 -0500 (EST)
Message-ID: <b85aeee48626568321a20cd59f0ddde4de3e1837.camel@alistair23.me>
Subject: Re: [PATCH v2 11/11] target/riscv: accept zfh and zvfh for fli.h
From: Alistair <alistair@alistair23.me>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, Palmer Dabbelt
 <palmer@dabbelt.com>
Date: Tue, 15 Dec 2026 12:39:47 +1000
In-Reply-To: <20261214162923.3653-12-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
 <20261214162923.3653-12-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.155;
 envelope-from=alistair@alistair23.me; helo=fhigh-b4-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-14 at 13:29 -0300, Daniel Henrique Barboza wrote:
> The Unpriv Spec states, for fli.h:
>=20
> "If the Zfh or Zvfh extension is implemented, FLI.H performs the
> analogous operation (...)"
>=20
> So, in contrast with the rest of Zfa half precision instructions,
> fli.h
> can work with either zfh or zvfh.
>=20
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4684
> Fixes: a47842d16653 ("riscv: Add support for the Zfa extension")
> Signed-off-by: Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0target/riscv/tcg/insn_trans/trans_rvzfa.c.inc |=C2=A0 6 +-
> =C2=A0tests/tcg/riscv64/system/meson.build=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 5 ++
> =C2=A0tests/tcg/riscv64/test-fli.S=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 89
> +++++++++++++++++++
> =C2=A03 files changed, 99 insertions(+), 1 deletion(-)
> =C2=A0create mode 100644 tests/tcg/riscv64/test-fli.S
>=20
> diff --git a/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
> b/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
> index fd7e2daebf..dd66055ad4 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvzfa.c.inc
> @@ -131,7 +131,11 @@ static bool trans_fli_h(DisasContext *ctx,
> arg_fli_h *a)
> =C2=A0{
> =C2=A0=C2=A0=C2=A0=C2=A0 REQUIRE_FPU;
> =C2=A0=C2=A0=C2=A0=C2=A0 REQUIRE_ZFA(ctx);
> -=C2=A0=C2=A0=C2=A0 REQUIRE_ZFH(ctx);
> +
> +=C2=A0=C2=A0=C2=A0 /* For fli.h we can make it do with either zfh or zvf=
h.=C2=A0 */
> +=C2=A0=C2=A0=C2=A0 if (!ctx->cfg_ptr->ext_zfh && !ctx->cfg_ptr->ext_zvfh=
) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return false;
> +=C2=A0=C2=A0=C2=A0 }
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0 /* Values below are NaN-boxed to avoid a gen_nan=
box_h(). */
> =C2=A0=C2=A0=C2=A0=C2=A0 static const uint64_t fli_h_table[] =3D {
> diff --git a/tests/tcg/riscv64/system/meson.build
> b/tests/tcg/riscv64/system/meson.build
> index 4570708af4..00f7aa486c 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -221,6 +221,11 @@ tests +=3D {
> =C2=A0=C2=A0=C2=A0=C2=A0 'cflags': cflags + ['-march=3Drv64gcvh'],
> =C2=A0=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> =C2=A0=C2=A0 },
> +
> +=C2=A0 'test-fli.S': {
> +=C2=A0=C2=A0=C2=A0 'cflags': cflags + ['-march=3Drv64gc_zicsr_zfhmin'],
> +=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu',
> 'rv64,v=3Dtrue,zfa=3Dtrue,zvfh=3Dtrue,zfh=3Dfalse', qemu_args],
> +=C2=A0 },
> =C2=A0}
> =C2=A0
> =C2=A0if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-fli.S b/tests/tcg/riscv64/test-
> fli.S
> new file mode 100644
> index 0000000000..b362c7da98
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-fli.S
> @@ -0,0 +1,89 @@
> +/*
> + * fli.h with Zfa and Zvfh but not Zfh. zfa.adoc: "If the Zfh or
> + * Zvfh extension is implemented, FLI.H performs the analogous
> + * operation" (fli.h is listed under Zfa for Zfh or Zvfh).
> + *
> + * Exit codes:
> + *=C2=A0 1 =3D fli.h raised illegal instruction
> + *=C2=A0 2 =3D fli.h wrote the wrong value
> + *=C2=A0 0 =3D success
> + *
> + * Adapted from the attached testcase in:
> + * https://gitlab.com/qemu-project/qemu/-/work_items/4684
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
> +=09/* mstatus.FS =3D Initial */
> +=09li=09t0, 0x2000
> +=09csrs=09mstatus, t0
> +
> +=09li=09a5, 0
> +
> +=09/* fli.h fa0, 1.0 (rs1 =3D 16 selects 1.0) */
> +=09.insn r 0x53, 0, 0x7a, f10, x16, x1
> +
> +=09/* Zfhmin */
> +=09fmv.x.h a0, fa0
> +
> +=09/* binary16 1.0 */
> +=09li a1, 0x3c00
> +=09mv a2, a5
> +
> +=09bnez a2, 1f
> +
> +=09beq a0, a1, 1f
> +
> +=09li a2, 2
> +
> +1:=09slli a0, a2, 16
> +=09li t2, 0x5555
> +=09beqz a2, 2f
> +=09li t2, 0x3333
> +
> +2:=09or a0, a0, t2
> +=09li t1, 0x100000
> +=09sw a0, 0(t1)
> +
> +=09j=09_exit
> +
> +trap:
> +=09/* Record the trap and skip the instruction.=C2=A0 */
> +=09li a5, 1
> +=09csrr t1, mepc
> +=09addi t1, t1, 4
> +=09csrw mepc, t1
> +=09mret
> +
> +/*
> + * Exit code must be in a0 but the original testcase wrote it in
> + * a2. Copy it beforehand.
> + */
> +_exit:
> +=09mv=09a0, a2
> +=09lla=09a1, semiargs
> +=09li=09t0, 0x20026=09# ADP_Stopped_ApplicationExit
> +=09sd=09t0, 0(a1)
> +=09sd=09a0, 8(a1)
> +=09li=09a0, 0x20=09# TARGET_SYS_EXIT_EXTENDED
> +
> +=09# Semihosting call sequence
> +.balign=0916
> +=09slli=09zero, zero, 0x1f
> +=09ebreak
> +=09srai=09zero, zero, 0x7
> +=09j=09.
> +
> +=09.data
> +=09.balign=0916
> +semiargs:
> +=09.space=0916

