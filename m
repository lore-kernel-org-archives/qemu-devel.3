Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536B1606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=13XCW7LS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LseDq5b6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdJoJ-0001wg-9W; Mon, 14 Dec 2026 23:06:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdJoB-0001uh-Ix
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:06:35 -0500
Received: from fout-b2-smtp.messagingengine.com ([202.12.124.145])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdJo9-0004J8-Gu
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:06:35 -0500
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
 by mailfout.stl.internal (Postfix) with ESMTP id 7E79A1D0014C
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 23:06:32 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-11.internal (MEProxy); Mon, 14 Dec 2026 23:06:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797307591; x=1797393991; bh=sMz+fkR1lZtWuYEnJWoVFt7+uDATV3Tv
 wAhtYMv6s/s=; b=13XCW7LS7R483LnP8Ro5Serw4viNQlsUFQMP1hGH30zj6och
 kXyuHO9/2CUDHWmhEkBRUc4JpszFL0r5PJhiPJahQD1VoJcr5yO44q7rf9Uw0dpt
 cvj9KtMBtTbBDEgLwNFKC224KLqjduWRPfoHY4BOEDSliQg0lqIeCoXBTGYdrWQ9
 HH8piFdfUdPaqdTfm/y/jySEITF2NwyuqKZEy7ORoPAYG0jJUA8Y2mxtWc8va4Ci
 VyEAFbZLY05prZLkQaFaFENPfL3G7/OBjUM3xvZt02oHhD4WXUYQxs7DCEnlOY77
 +FavCpCcY+icu0TfsSHmIBi9jTCU+B+x2544fw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797307591; x=
 1797393991; bh=sMz+fkR1lZtWuYEnJWoVFt7+uDATV3TvwAhtYMv6s/s=; b=L
 seDq5b6UJlQ5Bz2YPn1VxdMSy51dSR6TMUWOFQBbc4vt6QtYwju6O5ihit8cSlgC
 uGlqJ1ZvtLu70gtmHBDX41G0LruXfIq/437a3VdzDLpiT2y+47uGop3mTiYMljir
 WpH7/S6dZtAJRO6HlN4DYDswcYKEfItH4MsgFtT2EsCDjgdzLRIeNhRvynfKlW3M
 74z7/IHB6HXfZwyZkSCTq24B5LtcpgRVKm7F0g0w7iHr6plRclfFrPtq0qHM1Hkc
 t/sD6/ImYISW4TvmPSvZ3U5Fm9/NKuvICEUxUj4y2HY/oyYhOSLBYEz0N6MfSeWI
 decUirDmN36dBkEgqsGKw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797307591; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:jg4ZeQyd568eP9GyBiyY883kdaMn+V11II9AjPx+ZkcsNS9
 FQeq4Q5T8mEUITphudAYYQhpB/2Bkhhy3p7qzDnhCRdcr0+oEg310Z8bjbwe3O9o
 gD0utKgIg+SUl6Ws3LPrIibZ/zcg4JXPmXjNkSZq/grLdqoEjRQcWD8jmAi8ypxN
 Dard8gkj2BJTSMzYz4u9qJXB9q5d7f0+m5dREWNc2qGW4CWWXGV1AmfyS3m+MOl1
 3ucuq2wdJ6TOKzRmXRYahoc/Xqlx2kY/iKXz3AUkfYw2bM8eVRh2g3ySi2i8fywp
 X9xwqT9gk09s7Q/jHDFjtuUdL4AkEEclJXJPxhg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:JBi8gwtpWVhp+EC/e5N3qU4Ak0wwSj3E7jqM8M22Uyo=:sMz+fkR1lZtWuYEnJWoVFt7+uDATV3TvwAhtYMv6s/s=;
X-ME-Sender: <xms:x7wgaxvXOySnATVz5USta2jNdBOWuK_jYuV_54BUCmYcDU6cf5FfLQ>
 <xme:x7wga578BwPzFqVcpdQKBJOrwIb3Vc6rWOnMjLKW7cJmmsTzUXTPGT9onAXUtp4n9
 te2r3PHsPIJ0xWmZa6HFORXapHuLm1pUgenFuZJmijg-cF1Lwt6o3mi>
