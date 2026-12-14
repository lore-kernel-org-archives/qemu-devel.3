Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3104C606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=aucegypt.edu header.i=@aucegypt.edu header.a=rsa-sha256 header.s=google header.b=BMwmgoL1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdCDs-0001q1-Nl; Mon, 14 Dec 2026 15:00:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <abdallahfathi@aucegypt.edu>)
 id 1xdCDU-0001nU-Va
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 15:00:13 -0500
Received: from mail-lf1-x131.google.com ([2a00:1450:4864:20::131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <abdallahfathi@aucegypt.edu>)
 id 1xdCDP-0003QX-B6
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 15:00:09 -0500
Received: by mail-lf1-x131.google.com with SMTP id
 2adb3069b0e04-5c39cf38c31so2221468e87.3
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 12:00:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797278403; cv=none;
 d=google.com; s=arc-20260327;
 b=K69xc2V1wLCy8VrhgcqPLcWc++8fYdXoQ1cM695uqp2ndctQTYlvXLCjKJ4FQSdFkF
 qbWv9jJym6T/dNsDmEj6h8KWGvPTWGm0NCo8h2gGXEykMYP3qNMR2kB1viCUT56QJQng
 RmWAVE8NyyyCjUZPY+ZESifD6umXq8b5Zjsa+obwZtHhIs6ic4FmmTgB9nyrFdxlabZ1
 9adaqCgNpNrWGk5f7fuzcsR/xdtuTvYh2eN/Esb4VoxCiQsdWClhENB5RwOcKCSVA+Xl
 iJU0XXJX3HcpOXY0z9p0VRtLRf0Abq88BFRdalGKBsjLRmsG87fM3qVFsQ1NkD7w9cER
 z88Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=2DstuTytxmee50Z9G3MlttONlCaNLebQ4S91Yic2Byg=;
 fh=p8/6bgOrcyRXvNWzYKF74OmZ0ffK4w9/9okBpTlnf4w=;
 b=MfqNUwCHYSjn/oOmwtL06BemJwt8aLyPQp1zckzWbZ+0eOwamvvEc7PYgW40fisSxB
 atCvVs7r4ClX94qffFGlSnwVRTzfxhRw8NBOfOxBltjS3913l9hqeBAS30CCrraq5oZK
 0wkC5/MUtn4cMmDhfym4/n1pL4XXQMVfy1KPdpCR+qPh7vDP3fZ8J3kUOviIVuuFWK4a
 aLEASOwEE3jVEaOK2AjcoH4ttxArFWmSdcXDWq2V5McqC7sIHSszEyjtHDKZfBODSRdC
 l6i0Zz2eMYm1cal7VTcHg0Gqo1ZEJNcba7slqDLTXRyj5hPlbZ5LRJHiYh0HzznyH93Y
 YLpQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=aucegypt.edu; s=google; t=1797278403; x=1797883203; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2DstuTytxmee50Z9G3MlttONlCaNLebQ4S91Yic2Byg=;
 b=BMwmgoL1qiTxL3nhtlIs3F8aE+6TJQ2pwVF/iNYptqLvAPhm1fHjpv5xBzYOZzPGLs
 XqHFs0EXg/JJnB7fhi9B4SM19+UCDzE9iAVwiceackbkP7Z2RFU6MDl1JtHQ5944ytt2
 KnmgL1R/GqAe4DS8eIjqKG48rDTg4BZNJFfSI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797278403; x=1797883203;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2DstuTytxmee50Z9G3MlttONlCaNLebQ4S91Yic2Byg=;
 b=14CxKUOwIrS9V6QNi6pgobIGQbdlD3kWLCqGErxPo39u5Xv0prIlZc4lkzyVY0TGWP
 zgZDVBAtlJglsFLv3Wgoo7ShPffgfJojIIRFeTy89+7wZu6URKug7EReH8c/dXWQeyPX
 O47LwVUfdrWYoXqJWX/Uaob2JHeYvjLkB1XgBBS/UAll0IoIkJK121Now85+ZW6H8M01
 olMNY3UCWKIauPTCVHfYga7MEAUsQfjz6srtDtROikuQJIjVFwXdg0qqVQjntl05f7U0
 IRbwX4+Ee559QGw8W1U6nCr5j8gXPyQATCO2LiWzFsKE5PMYj1Do4SdGDYNBEYZxzvyr
 aKHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHhCVB1WXx8TmA+BWfNnUVwIGZ3oTxmfwn5buMcrKuawWldshBR6NuxzkyPoII0tOut3ZiF2YEADZnn@nongnu.org
X-Gm-Message-State: AB4q+uHwY/k0e9qZGYxXUHAmxyV9N+Xq0s0hiXfh8bQENp81yaYmMr23
 HXccLbwfPmhi1eEkNOuS4fj/qSXHOrxGacQBpPcypkEat8fxq66muBVxGR8OIG+x8B42PeAgxcU
 MxiQh0TKbc7O9b1ppnuQkDmwifTtL2p66Z6NUEoJv3PT1A3VuI65FLRDApWNvoDRj9hubVu2Qzx
 MUfyV61wfngF+I8FFikm4/
X-Gm-Gg: AZFdTZeYppFYwxlfnYRJM7oSei8o/Fri5T+lTa1EsH1Jv7McZOkPEhpssHbhmR79xI9
 WxogAE91P6TYGA8ffZc4YIF8T/HrsogbTOTrhT0cYw4r6plYT1uGgweJ+tyIbABihRSjFBEvl6j
 v0cUK5vRmHptz00qWLHlBsQbB1i/N9h0j5N6swyq+DfulcEVHHJziwtrCVSbu7eVQ5jxep87m/o
 nsfJypAc2PwXSot5mykrJd4Nw9LERlW4h8rsjHjxRk8+JYXxaYaGOh32yHPDX9wZBsZm+MX+n/Y
 eNNKfrpnoanZipE72goNqE+1pmF29JG7fqcbCUfG54BGnIF2D0KPbBrxxmp1CGXU5Rv71hzCVW1
 OrQ/d5JW94tKZmfela9OFIK4VR/D0xAUgvlCpmopCO4YcbHVa8LpFT5XsKCkIXtLmIJR5X9UAze
 WpXW8UJtQmKFbo1BHWpjDxoQ0435KyD3AO/sFW+buqHCFBSDBZladiyHnZtYA6wbAAxYljah8Ke
 AU=
X-Received: by 2002:ac2:5681:0:b0:5c1:4974:c15e with SMTP id
 2adb3069b0e04-5c53f097ba0mr12501e87.52.1797278403243; Mon, 14 Dec 2026
 12:00:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKBg-E3ygKb0MjcN7zj69Lrvpf9jH01rF23PKwbdfPxXz5ZhvQ@mail.gmail.com>
 <1a6a968e-6b8e-4fa5-86e6-137132ee41ab@tls.msk.ru>
In-Reply-To: <1a6a968e-6b8e-4fa5-86e6-137132ee41ab@tls.msk.ru>
From: Abdallah Mohamed Fathi Saber Afifi <abdallahfathi@aucegypt.edu>
Date: Mon, 14 Dec 2026 21:59:52 +0200
X-Gm-Features: Aa3M54pU99fsSwD1QyCibVIrG3co2P7KAkRramn2ocKjibJLENpPUJEmRD--CRU
Message-ID: <CAKBg-E08vxYWxPB4effY9MVmbK6GHxoDGObc1vgvzzEqTEQhrw@mail.gmail.com>
Subject: Re: stable-10.0: please pick 88b73373110b + 63b2c8de7139 (SVE2
 UQXTNB/UQXTNT wrong for 64-bit inputs >= 2^63)
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: qemu-stable@nongnu.org, qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 richard.henderson@linaro.org, peter.maydell@linaro.org
Content-Type: multipart/alternative; boundary="000000000000c9c9a506629d7c95"
Received-SPF: pass client-ip=2a00:1450:4864:20::131;
 envelope-from=abdallahfathi@aucegypt.edu; helo=mail-lf1-x131.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000c9c9a506629d7c95
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 12/14/26, Michael Tokarev wrote:
> This feels like a somewhat niche thing, no?

It is niche. It only shows when the vector is too long for TCG to expand
the instruction inline, which on an arm64 host means 1024 and 2048 bits.
So it affects people who use QEMU to run SVE2 code at vector lengths
their hardware doesn't have, usually to test it. That's how I found it.
The failure is a silent wrong result, not a crash, and that's the main
reason I asked.

> The result builds but I haven't tested it either.

I've tested it now, with qemu-aarch64 (linux-user, static) built from the
10.0.16 tarball, with and without the two commits, on an arm64 host, at
128, 256, 512, 1024 and 2048 bits:

- 10.0.16 as released has the bug: UQXTNB and UQXTNT on 64-bit elements
  return 0 for inputs >=3D 2^63 at 1024 and 2048 bits, the same as 10.0.13.

- 10.0.16 with 88b73373110b and 63b2c8de7139 gives the right result at
  every length.

- To check that the backport changes nothing else, I tested every helper
  whose code 63b2c8de7139 changes against a scalar reference, on edge and
  random inputs, at every length. That covers SQADD, UQADD, SQSUB, UQSUB
  and their reversed forms, SUQADD, USQADD, SQXTN, UQXTN, SQXTUN, SQSHRN,
  SQRSHRN, SQSHRUN and SQRSHRUN, in B and T forms, at every element size.
  Without the backport, UQXTNB/UQXTNT on 64-bit elements are the only
  wrong results. With it, everything is right, and the output matches
  11.1.4.

- Highway's SVE/SVE2 test suite gives the same results under the patched
  10.0.16 as under 11.1.4. Under unpatched 10.0.16, demote_test fails at
  1024 and 2048 bits.

I haven't run system mode, make check-tcg, or an x86 host.

> FWIW, unfortunately debian does not have 10.0.16 still

Thanks, that's good to know.

Thanks,
Abdallah

On Mon, Dec 14, 2026 at 9:31=E2=80=AFPM Michael Tokarev <mjt@tls.msk.ru> wr=
ote:

> On 12/14/26 21:46, Abdallah Mohamed Fathi Saber Afifi wrote:
> ...
> > Besides the clean-up, 63b2c8de7139 also fixes a wrong-result bug whose
> code is
> > still in 10.0.16. In 10.0.x, the out-of-line helpers for SVE2 UQXTNB an=
d
> UQXTNT
> > on 64-bit source elements use
> >
> >      #define DO_UQXTN_D(n)  do_sat_bhs(n, 0, UINT32_MAX)
> >
> > do_sat_bhs() takes int64_t, so a uint64_t input >=3D 2^63 becomes negat=
ive
> and
> > saturates to 0 instead of 0xffffffff. The inline expansion
> (gen_uqxtnb_vec,
> > unsigned umin) is correct, so the bug only shows when TCG calls the
> helper. On
> > my arm64 host that happens above 512 bits, so the instructions are wron=
g
> at
> > 1024 and 2048 bits and right at 128 to 512. 10.1.0 and later are correc=
t.
>
> This feels like a somewhat niche thing, no?
> I don't know what all these instructions does really.  And at the first
> sight,
> the change looks completely innocent and not a candidate for stable at
> all...
> until one reads your comment above.
>
> > I found this through Highway's demote_test (DemoteTo u64 -> u32/u16 on
> its SVE2
> > target). With Debian trixie's qemu-user 1:10.0.13+ds-0+deb13u1, it fail=
s
> at
> > 1024 and 2048 bits; with 11.1.4 it passes. With 10.0.13 at 1024 bits,
> UQXTNB
> > and UQXTNT of 0x8000000000000000 and 0xffffffffffffffff both give
> 0x00000000,
> > where they should give 0xffffffff. 0x7fffffffffffffff is correct.
> > target/arm/tcg/sve_helper.c is byte-identical in v10.0.13 and v10.0.16,
> so
> > 10.0.16 should behave the same. I haven't run 10.0.16 itself.
> >
> > On v10.0.16, the two commits apply cleanly in order; only the line
> offsets
> > change. I haven't built or tested the result.
>
> The result builds but I haven't tested it either.
>
> So, Richard, Peter, what do you think about this 63b2c8de7139 commit?
>
> FWIW, unfortunately debian does not have 10.0.16 still, - a queue with 3
> releases are
> pending review from the debian release team.  Debian bugs #1149847
> #1152521 #1156799.
>
> Thanks,
>
> /mjt
>

