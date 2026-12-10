Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46447606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 03:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=qjFtQ+J9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GVxXdGoj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbV37-0001dD-Rt; Wed, 09 Dec 2026 22:42:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbV36-0001ch-FE
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 22:42:28 -0500
Received: from fout-a5-smtp.messagingengine.com ([103.168.172.148])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbV34-0007j4-I9
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 22:42:28 -0500
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfout.phl.internal (Postfix) with ESMTP id D7F71EC00FB
 for <qemu-devel@nongnu.org>; Wed,  9 Dec 2026 22:42:25 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 22:42:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796874145; x=1796960545; bh=msASm0+8Qfi548CD4771AjHg8c54eV3T
 P6KqA3TpZFc=; b=qjFtQ+J9/EkEMM6ZJYj7EMm7NM5PgjgOXPWOFKhdWB/8IKVD
 pti+wDC3Mv6sqfmgj5KzWovMjn+7YNmCtOCgSceKdfWSCID5BR+XWMymRUuetOSH
 JUC5SF4GbbgI5LZjRnj+yEsXhI7/TolFFB6Vfl0e2L/y2gqqtM0eA97JqB64BYIH
 KtCmEsndER9P2Ikhfb2EnzTMJ24Js89Kpaz48p7PljlJCND46VufTzmnG6ue6Rbx
 WaCSAYj5ZMuAsfKwFwd1nuU/sAb6VclI6Q2g4bHjXG6FurF04UlgDbEq02R6ZKLU
 kAooCVP4+riK1i3FEjmrFkw0lpBOEvjUVqAIQg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796874145; x=
 1796960545; bh=msASm0+8Qfi548CD4771AjHg8c54eV3TP6KqA3TpZFc=; b=G
 VxXdGojwgbfJd669Kb3WWKcuLL4ach4kvvo5IQtSsEo/IXkas3wPIbunFfdRIkKX
 eERSGa00dtgqZCKKIlcN/WDKDatf6H0efh/kFkQz6l4vGzHxapRwFjHnZilY/jT0
 g6svOQGJAu9rusXi4kiHTbXQI1PSkMih0xz0AUJV5ELITsnn5CEuRSdoqd+pJViE
 XxmJuG1FaHDBglIhLEB8tJFW2bAG678El+AL6uPmTBgEvtn1lbIBQg5i1xAap+1l
 FK4ag6SPXBTkehnIJQ+p1MNsqnoUX6ngiZnIBZG+J4kXp3JpKpdKXByXFouC36n2
 sr0BhVAcvE3o5fAOcm7tw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796874145; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:YR7sDb8O8WlhAuxrCg3oMhuFEKTU0tdmpcOwYIAlEGoj0vJ
 QqpFbQVQxXwo6Cp+Sd7pOdkyagVxSY9s9fMB8Gx9bzX1+UDyCo2LkVSHuHMTwsy7
 0Xvvk0iD2M/r6+ClCmKPbJpiK+ohMhgwQIFmb6Vn4cTYkuXoMsddbTGImwTauxJV
 t/Yl8kGH2M/qWOEFemaJ/XpY3QQ9Woz/cWwTcpZ9+PsX4m20taoMDhMrmW52LevE
 I3ZnirASER95mWeZH2To8w3gYnh74QuNXtfkhbMmT0BaQ9UyfJHCvE7uCM79GAnr
 54AlCqZE2JmSWWx17yvb0Kx1WKpK02R+1eOAPMQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:dYphjbJ2DU6Nx671W4og7wZUgtp3V8UwTt9keeQNrFo=:msASm0+8Qfi548CD4771AjHg8c54eV3TP6KqA3TpZFc=;
X-ME-Sender: <xms:oR8aayY4HEM4ProS4xCCnUj88lWUoGnvS9F21bjj0R3xzPHTFW6RDQ>
 <xme:oR8aa6lT_tQgpAh1o4N1omqvPLIAQe07lzBYofumpMTRY5BcuIaynF-ObtgphtKXc
 aN0lVUIfxbqU8Xi4PHDwcD_CMhtAwG-e-yP1Q-i7RcKnif9QUTAD7Ae>
