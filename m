Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C830606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=b7olUPxZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYVe-00082x-6u; Tue, 15 Dec 2026 14:48:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xdYVa-00081q-Bf
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:48:22 -0500
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xdYVY-0001MX-6g
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:48:22 -0500
DKIM2-Signature: i=1; m=1; t=1797364097; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:tPAfgxs32GNEfBtHodJwl/RvxmEE
 yJ6n6lOofj5tkRNlbQzyWDQ9TN+GMRJQRlyXItCSZ3IBjlnBqaLxz9rCqqCNn3NFOSTDL8kwJdm
 SS4kCa4MxPhOfEaRW2CG18PEur2eyf1D3Hj2ATMD2Qzstm4BPgvbDn2TjU7kpXB5vnc3TxBquyV
 dBwQffnJltCt6EkUf8iJCVAOOMRv4P5Z5hEMOSH/YlPV2jGQCkvyPnv2+uEH5w1Vxi2A4yxpU/V
 Q/fgNoTv1BF/JXni+KDn3mh18W0TGYglpmjhsPF9nMmAAz1K2XzQUoMhBYE87XeS8WCKCgexU4d
 hr82/NlScrRzZQ==;
Message-Instance: m=1; h=sha256: aBWHBV9QQD7WMNHphYP1puQ67G+6rO7f/vBkRO2dh8Q=:
 ilHiNLoY9IK2dNfnEkd4DXRbealFUgQYvcvMU3muinc=, sha512:
 XuMqbAIhvqw9bUdkzJZugLcb25ALn6SB+IcaqZBXWdUVQTPq7cfZfZhyTSzj8NTFk7HT/4mt+tqltVbQhkOjqg==:
 1v29hNd26uXNLGXc20EhJMLis3Gmx88v7t/mcFJlW6kyOz9zIBvZb6zVE1eTNcSFMzXK5u5Mb0QyTEQUBw5slA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797364093; x=1797968893; i=deller@gmx.de;
 bh=teZJDahr+jUxwRfAj7l9BwdcLxi5mMADchU8iQijpg4=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=b7olUPxZyuSfuopLJRS97BCY8YmGeLUiVUXo+U0OdVmLGQKZX9EyiM4pdGxjr9m6
 Pr7dKh8+eqkP7Eg9w8V4EotCjjuI25QqxDeRKtV8HRffUIZpk1PF9TJSO5srkADYz
 Y6SBjzf9u93kUl+fILwAaP+y0dvDPsXoYxejdbLWlrnArkIg5uTBZKK7jpdpX3Ops
 85KOy5sQT1+R/XifdFCqQVk7/ybMcMuqUl+vVK/WyymnWR4VMTR10GAKW5TOuxavb
 5jxwE6zUyL8x1m9AG67DsxNu/J4uxb2LVKJdiOxfjZyPIvYjyNC+K9+PKsfk/cqrG
 UtJYWfXg1vE5kY5eRw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MFsUv-1xckD41GCV-00HNHQ; Tue, 15
 Dec 2026 20:48:13 +0100
Message-ID: <60cdb193-56f9-4558-9bf8-40c2d246a85a@gmx.de>
Date: Tue, 15 Dec 2026 20:48:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: align target_time64_t like a pair of longs
To: TAKANO Mitsuhiro <takano32@gmail.com>, qemu-devel@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>
Cc: Laurent Vivier <laurent@vivier.eu>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261215145809.1172873-1-takano32@gmail.com>
 <CAFEAcA-hd6nNyMp54Ae2kxSMc6OcDxvYw6UDxRQNq96XO3HvbQ@mail.gmail.com>
 <4d7274d3-e513-420d-b0d5-e1aeb5305955@gmx.de>
 <CAFEAcA81naW_DUqKesgepLU1z4h4xtyhHRojurk2SSagQrmigg@mail.gmail.com>
 <c1cc7688-5784-436d-91d8-9044782ce91c@gmx.de>
 <179735756230.1293641.8143149842092578218@gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <179735756230.1293641.8143149842092578218@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:TZm3ld3hXny4JYPlAuuC5vEyd++s55PbIsgx8wVDdqJE4lAftqd
 E91AZXILKc/9P1Y3LkVauQ/MNJGDtDWyN/KJC637G95OuvDoJt0lDd5FN5pkxVhN0Mk2MVT
 NX9Uty5DZqwXnzu98ONqTovMld9GJJqKKpRhWuadQRSUXAJymG1b7Bp25G7/BezqaJLqK+9
 sQ3KjAOvNem9/ILotkvyw==
