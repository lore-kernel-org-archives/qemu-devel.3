Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43956606A33C
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=og6xOxHv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XNCIWY1a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb5By-0004pw-Tu; Tue, 08 Dec 2026 19:05:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xb5Bd-0004kF-Ig
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 19:05:34 -0500
Received: from fout-a3-smtp.messagingengine.com ([103.168.172.146])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xb5Ba-0005P7-JR
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 19:05:32 -0500
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfout.phl.internal (Postfix) with ESMTP id 89162EC032B
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 19:05:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 19:05:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796774729; x=1796861129; bh=edphWWU8sL/xehnNHwFfJzFMt4CuBtbw
 X136G+LDB2Y=; b=og6xOxHvIka7u3KYHXNobeTXAcDt6mOOx1CWXAdJn4Wt9G07
 DMWwZSPLvkAwo9YKzJQFa1pIbe1SprAzQkVylWfh2aouLzSPUd+khGxNLCzZYZz8
 XdQtyHka6Vdq0gtxk+kXhXtbsgFIgTx6LgJFarHhYMRe9ySmT/GYezyzNYMlAUqu
 Y0KG+H3sRB8227ezubTGwqzoEDcJZ/U1XgQl+h8O4wKNQQEVSXLNHP6stYWZcqm6
 Y4+CZLmZLchsRJ5ESDBG59QLo5vE1p/APeT8FdU7O9Z1ZjDocoJy0D2u7o1DOz5q
 vnFqJ7KUe2Qyu2ozgC4D7ty4XZw30zm/0bjmoA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796774729; x=
 1796861129; bh=edphWWU8sL/xehnNHwFfJzFMt4CuBtbwX136G+LDB2Y=; b=X
 NCIWY1ao7dP+XtsJulggd7e5F0EjutxIUaTUkH/ffTd27KoN/m4x1eO4b+KTCpLX
 lEy4iegSSGJkMvsEhXe0GIJgvSolNcEBFiyr30x/QsUYpCmJ28Rnn4yIqO9ahSnZ
 SeY7Rt0Q0ASE/Zzxi3s0SbsBRD3ouZM+o2ird7AmA81gXrVVJWyN2xz4Kzjzv13e
 6PE0LgZm3twIVbuA7WqdLQYW0kFbHF345GDFXYiVuBemxPWtZJjehKnTn2qWk48E
 cSxyM/4GbyX6D59L2cjOhp6EuZgzybAPpglZieeJR+nhoyeHVE9V6jvU/kLXlopq
 OdzviWVGWKAlhnuk6aOqA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796774729; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:bgMVdHgg1vacctqRrnG+lidwndxA2NR3eMecUnBbOzjS0Ix
 LTVUbpVfgT94eVNfZ4pOwJ7P3SAmDdt27b+NnyPxGkyX4pJzuaLZxhZ2EOsLafay
 C0PZgUGK0KvIA7kA4u7sL+1CfZqfxbnvPvSNJsuqXI1FCHlxbk3d1QIMOiVNYFy+
 fkLPt3nRIEa3vsgSlrdgW/tQs+TEO0WJp19lxc2gcq+ukGmdTsay9j4rE6V48IWm
 +meDxKKWl0GTEkZMJwSiYcB3xuz1z4JN86uT1PXOqU8+nTyZHLe+Hi1JzQjFPKqc
 ISiaQQK4+Be11s6F4z6BWxkzPVJfzXYbLSQvQKA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:Mtz8CMkt88yFjXqWltx6Ey1fVPKhuSRZx3T4qcI4jTs=:edphWWU8sL/xehnNHwFfJzFMt4CuBtbwX136G+LDB2Y=;
X-ME-Sender: <xms:SZsYa2W3460QnVHSeWQkp-Nu-OeyeAOfmMCHHrpFT-JUlU2JIjCsQg>
 <xme:SZsYa6zkRwp1zzbTufGlne_VNESA6vQNSe4zUvfAaPQdih23GEwcu4lA3iFKZpOse
 f_1ZJtoaBPj6SEKxl1IpdouNkzandM-mFl_SJ6DmEL6AWvLF98buZf->
