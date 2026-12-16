Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732FC606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=zC8FzfrF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FeXhk1ab
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xddaS-0001Ej-PG; Tue, 15 Dec 2026 20:13:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xddaQ-0001EI-I3
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 20:13:42 -0500
Received: from fhigh-b1-smtp.messagingengine.com ([202.12.124.152])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xddaN-0001hC-2a
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 20:13:42 -0500
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 805D07A011C
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 20:13:37 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-03.internal (MEProxy); Tue, 15 Dec 2026 20:13:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797383617; x=1797470017; bh=gH1jLPOf56TLSdD14jRN/Yio1zDB0q+J
 HLWoaJ/BNss=; b=zC8FzfrFQYU0CzBca2OvL/0xkPeuPccEcZ5WrETutUf195xf
 2m2Y14ZM2Jr7zBtTvePrKGCLGn0MNd73NgQORokpKqX042y0T6XzGgZspOrwKfZf
 U/mTEeETQaiAz6v1TJwvFwtTf4tympUmlh08+m3Omc8TLBy/WV8jbYIVmGJ0Vbkj
 bYsyDzseJkc7K0qVxSLSJ1MRivFK7B+QhpNDDsHvBj75YD2LTd8xutxPz37Twrl+
 JyHxAWCxhzN3O9GKsbIhduD8pMmwAn9yRXMnFWxJzPlc0VxhLWQ1L3bYz/gswukr
 m9qYOcKOpBThS6yTFZDjwdJXw6RwCaZQ8IfQOA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797383617; x=
 1797470017; bh=gH1jLPOf56TLSdD14jRN/Yio1zDB0q+JHLWoaJ/BNss=; b=F
 eXhk1abJOXbTBA3VrUFIW7AJ2GfHav/3drS1JMgFrd7hg7pm1RcYyV66d7OBhIsC
 NuSDOOr4taaW+SRznkfpOT/YLJcsw7odAWlALicM3cPbZim89qeQLkYFnqw13z7v
 vWYEz5Xf/CCIZly8M6lxaZZSCZHVtxNNJahIiQR12gxbQDpDwu/lfhikhBP8g4qb
 /JvDqV9ulwgmgap0PA6BkLKuJ2gZ7QsFYwksdFgZrXWzo34YoBjqVM3haRxbr6eM
 hISa7WZ1KfZEt8e7MhqLK5OqYAzNzj5pTqjOam4xTwIc61SPn2jpbrV2xvssgW9H
 soKYbHm/AlufkoPvze8gw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797383617; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:G2TzFpU+J5pPHR/3hPUFNw9aLG3GCNlOrxjBDYkIQm9l5OX
 sZpI/lVcFR7deMjCn9bG6l1+SiUX5lO+RC7p+49vspcu0YM8bCs9JfmtI9WPTXF3
 rI7ALszY/sAgmzXEKqX5cceaTI8gPv/V3GLmlxOl4GzNtj6BvJ06wFqenSjlfDns
 24e6TSObtSq1MrH2uK/xrwzlf1mkTBgJou3sPZZh0fG41FLfr2jkBwJfAZD5aCia
 3hKjGrXkxkbDR9AYi2Qv7a0eOrd0NQQRzR1c7AsP9xoY/timO8zYcmLld5trQhBF
 bT6uV0PRRkEgQU5cVd8vrk5+71m82X6CSESFvsQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:U7gnfnRNvOBuesV3MngFEukex54X+gRlb1r0TAkwzbE=:gH1jLPOf56TLSdD14jRN/Yio1zDB0q+JHLWoaJ/BNss=;
X-ME-Sender: <xms:wOUha6FvzRW_kXA_F4KIo-mp8HiyhSpcUmPRhnnI5yZ4iuiMi-gwSQ>
 <xme:wOUhaxWlMTpw-z14gJDDpZ5XQkUC8QJEKGGIdOSOEz6kCIzkvLwV0Zt10H8Mz847p
 4iZPjN7-OFDgG1VOfidlHCur7lcZaA9X_vQ8XvQW6J5fjJ-Y6b-M8z00w>