X-ME-Received: <xmr:oR8aawX9qfzXsy2HPwskvrP6LmPk4Mi8fTgQkqZlBPBWFMUeRgx9dt1kLp8VJhqzye4HbimNjInBENCR051JmjLU664>
X-ME-Proxy-Cause: dmFkZTF+PNDJdK89Q8B5vDI1wVGlpwSSzpIAPJYyoJN0+7uPCXw74wI5n4doWS6B9ruaM2
 Z5UQaSyq6lHBumaB7tuaOOPgkGuIPRUJRgPmCgmqL9PkZwYHfdTzD+RNNaU04lfCkuQxJc
 Xq4pWw6vkA8mjcjFj896mrvWC1mZAq4Mvy3OrZF8rKhEEiEdbyrAbSsu3BfJAEPkQrePP1
 BuMWyblMeJdn8lSTkEbS7GcCl0OlBxi5Vo9KvARowq6Quc+gEoRW2qfOGLyNc0sX8879lF
 8cTB8AewAJHo+xTrRgr84QpfbW6PhpHDDFes66glhFZFF8v8LbR9bcv+wGeiDnyyCTWLh8
 /IKVC4S/qU+Bb8y6zwI19g0fGIxrJ1Qifenqa0ZY7Qx20ko70ULfjBwPt0Hf6+M899gidq
 GbI+5n4AxMzNrOJBnfqPfWslBlte5+dqUIg4CjVwKwNz2FVLiPpfI6ypnViehVe4dLYmOj
 8K6Tgs5GJPCVOWJHDCUgUsTuYujAb/zrMvccrTHwc6Blo3RRsM/pT3MpwcO9Y8dSEjM/RF
 EXjEt95IoZJg4ShX2V77MePcBu5EJevucFdJNipdfL+6WeY8h4pK1XfwhF5/DOpGx/HRcC
 acHf8zwZgnFMx4qJhvxYMEsSETsYZp3CjcpJM4mMFBSe2HikJAlTUAwvKxqg
X-ME-Proxy: <xmx:oR8aa0J4bYIUgbCellxuvx2yCCGkoyRyEM8GhY9UH4PatyekX6ARHw>
 <xmx:oR8aa4sT-93XWHLGXVkv7eBE1mpVCIM_wYaT-iXpMgLFX1HUWmuKgw>
 <xmx:oR8aax20euYb-HY2emDNXqzJusPtThYPL0BsMq6cdb4AFHdk03SYzQ>
 <xmx:oR8aa4NPiNOYKSU1ID1xG3Eq61vywFMsoKeYxHuzXTPAnyClebVnAA>
 <xmx:oR8aa4gYyOae6HUvlk7Gke5G2hmmT1i_CLFpjGggNfqDGrihYfaVRwzo>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 22:42:20 -0500 (EST)
Message-ID: <ae751facd905203b610202ed5d094126f2a52ec2.camel@alistair23.me>
Subject: Re: [PATCH v2] target/riscv: add SiFive S7-AD CPU profile
From: Alistair <alistair@alistair23.me>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: "Fea.Wang" <fea.wang@sifive.com>, qemu-riscv@nongnu.org, Gary Zancanelli
 <quic_gzancane@quicinc.com>, Jay Chang <jay.chang@sifive.com>, Daniel
 Henrique Barboza <daniel.barboza@oss.qualcomm.com>, Gary Zancanelli
 <gzancane@qti.qualcomm.com>, Frank Chang	 <frank.chang@sifive.com>, Jim Shu
 <jim.shu@sifive.com>, 	brian.cain@oss.qualcomm.com, Mark Burton
 <mburton@qti.qualcomm.com>, Max Chou	 <max.chou@sifive.com>
