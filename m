Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E9C606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=eK61C6IO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=f3E6M/V/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb5BI-0004ZV-Sl; Tue, 08 Dec 2026 19:05:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xb5BF-0004Ye-2r
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 19:05:11 -0500
Received: from fout-a3-smtp.messagingengine.com ([103.168.172.146])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xb5BC-0003p1-Qr
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 19:05:08 -0500
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
 by mailfout.phl.internal (Postfix) with ESMTP id 26CD9EC032E
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 19:05:06 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-05.internal (MEProxy); Tue, 08 Dec 2026 19:05:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796774706; x=1796861106; bh=IpkE9Ft1R3yb1VRfYsUDBGL77c5pamUM
 nA71MAIOS6I=; b=eK61C6IOvHYS7yZp+6KDemnx0Nb1i2N4Ynv4gLW21O2g9ljX
 wkj/v+yPGzUjyVZy+n0jUDAjdip71KIn+c48yYYiVdemo4JBE8NhRfJ5pcS498T0
 zdEA+jJ6XUO45/4LfYsLJRY2YNlyspmV43LEGhWljzhBMbnhaZPWhLUgHi2drPjf
 f1tVEBUaweDf1M7DTGB58Im9G7JJ3vwkUH+3f49jlq0UPSwBA+JIKqKboQ+eUf5z
 /zfyVkezFj4vBJCyfv08d9P9ne1Q4VxLHTO4tI6TM2TU0NLqofGg0hBScmJ26Mb2
 jA9CzwYpigPdLWd6nk3WxmYDVIZtHDFnDpEyBQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796774706; x=
 1796861106; bh=IpkE9Ft1R3yb1VRfYsUDBGL77c5pamUMnA71MAIOS6I=; b=f
 3E6M/V/gI3UCzFld1nvfGjBhCO8LjXqY3qvlCr90p4oLGdOu7aR44rBq//pF6o0d
 JIVs3SU04FXSQSuL15b31U2IXptMk8C+YvO+Aqr+ggbcbkx2ShZBSVBOrdsTBt0G
 BCbUqR3O7rXCq2XncysEKfY0XZ/YQ0L5CFmGoTrw5BB1oYWBVI6tNett54NreYnT
 alfYvDF3UjHx7Raf1cy0RYx87F6/xb+Cv4jdp6ObbdgeZxndQ0ZGHynJqMyBULDz
 dWNQ+3FwYrRuJ/TyCtJmHqFQJ0W5HL58wPzgGEfO2R8ySlHex4EN8Y3mxN4FOGRH
 RRcCR+WkZvICauxXEQIIw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796774706; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:0zIOTHSGDv52SNKHZ9ZMjlThqVJyvmFcyu2KpzhBy+ept+n
 PA//oD1bDNHdWVMfeMGT9D13PkbuPAw6u0UKc+eNJ7dBxPkBR6GM7j/QlSx/B6mR
 ZniW+i3LKUPlMipMF/3De0mJI0SVjLzxt8EWO12fCMZAPJMX9z8Pp6DEbPb5Pb1h
 sprPceykNeKTH8HAJCcIJsJZ1yl7T/COxWDMl3TvsQaPBTCohGHImksV37AsI8Zy
 NIiPZT+2yYBl4Ig3p7EpDZ9/lLnWBqIVfePzNjOF0glygbmClcc3nN6GBRAEHHQ0
 OvzHOaiUGS/QcsEYjSnDAmgAz6tEKGV/g1bEE6A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:f7buNkENNYFWBVDN2r4bYhVreW4QStN5OXXaAzXqczQ=:IpkE9Ft1R3yb1VRfYsUDBGL77c5pamUMnA71MAIOS6I=;
X-ME-Sender: <xms:MZsYa0NxTrYqhFJTu2QnOhgEHUy6NjZhRKKB91Y-Vx4r7ZISOX0NSQ>
 <xme:MZsYa7Yhjq70rGRv9zvicl6t5WpWcwh8s95nlf_Xk_epq0_w6rx8uRV43krocIw08
 Se3XMa9_-mdaeMLD3rkyo-Zjax-4vM974yz_z8HwCPqWWl4VmBO-duP>