X-ME-Received: <xmr:wOUha--QkFp8Ap-zywJdC7Ws8Z2Kt5tSUgHXhrY3RU9u-QE2-NoR2EIhZGJ9PiAbpBzkGSF9LpnKRo_V33nQ8QoV5vE>
X-ME-Proxy-Cause: dmFkZTE6QA8q5TebyNuUetfKcwvT7N2nK2jJwRCeAx53AGK8EiADDE+wT9GqJ8w8VV//9N
 rSJv5gw/OTSs7pnWZihKys0K6U1Y6mIWRwsh3+1wUr5p5RXsy3BFz69vi/aVRTdjZmy3oS
 xpXMsSRG5Nhyyn9kU8Vq5sFdiOwg7u5rZM5/w43XJTLQPbRZqhAY6UlvgUW11x7gLf6fUG
 9oa9N13Cbuq71c7BIyoTAuMGhVRZKjWTWm1A87qGfQymYH0u7/WSuabnK/jMl1wbx783MH
 UjKUv/ycFG1D0z+XhmMX3J2PuAnC24oANmLwwN6Oq7ciPjcQc8ryBuE+t6svKk9c1joQSi
 dTz2kH2I7RoY5N4SauKneCslmDFRhTB10nHwgY35grlcWa32rIaiwpNj/ffJBQUy64CQ1L
 i6gHebGt4QK6JHNAx+Xm5yGwHEIqU1tCSOtOF5s7epSR0Qave+pQis43hsyC5wmSG4TWQK
 jNUQYKHx/NR5r5K6KPTI7HStb3/QkZG+pRypP7Bnj3wz3M68m+POQN0BHq8qsDjvqFJbm9
 P/vh9YA1h469+MumaZPonky20S9rKrF+RDN/0BZcaxhb2keEZLhpFLSVRQ5aSftv3hyDi8
 MTMF5a+KkLy7ih+2UIe49REIoKYK4UYvZiyJufV9+lakNI2YgHEZuxrITTJA
X-ME-Proxy: <xmx:wOUha26AihKfJfZYg0Nytmy1FwFrS07l-uvGdpFYbe4086cSI1Y8pg>
 <xmx:wOUha_lEPqfFAaTGrCkiWh21lC0ZibUZdGPRsee3nwXy0_G3v_tBHg>
 <xmx:wOUhaxGafw3B6DN5GoPNOhDNr7uCGfpq0YII91yW3R7Sgc9NKlGGEA>
 <xmx:wOUha-8iuiCR-VMVlCAqTGEYOIMwNmAa9NE_zFo1mlq4M6ioVhb0dw>
 <xmx:weUha9nkoOIQ4bBBgBELrV14BRtqSpnh3iOgout4YWsCispUEMNe4-xX>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 20:13:33 -0500 (EST)
Message-ID: <a167e301555c91203b919d5b539bd1a583bbaa80.camel@alistair23.me>
Subject: Re: [PATCH v3] target/riscv: use gen_goto_tb for vsetvli
From: Alistair <alistair@alistair23.me>
To: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>, Alistair
 Francis <alistair.francis@wdc.com>, Weiwei Li <liwei1518@gmail.com>, Daniel
 Henrique Barboza	 <daniel.barboza@oss.qualcomm.com>, Liu Zhiwei
 <zhiwei_liu@linux.alibaba.com>,  Chao Liu <chao.liu@processmission.com>,
 Tao Tang <tangtao1634@phytium.com.cn>
Date: Wed, 16 Dec 2026 11:13:31 +1000
In-Reply-To: <20261111-research-vsetvli-direct-chain-20261104-v3-1-8d3a18474a68@gmail.com>
References: <20261111-research-vsetvli-direct-chain-20261104-v3-1-8d3a18474a68@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.152;
 envelope-from=alistair@alistair23.me; helo=fhigh-b1-smtp.messagingengine.com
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