X-ME-Received: <xmr:x7wga12IL_EGIMIs7UpwoY5QICXd53mUFf-oyGhOODOsbZKvY5Q4p8rUr3tU1sewlGSF-AjXlnBeHrtfzsVNKsTVSYE>
X-ME-Proxy-Cause: dmFkZTFuChFP7vA+Xa2S0QQbYM49JuBKpNtIwMVXjQlOljx0+BZu+89pLctnOjSyJ2HSJA
 NjR5Sfz5scBD5vAVIzPK5ovrhi3JHX8BLlwksbXmrWTdTkMOXaqIoUsIsAYOJVzXAZRCys
 YR8D8coKJuoUvNEE4lA7UFY0yZrZVR3oo4bCMzDyV11d3Ge1U1+kw4LsLAnlvqS7xlSS0h
 9jxFauezsxo2dLrGi4WVczhP/IKYxv/7x94kmIf+F0GXsOi9KYDmoViaIx03nBKwZYxGDm
 +Mr1NHAB5LPfQzQ3Jp88QqAKZF2VnK+/19R1FmfrFvCgRyMIlQCNf/BffjM7Zs7iyKm2DV
 FNc5hZuWWz0ld4KUKHwZZSduPvg7Ad5/qV5EXutOc8ohD9FfLNEZeWcFEE6CNyA+d/vWIo
 /VaD9pGW+8Knuf+fkJPukyLIbHgGH99piftRxUfE0yBUAoj5+zR95/Q59rQ9FXW4XkpINx
 j8ZXgHl9pRyD+mKJL2+Km1sE2dk8tyk17aQxd1JzqCcSpMMWMGgRyscAtU+QxbpiewWYxL
 MFeWz2Vf9/yNkl6SvweE9m5meIXwPgTCkS7ApVcyCKeKCzqnpZHLuFprKumpJNShoO3m3C
 0kvzBD7bcmFdlVlorG/6PPiac6UK0BqOfDLE/E92IN1yU14XsMU6bwfwa7rg
X-ME-Proxy: <xmx:x7wga8gQJ_VPBXhEbagEdrEFCT4Vr7sQ8R82SS1dx_0wnuqBq3_-tg>
 <xmx:x7wga1pF-cNY6ammia2gnvDNGMkBEDOtpC7pTL5Flx_mnAB3PW_xsQ>
 <xmx:x7wga_My-7b3sdWSFwZ5QvMgoa8CznnbDGa86FpIh48bNwS0R9wZdw>
 <xmx:x7wgax0OamUZ9_6iCggQ_7UcAAUtWrpSpiU4EOyOAxqbeu1Wp70JKw>
 <xmx:x7wga0faiCKgzS1WmK__mmizBmS1xqT6RWxRSOVUaHnqLGhI6IFQcayZ>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 23:06:27 -0500 (EST)
Message-ID: <95a911013583689211a8d461b988b8131ef371e6.camel@alistair23.me>
Subject: Re: [PATCH v2] target/riscv: add SiFive S7-AD CPU profile
From: Alistair <alistair@alistair23.me>
To: Philippe =?ISO-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>, 
 Gary Zancanelli <gzancane@qti.qualcomm.com>, Pierrick Bouvier
 <pierrick.bouvier@oss.qualcomm.com>, 	qemu-devel@nongnu.org
Cc: "Fea.Wang" <fea.wang@sifive.com>, qemu-riscv@nongnu.org, Gary Zancanelli
 <quic_gzancane@quicinc.com>, Jay Chang <jay.chang@sifive.com>, Daniel
 Henrique Barboza <daniel.barboza@oss.qualcomm.com>, Frank Chang
 <frank.chang@sifive.com>, Jim Shu <jim.shu@sifive.com>, 
 brian.cain@oss.qualcomm.com, Mark Burton <mburton@qti.qualcomm.com>, Max
 Chou	 <max.chou@sifive.com>
Date: Tue, 15 Dec 2026 14:06:25 +1000
In-Reply-To: <2e5f3134-e55a-4f9a-a046-b2cfc5cf39fb@oss.qualcomm.com>
References: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
 <ae751facd905203b610202ed5d094126f2a52ec2.camel@alistair23.me>
 <2e5f3134-e55a-4f9a-a046-b2cfc5cf39fb@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.145;
 envelope-from=alistair@alistair23.me; helo=fout-b2-smtp.messagingengine.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-10 at 09:08 +0100, Philippe Mathieu-Daud=C3=A9 wrote:
> On 10/12/26 04:42, Alistair wrote:
> > On Wed, 2026-12-02 at 21:33 +0000, Pierrick Bouvier wrote:
> > > From: Gary Zancanelli <quic_gzancane@quicinc.com>
> > >=20
> > > See https://www.sifive.com/cores/automotive-s7-ad=C2=A0for more
> > > details.
>=20
> "Double, Single, and Half-precision floating point" is detailed,
> shouldn't misa_ext have RVF / RVD bits enabled? Or is FP optional?
>=20
> > >=20
> > > We are using this cpu internally at Qualcomm. After a
> > > conversation
> > > with
> > > SiFive folks, we publish this in case it might interest upstream.
>=20
> Hmm. This description doesn't add valuable info in git history.
> Besides, RISC-V 'profile' has another meaning. Read nicer as:
>=20
> ---
> target/riscv: Add SiFive S7-AD CPU model
>=20
> Add the 'sifive-s7-ad' vendor CPU: RV64IMAC with S and U modes
> (privileged spec 1.12), Zba, Zbb, Zkt, Zihintpause, Sscofpmf, 8 PMP
> regions and no paged virtual memory (satp Bare mode only).
>=20
> See https://www.sifive.com/cores/automotive-s7-ad=C2=A0for more details.
> ---
>=20
> =C2=A0=C2=A0 =C2=AF\_(=E3=83=84)_/=C2=AF

