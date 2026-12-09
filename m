Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4986606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1mvidE9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbDLM-0006pO-1h; Wed, 09 Dec 2026 03:48:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mirzaalqassim1@gmail.com>)
 id 1xb7fd-0007rb-Qp
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:44:46 -0500
Received: from mail-ed2-x07.google.com ([2a00:1450:4864:33::7])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mirzaalqassim1@gmail.com>)
 id 1xb7fa-0008Hi-3Q
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:44:41 -0500
Received: by mail-ed2-x07.google.com with SMTP id
 4fb4d7f45d1cf-6b71d7b8fbaso168833a12.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:44:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796784275; cv=none;
 d=google.com; s=arc-20260327;
 b=h2EPN27p1MQWWG71qZq6VszGTB3mlZWWlIgbkL4q1XFyU7WynBs1/9nrpPfPrrPC0e
 7YlP6cPGDz9eeyzAiq0AfocXVTaZxYraiEWDXoBDTdHYt1QsRNCxfVZlU/ufn3BSjKw0
 uh+bNngbTNWT5DHqloMlscf51XYOewwTuOkGmPsTSJYk96oUzWsMakqzmFh1s/AT1gdB
 hEwBXEGbGL9j5VW/faXZdm+hPAEmfkTvkPq0KbJPc9d06g43QpdXPDQ52KZPuvACERbc
 qU3P77Q0LSiMxG/RP9MIx4hCQWHfUvN6Aa8xtSrk5Vj3n/pQeHsBZpkEoafrvLSA1PwA
 uMow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=WnyGX/AQwNIJYzYGGbgnSe0i8Rtf1rk3aVTToF3x+2s=;
 fh=MmLbUYMFRk+lJjthCIVqr42l66o0jnBuoFM0CcrBzlo=;
 b=BP71y6pIlez2cBRHEJykZdzHBEBPL/rgYNRX3deCavckC4iDrUzdDojGcYfeUhSs/1
 Qq+0KezM6iI6LTO8bFIXlGzG1x9kshr480D0oLYhLSWlrqItVQIhivgVoyUcGtCtk2B7
 j8JI8xicAS1sxZuKVd/TCKyHTTfh1KCV+Al6ROBQu+mcusAVe28HyLHsdFMnvKA6CfaR
 MSp7cDkUxxRRQt1pStvCKatw5a7fB79Dg9+w3fOB78OTlBkTJwG5HuGUe6ccys0GtLuM
 G9WiTp4VmKcGIa74EERRc1DmPU8CPe1QWf29g86B6EJ8o916K/AMD8zrJqqgjJXXDXgC
 S+uA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796784275; x=1797389075; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WnyGX/AQwNIJYzYGGbgnSe0i8Rtf1rk3aVTToF3x+2s=;
 b=I1mvidE9j5uwL6e7RLNiyeNetwALXQ7F2nJ0k1Pn6YhTcpjlzG53u4y6GxgJd/hV1H
 O8JILfnqvZPNP2AILsg7ekgHU0CLLNPvqFZcEfTq0ErtSKmgujfAT6599MBbNRPhSx9R
 VWSMTzZT4wTcQiDM2Bn3IjCUkmjUWs85HmAw3g/+4tsiTfW3dc0QtXFoIPSu4DNj3mc7
 t3CM84KOV2HWhb1Q4L8zLJonmzJuUTiSqA9TRVgC7pS50dnddqu4ejSMOJFDV+OWIY6x
 E5X53mz4zmAswG92lDUudHB5unrlZ6CK1AMJ0sNoicBSm2X4AgwNjV/1rOseL/g0XOMg
 I9nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796784275; x=1797389075;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WnyGX/AQwNIJYzYGGbgnSe0i8Rtf1rk3aVTToF3x+2s=;
 b=H+ZqiOKaQJeTa1S9wiz46j6fgsmc4ezIBzoeNC4nrV5Zpgsx9Bp6mwNlPQU482/V1s
 tyYRZvm7RHj9PPQAGqyYSbScUSLLaVWxUAaswHCy1TafrckpB8nleDENVrnvLH/MpM9N
 3Jup8BpbbHTA0uYHjM96Dwd7tZN4JIg+ADXXsob7+sFCRB//PPdEvAnUNIyfWbTYRJ8/
 P0u+ISRaZEHuT8MKUG/zxeI01r5dXjX7aU0S8CI2HrLbNowomBvJEVNtRDb8P/9OvtIy
 S/BXqh8t61oGs4A524Oq/mhBuWTbXDdRXyWo8mHnAd7lJluYzSvKV4DWU4bEIq7kO+AQ
 CC6A==