On Wed, 2026-11-11 at 21:40 +0800, WX Chen wrote:
> This patch uses gen_goto_tb() to reduce the overhead of the
> unconditional lookup_and_goto_ptr() exit currently generated
> for vsetvli.
>=20
> When translating vsetvli, the immediate vtype provides information
> that can be used to optimize the exit generated by do_vsetvl().
>=20
> For the vsetvli forms optimized by this patch, the immediate vtype
> and
> existing state update flow determine the other relevant translation
> state.
> Only VL_EQ_VLMAX can vary with AVL. This patch therefore uses
> separate
> jump slots depending on whether the returned VL equals VLMAX,
> enabling direct TB linking after vsetvli.
>=20
> The register-vtype vsetvl instruction retains the existing lookup
> path, as its vtype is not known at translation time.
>=20
> The package benchmarks measure build time with the RISC-V cc1
> compiler running under QEMU,
> while the dedicated workload repeatedly executes two vsetvli
> instructions,
> alternating between VL =3D VLMAX and VL < VLMAX.
>=20
> benchmark result:
> Dedicated workload:
> > Workload | QEMU | Runs | Median (s) | Min=E2=80=93max (s) | Wall change=
 (s)
> > | Wall change | Wall / baseline |
> > --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
> > vsetvli-chain | baseline | 5 | 2.154520 | 2.145543=E2=80=932.173475 |
> > 0.000000 | 0.00% | 1.000x |
> > vsetvli-chain | candidate | 5 | 0.492811 | 0.489481=E2=80=930.499191 | =
-
> > 1.661710 | -77.13% | 0.229x |
>=20
> Perf of dedicated workload:
> > Workload | QEMU | Event | Samples | Symbol | Symbol samples |
> > Overhead |
> > --- | --- | --- | ---: | --- | ---: | ---: |
> > vsetvli-chain | baseline | cycles:u | 2151 | `helper_lookup_tb_ptr`
> > | 2007 | 93.58%|
> > vsetvli-chain | candidate | cycles:u | 482 | `helper_lookup_tb_ptr`
> > | 0 | 0.00% |
>=20
> Package build benchmark
> > Package | QEMU | Runs | Median wall (s) | Min=E2=80=93max (s) | Stddev =
(s)
> > | Wall change | Wall / baseline |
> > --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
> > lz4 | candidate | 3 | 79.506 | 79.000=E2=80=9380.063 | 0.532 | -1.25% |
> > 0.987x |
> > zlib | candidate | 3 | 45.474 | 45.426=E2=80=9345.476 | 0.028 | -0.44% =
|
> > 0.996x |
> > sqlite | candidate | 3 | 278.771 | 278.470=E2=80=93278.962 | 0.248 | -1=
.07%
> > | 0.989x |
>=20
> Signed-off-by: WX Chen <wxchen0913@gmail.com>

Thanks!

Applied to riscv-to-apply.next

Alistair

> ---
> v3:
> - Expand the commit message to explain the optimization rationale,
> =C2=A0 following feedback from Sashiko AI review.
> - Add a benchmark result.
> - No code changes.
> v2:
> The overall structure is quite the same as v1 except that v2
> considers the condition that QEMU forces
> `VL_EQ_VLMAX =3D false` when `maxsz < 8`, which reduces the number of
> `goto_tb` slots from two to one in
> some cases.
>=20
> For `vsetvli` with `rd !=3D x0 && rs1 =3D=3D x0`, v2 also uses a single
> `goto_tb` slot because the successor TB lookup key is fixed for a
> given
> source TB.
>=20
> Both changes follow Chao Liu's suggestions.
>=20
> v2 patch link:
> https://lore.kernel.org/qemu-devel/20261110-research-vsetvli-direct-chain=
-20261104-v2-1-8e65aadfb6aa@gmail.com/
> benchmark link: https://github.com/zhenbaii/qemu-riscv-bench
>=20
> To run the benchmark from the benchmark repository, pass the baseline
> and patched QEMU commit IDs to the vsetvli-v2 recipe:
>=20
> =C2=A0 ./reproduce.sh BASELINE_COMMIT PATCHED_COMMIT --recipe vsetvli-v2
> ---
> =C2=A0target/riscv/tcg/insn_trans/trans_rvv.c.inc | 30
> ++++++++++++++++++++++++-----
> =C2=A01 file changed, 25 insertions(+), 5 deletions(-)
>=20
> diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> index
> 7e1295f33e7d4b7a2ff26cbf428f6b5d9eb682ff..17e8eb5ecaede655b58b5bdc9f1
> 0ff9284efc5b6 100644
> --- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> +++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
> @@ -191,7 +191,8 @@ static bool require_noover(const int8_t dst,
> const int8_t dst_lmul,
> =C2=A0=C2=A0=C2=A0=C2=A0 return !is_overlapped(dst, dst_size, src, src_si=
ze);
> =C2=A0}
> =C2=A0
> -static bool do_vsetvl(DisasContext *s, int rd, int rs1, TCGv s2)
> +static bool do_vsetvl(DisasContext *s, int rd, int rs1, TCGv s2,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 uint32_t vtype, bool=
 vtype_is_imm)