--000000000000c9c9a506629d7c95
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">On 12/14/26, Michael Tokarev wrote:<br>&gt; This feels lik=
e a somewhat niche thing, no?<br><br>It is niche. It only shows when the ve=
ctor is too long for TCG to expand<br>the instruction inline, which on an a=
rm64 host means 1024 and 2048 bits.<br>So it affects people who use QEMU to=
 run SVE2 code at vector lengths<br>their hardware doesn&#39;t have, usuall=
y to test it. That&#39;s how I found it.<br>The failure is a silent wrong r=
esult, not a crash, and that&#39;s the main<br>reason I asked.<br><br>&gt; =
The result builds but I haven&#39;t tested it either.<br><br>I&#39;ve teste=
d it now, with qemu-aarch64 (linux-user, static) built from the<br>10.0.16 =
tarball, with and without the two commits, on an arm64 host, at<br>128, 256=
, 512, 1024 and 2048 bits:<br><br>- 10.0.16 as released has the bug: UQXTNB=
 and UQXTNT on 64-bit elements<br>=C2=A0 return 0 for inputs &gt;=3D 2^63 a=
t 1024 and 2048 bits, the same as 10.0.13.<br><br>- 10.0.16 with 88b7337311=
0b and 63b2c8de7139 gives the right result at<br>=C2=A0 every length.<br><b=
r>- To check that the backport changes nothing else, I tested every helper<=
br>=C2=A0 whose code 63b2c8de7139 changes against a scalar reference, on ed=
ge and<br>=C2=A0 random inputs, at every length. That covers SQADD, UQADD, =
SQSUB, UQSUB<br>=C2=A0 and their reversed forms, SUQADD, USQADD, SQXTN, UQX=
TN, SQXTUN, SQSHRN,<br>=C2=A0 SQRSHRN, SQSHRUN and SQRSHRUN, in B and T for=
ms, at every element size.<br>=C2=A0 Without the backport, UQXTNB/UQXTNT on=
 64-bit elements are the only<br>=C2=A0 wrong results. With it, everything =
