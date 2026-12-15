Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64564606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=hgjQh10g;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zB2JR21w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdIKo-0003qv-7a; Mon, 14 Dec 2026 21:32:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdIKi-0003qU-Oi
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:32:04 -0500
Received: from fhigh-b2-smtp.messagingengine.com ([202.12.124.153])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdIKf-0002Dm-VV
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 21:32:04 -0500
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfhigh.stl.internal (Postfix) with ESMTP id E45797A040B
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:32:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 21:32:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797301920; x=1797388320; bh=RmBu3UWFpiDAthi10ArGwLKIq7ZV24KF
 dvNjwQutqds=; b=hgjQh10g8BjqVuBvucnV5TFoy826tRxD8Pu6rigzeho04Gc7
 AHEWQFGoo4VMCTbNnss42ksM2+q3eIT+KlpWFM2guwv5qZyOSaqLUnelkENWw0QI
 0YRqgkx+btdPWyLzloYymFcbjCBNEVQwZ1q8CfiCb9pjBs9NRt8QqxCy4UCmS7ns
 k1EmT4xKwO8rKlDattHq5SaJj+xgIYNXf/qvjvrqGvdghp1ooduSs3W7BvbI1Mrt
 W3qnBx0CAclcNMo6mCx+ygD4r1Dh/JjCgM/No+PB2DWronCOq5v1mgWevrzMqm5L
 inL8dMzW9xaDQ9O4r4gY4FVUCmh7Q3r9PfuORQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797301920; x=
 1797388320; bh=RmBu3UWFpiDAthi10ArGwLKIq7ZV24KFdvNjwQutqds=; b=z
 B2JR21w2TSn2PepvgMUkQJwnjhb78aQcyLHSsDVd4dumPs3A2NVBktU614hgRgRb
 xoSVy7bPwtgzlPTioT8wKgPmw134jB4JNctsaZm4bnQlQrDdvsFfTF0jmg4ML63T
 0fTXmhQRMYGAB8HwzM4xRSiD3OzHDfpF/a7F9kfambvIkJZRyP2+zzF3tnQRRaGv
 cVOLGLin2uYsd/Ck+X6P1x4ROBtF+P9W2qSRuh8z1AZTYgB3ww9PBQg1IICwuh+z
 H0FlczrFDshlNQr6S7cRyBB+nH+699FjfZZMsIZ2fAz9Oe2VTOST95q9gQciz6El
 L6vuQZ/b2tOenHeyhlNSQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797301920; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:vCVqvIdhCB0BtY+y6QNkxBsV71k5PQkFVqJ3Neenr/FBnpR
 HG6ugQiTxurqBbzzezBa2Ew08h/cjv4c3yk09J0IAdbDno6Tcd3Xn1wW7vdeNyjd
 nxr6y15oEidYkrpD8SxR2jbDj6FVPaDlxt/i51OSXvwIf4czJ8w4iJVEReikOVQF
 rbQ5VPUZXM7grnXtQPQv+M0f0GffmBGQFLAyB33Qt7E/neATaiJXhIijpQs6BlKx
 GBC5jPO8TkgUPN/p6VgUUsCgvAKkKOsFunU5kAxOFRFXEYt5DWM+l7uszYq/EOVA
 el/hPPyryStOqimNoLraY6NYN2ufAq7LxgeXUbg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:C/6AZFOB05akSUtADAsfGVIrzuNSQUnnzaj0EFGT1FA=:RmBu3UWFpiDAthi10ArGwLKIq7ZV24KFdvNjwQutqds=;
X-ME-Sender: <xms:oKYga3Vy1iWgPAhwY8CV0pTFvsS8VyWbovwO8EbaVmxI4QwPnewCJw>
 <xme:oKYga5n36DUmtq4PEBNSFzvAAtnpzQSiPWujzBcaqD3NaOXBMxEzvRs2uTQPYfxWR
 pMIcclyeF4qNxsJXKLgsEBqa9UZNyBQvN5XRkSDbOMgJHrLUUcMABCD>