> =C2=A0{
> =C2=A0=C2=A0=C2=A0=C2=A0 TCGv s1, dst;
> =C2=A0
> @@ -215,8 +216,27 @@ static bool do_vsetvl(DisasContext *s, int rd,
> int rs1, TCGv s2)
> =C2=A0=C2=A0=C2=A0=C2=A0 gen_set_gpr(s, rd, dst);
> =C2=A0=C2=A0=C2=A0=C2=A0 finalize_rvv_inst(s);
> =C2=A0
> -=C2=A0=C2=A0=C2=A0 gen_update_pc(s, s->cur_insn_len);
> -=C2=A0=C2=A0=C2=A0 lookup_and_goto_ptr(s);
> +=C2=A0=C2=A0=C2=A0 if (!vtype_is_imm || (rd =3D=3D 0 && rs1 =3D=3D 0)) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 gen_update_pc(s, s->cur_insn_=
len);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 lookup_and_goto_ptr(s);
> +=C2=A0=C2=A0=C2=A0 } else {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 uint32_t vsew =3D FIELD_EX32(=
vtype, VTYPE, VSEW);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 int8_t lmul =3D sextract32(FI=
ELD_EX32(vtype, VTYPE, VLMUL), 0,
> 3);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 uint32_t vlmax =3D vext_get_v=
lmax(s->cfg_ptr->vlenb, vsew,
> lmul);
> +
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (rs1 =3D=3D 0 || (vlmax <<=
 vsew) < 8) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 gen_g=
oto_tb(s, 0, s->cur_insn_len);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 } else {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 targe=
t_ulong pc_save =3D s->pc_save;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 TCGLa=
bel *not_vlmax =3D gen_new_label();
> +
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 tcg_g=
en_brcondi_tl(TCG_COND_NE, dst, vlmax, not_vlmax);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 gen_g=
oto_tb(s, 0, s->cur_insn_len);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 s->pc=
_save =3D pc_save;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 gen_s=
et_label(not_vlmax);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 gen_g=
oto_tb(s, 1, s->cur_insn_len);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> +=C2=A0=C2=A0=C2=A0 }
> =C2=A0=C2=A0=C2=A0=C2=A0 s->base.is_jmp =3D DISAS_NORETURN;
> =C2=A0=C2=A0=C2=A0=C2=A0 return true;
> =C2=A0}
> @@ -244,13 +264,13 @@ static bool do_vsetivli(DisasContext *s, int
> rd, TCGv s1, TCGv s2)
> =C2=A0static bool trans_vsetvl(DisasContext *s, arg_vsetvl *a)
> =C2=A0{
> =C2=A0=C2=A0=C2=A0=C2=A0 TCGv s2 =3D get_gpr(s, a->rs2, EXT_ZERO);
> -=C2=A0=C2=A0=C2=A0 return do_vsetvl(s, a->rd, a->rs1, s2);
> +=C2=A0=C2=A0=C2=A0 return do_vsetvl(s, a->rd, a->rs1, s2, 0, false);
> =C2=A0}
> =C2=A0
> =C2=A0static bool trans_vsetvli(DisasContext *s, arg_vsetvli *a)
> =C2=A0{
> =C2=A0=C2=A0=C2=A0=C2=A0 TCGv s2 =3D tcg_constant_tl(a->zimm);
> -=C2=A0=C2=A0=C2=A0 return do_vsetvl(s, a->rd, a->rs1, s2);
> +=C2=A0=C2=A0=C2=A0 return do_vsetvl(s, a->rd, a->rs1, s2, a->zimm, true)=
;
> =C2=A0}
> =C2=A0
> =C2=A0static bool trans_vsetivli(DisasContext *s, arg_vsetivli *a)
>=20
> ---
> base-commit: a3565937b39779d4e3704298095f566e7559ad53
> change-id: 20261104-research-vsetvli-direct-chain-20261104-
> 206bc2104ddb
>=20
> Best regards,