X-Gm-Message-State: AB4q+uHzgVQTAwszmoD7/iM7kQGkHimK+NuiXRgcy8JdP0FkG8hKiUEu
 0s2YbmLlXqhRWsDdeTSx0yUuO5EEHsmOi0ISDLehIbbn5yDiNDzDyWlI8WS7FsbNUAe5uDz/2tI
 /xQm4W6QlCYTwBHdJB/EyOJd4RlznFDTh7jjCUvq5Zw==
X-Gm-Gg: AZFdTZct8O1ZMADNFZ9pkFOMzsfmH1wpGPF74Hmsrb7Z2w0v1C9Qlh64VVH1BVklMRz
 hLYMxlUhY+auOk03a+6OqNiisEPK8+rwRY4QErkGTcO+R2gQlscjou0XBb3+4nbGpAG6v3XuZ4o
 PZWIWogCSuj1NnhXoshE8sUzF/0fWEM7QCNHeDaLTIxPYEcWPd1voT6dgdbzgOo3OJGe8+TDTWf
 ld0NbiOHM+xo8Is9TjBwMuqWCHFPsEMce27227C75VexBOhdpvkVK9PXK4g835pFFZxYNpY87TB
 Xq+/dT49uu5dgmi58SLj0vtaGWir0Di3E8rNGnUCtOygH+as4BS36bs+OIIlAJWnmaQSlaDI3PV
 qn/BoRsAYqPxJ9judHlEHfX28Lx5jnwI3Qol2JWwstkK0HT3bFuE+C02pFYU6d1lrsatKkzK/kL
 f7NZyIsas9Wr0IWPsaZAW8bIaKnifCA9FwA8YH4Ts8Zuk0DOFRR5XK5nA=
X-Received: by 2002:a05:6402:5106:b0:6b7:b872:27c0 with SMTP id
 4fb4d7f45d1cf-6be65fd7921mr574662a12.44.1796784274895; Tue, 08 Dec 2026
 18:44:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mirza Al Qassim <mirzaalqassim1@gmail.com>
Date: Wed, 9 Dec 2026 05:44:23 +0300
X-Gm-Features: Aa3M54pbYlDoHdPhzVv2Tq11vtQXmXrQwifOmCb-f08iTSwkrhXLmL2-HAo2RSQ
Message-ID: <CAKv92hoF0wXUP86+XEg_wb3P2JXuLpjJtuQ8rxSd6PecY0agqA@mail.gmail.com>
Subject: [RFC] tcg/x86_64: AMD host guarantee for scalar MO_ATOM_WITHIN16
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org
Content-Type: multipart/alternative; boundary="00000000000071784c06622a704c"
Received-SPF: pass client-ip=2a00:1450:4864:33::7;
 envelope-from=mirzaalqassim1@gmail.com; helo=mail-ed2-x07.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) AC_DIV_BONANZA=0.001, BAYES_00=-1.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_KAM_HTML_FONT_INVALID=0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 09 Dec 2026 03:48:07 -0500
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=AC_DIV_BONANZA,BAYES_00,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000071784c06622a704c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

https://github.com/qemu/qemu/commit/c7093e3704ab5d0bef4fa44fb6fa76ff5565c89=
f