X-ME-Received: <xmr:SZsYa1-nGXgLelvtuBQER0AdcQxIPUrF3HTSWfUhH0rtEmd3sYgKOlrhCwwGzLIiDmcmer8HHD-Sd-48DA_CgRXq1nY>
X-ME-Proxy-Cause: dmFkZTF9yt59y0gEYsfSPI+R3Kyz0xjPG/4JKRQs1EywCP5B9yeMef8DPaLFdwedP9WyS8
 a8jFN7IXSqjvXg5b0QWghJwqZ+lWhDu+u+TWie5MYAqV7HUAF1PRsRO+1mvJcNSXJRP4aE
 MuEXje/poDseno4qGlnleMnIYIydiz1iWmum4Ej/AuenyqG5+JalZiCdu9mhjtL7k9ynAZ
 sNKYiAims1i0K+4mA5i60etPn9dEjJYrI1zSuMdcklE8G7+epFl51HSdsxuJSs3AWgwuLO
 QWj1m5A4K/CDsn2vVqAjDN5QXSDGiON8SHvsZCLbo3jCLY7IdDTV+Od3oqBU+RMku3qVBs
 cX33Hf0mhex++31UT2uZDmeEbMgGMy3Y1V8ZdpOuAUNllEcMXsNISFzlYtic5RZZGE1890
 pMnDCo64feliA2Yh88dMbd4u2qHb0vNgrleqJaexo3aoJJyabEAXj8Sj44k/aMc36Km01r
 PFNG1APgXVKahVuEVJk53iTc3B6tdwaB9m2ikmn8tRD4VuqqRs6+d8c5KA1qw4Jf05mcCp
 HDWuffZhLpfHiNr07R7Az3RiQDZktvXHtX3i2yLvXcAS+IVmoacZAQSkfK4kJpoDzr6bRW
 viXq6UbzGftbuvbR0iADH3hrO1NIoNx4GvLUHCLGPSQL9fMQnxEKHXXfPE0w
X-ME-Proxy: <xmx:SZsYa38jWD8ArSLTRiA_SC_5V9k7FOg7qzRZOzem7Q-VhjOAeNtBXw>
 <xmx:SZsYa8V6zfpMefW6ZKtCYIoGMyYu_OeYXf2njN_XeqrLxzliCHQBZg>
 <xmx:SZsYa8cWS2DafJ271jQZx8vZgMDDPXcWUclAQu9PT0yRm8FYInbgEg>
 <xmx:SZsYa9aXrtcGVNnvPyOY8_rO064I9OxzGSU84u0CTRSGrShGoywi8g>
 <xmx:SZsYa89trq08vxHEfAMGo8-ozmmS02c07v43bpwE762JPlPZMGSnNU0->
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 19:05:25 -0500 (EST)
Message-ID: <45b1addb39da61156cfff23970887c43acdefbae.camel@alistair23.me>
Subject: Re: [PATCH v2] target/riscv: fix exception PC for WFI
From: Alistair <alistair@alistair23.me>
To: fangyu.yu@linux.alibaba.com, palmer@dabbelt.com, liwei1518@gmail.com, 
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com, 
 chao.liu@processmission.com, philmd@oss.qualcomm.com
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, guoren@kernel.org
Date: Wed, 09 Dec 2026 10:05:18 +1000
In-Reply-To: <20261111141225.15652-1-fangyu.yu@linux.alibaba.com>
References: <20261111141225.15652-1-fangyu.yu@linux.alibaba.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=103.168.172.146;
 envelope-from=alistair@alistair23.me; helo=fout-a3-smtp.messagingengine.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-11-11 at 22:12 +0800, fangyu.yu@linux.alibaba.com wrote:
