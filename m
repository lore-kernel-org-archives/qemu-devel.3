Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91892606A32F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=a1+ZutRi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jeJunNlq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdfq0-0007Ro-Vi; Tue, 15 Dec 2026 22:37:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdfpy-0007RA-O3
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 22:37:54 -0500
Received: from fout-b1-smtp.messagingengine.com ([202.12.124.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdfpw-0004LR-ED
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 22:37:54 -0500
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfout.stl.internal (Postfix) with ESMTP id 0C6BB1D00112
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:37:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 22:37:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797392268; x=1797478668; bh=ComceTzFF1ro/Lq1vxd7Np1j7PWx9svI
 RdDeCbBiU5k=; b=a1+ZutRiYrHBs3p0DJ1TCPnAyx9blqF3VLFjv9PELqW/gMBZ
 8vaddDqlXf+rz0/wGFp1mbNHDl41ExXNZfOoY/Io5n0Ulxpd/c5YimO22kzt3fBq
 C4AOC4Gq3vboWXqOATJpmaXiOlHrpx6cxs5TY0/zU9Arpw4a0wT4pHWRpHIbIQ7H
 /nMjIK0kcsZo9ERTgq29B6sZ0u5tMEbqR0N7jp4iNYjfBU5PM3SjkSj7/khsoQNs
 KaQI7Q/XBKF/NmP5LZVLMKkmSJOCTQwDXR/I7yOlKcrhy6N3oyLMTSdiBGfaQydP
 RCs8oAcbUcmkLH64WK17cCMZzDOkruPezrzLNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797392268; x=
 1797478668; bh=ComceTzFF1ro/Lq1vxd7Np1j7PWx9svIRdDeCbBiU5k=; b=j
 eJunNlqAy7PQJyuyPp1GrGI4C5PSH8WsBWtF/Tm597NZyQrL3Ci6MA3TV3GF1/OQ
 L/ciSmICbAlyT1lj8N9QaSOuTVdWPW3OgzaDS/3JXy2AnlwisMKdijwmWoKoxviR
 +WmTYkrn64ScW6p5BHlkmkmMxaM+J0/fM35HlSt/Pz6I9Lpvgp7fEr3BxDZSYVv2
 yH/sUYnCDUHJchgC/jHqvEUgftOZAPMgr8JR7Hz77LBeodJ8YtRk0VYwQwqdOlDa
 ENev1vP0SiUwaVtmSeUc5k+grpKXs7Lsy5fl9eBYusEb01v2iyCAZCC2HiXrGG47
 3SSABkM2FPlWp2VJMhllQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797392268; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:ZerIIQZF370W4KXQ+7OfJXf9nvSJC3M2R3WZ4Rx5xor+5Dt
 QDAbPxGoisp9KqypyVOhhYqRn+7vl95FYRo0LgTy9AcCTC/toEvzi4CDttvZjP52
 F2oDMRUsFBh7Ib8u+hY9LSXfdJy9r/8f3vKlvwl//XTCr/x+h9SW29+48f3lhpq2
 BW2/SwPj+++HVXv3p3gSSyKmMLvwUSb7PihHAIc8AQA+ydOHXrqCCBgXmbQhxtz9
 wT0FTSBVbKQkr8CnJ7L+XSUDY8ucdzPwnlGTVKHiJWKAFX5vcjMsiS443cnea26c
 KTaMIYbIGGwd8M3LkoJIzen2spGegZ1Hb5EX86g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:Eg7YvhxR20jLpZ+6pz6hICFsQM7NMxhcFaBG4V7BEJg=:ComceTzFF1ro/Lq1vxd7Np1j7PWx9svIRdDeCbBiU5k=;
X-ME-Sender: <xms:iwcia7oFr8fCaZnndCJjexX8iw8yNbhJcWrgo0ca_dDqXI1Dpc6YIg>
 <xme:iwcia6lBr-VMLpEpFPJ9dpBsX449Y8e-lkD4Gc5xkMfMy2aCuXPaBe_zXh5uuZXYU
 CZX1f58bmmtntgxxWGg7-FNZzSslqU-rEbDbdle21R-V0FPasG3rWsK>
X-ME-Received: <xmr:iwcia8f66NcPY2vEPUipiqveBpSzVVyWwKtFtbONWTNwoK1mtD2VIhL1zLAPmiKPUS9pQaVZResowa8jkVHl-t10yA0>
X-ME-Proxy-Cause: dmFkZTGa9+OdaEtkXNKEVyvzvQ5NltMhnxcgzogqY4OklysEZ1Xqrz3tqpsavTyO2dT8Bk
 MEwAWKiAWP0YavdLeKCfkS+krheshBKxXf0+9g74AtQttOfaY5foGjO4WmKxMh9Fk04cm7
 YWVD5vmT7La6DDlPAY0nn0PiCbk9iAifir7CXFJUFCIKUsMx7tzliFno0lSA1AELzvJPR6
 H+XxkYJfemq7TNuj3L74Amqk3OUPwjQVO7f154jprVKVt52v4EWqph9Y3JSAgrXpBlC/Gb
 yKvsfPETi6qpfJt4hELpIcKd4vaFpP4UIejn+AeZNMYggS1XhZI5iPGNfnY/8YyWrF68Yx
 n87AvBBdobsJp2DbgnAVaX3YNKT35tYncPtn7gEuqy+Cnbl+LWn6d0da25ui3D86hoeIjY
 //lM02oREAKwSotwiARsUHA6vhOa6pPEgB2unqzTBZ/Gz2wddoLdGTKdHleGlSd0whnrYa
 nHfnKuDC7geZbp4wW5J9WqahIV10lzK9Tbh0XkLWTodANnvj2qsTJhZSpxzjQvzMzxyb4C
 n6MINH5bEU6BXqGRBXeWWcGt8fhFvE0LrIuxMrfSlyYgGPUS/m/BfYsvdvZAlCO4IvvZwb
 RRo7Cs3Kp8PBuSp8sOz+/F9ZdEw9IGC0VBbH1ySSE7A5TfvxozfSdqqfeWXw
X-ME-Proxy: <xmx:iwcia-pGlxJGMMX2slSbnfzeM9khSvqUSoS8m7krZo4oUQQCH5IZSw>
 <xmx:iwcia-Np3uhPCTjPwyf1icGZCUMZWcSYAa9Ffg7fxZbGbmEofPMLQA>
 <xmx:iwcia5ju5OjAXy09bTxIy3GGWMb4Nkw36PHdVniO3xPkH3n1GhocSw>
 <xmx:iwcia5tfnA8C-PbNixUFmltpGmXplWKFVScNOy7ACNsZo8BOR8qhTA>
 <xmx:jAcia1cwzdDwT7z8eUGol1tNw9rGF2vY09XkbyEtcqXcn2LF3uIwk0YM>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 22:37:44 -0500 (EST)
Message-ID: <b4b009a631fe38e3bec9e0c9ba86d5331e697f8e.camel@alistair23.me>
Subject: Re: [PATCH] target/riscv: fix exception handling for SIREG2-SIREG6
 accesses
From: Alistair <alistair@alistair23.me>
To: Dmitry Kokorev <domestos48@mail.ru>, qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Alistair Francis	
 <alistair.francis@wdc.com>, Weiwei Li <liwei1518@gmail.com>, Daniel
 Henrique Barboza <daniel.barboza@oss.qualcomm.com>, Liu Zhiwei
 <zhiwei_liu@linux.alibaba.com>, Chao Liu	 <chao.liu@processmission.com>,
 "open list:RISC-V TCG CPUs"	 <qemu-riscv@nongnu.org>
Date: Wed, 16 Dec 2026 13:37:41 +1000
In-Reply-To: <20261128033449.122558-1-domestos48@mail.ru>
References: <20261128033449.122558-1-domestos48@mail.ru>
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

On Sat, 2026-11-28 at 06:34 +0300, Dmitry Kokorev via qemu development
wrote:
> Fix the `virt` flag in rmw_xireg_csrind() to use a range
> check covering VSIREG2 through VSIREG6. Avoid the early
> return for AIA isel ranges so that they are handled by the
> virtual instruction exception check.
>=20
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5008
> Signed-off-by: Dmitry Kokorev <domestos48@mail.ru>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0target/riscv/tcg/csr.c | 5 +++--
> =C2=A01 file changed, 3 insertions(+), 2 deletions(-)
>=20
> diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
> index af444e3e6f..a7a914627e 100644
> --- a/target/riscv/tcg/csr.c
> +++ b/target/riscv/tcg/csr.c
> @@ -2918,14 +2918,15 @@ static int rmw_xireg_csrind(CPURISCVState
> *env, int csrno,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 uint16_t isel, target_ulong *val,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 target_ulong new_val, target_ulong
> wr_mask)
> =C2=A0{
> -=C2=A0=C2=A0=C2=A0 bool virt =3D csrno =3D=3D CSR_VSIREG ? true : false;
> +=C2=A0=C2=A0=C2=A0 bool virt =3D CSR_VSIREG <=3D csrno && csrno <=3D CSR=
_VSIREG6 &&
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 csrno !=3D CSR_VSIREG4 - 1;
> =C2=A0=C2=A0=C2=A0=C2=A0 int ret =3D -EINVAL;
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0 if (xiselect_cd_range(isel)) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D rmw_xireg_cd(env=
, csrno, isel, val, new_val, wr_mask);
> =C2=A0=C2=A0=C2=A0=C2=A0 } else if (xiselect_ctr_range(csrno, isel)) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D rmw_xireg_ctr(en=
v, csrno, isel, val, new_val,
> wr_mask);
> -=C2=A0=C2=A0=C2=A0 } else {
> +=C2=A0=C2=A0=C2=A0 } else if (!xiselect_aia_range(isel)) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * As per the speci=
fication, access to unimplented region is
> undefined
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * but recommendati=
on is to raise illegal instruction
> exception.