Commit c7093e37 enables MO_ATOM_WITHIN16 for the x86-64 TCG host backend
and cites Intel SDM Vol. 3A =C2=A711.1.1. What architectural guarantee are =
we
relying on for AMD hosts?

Consider mov rax, [rdi+4] and mov [rdi+4], rax with rdi aligned to 16 bytes
and pointing to ordinary WB RAM. The 8-byte operand crosses an aligned
8-byte boundary and fits wholly inside one aligned 16-byte block. Intel=E2=
=80=99s
scalar cache-line guarantee covers this.

but AMD=E2=80=99s APM describes a different guarantee in Vol. 2, =C2=A77.3.=
2
(publication 24593, rev. 3.46):

Cacheable, naturally-aligned single loads or stores of up to a quadword are
atomic on any processor model, as are misaligned loads or stores of less
than a quadword that are contained entirely within a naturally-aligned
quadword. Misaligned load or store accesses typically incur a small latency
penalty. Model-specific relaxations of this quadword atomicity boundary,
with respect to this latency penalty, may be found in a given processor's
Software Optimization Guide.

Misaligned accesses can be subject to interleaved accesses from other
processors or cache-coherent devices which can result in unintended
behavior. Atomicity for misaligned accesses can be achieved where necessary
by using the XCHG instruction or any suitable LOCK-prefixed instruction.

Processors that report CPUID Fn0000_0001_ECX[AVX](bit 28) =3D 1 extend the
atomicity for cacheable, naturally-aligned single loads or stores from a
quadword to a double quadword.


Section 7.3.2 limits the AVX extension to naturally aligned accesses. Its
baseline guarantee for misaligned accesses requires the operand to fit
inside one naturally aligned 8-byte block. The 8-byte MOV at offset 4 falls
outside both guarantees in that section, even on an AVX-capable AMD
processor.

Is there a published AMD guarantee for single-copy atomicity of ordinary
2-, 4-, and 8-byte MOV loads and stores whose operands fit in one aligned
16-byte block of WB memory? If the guarantee is family-specific, which
families are covered and how should a JIT identify them? If someone on the
list has an AMD architecture contact, could you route this question to them=
?

A published guarantee would give QEMU and other emulators a basis for using
a single scalar MOV for these accesses. If existing CPUs can only be
covered by family-specific documentation, a CPUID-enumerated guarantee on
future CPUs would let JITs select the same lowering directly.

--00000000000071784c06622a704c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><a href=3D"https://github.com/qemu/qemu/commit/c7093e3704a=
b5d0bef4fa44fb6fa76ff5565c89f">https://github.com/qemu/qemu/commit/c7093e37=
04ab5d0bef4fa44fb6fa76ff5565c89f</a><br><span style=3D"background-color:tra=
nsparent"><br>Commit </span><code dir=3D"ltr" style=3D"background-color:tra=
nsparent">c7093e37</code><span style=3D"background-color:transparent"> enab=
les </span><code dir=3D"ltr" style=3D"background-color:transparent">MO_ATOM=
_WITHIN16</code><span style=3D"background-color:transparent"> for the x86-6=
4 TCG host backend and cites Intel SDM Vol. 3A =C2=A711.1.1. What architect=
ural guarantee are we relying on for AMD hosts?<br></span><span style=3D"ba=
ckground-color:transparent"><br>Consider </span><code dir=3D"ltr" style=3D"=
background-color:transparent">mov rax, [rdi+4]</code><span style=3D"backgro=
und-color:transparent"> and </span><code dir=3D"ltr" style=3D"background-co=
lor:transparent">mov [rdi+4], rax</code><span style=3D"background-color:tra=
nsparent"> with </span><code dir=3D"ltr" style=3D"background-color:transpar=
ent">rdi</code><span style=3D"background-color:transparent"> aligned to 16 =
bytes and pointing to ordinary WB RAM. The 8-byte operand crosses an aligne=
d 8-byte boundary and fits wholly inside one aligned 16-byte block. Intel=
=E2=80=99s scalar cache-line guarantee covers this.<br></span><span style=
=3D"background-color:transparent"><p>but AMD=E2=80=99s APM describes a diff=
erent guarantee in Vol. 2, =C2=A77.3.2 (publication 24593, rev. 3.46)<span =
style=3D"background-color:transparent">:</span></p></span><blockquote style=
=3D"margin:0 0 0 40px;border:none;padding:0px"><span style=3D"background-co=
lor:transparent"><div style=3D"text-align:left"><span style=3D"background-c=
olor:transparent">Cacheable, naturally-aligned single loads or stores of up=
 to a quadword are atomic on any processor=C2=A0</span><span style=3D"backg=