> From: Fangyu Yu <fangyu.yu@linux.alibaba.com>
>=20
> trans_wfi() advances env->pc before calling helper_wfi(), which may
> raise illegal or virtual-instruction exceptions through GETPC().
> With CF_PCREL, restoring the instruction PC uses env->pc's page base.
> If the next instruction is in a different page, the exception PC is
> restored one page too high. This affects both a WFI ending exactly at
> a page boundary and one crossing it.
>=20
> Keep env->pc pointing at WFI while helper_wfi() can raise an
> exception,
> and pass the instruction length to the helper. Advance env->pc only
> on
> the normal single-step or halt paths.
>=20
> Fixes: 356c13f94dbf ("target/riscv: Enable PC-relative translation")
> Signed-off-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
> Reviewed-by: GUO Ren (XuanTie) <guoren@kernel.org>
> Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
> ---
> Changes in v2:
> =C2=A0 - Rename helper_wfi()'s insn_len parameter to advance_pc, to
> clarify
> =C2=A0=C2=A0=C2=A0 that it is the amount env->pc advances on the normal p=
ath.
> =C2=A0 - Add a comment before gen_update_pc() explaining that env->pc is
> =C2=A0=C2=A0=C2=A0 deliberately left on the WFI until the exception check=
s pass, so
> =C2=A0=C2=A0=C2=A0 nobody advances the PC in the translator again by mist=
ake.
>=20
> Link to v1:
> =C2=A0
> https://lore.kernel.org/qemu-devel/20261109135633.64867-1-fangyu.yu@linux=
.alibaba.com/
> ---
> =C2=A0target/riscv/helper.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +-
> =C2=A0target/riscv/tcg/insn_trans/trans_privileged.c.inc | 10 ++++++++--
> =C2=A0target/riscv/tcg/op_helper.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 |=C2=A0 6 +++++-
> =C2=A03 files changed, 14 insertions(+), 4 deletions(-)
>=20
> diff --git a/target/riscv/helper.h b/target/riscv/helper.h
> index 1cffcad580..b36e3532aa 100644
> --- a/target/riscv/helper.h
> +++ b/target/riscv/helper.h
> @@ -135,7 +135,7 @@ DEF_HELPER_1(mret, tl, env)
> =C2=A0DEF_HELPER_1(dret, tl, env)
> =C2=A0DEF_HELPER_1(mnret, tl, env)
> =C2=A0DEF_HELPER_1(ctr_clear, void, env)
> -DEF_HELPER_1(wfi, void, env)
> +DEF_HELPER_2(wfi, void, env, i32)
> =C2=A0DEF_HELPER_1(wrs_nto, void, env)
> =C2=A0DEF_HELPER_1(tlb_flush, void, env)
> =C2=A0DEF_HELPER_1(tlb_flush_all, void, env)
> diff --git a/target/riscv/tcg/insn_trans/trans_privileged.c.inc
> b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
> index e22df6fbe7..bd1d8f276d 100644
> --- a/target/riscv/tcg/insn_trans/trans_privileged.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
> @@ -167,8 +167,14 @@ static bool trans_wfi(DisasContext *ctx, arg_wfi
> *a)
> =C2=A0{
> =C2=A0#ifndef CONFIG_USER_ONLY
> =C2=A0=C2=A0=C2=A0=C2=A0 decode_save_opc(ctx, 0);
> -=C2=A0=C2=A0=C2=A0 gen_update_pc(ctx, ctx->cur_insn_len);
> -=C2=A0=C2=A0=C2=A0 gen_helper_wfi(tcg_env);
> +=C2=A0=C2=A0=C2=A0 /*
> +=C2=A0=C2=A0=C2=A0=C2=A0 * Deliberately leave env->pc on the WFI: helper=
_wfi() may raise
> an
> +=C2=A0=C2=A0=C2=A0=C2=A0 * exception, and with CF_PCREL the exception PC=
 is restored
> from
> +=C2=A0=C2=A0=C2=A0=C2=A0 * env->pc's page base. The helper advances env-=
>pc itself only
> after
> +=C2=A0=C2=A0=C2=A0=C2=A0 * all exception checks pass.
> +=C2=A0=C2=A0=C2=A0=C2=A0 */
> +=C2=A0=C2=A0=C2=A0 gen_update_pc(ctx, 0);

Do we even need this call?

> +=C2=A0=C2=A0=C2=A0 gen_helper_wfi(tcg_env, tcg_constant_i32(ctx->cur_ins=
n_len));
> =C2=A0=C2=A0=C2=A0=C2=A0 ctx->base.is_jmp =3D DISAS_NORETURN;
> =C2=A0=C2=A0=C2=A0=C2=A0 return true;
> =C2=A0#else
> diff --git a/target/riscv/tcg/op_helper.c
> b/target/riscv/tcg/op_helper.c
> index f9c79fe6b9..aebf383ed5 100644
> --- a/target/riscv/tcg/op_helper.c
> +++ b/target/riscv/tcg/op_helper.c
> @@ -625,7 +625,7 @@ void HELPER(ctr_clear)(CPURISCVState *env)
> =C2=A0=C2=A0=C2=A0=C2=A0 riscv_ctr_clear(env);
> =C2=A0}
> =C2=A0
> -void HELPER(wfi)(CPURISCVState *env)
> +void HELPER(wfi)(CPURISCVState *env, uint32_t advance_pc)
> =C2=A0{
> =C2=A0=C2=A0=C2=A0=C2=A0 CPUState *cs =3D env_cpu(env);
> =C2=A0=C2=A0=C2=A0=C2=A0 bool rvs =3D riscv_has_ext(env, RVS);
> @@ -639,6 +639,10 @@ void HELPER(wfi)(CPURISCVState *env)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 (prv_u || (prv_s && get_field(env->hstatus,
> HSTATUS_VTW)))) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 riscv_raise_exception(en=
v,
> RISCV_EXCP_VIRT_INSTRUCTION_FAULT, GETPC());
> =C2=A0=C2=A0=C2=A0=C2=A0 } else {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->pc +=3D advance_pc;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (env->xl =3D=3D MXL_RV32) =
{
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->=
pc =3D (int32_t)env->pc;

Why do we need to do this cast?

Alistair

> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (riscv_cpu_cfg(env)->=
ext_sdext && !env->debug_mode &&
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
(env->dcsr & DCSR_STEP)) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
return;