X-ME-Received: <xmr:oKYga6Bw71lQvWQ0i5p6BJDs_qKbZB4q57ncwvANkDc6UNq0jLimwqbgoIGS5Op0P7PTm1XBYkfBD9UdbtX8S8GUDkY>
X-ME-Proxy-Cause: dmFkZTEUwH9J7C1Zh5IArbYaeD4qpXT8DButoKbgc6Gy2+PbiQX29p35NTp5gyBjspRz0p
 pcmiEGO3qL3901YhnyU4dGe5frpkMMjg5T2/iZwZLSvDXKuGrLoKaNgE3xYzTLKerUt7Fg
 nQDDIF+aQMf+Pj2+MKQfZF0OLs/svom4m8xw33eo+w3E6BGpmA3bJqyryUvlIHSNLHTNFR
 /SifYfkrHMmZXHzvnb3NxE4gILMqtdBDEkDOruJqYseJlF164KXKhrH4EUsOduHAvsyFOB
 n1VC5oniXlBwov+uh+4qNU0OM78pF7+sVhtYuntLAA+J0NO0b4hL6tyxN84tTIuGCYmdM1
 MWmyCt5xSb9cFVxJ7b9wT4sZS9HmBEIAxnjesfRefNn4G7pPVySZawxjujZLGks3Xp7fXb
 PiLslgeTOYhh1smB95WRsddsxwB6YB284CFDSN25uurg0RzDdgUWTbzCeURISJ2Fg0KkO+
 uhRZaWgUczFs2eX521AOnV4Q1VZ9rrgEc1ZDUFD9D9uP466BVDkA11VMdKUHi9n8DwNxe/
 WpfkIOCs3e085n+la7lGtRA4n2jQbASpsFbiQC9waoCApzG1Zk9JBW08ji+M7KC6lRKWGB
 tCN3vxQLxvqBR0yKUj7GbgnxZoM0rc+jhJMybBuCMSxHG1iZI+VaRPnU6QsA
X-ME-Proxy: <xmx:oKYgawiyWt7OiK2V6rR1E7gOcXP9ZwCatTs1i784bNXH8nZUu-4jLw>
 <xmx:oKYga_xNtLruXhnqKQU9xSZH5SaLIgTXMJZa7Fl4rdbmuyY4-lxqXw>
 <xmx:oKYga5182Rs7k2cc2pxXw2fboxfmi5Ma7fDU6wW4Onl824u70gdEiw>
 <xmx:oKYga8_xaM-w-JfwvP4qZjUZzbEFnL9xy6K7sPi-hjL7sxmm2vR6Jg>
 <xmx:oKYga9Zp1lasEROd69rzZ_cM7xEl2CKKE-39QWjAix_79duXl9xV3JfR>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 21:31:56 -0500 (EST)
Message-ID: <c5f26ceb73713211a2c368b17f635b6defd68106.camel@alistair23.me>
Subject: Re: [PATCH v2 08/11] target/riscv/tcg: use 'write_gva' to write
 mstatus.GVA
From: Alistair <alistair@alistair23.me>
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com, 
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, Palmer Dabbelt
 <palmer@dabbelt.com>