Date: Thu, 10 Dec 2026 13:42:18 +1000
In-Reply-To: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=103.168.172.148;
 envelope-from=alistair@alistair23.me; helo=fout-a5-smtp.messagingengine.com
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-02 at 21:33 +0000, Pierrick Bouvier wrote:
> From: Gary Zancanelli <quic_gzancane@quicinc.com>
>=20
> See https://www.sifive.com/cores/automotive-s7-ad=C2=A0for more details.
>=20
> We are using this cpu internally at Qualcomm. After a conversation
> with
> SiFive folks, we publish this in case it might interest upstream.
>=20
> Acked-by: Alistair Francis <alistair.francis@wdc.com>
> Signed-off-by: Gary Zancanelli <quic_gzancane@quicinc.com>
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Thanks!

Applied to riscv-to-apply.next

Alistair

> ---
> =C2=A0target/riscv/cpu-qom.h |=C2=A0 1 +
> =C2=A0target/riscv/cpu.c=C2=A0=C2=A0=C2=A0=C2=A0 | 24 +++++++++++++++++++=
+++++
> =C2=A02 files changed, 25 insertions(+)
>=20
> diff --git a/target/riscv/cpu-qom.h b/target/riscv/cpu-qom.h
> index 61234842e3c..0aa38544094 100644
> --- a/target/riscv/cpu-qom.h
> +++ b/target/riscv/cpu-qom.h
> @@ -49,6 +49,7 @@
> =C2=A0#define TYPE_RISCV_CPU_SIFIVE_E31=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 RISCV_CPU_TYPE_NAME("sifive-
> e31")
> =C2=A0#define TYPE_RISCV_CPU_SIFIVE_E34=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 RISCV_CPU_TYPE_NAME("sifive-
> e34")
> =C2=A0#define TYPE_RISCV_CPU_SIFIVE_E51=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 RISCV_CPU_TYPE_NAME("sifive-
> e51")
> +#define TYPE_RISCV_CPU_SIFIVE_S7_AD=C2=A0=C2=A0=C2=A0=C2=A0 RISCV_CPU_TY=
PE_NAME("sifive-
> s7-ad")
> =C2=A0#define TYPE_RISCV_CPU_SIFIVE_U=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 RISCV_CPU_TYPE_NAME("sifive-
> u")
> =C2=A0#define TYPE_RISCV_CPU_SIFIVE_U34=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 RISCV_CPU_TYPE_NAME("sifive-
> u34")
> =C2=A0#define TYPE_RISCV_CPU_SIFIVE_U54=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 RISCV_CPU_TYPE_NAME("sifive-
> u54")
> diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
> index 15c27f4ce46..87b15692326 100644
> --- a/target/riscv/cpu.c
> +++ b/target/riscv/cpu.c
> @@ -3608,6 +3608,30 @@ static const TypeInfo riscv_cpu_type_infos[] =3D
> {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .misa_mxl_max =3D MXL_RV=
64
> =C2=A0=C2=A0=C2=A0=C2=A0 ),
> =C2=A0
> +=C2=A0=C2=A0=C2=A0 DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_S7_AD,
> TYPE_RISCV_VENDOR_CPU,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .misa_mxl_max =3D MXL_RV64,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .misa_ext =3D RVI | RVM | RVA=
 | RVC | RVS | RVU,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .priv_spec =3D PRIV_VERSION_1=
_12_0,
> +
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.mmu =3D true,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_zifencei =3D true,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_zicsr =3D true,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.pmp =3D true,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.pmp_regions =3D 8,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_zihintpause =3D true=
,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_zba =3D true,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_zbb =3D true,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_zkt =3D true,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_sscofpmf =3D true,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.ext_svadu =3D false,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.pmu_mask =3D MAKE_64BIT_=
MASK(3, 29),
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.max_satp_mode =3D VM_1_1=
0_MBARE,
> +
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.mvendorid =3D 0x489,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.marchid =3D UINT64_C(0x8=
000000000000d07),
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .cfg.mimpid =3D UINT64_C(0x0a=
231123),
> +=C2=A0=C2=A0=C2=A0 ),
> +
> =C2=A0=C2=A0=C2=A0=C2=A0 DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SIFIVE_U54,
> TYPE_RISCV_CPU_SIFIVE_U,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .misa_mxl_max =3D MXL_RV=
64,
> =C2=A0=C2=A0=C2=A0=C2=A0 ),