UI-OutboundReport: notjunk:1;M01:P0:M2SxJtHcauQ=;syfBSeYr+VxVA2DVrBlP/OIBLSj
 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
 OmT/8SCyF6JIfqCF6dPoY=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 18:59, TAKANO Mitsuhiro wrote:
> Hi Helge,
>=20
> thanks for the details.  I am not sure I follow the claim that the kerne=
l
> stores 64-bit time64_t in native format for a 32-bit task.

I think there is a misunderstanding...?
With "stores in native format" I only meant, that on big endian systems
the higher 32-bit word is stored first, while on little-endian systems
the higher 32-bit word is stored last.
The comment in the kernel generic header file is wrong and misleading.

> The kernel's q_stime is a time64_t, but what a 32-bit task receives
> is struct msqid64_ds from its arch header:
>=20
> - ipc/msg.c, msgctl_stat(): p->msg_stime =3D msq->q_stime is uncondition=
al,
>    and inside the #ifndef CONFIG_64BIT block there is
>=20
>        p->msg_stime_high =3D msq->q_stime >> 32;
>=20
>    so a 32-bit kernel writes the time as two words.  The compat path,
>    copy_compat_msqid_to_user(), fills struct compat_msqid64_ds, two
>    compat_ulong_t per timestamp as well.
> - For arm, that header is the asm-generic one: msg_stime and
>    msg_stime_high are unsigned long, 4-byte aligned, low half first.  I
>    only looked at arm and MIPS, not the other big-endian headers.
> - MIPS has its own header; the __MIPSEB__ variant puts msg_stime_high
>    first.
>=20
> glibc matches: in a time64 build its struct msqid_ds is 8-byte aligned,
> but msgctl() converts to struct kernel_msqid64_ds (two unsigned longs
> per timestamp) before the syscall.
>=20
> What I measured, with the repro binary (sysv-ipc-struct-be, glibc) on
> 9 linux-user targets: with the old 8-byte alignment, arm, mips and
> mipsel fail -- IPC_STAT reports msg_qnum=3D3 and a shifted msg_lspid,
> and on arm IPC_SET loses msg_qbytes; with the 4-byte alignment they
> pass.  Five of the other six pass either way; s390x has an unrelated
> failure (mode=3D0) in both.  The test I added (test_msg() in linux-test.=
c)
> ran on 7 of those targets and only checks the fields after the
> timestamps, so it pins the alignment, not the word order.
>=20
> So could you point me to where the kernel writes the 8-byte layout for
> a 32-bit task (CONFIG_64BIT=3Dn)?=20

I did not say this.

> If it is the 8-byte layout, then the asm-generic header is wrong and
> I will withdraw the patch; if it is the pair of longs, v2 has the
> alignment a 32-bit guest expects,=20

The "pair of longs" is correct.
Your v2 patch seems correct to me.

> and the m68k word order is the
> separate issue you describe -- v2 leaves it alone (the alignment is 2
> on m68k before and after), and that one is for the m68k folks to
> decide.

Yes.

> On the header comment: the comment I wrote in v2 quotes it.  If it is
> wrong and is going away, say so and I will send a v3 that drops my
> comment and leaves just the alignment change.
Your patch seems good.

Helge