Date: Tue, 15 Dec 2026 12:31:54 +1000
In-Reply-To: <20261214162923.3653-9-daniel.barboza@oss.qualcomm.com>
References: <20261214162923.3653-1-daniel.barboza@oss.qualcomm.com>
 <20261214162923.3653-9-daniel.barboza@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.153;
 envelope-from=alistair@alistair23.me; helo=fhigh-b2-smtp.messagingengine.com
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
> We're doing some things we shouldn't w.r.t mstatus.GVA:
>=20
> 1 - we're setting it if we think GVA needs to be 1 but we're not
> =C2=A0 clearing it otherwise.=C2=A0 This causes GVA to retain its value f=
rom a
> =C2=A0 previous exception;
>=20
> 2 - there are cases where, with M-mode and V=3D0, we're still writing a
> =C2=A0 guest virtual address in tval.=C2=A0 HLV insns are one case where =
that
> =C2=A0 happens.=C2=A0 In the current logic, (env->virt_enabled && tval) i=
s the
> =C2=A0 only condition that GVA is set.=C2=A0 We're not considering the
> 'write_gva'
> =C2=A0 flag that, in this case, is being set correctly;
>=20
> 3 - there are other cases where (env->virt_enabled && tval) can be
> true
> =C2=A0 but GVA shouldn't be set.=C2=A0 An example is an illegal insn exce=
ption
> =C2=A0 taken into VS-mode into M: we're setting "tval =3D env->bins;" and
> =C2=A0 env->virt_enabled will be 'true' but the spec says that, for this
> =C2=A0 case, GVA will be zero.=C2=A0 Note that in that same label we're n=
ot
> =C2=A0 setting 'write_gva'.
>=20
> Note that 'write_gva' is correct for both (2) and (3).=C2=A0 It seems to
> be the case that this flag knows more about mstatus.GVA than the
> current
> existing (env->virt_enabled && tval) check and we should rely on it
> instead.
>=20
> Always write mstatus.GVA with 'write_gva' if we're trapping into M-
> mode
> and we have RVH.=C2=A0 This will ensure that we have the best guess
> available
> about GVA, either clearing it or setting it.
>=20
> Note: a small comment in 'mtval2' was added to clarify that it is
> independent of mstatus.GVA.
>=20
> Fixes: 9034e90ad995 ("target/riscv: Convert MSTATUS MTL to GVA")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4594
> Signed-off-by: Daniel Henrique Barboza
> <daniel.barboza@oss.qualcomm.com>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
> =C2=A0target/riscv/tcg/cpu_helper.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 8 +-
> =C2=A0tests/tcg/riscv64/system/meson.build=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 |=C2=A0 10 ++
> =C2=A0tests/tcg/riscv64/test-mstatus-gva-hlv.S=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0 91 +++++++++++++++
> =C2=A0tests/tcg/riscv64/test-mstatus-gva-illegal.S | 113
> +++++++++++++++++++
> =C2=A04 files changed, 219 insertions(+), 3 deletions(-)
> =C2=A0create mode 100644 tests/tcg/riscv64/test-mstatus-gva-hlv.S
> =C2=A0create mode 100644 tests/tcg/riscv64/test-mstatus-gva-illegal.S
>=20
> diff --git a/target/riscv/tcg/cpu_helper.c
> b/target/riscv/tcg/cpu_helper.c
> index 0d19579fed..0e9a6daba0 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -2412,10 +2412,12 @@ void riscv_cpu_do_interrupt(CPUState *cs)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
}
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
env->mstatus =3D set_field(env->mstatus, MSTATUS_MPV,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 env->virt_enabled);
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (e=
nv->virt_enabled && tval) {
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 env->mstatus =3D set_field(env->mstatus, MSTATUS_GVA,
> 1);
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 env->=
mstatus =3D set_field(env->mstatus, MSTATUS_GVA,
> write_gva);
> =C2=A0
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /*
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 * Note that mtval2 can be set even if mstatus.GVA is
> zero
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 * (e.g. double trap exceptions) so this is fine.
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 */
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
mtval2 =3D get_guest_phys_fault_addr(env, async, cause);
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
/* Trapping to M mode, virt is disabled */
> diff --git a/tests/tcg/riscv64/system/meson.build
> b/tests/tcg/riscv64/system/meson.build
> index d14a6871c0..c3b9d8a868 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -201,6 +201,16 @@ tests +=3D {
> =C2=A0=C2=A0=C2=A0=C2=A0 'cflags': cflags + ['-march=3Drv64gcvh'],
> =C2=A0=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> =C2=A0=C2=A0 },
> +
> +=C2=A0 'test-mstatus-gva-hlv.S': {
> +=C2=A0=C2=A0=C2=A0 'cflags': cflags + ['-march=3Drv64gcvh'],
> +=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> +=C2=A0 },
> +
> +=C2=A0 'test-mstatus-gva-illegal.S': {
> +=C2=A0=C2=A0=C2=A0 'cflags': cflags,
> +=C2=A0=C2=A0=C2=A0 'qemu_args': ['-cpu', 'max', qemu_args],
> +=C2=A0 },
> =C2=A0}
> =C2=A0
> =C2=A0if 'qemu-system-riscv64' in emulators
> diff --git a/tests/tcg/riscv64/test-mstatus-gva-hlv.S
> b/tests/tcg/riscv64/test-mstatus-gva-hlv.S
> new file mode 100644
> index 0000000000..f5fbe7df7f
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-mstatus-gva-hlv.S
> @@ -0,0 +1,91 @@
> +/*
> + * Test that a hlv fault will set mstatus.GVA.
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its
> subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#define MSTATUS_GVA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (1 << 38)
> +#define RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 21
> +
> +.option norvc
> +=09.text
> +=09.global _start
> +
> +_start:
> +=09/*
> +=09 * hlv accesses are done with the effective privilege of the
> +=09 * guest, so PMP applies even in M-mode.=C2=A0 Allow all memory.
> +=09 */
> +=09li=09t0, -1
> +=09csrw=09pmpaddr0, t0
> +=09/* NAPOT, RWX.=C2=A0 */
> +=09li=09t0, 0x1f
> +=09csrw=09pmpcfg0, t0
> +
> +=09lla=09t0, trap
> +=09csrw mtvec, t0
> +
> +=09/*
> +=09 * Enable two-stage translation (Sv39x4 in hgatp) pointing
> to an
> +=09 * empty (all zeroes) root page table in .data.=C2=A0 Sv39x4 root
> tables
> +=09 * are 16KiB and must be 16KiB aligned.
> +=09 */
> +=09lla=09=09t0, gstage_root_pt
> +=09srli=09=09t0, t0, 12
> +=09/* Mode =3D 8 (Sv39x4).=C2=A0 */
> +=09li=09=09t1, 8 << 60
> +=09or=09=09t0, t0, t1
> +=09csrw=09=09hgatp, t0
> +=09hfence.gvma=09zero, zero
> +
> +=09/* Set vsatp to Bare, i.e. guest virtual =3D=3D guest physical.=C2=A0
> */
> +=09csrw=09=09vsatp, zero
> +=09hfence.vvma=09zero, zero
> +
> +=09/* This should trigger a load guest page fault into M-mode.
> */
> +=09li=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 a0, 0x1000
> +=09hlv.w=C2=A0=C2=A0 a1, (a0)
> +
> +=09/* hlv must fault; reaching this point is an error. */
> +=09li=09a0, 1
> +=09j=09_exit
> +
> +trap:
> +=09/* Assert that we got ourselves a load guest-page fault.=C2=A0 */
> +=09csrr=09t0, mcause
> +=09li=09t1, RISCV_EXCP_LOAD_GUEST_ACCESS_FAULT
> +=09li=09a0, 2
> +=09bne=09t0, t1, _exit
> +
> +=09csrr=09t0, mstatus
> +=09li=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 t1, MSTATUS_GVA
> +=09and=09t0, t0, t1
> +=09li=09a0, 3
> +=09beqz=09t0, _exit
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
> +=09.balign=0916384
> +gstage_root_pt:
> +=09.space=0916384
> +
> +=09.balign=0916
> +semiargs:
> +=09.space=0916
> diff --git a/tests/tcg/riscv64/test-mstatus-gva-illegal.S
> b/tests/tcg/riscv64/test-mstatus-gva-illegal.S
> new file mode 100644
> index 0000000000..091443594c
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-mstatus-gva-illegal.S
> @@ -0,0 +1,113 @@
> +/*
> + * Test that an illegal instruction from VS mode into M mode
> + * does not set mstatus.GVA.
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its
> subsidiaries.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#define MSTATUS_MPP=09=09(0b11 << 11)
> +#define MSTATUS_MPV=09=09(1 << 39)
> +#define MSTATUS_GVA=09=09(1 << 38)
> +#define RISCV_EXCP_ILLEGAL_INST=092
> +
> +.option norvc
> +=09.text
> +=09.global _start
> +
> +_start:
> +=09lla=09t0, trap
> +=09csrw=09mtvec, t0
> +
> +=09/* All traps go to M-mode.=C2=A0 */
> +=09csrw=09medeleg, zero
> +
> +=09/*
> +=09 * We need to set PMP to avoid that 'mret' to lower priv
> +=09 * cause an insn access fault ...
> +=09 */
> +=09li=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 t0, -1
> +=09csrw=C2=A0=C2=A0=C2=A0 pmpaddr0, t0
> +=09/* NAPOT, RWX */
> +=09li=09t0, 0x1F
> +=09csrw=09pmpcfg0, t0
> +
> +=09/*
> +=09 * Set mstatus to drop into VS-mode:
> +=09 * - MPP (12:11) =3D 01 (S-mode)
> +=09 * - MPV (39) =3D 1 (V mode enabled)
> +=09 */
> +=09li=09t1, MSTATUS_MPP | MSTATUS_MPV
> +=09csrc=09mstatus, t1
> +=09li=09t1, (1 << 11) | MSTATUS_MPV
> +=09csrs=09mstatus, t1
> +
> +=09lla=09t0, vs_mode
> +=09csrw=C2=A0=C2=A0=C2=A0 mepc, t0
> +=09mret
> +
> +vs_mode:
> +=09/*
> +=09 * This should always throw an illegal insn excp
> +=09 * if we're not on machine mode.=C2=A0 In other words,
> +=09 * we'll go to 'trap'.
> +=09 */
> +=09csrr=09t0, mstatus
> +
> +=09/* If we're here we failed.=C2=A0 */
> +=09li=09a0, 1
> +=09j=09_exit
> +
> +trap:
> +=09/* Check for illegal insn cause.=C2=A0 */
> +=09csrr=09t0, mcause
> +=09li=09a0, 2
> +=09li=09t1, RISCV_EXCP_ILLEGAL_INST
> +=09bne=09t0, t1, _exit
> +
> +=09/*
> +=09 * In theory we could skip checks for MPP and MPV to
> +=09 * assert we came from VS-mode (what else could happen?).
> +=09 * Alas, life is hard, writing ASM tests is harder and
> +=09 * all sorts of weird stuff happens.
> +=09 */
> +=09csrr=09t0, mstatus
> +=09li=09a0, 3
> +=09srli=09t1, t0, 11
> +=09andi=09t1, t1, 0b11
> +=09li=09t2, 1
> +=09bne=09t1, t2, _exit
> +
> +=09li=09a0, 4
> +=09srli=09t1, t0, 39
> +=09andi=09t1, t1, 1
> +=09li=09t2, 1
> +=09bne=09t1, t2, _exit
> +
> +=09/* Finally, check if GVA is zero.=C2=A0 */
> +=09li=09a0, 5
> +=09li=09t1, MSTATUS_GVA
> +=09and=09t1, t1, t0
> +=09bnez=09t1, _exit
> +
> +=09/* We made it.=C2=A0 */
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
> +semiargs:
> +=09.space=0916

