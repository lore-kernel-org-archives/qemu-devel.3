Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E7A606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 03:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=1nnEF8ox;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l/WebesP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbUvz-0000eJ-Lg; Wed, 09 Dec 2026 22:35:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbUvx-0000e0-PF
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 22:35:05 -0500
Received: from fhigh-a4-smtp.messagingengine.com ([103.168.172.155])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xbUvu-0002zA-Tf
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 22:35:05 -0500
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 088BC140011C
 for <qemu-devel@nongnu.org>; Wed,  9 Dec 2026 22:35:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-05.internal (MEProxy); Wed, 09 Dec 2026 22:35:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796873700; x=1796960100; bh=E5KHBo9aQWJDWHg8PMqutwEw9TCejeIP
 B5OH/gm34Jg=; b=1nnEF8ox5R6wTaCLYTTy1V686JKNUyV6NpMygAtrH9VU0Y5p
 xlH5hl7VjzYXxTsmfYT+XUdhR90mMXaxHMUfLZ9dWoAY/VEcyNlNR8+C8OgLVQh3
 8dHhk09NrFOLKSBxjh89lObM+OZGD83vuxTstWyJF9kEc/kQpK3ZcXV5pil7kwuN
 d9sajvZuHFr0SiZBH2NJXI35RVDQto8OpLzGWBx2OO1oKmIVQOHFDD75CA53nlqc
 pxuIDBDeoS2krI7NFCp/k8MqVi+ITAPQkvwhDKZu7WHTgaiaXkuwSE6s4SSz0AJr
 Gv9co+YwA8zq0oX4je/oPEKzCJbr0v8fXWHvgw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796873700; x=
 1796960100; bh=E5KHBo9aQWJDWHg8PMqutwEw9TCejeIPB5OH/gm34Jg=; b=l
 /WebesPmthImYbj05l1Wgx/1PFK70TqkENwYY8G5fkAeUImEays03MjDuAqdNIJP
 s0ONGe0sGEJnmjOMTdisxXjV27KZmVTaAUKuBynB/mqtxaovHwpU0kbM2u/ct1A3
 9R805eIuwQT6/OFORX7FQzGhCzI5bkiNYiyY4J+Y1VNy/Cn8x8ukTZ6qcBxXpHsK
 OluhSTzYj+o6G1qTQZ8rjofL3mllozZVhsoJh26TIaGuY2auaF2Zv/LHS7vhIm/t
 Qu+yg8LM4lPd+BKZ7kWRUlVwey1prMqJhBhRTSwBk0T1zJzxrBay6lz/v/9awcrb
 nNxR2ceWwFNHyRvyt8w8g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796873700; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:4TWktg+DOO9yrNLDrT9OZr+spGxPXYIWGGsccnbE/rYCsPu
 DX2vhtgGsOS78lTIkRXXyogxC0K5YEmOnFQ5XKTAYnTbIFtpIG1Br5DO0mC85Tz7
 Qoe1alzXVYLLhXToMdlVN3c5lWoqEJtdhMemZczn1smXowXULlBeKMM9Siavrr4l
 Szp7WOpJi653dlbk7zVfYnlqB9/MBcyjA9zkKibUqelTNb4uTXDLbaffNGa+khKo
 sWLSXx24XaitCayKxbEwqmw4up53SA0fNJD6VHfFB1yODTZMp7uZO7v9dAe1HUJT
 xpyLiLqWXirgIziJ6qYpBTBX72LMtVeMUY0Vo7A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:S8Gta57S4H4A85dVvUWPdyX30PhT/7i8hNXVF2bYbsY=:E5KHBo9aQWJDWHg8PMqutwEw9TCejeIPB5OH/gm34Jg=;
X-ME-Sender: <xms:4h0aa09nL-yrPntwXkTNTEGOY5HY7tlZP8vgMVWWZ-Pnk43SxiFehg>
 <xme:4h0aa9KsdffjS7xmcPKjtIiy4HrMaj1cuD_ak9NZUxz4Y0EuJrGAHwNjnig4fVIng
 Xd4QswdONrcPytUjnLt0eXf1ZvWF0gjscymdzYm5qwOmzfYig4X5lk>