X-ME-Received: <xmr:MZsYa7_anLUtotbHaQpu5eVaNy_nlRpozEYjhnED7btg44SXNG8zU9XY-O8F-R2mhb4UookN_VrwCEkiOEN3yeOkpsg>
X-ME-Proxy-Cause: dmFkZTEdqj91EqPITrvoIouyq714+hJtInPlb/dqPm4obXlTtk9H0oY0NQNl2uKCV8XZ+E
 l7cB0v5ou8tuup9LVGk4PFp/q1MNJo/iq8HixbTh4PSE8hYWRI/Gn9b2RNTxx4sZ5FHt2h
 TK6mmk1qjvGh9l/wrfBhDiqaHqZz52PI1BkcUWiNKlB1IoL/NVtW9nwphu1rYrI8D9/eOo
 7wetk6dLhbFJ4wBCJXAq9jYwpyHxmn91ZuZx+d1cVknY5fteChonL+/4BYtWZZKKho5mlq
 XOaPkTj/A98tXztE3GCPp/f8dxIrWnSVtcWHVIw38ustDGD+tACqVWCJs1ZXJ4e4p0zBtN
 srgLng94BWkyHeo0WPyaeQwwWmY80M0XVeSXaCZwzvtkLsbCeCVcILyR8IQ1dlh3aoAMsl
 tUWoWqY1tp6dJ1jC1UJqJ7AmiKdilvxXCh6Yg5uyRsLhBjILxj2mNr8HutRfP5rnSTR4K9
 AuyOngpa750QbJkj2G6Hp3FZn4U66GNytrS2WUH3JYCepDqrZXe4G9QGO5S3KgJWKRT+qA
 AlDx+E9TEgew8OSOi7SEAt3PWQZnhB3WjNfhK7NOPgmz6O8tpXiRXEXK6DIjkNAeNjcHcT
 CTsfiam12R1FtPM1u2vxrRrItWzYdjR6JJLxd2hpaVld1aLc6vvjV6HQxJ4Q
X-ME-Proxy: <xmx:MZsYa0SkMAKYRwlfswYKHklnACTE1mLlMHz4jkk6_t7ra47VyHX4FA>
 <xmx:MZsYa9dBoXy8OXN-WpTlmyXYJ5tA_tq6wpXrWViVxgbwvrQ3Z-BV7w>
 <xmx:MZsYa-QzeUaF1zKxeduE5g1sawRusOiiQ9he7TfdDHYImuleoj_k9g>
 <xmx:MZsYaxLIh9A9F8IjeHBYAUY10MWjbIVCSt40e9oKY7TAi1ZNDdqBaw>
 <xmx:MpsYa_IALMJCU7V9f-0kG0rXCASjC7-9Xej4Yh2KwkOFMZP_vMfbYCgO>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 19:05:01 -0500 (EST)
Message-ID: <a55a681aeba02defa8a4b3792ea1aaa7a45f4738.camel@alistair23.me>
Subject: Re: [PATCH] target/riscv: Only save vmstate_debug when TCG is enabled
From: Alistair <alistair@alistair23.me>
To: Wang Yechao <wang.yechao255@zte.com.cn>, Palmer Dabbelt
 <palmer@dabbelt.com>
Cc: Weiwei Li <liwei1518@gmail.com>, Daniel Henrique Barboza	
 <daniel.barboza@oss.qualcomm.com>, Liu Zhiwei
 <zhiwei_liu@linux.alibaba.com>,  Chao Liu <chao.liu@processmission.com>,
 qemu-riscv@nongnu.org, qemu-devel@nongnu.org, Nutty Liu	
 <nutty.liu@hotmail.com>
Date: Wed, 09 Dec 2026 10:04:59 +1000
In-Reply-To: <20261117012204.3591024-1-wang.yechao255@zte.com.cn>
References: <20261117012204.3591024-1-wang.yechao255@zte.com.cn>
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

On Tue, 2026-11-17 at 09:21 +0800, Wang Yechao wrote:
> Commit d45b9bc65515 ("target/riscv: move TCG only files to tcg
> subdir")
> moved the TCG-only files into the tcg/ subdirectory, so env->tdataX
> is
> now only allocated and valid when TCG is enabled.
>=20
> However, cfg.debug is always true in riscv_cpu_properties, so
> debug_needed() unconditionally returned true and the debug vmstate
> subsection was always considered needed. On --disable-tcg builds the
> corresponding fields are uninitialized, and attempting to save them
> triggers an assertion failure in vmstate_save_state_v:
>=20
> =C2=A0 qemu-system-riscv64: ../migration/vmstate.c:727:
> =C2=A0 vmstate_save_state_v: Assertion `first_elem || !n_elems || !size'
> failed.
>=20
> Fix this by making debug_needed() also require tcg_enabled(), so the
> debug subsection is only saved when the TCG-only state actually
> exists.
>=20
> Fixes: d45b9bc65515 ("target/riscv: move TCG only files to tcg
> subdir")
> Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
> Reviewed-by: Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com>
> Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>

Thanks!

Applied to riscv-to-apply.next

Alistair

> ---
> =C2=A0target/riscv/machine.c | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/target/riscv/machine.c b/target/riscv/machine.c
> index 0de06e9588..c5f0261ba7 100644
> --- a/target/riscv/machine.c
> +++ b/target/riscv/machine.c
> @@ -324,7 +324,7 @@ static bool debug_needed(void *opaque)
> =C2=A0{
> =C2=A0=C2=A0=C2=A0=C2=A0 RISCVCPU *cpu =3D opaque;
> =C2=A0
> -=C2=A0=C2=A0=C2=A0 return cpu->cfg.debug || cpu->cfg.ext_sdtrig;
> +=C2=A0=C2=A0=C2=A0 return tcg_enabled() && (cpu->cfg.debug || cpu->cfg.e=
xt_sdtrig);
> =C2=A0}
> =C2=A0
> =C2=A0static bool sdext_needed(void *opaque)