round-color:transparent">model, as are misaligned loads or stores of less t=
han a quadword that are contained entirely within a=C2=A0</span><span style=
=3D"background-color:transparent">naturally-aligned quadword. Misaligned lo=
ad or store accesses typically incur a small latency penalty.=C2=A0<span st=
yle=3D"background-color:transparent">Model-specific relaxations of this qua=
dword atomicity boundary, with respect to this latency penalty,=C2=A0</span=
><span style=3D"background-color:transparent">may be found in a given proce=
ssor&#39;s Software Optimization Guide.<br><br></span></span></div></span><=
span style=3D"background-color:transparent"><div style=3D"text-align:left">=
<span style=3D"background-color:transparent">Misaligned accesses can be sub=
ject to interleaved accesses from other processors or cache-coherent=C2=A0<=
/span><span style=3D"background-color:transparent">devices which can result=
 in unintended behavior. Atomicity for misaligned accesses can be achieved=
=C2=A0</span><span style=3D"background-color:transparent">where necessary b=
y using the XCHG instruction or any suitable LOCK-prefixed instruction.</sp=
an></div></span><span style=3D"background-color:transparent"><div style=3D"=
text-align:left"><span style=3D"background-color:transparent"><br>Processor=
s that report CPUID Fn0000_0001_ECX[AVX](bit 28) =3D 1 extend the atomicity=
 for=C2=A0</span><span style=3D"background-color:transparent">cacheable, na=
turally-aligned single loads or stores from a quadword to a double quadword=
.</span></div></span></blockquote><span style=3D"background-color:transpare=
nt"><br><div><div><div><div><div><div><div><div><div><div><div><div><div><d=
iv><div><div><div><p>Section 7.3.2 limits the AVX extension to naturally al=
igned accesses. Its baseline guarantee for misaligned accesses requires the=
 operand to fit inside one naturally aligned 8-byte block. The 8-byte <code=
 dir=3D"ltr">MOV</code> at offset 4 falls outside both guarantees in that s=
ection, even on an AVX-capable AMD processor.</p><p><span style=3D"backgrou=
nd-color:transparent">Is there a published AMD guarantee for single-copy at=
omicity of ordinary 2-, 4-, and 8-byte </span><code dir=3D"ltr" style=3D"ba=
ckground-color:transparent">MOV</code><span style=3D"background-color:trans=
parent"> loads and stores whose operands fit in one aligned 16-byte block o=
f WB memory? If the guarantee is family-specific, which families are covere=
d and how should a JIT identify them? If someone on the list has an AMD arc=
hitecture contact, could you route this question to them?</span></p></div><=
/div></div></div></div></div></div></div></div></div></div></div></div></di=
v></div></div></div></span><span style=3D"background-color:transparent"><br=
>A published guarantee would give QEMU and other emulators a basis for usin=
g a single scalar </span><code dir=3D"ltr" style=3D"background-color:transp=
arent">MOV</code><span style=3D"background-color:transparent"> for these ac=
cesses. If existing CPUs can only be covered by family-specific documentati=
on, a CPUID-enumerated guarantee on future CPUs would let JITs select the s=
ame lowering directly.</span><h3></h3></div>

--00000000000071784c06622a704c--