X-ME-Received: <xmr:4h0aa6s9_kxo3Uty6tUOydqJ38Xe3QiI0LycxLtsWs4idgA4qetNO1RgUGScf0ZTSZkZ8kKzYMqVlnTypzCpGn-BZbs>
X-ME-Proxy-Cause: dmFkZTEipbt3WXD5T865TkI6KziFJvDU/CZSxtoW5BiC6UfA/7iOih9DZATU/Ew9K0UMFt
 JQNcj06Iy9DMAHcVAvDzIElX75rFgs7umio6pRCJW++vSqic2xhGc69W2kn3gsambxWjFY
 8aW13XMUfBsq3OjjTIwf41pIGC0YW6Ny+H+Ah3dwCfaTobNJa5hyz7h+cPCVfahC/wD4PD
 aUdPsDgxvHJ8SayLPWOTqtV+bPLl0crLAFB/DC1A8ai1y9jzZu1uf+g97H6bBOQor/ZyA/
 t9n7uKzQ7e1JvsZfd5dy10hax6ErofT3O10/21NKOZLPS4DHVWx8UAHVuw7iQfAHOYE0q7
 STaRUBVQLyULMPBi/URPkq0tdyeXHIyMSoXhtoq7gW/7nJuJZUhxjwWAHU97osNVve9ru1
 gFzzO6wKNW8r4uBXWAdSgqdNcgrNG1Fr/9l9OkuaA2KhtBQVY2yTcIL3SkrGIYQlsKkjhe
 U3gSL1vLaCyyTPQ3/yfTOAc2uyPAPtpiGGYnCbhmWs2HOdAAm4H8jTWn7v24P+227y+NNh
 RmqT7zOGfxJoFHoO1yEw8VvhPAiNAUy1LiFfJaDOMSnSP9rkn1p2RDEe2vfV9EsB2OMuRx
 h/MKNZD/ha6wXLc7G+cpKoKtasQYnsmO37lk4ajzRdM6xGWUHGResiW5d55A
X-ME-Proxy: <xmx:4h0aa8DKF8_jYJpsRLy8Rjo8D9uBtwMnoUAagjSBjrWYRlLvpFLvYg>
 <xmx:4h0aa6MM8GlMc5c_lx7kb3yBtDNjDSECOimseax3CU4eZn2UTOb5zw>
 <xmx:4h0aa8DUSPeeyVffXAcmYQ70uWtDOwV1kMDA3CUKorPrcp_kL1gvtw>
 <xmx:4h0aa77tRLZm-Ty27-bF5bqb4t8x_3CgkTMa1ljwzjvDwTgog7sY4Q>
 <xmx:5B0aa3HTHojSGWNMhVHE4BMb15VDSIjC8f9SMhL1M11QpmeTBA7Rj6vP>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 22:34:55 -0500 (EST)
Message-ID: <a6a6cc1623fb9f74e4694856301af75ba0294231.camel@alistair23.me>
Subject: Re: [PATCH] tests/tcg/riscv64: use rva23u64 cpu for some tests
From: Alistair <alistair@alistair23.me>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, Palmer
 Dabbelt	 <palmer@dabbelt.com>, Chao Liu <chao.liu@processmission.com>, 
 qemu-riscv@nongnu.org, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Richard
 Henderson <richard.henderson@linaro.org>, Weiwei Li <liwei1518@gmail.com>
Date: Thu, 10 Dec 2026 13:34:53 +1000
In-Reply-To: <20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=103.168.172.155;
 envelope-from=alistair@alistair23.me; helo=fhigh-a4-smtp.messagingengine.com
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

On Mon, 2026-12-07 at 09:34 -0700, Pierrick Bouvier wrote:
> Recent riscv64 toolchains, like gcc 15.2 from Ubuntu 26.04 or Debian
> testing, ship a libc targeting RVA23. Tests statically linked against
> it are killed by SIGILL when they run on a plain rv64 cpu, which
> lacks
> some of the RVA23 extensions.
>=20
> Use the rva23u64 cpu instead.
>=20
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4473
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4474
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0tests/tcg/riscv64/meson.build | 4 ++--
> =C2=A01 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/tests/tcg/riscv64/meson.build
> b/tests/tcg/riscv64/meson.build
> index 0766f4e3ff0..68157aceec5 100644
> --- a/tests/tcg/riscv64/meson.build
> +++ b/tests/tcg/riscv64/meson.build
> @@ -7,11 +7,11 @@ tests +=3D tcg_tests['multiarch-linux-user']['tests']
> =C2=A0
> =C2=A0tests +=3D {
> =C2=A0=C2=A0 'noexec.c': {},
> -=C2=A0 'test-aes.c': {'qemu_args': ['-cpu', 'rv64,zk=3Don']},
> +=C2=A0 'test-aes.c': {'qemu_args': ['-cpu', 'rva23u64,zk=3Don']},
> =C2=A0=C2=A0 'test-div.c': {},
> =C2=A0=C2=A0 'test-fcvtmod.c': {
> =C2=A0=C2=A0=C2=A0=C2=A0 'cflags': ['-march=3Drv64imafdc'],
> -=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'rv64,d=3Dtrue,zfa=3Dtrue'],
> +=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'rva23u64'],
> =C2=A0=C2=A0 },
> =C2=A0=C2=A0 'test-noc.S': {
> =C2=A0=C2=A0=C2=A0=C2=A0 'cflags': ['-nostdlib'],