is right, and the output matches<br>=C2=A0 11.1.4.<br><br>- Highway&#39;s S=
VE/SVE2 test suite gives the same results under the patched<br>=C2=A0 10.0.=
16 as under 11.1.4. Under unpatched 10.0.16, demote_test fails at<br>=C2=A0=
 1024 and 2048 bits.<br><br>I haven&#39;t run system mode, make check-tcg, =
or an x86 host.<br><br>&gt; FWIW, unfortunately debian does not have 10.0.1=
6 still<br><br>Thanks, that&#39;s good to know.<br><br>Thanks,<br>Abdallah<=
br></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"l=
tr" class=3D"gmail_attr">On Mon, Dec 14, 2026 at 9:31=E2=80=AFPM Michael To=
karev &lt;<a href=3D"mailto:mjt@tls.msk.ru">mjt@tls.msk.ru</a>&gt; wrote:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex=
;border-left:1px solid rgb(204,204,204);padding-left:1ex">On 12/14/26 21:46=
, Abdallah Mohamed Fathi Saber Afifi wrote:<br>
...<br>
&gt; Besides the clean-up, 63b2c8de7139 also fixes a wrong-result bug whose=
 code is<br>
&gt; still in 10.0.16. In 10.0.x, the out-of-line helpers for SVE2 UQXTNB a=
nd UQXTNT<br>
&gt; on 64-bit source elements use<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0 #define DO_UQXTN_D(n) =C2=A0do_sat_bhs(n, 0, UINT3=
2_MAX)<br>
&gt; <br>
&gt; do_sat_bhs() takes int64_t, so a uint64_t input &gt;=3D 2^63 becomes n=
egative and<br>
&gt; saturates to 0 instead of 0xffffffff. The inline expansion (gen_uqxtnb=
_vec,<br>
&gt; unsigned umin) is correct, so the bug only shows when TCG calls the he=
lper. On<br>
&gt; my arm64 host that happens above 512 bits, so the instructions are wro=
ng at<br>
&gt; 1024 and 2048 bits and right at 128 to 512. 10.1.0 and later are corre=
ct.<br>
<br>
This feels like a somewhat niche thing, no?<br>
I don&#39;t know what all these instructions does really.=C2=A0 And at the =
first sight,<br>
the change looks completely innocent and not a candidate for stable at all.=
..<br>
until one reads your comment above.<br>
<br>
&gt; I found this through Highway&#39;s demote_test (DemoteTo u64 -&gt; u32=
/u16 on its SVE2<br>
&gt; target). With Debian trixie&#39;s qemu-user 1:10.0.13+ds-0+deb13u1, it=
 fails at<br>
&gt; 1024 and 2048 bits; with 11.1.4 it passes. With 10.0.13 at 1024 bits, =
UQXTNB<br>
&gt; and UQXTNT of 0x8000000000000000 and 0xffffffffffffffff both give 0x00=
000000,<br>
&gt; where they should give 0xffffffff. 0x7fffffffffffffff is correct.<br>
&gt; target/arm/tcg/sve_helper.c is byte-identical in v10.0.13 and v10.0.16=
, so<br>
&gt; 10.0.16 should behave the same. I haven&#39;t run 10.0.16 itself.<br>
&gt; <br>
&gt; On v10.0.16, the two commits apply cleanly in order; only the line off=
sets<br>
&gt; change. I haven&#39;t built or tested the result.<br>
<br>
The result builds but I haven&#39;t tested it either.<br>
<br>
So, Richard, Peter, what do you think about this 63b2c8de7139 commit?<br>
<br>
FWIW, unfortunately debian does not have 10.0.16 still, - a queue with 3 re=
leases are<br>
pending review from the debian release team.=C2=A0 Debian bugs #1149847 #11=
52521 #1156799.<br>
<br>
Thanks,<br>
<br>
/mjt<br>
</blockquote></div>

--000000000000c9c9a506629d7c95--

