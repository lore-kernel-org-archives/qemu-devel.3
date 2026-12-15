Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F49E606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=2Odc9HAy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aVQ0UTvs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdIOq-0004bJ-Qj; Mon, 14 Dec 2026 21:36:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdIOa-0004ZA-Hg
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:36:06 -0500
Received: from fout-b1-smtp.messagingengine.com ([202.12.124.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdIOX-0006Uq-FL
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:36:04 -0500
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfout.stl.internal (Postfix) with ESMTP id 3F0FB1D00115
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:35:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 21:35:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797302158; x=1797388558; bh=u1MjPc+L4i4FmIxPbRGnfRD+yeZC8gjZ
 kthRuM4Gt1o=; b=2Odc9HAygge8sqaicBZbnWHqAdGiZcuSQv7BC3mHxLg4QDJO
 pl+ZNpg9aiYQpemulMpe8DEnvJCeX6WJoYxZ0PNXtD1R5vk06wjJB3Xu9UHacsXI
 L6nErbCZ0MzsyrJcLtNnnRKK0RmGFR47+Gw8RR29ZYK8eDf7ymRpaCuSDZ+dDsg4
 XEGnb8OTR88lmOI2ISWzR3DLQcSoaY6OxGMKoKUSQM2hRRAt0qR6lHF+0JChYH9s
 x+FcK8cRx1qF165u1HJPjHNeWhPa9sWIaom7sSJXY8fvj65L9DI8LW4R/ib/w2yX
 Gzmvj5D3YLTy3wrbkv7nDc2gg9AkZ9Lc8EQQCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797302158; x=
 1797388558; bh=u1MjPc+L4i4FmIxPbRGnfRD+yeZC8gjZkthRuM4Gt1o=; b=a
 VQ0UTvsCB3cOxPO06VjbuQkwhSZPV52rwA2Wh2yAZwJi6sfqnquOfefmiSWAJejh
 kTLrQdz/lIyK8Bhh/xr06qd863pv6x7FTRb8/FkYb23C5w4n5k8LhOaB0n7i8vsx
 fFSo9tyZqzysEVbid+7qHhc6rvBBQ1XWs6X4nN/mAxgfL5IcSSMgY0wVfiTuC96C
 F6o5meilLbzUmN62UMs3MiNka5OCZcI+Ra6vmb0ssyL/Hy6ytbAK17A86z/ayhJS
 8VibqqzO1ezjKq/+8cpwtb6TUcQ6D/Mnhm5jwFWSFO/7qmrA3zFIHFU6/CrAdzGe
 NAbZSBsc95acxWK8GuSlw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797302158; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:FWZlh8UTlJxUUqgpSZqIW3ZvvapH9FTJ3LDn2+6N6I50P1r
 ut9/4ACBtRnL6jqQn3TABbIZdEUwp01xv/AHpxM2S2ooj8TNeYcqJ2Rx+kDYFWgR
 QXPiCbH6odyZTyhJ1/wXShKR6EEmr53uep/clk98nbgIZsSvOHV/YmMje+OkQIL0
 rZJWhOn2SkagxRW/OyyqWV9IvLtecMS12ThIWxhBU6QK/QWsQ3K59aHUSKDyi985
 gUy6wWX2Hq4ne0DrexkNbraibZEJbdKwfL5AbLi6QLsnsxvqxXvi3ubnNQSvXiIx
 XSH56WZ7hcw9w4eVWv9+mwaOgckeiDhfBHSjtyw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:vTWyCdb6/n6Xlqc5OJ2T3ucZ5pxLJDxLXgUuFS8jgOs=:u1MjPc+L4i4FmIxPbRGnfRD+yeZC8gjZkthRuM4Gt1o=;
X-ME-Sender: <xms:jqcgaxo5xIZJwU67gaQaz0GBNP3B5iGpfm-hiKSUA0Ag3HW5E5OLKQ>
 <xme:jqcga9rJulHsc4L0YkMDaSqUccklj1Q5Dqkde-ZruCUpbNy1g16ZOiiTcy0lv5BVN
 xHRSHSK7EFsE86KRRVflTXpkAS6eYrVBabfEPOaaCGv5ss8GxrtGyQh>
X-ME-Received: <xmr:jqcga01cGOfJcYyq5zaVj-QNl47TavF88_fNhaMCpKb2fYH5wom84FXzpkLLRX22WHyQx8VHdmoJyTlS51RswuuwCaM>
X-ME-Proxy-Cause: dmFkZTEUW/7wIA0dT3/B0a5OPEhuKT+Xe48zUSN/HayMMgohQy+YHz0q9vKFU9Fl7Y2shG
 OiZ3b8ejNr7jkWH2D7HmXC8BTiITYYz9AHx/hMAES9i/OtoYHR9ESNXF6xRLP8Wy6SxC8l
 GawdJIgNyw+gX0wGgygn51TLmid9YhtJjcPQxSMcd4xPzMv50HBEbTdk2tiWtFm/ZCWDxF
 0V8D5OCWlGzOyxH2+itfjKKlAKdnYq5CrB00uqIdDk3Xjg+DNaYT3lJCuPZa6OeERY5Xh3
 7/wF9Lr8DfMBw4xGMX2Mg39lITbdKZGddpPbjVD4H1k7Xq5VKukcQVPbRbXIvKYUhMeDRM
 pjgf7w1FEmML8UP/M52RIMgzQiQ45TArShQbux4NPyktvbI4zOOrvJt+uluNg3L/FUFKiN
 Vrjl9P+6mvvxWkZsrdUoT7BCbUsCCEQxHeNL0M2B/elTBJGyIOUpe0Du/LnIjaZRzqCrL8
 zv/XRRcKBaGqWB3HOn+G1C9UafNMwIUA1YPmf++v3eDNanc3vATHIFRSBONJmwGblhQ5p9
 vvbaG+AehvG7XODVta3lgXbiPVjIk9KyeA/NhI7iW8CjXtS8xIi/yc2l6jTMTCjlZKJ+Q6
 frN4mi1Ad00iRgQMom7Ye7bXkuOO/tJCbVzIXksNO+UQUAm4YzpP4hJpyBtw
X-ME-Proxy: <xmx:jqcga7F4AAbxfFtUIhmxLeCiFXudg-UnB5Y6YqdFMndZBPmiITSmkg>
 <xmx:jqcga_G5kT7W-mtO2iYUJsLnNeX6tuyhAW2SyxRHeUR4teBeyxiV7A>
 <xmx:jqcga-6R-isv9h3MwcxnF1NTLAHFRUsNM-dLs0ERTvOMzf97riZ3Cg>
 <xmx:jqcga0zLUUvYpsp5v4sVf4glRMf9JuOkWhqfOn4-jORTjOBgkU6D0g>
 <xmx:jqcgawOa4XfATu0_S6tTaAkOOfjL6V8NVZIWqPgHw9C7oFfIoabUQozU>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 21:35:55 -0500 (EST)
Message-ID: <e82c94eb1da6fe1c4f1f7349f0100c5eb18f9437.camel@alistair23.me>
Subject: Re: [PATCH v2 09/11] target/riscv/tcg: do not change
 hstatus/htinval/htinst in VS-mode traps
From: Alistair <alistair@alistair23.me>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, Palmer Dabbelt
 <palmer@dabbelt.com>
Date: Tue, 15 Dec 2026 12:35:53 +1000
In-Reply-To: <20261214162923.3653-10-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
 <20261214162923.3653-10-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.144;
 envelope-from=alistair@alistair23.me; helo=fout-b1-smtp.messagingengine.com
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
> We can't change hstatus, htinval and htinst in VS-mode traps.=C2=A0 Gate
> all
> these changes using (!vsmode_exc).=C2=A0 There's also no need to clear
> write_gva in the vsmode_exc code path.
>=20
> The attached testcase for this issue [1] was a little too much this
> time.=C2=A0 Lots
> of macros, two trap entries in different modes and so on.=C2=A0 I decided
> to cave and
> asked Claude Code to reduce it.

Let's not commit advertisements for specific companies

>=20
> [1] https://gitlab.com/qemu-project/qemu/-/work_items/4951
>=20
> AI-used-for: tests
> Fixes: 3067553993ae ("target/riscv: Set htval and mtval2 on
> execptions")
> Fixes: 8e2aa21b0a0d ("target/riscv: Update [m|h]tinst CSR in
> riscv_cpu_do_interrupt()")
> Fixes: 86d0c457396b ("target/riscv: Fixup setting GVA")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4951
> Signed-off-by: Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com>
> ---
> =C2=A0target/riscv/tcg/cpu_helper.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 12 ++-
> =C2=A0tests/tcg/riscv64/system/meson.build=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0=C2=A0 5 +
> =C2=A0tests/tcg/riscv64/test-hs-csrs-vs-trap.S | 129
> +++++++++++++++++++++++
> =C2=A03 files changed, 142 insertions(+), 4 deletions(-)
> =C2=A0create mode 100644 tests/tcg/riscv64/test-hs-csrs-vs-trap.S
>=20
> diff --git a/target/riscv/tcg/cpu_helper.c
> b/target/riscv/tcg/cpu_helper.c
> index 0e9a6daba0..a3af5ecf4d 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -2362,7 +2362,6 @@ void riscv_cpu_do_interrupt(CPUState *cs)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 cause =3D=3D IRQ_VS_EXT)) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 cause =3D cause - 1;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 }
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 write_gva =3D false;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
} else if (env->virt_enabled) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 /* Trap into HS mode, from virt */
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 riscv_cpu_swap_hypervisor_regs(env);
> @@ -2378,7 +2377,6 @@ void riscv_cpu_do_interrupt(CPUState *cs)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 env->hstatus =3D set_field(env->hstatus, HSTATUS_S=
PV,
> false);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 htval =3D get_guest_phys_fault_addr(env, async,
> cause);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
}
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->=
hstatus =3D set_field(env->hstatus, HSTATUS_GVA,
> write_gva);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 s =3D env->mstatus;
> @@ -2393,10 +2391,16 @@ void riscv_cpu_do_interrupt(CPUState *cs)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->scause =3D cause | =
((target_ulong)async << (sxlen - 1));
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->sepc =3D env->pc;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->stval =3D tval;
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->htval =3D htval;
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->htinst =3D tinst;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->pc =3D (env->stvec =
>> 2 << 2) +
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ((async && (env->stvec & 3) =3D=3D 1) =
? cause * 4 :
> 0);
> +
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* A trap into VS-mode can't =
touch hstatus, htval and
> htinst.=C2=A0 */
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!vsmode_exc) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->=
htval =3D htval;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->=
htinst =3D tinst;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->=
hstatus =3D set_field(env->hstatus, HSTATUS_GVA,
> write_gva);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> +
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 riscv_cpu_set_mode(env, =
PRV_S, virt);
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 src =3D env->sepc;
> diff --git a/tests/tcg/riscv64/system/meson.build
> b/tests/tcg/riscv64/system/meson.build
> index c3b9d8a868..0ebd7d6fd3 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -211,6 +211,11 @@ tests +=3D {
> =C2=A0=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> =C2=A0=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> =C2=A0=C2=A0 },
> +
> +=C2=A0 'test-hs-csrs-vs-trap.S': {
> +=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> +=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> +=C2=A0 },
> =C2=A0}
> =C2=A0
> =C2=A0if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-hs-csrs-vs-trap.S
> b/tests/tcg/riscv64/test-hs-csrs-vs-trap.S
> new file mode 100644
> index 0000000000..66c0c0690f
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-hs-csrs-vs-trap.S
> @@ -0,0 +1,129 @@
> +/*
> + * Test that a trap taken into VS-mode does not modify hstatus.GVA,
> htval
> + * or htinst. These are HS-level state, written only by traps taken
> into
> + * HS-mode.
> + *
> + * A breakpoint is delegated to VS-mode via medeleg and hedeleg. The
> + * ecall from VS-mode (never delegated) brings us back to M-mode,
> where
> + * the three registers are checked against the values set up before.
> + *
> + * Reduced using Claude Code from the reproducer attached to
> + * https://gitlab.com/qemu-project/qemu/-/work_items/4951.

Same here.

Otherwise:

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its
> subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + *
> + */
> +
> +#define MSTATUS_MPP_S=C2=A0=C2=A0 (1 << 11)
> +#define MSTATUS_MPV=C2=A0=C2=A0=C2=A0=C2=A0 (1 << 39)
> +#define HSTATUS_GVA=C2=A0=C2=A0=C2=A0=C2=A0 (1 << 6)
> +#define CAUSE_BREAKPOINT 3
> +#define CAUSE_VS_ECALL=C2=A0 10
> +
> +#define HTVAL_VAL=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x45670
> +#define HTINST_VAL=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x3000
> +
> +#define CSR_HEDELEG=C2=A0=C2=A0=C2=A0=C2=A0 0x602
> +#define CSR_VSTVEC=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x205
> +
> +=09.option=09norvc
> +=09.text
> +=09.global=09_start
> +
> +_start:
> +=09/* Allow lower privilege modes to access all memory. */
> +=09li=09t0, -1
> +=09csrw=09pmpaddr0, t0
> +=09li=09t0, 0x1f=09/* NAPOT, RWX */
> +=09csrw=09pmpcfg0, t0
> +
> +=09lla=09t0, m_trap
> +=09csrw=09mtvec, t0
> +=09lla=09t0, vs_trap
> +=09csrw=09CSR_VSTVEC, t0
> +
> +=09/* Delegate breakpoints M -> HS (medeleg) and HS -> VS
> (hedeleg). */
> +=09li=09t0, 1 << CAUSE_BREAKPOINT
> +=09csrw=09medeleg, t0
> +=09csrw=09CSR_HEDELEG, t0
> +
> +=09/* Set up the state that must survive a trap into VS-mode.
> */
> +=09li=09t0, HTVAL_VAL
> +=09csrw=09htval, t0
> +=09li=09t0, HTINST_VAL
> +=09csrw=09htinst, t0
> +=09li=09t0, HSTATUS_GVA
> +=09csrs=09hstatus, t0
> +
> +=09/*
> +=09 * Save what htval/htinst read back, in case an
> implementation
> +=09 * does not hold the values as written.
> +=09 */
> +=09csrr=09s1, htval
> +=09csrr=09s2, htinst
> +
> +=09/* Sanity check: the setup itself must have worked. */
> +=09csrr=09t0, hstatus
> +=09andi=09t0, t0, HSTATUS_GVA
> +=09li=09a0, 1
> +=09beqz=09t0, _exit
> +
> +=09/* mret into VS-mode (MPP=3DS, MPV=3D1) at vs_code. */
> +=09li=09t0, MSTATUS_MPP_S | MSTATUS_MPV
> +=09csrs=09mstatus, t0
> +=09lla=09t0, vs_code
> +=09csrw=09mepc, t0
> +=09mret
> +
> +vs_code:
> +=09ebreak
> +=09/* Not reached: the breakpoint is taken into VS-mode. */
> +=09li=09a0, 2
> +=09j=09_exit
> +
> +vs_trap:
> +=09/* Trap taken into VS-mode. Go back to M-mode. */
> +=09ecall
> +=09j=09.
> +
> +m_trap:
> +=09csrr=09t0, mcause
> +=09li=09t1, CAUSE_VS_ECALL
> +=09li=09a0, 3=09=09/* not the ecall from vs_trap */
> +=09bne=09t0, t1, _exit
> +
> +=09csrr=09t0, hstatus
> +=09andi=09t0, t0, HSTATUS_GVA
> +=09li=09a0, 4=09=09/* hstatus.GVA was cleared */
> +=09beqz=09t0, _exit
> +
> +=09csrr=09t0, htval
> +=09li=09a0, 5=09=09/* htval was overwritten */
> +=09bne=09t0, s1, _exit
> +
> +=09csrr=09t0, htinst
> +=09li=09a0, 6=09=09/* htinst was overwritten */
> +=09bne=09t0, s2, _exit
> +
> +=09li=09a0, 0
> +
> +/* Exit code in a0. */
> +_exit:
> +=09lla=09a1, semiargs
> +=09li=09t0, 0x20026=09/* ADP_Stopped_ApplicationExit */
> +=09sd=09t0, 0(a1)
> +=09sd=09a0, 8(a1)
> +=09li=09a0, 0x20=09/* TARGET_SYS_EXIT_EXTENDED */
> +
> +=09/* Semihosting call sequence. */
> +=09.balign=0916
> +=09slli=09zero, zero, 0x1f
> +=09ebreak
> +=09srai=09zero, zero, 0x7
> +=09j=09.
> +
> +=09.data
> +=09.balign=0916
> +semiargs:
> +=09.space=0916