Good point, that is cleaner, I have updated the commit message to
reflect this

Alistair

>=20
> > >=20
> > > Acked-by: Alistair Francis <alistair.francis@wdc.com>
> > > Signed-off-by: Gary Zancanelli <quic_gzancane@quicinc.com>
> > > Signed-off-by: Pierrick Bouvier
> > > <pierrick.bouvier@oss.qualcomm.com>
>=20
> Having a SiFive Acked-by could settle the floating point question,
> but my 2 cents.
>=20
> >=20
> > Thanks!
> >=20
> > Applied to riscv-to-apply.next
> >=20
> > Alistair
> >=20
> > > ---
> > > =C2=A0=C2=A0target/riscv/cpu-qom.h |=C2=A0 1 +
> > > =C2=A0=C2=A0target/riscv/cpu.c=C2=A0=C2=A0=C2=A0=C2=A0 | 24 +++++++++=
+++++++++++++++
> > > =C2=A0=C2=A02 files changed, 25 insertions(+)
> > >=20
> > > diff --git a/target/riscv/cpu-qom.h b/target/riscv/cpu-qom.h
> > > index 61234842e3c..0aa38544094 100644
> > > --- a/target/riscv/cpu-qom.h
> > > +++ b/target/riscv/cpu-qom.h
> > > @@ -49,6 +49,7 @@
> > > =C2=A0=C2=A0#define TYPE_RISCV_CPU_SIFIVE_E31=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0
> > > RISCV_CPU_TYPE_NAME("sifive-
> > > e31")
> > > =C2=A0=C2=A0#define TYPE_RISCV_CPU_SIFIVE_E34=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0
> > > RISCV_CPU_TYPE_NAME("sifive-
> > > e34")
> > > =C2=A0=C2=A0#define TYPE_RISCV_CPU_SIFIVE_E51=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0
> > > RISCV_CPU_TYPE_NAME("sifive-
> > > e51")
> > > +#define TYPE_RISCV_CPU_SIFIVE_S7_AD=C2=A0=C2=A0=C2=A0=C2=A0
> > > RISCV_CPU_TYPE_NAME("sifive-
> > > s7-ad")
> > > =C2=A0=C2=A0#define TYPE_RISCV_CPU_SIFIVE_U=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0
> > > RISCV_CPU_TYPE_NAME("sifive-
> > > u")
> > > =C2=A0=C2=A0#define TYPE_RISCV_CPU_SIFIVE_U34=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0
> > > RISCV_CPU_TYPE_NAME("sifive-
> > > u34")
> > > =C2=A0=C2=A0#define TYPE_RISCV_CPU_SIFIVE_U54=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0
> > > RISCV_CPU_TYPE_NAME("sifive-
> > > u54")
> > > diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> > > index 15c27f4ce46..87b15692326 100644
> > > --- a/target/riscv/cpu.c
> > > +++ b/target/riscv/cpu.c
> > > @@ -3608,6 +3608,30 @@ static const TypeInfo
> > > riscv_cpu_type_infos[] =3D
> > > {
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .misa_mxl_max =
=3D MXL_RV64
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ),
> > > =C2=A0=20
> > > +=C2=A0=C2=A0=C2=A0 DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_S7_AD,
> > > TYPE_RISCV_VENDOR_CPU,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .misa_mxl_max =3D MXL_RV6=
4,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .misa_ext =3D RVI | RVM |=
 RVA | RVC | RVS | RVU,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .priv_spec =3D PRIV_VERSI=
ON_1_12_0,
> > > +
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.mmu =3D true,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_zifencei =3D tru=
e,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_zicsr =3D true,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.pmp =3D true,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.pmp_regions =3D 8,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_zihintpause =3D =
true,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_zba =3D true,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_zbb =3D true,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_zkt =3D true,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_sscofpmf =3D tru=
e,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_svadu =3D false,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.pmu_mask =3D MAKE_64=
BIT_MASK(3, 29),
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.max_satp_mode =3D VM=
_1_10_MBARE,
> > > +
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.mvendorid =3D 0x489,
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.marchid =3D UINT64_C=
(0x8000000000000d07),
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.mimpid =3D UINT64_C(=
0x0a231123),
> > > +=C2=A0=C2=A0=C2=A0 ),
> > > +
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE=
_U54,
> > > TYPE_RISCV_CPU_SIFIVE_U,
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .misa_mxl_max =
=3D MXL_RV64,
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ),
> >=20

