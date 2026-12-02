Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9971F606A329
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsdimp-com.20260707.gappssmtp.com header.i=@bsdimp-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PcYl2kyz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYoG5-0003cn-Mo; Wed, 02 Dec 2026 12:36:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wlosh@bsdimp.com>) id 1xYoG3-0003cG-Ge
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 12:36:43 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wlosh@bsdimp.com>) id 1xYoFz-0004bR-Ui
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 12:36:42 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f04fab527eso100139815ad.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 09:36:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796232995; cv=none;
 d=google.com; s=arc-20260327;
 b=EOq3z2SixmFXSddgj1XAGA1ITuFuYkNRukK3wKcpd/fyEnBogH5ahtzWGdB7X6e1uZ
 Jws6gukrIiSlszMG7k6E97zkw2FCRiKw46Ngybmq7CzUezaFkjTFIxo8o1om/HO03rZf
 VWVKEZPk1rLwzVdbKM96DB1oj38g2STXH2eXiHsH/lJvXWHX68RkV78jTqxgef3M/oEg
 KcBNq+zMDpNfiYQuCUSASUAfRydBP25HWylJa4ISk46MQ+22/XwYZHHoV/ZTgCenLgeL
 WrMlVli+W3FabRYrcQ25OQGK/ksAtLefYBphGjh3He6S2ta4ZiDR7gn0TfRJrhiUXJdI
 LKBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=dTLYHJyMd47usv3VlmgtpOJo8sRNBac+xOjwCrc6Q88=;
 fh=65tx8ExKXfukRu/i5KEpi/xH8pWWig3PHi2YDAxmyyU=;
 b=AfnJs2wvvfhyciBj0YLf/IJjyiZ4zWmeEsI1RtQvkOHJEmjaqY2649bJQXEKsBPzHh
 7u525q2OjDLnHOo4lWBq595hPhX72T19K3yMv2E7whZPpPEumMfuShy2q7xxdteAHYrK
 d+cHkl/q9hXGy6xMutz6bL4v87tLNj+WXfkDQyOU5rGxbPirM++vYF6AlWi9LKH/Z3sU
 b7vwmKQG2/0mc++DQlw6BTZujYF8cCvqdd7r+V0RZjMHAYipFzd3en2kQgsC7ax3fLAa
 2d9nk1uoqC9zui1VHjjr3HAJKI2x0XmajpPOGMBQ80rEwnXfLWrhjTcHi1EoRMXf6UzJ
 +Lnw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bsdimp-com.20260707.gappssmtp.com; s=20260707; t=1796232995; x=1796837795;
 darn=nongnu.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dTLYHJyMd47usv3VlmgtpOJo8sRNBac+xOjwCrc6Q88=;
 b=PcYl2kyzRRTXB8tHr1GoBklrPtr10H4yyOFpz6sFLG3DkbB68D4q6OYhPmzBht0Jib
 ftba6VdXkPzp0xH6llDSVQv7VAf5gdsCD+nGNBuyZlBl0tnicA6//1KLPog9qmY0aTK5
 A7tPMdthlOCRE5fmv+RWsZrTnwjcToVVsog3MOoaW6Ct3Gp/NPUwRgKq9YesUiaUHYYB
 +5S3ZGuzbH2XqbU7Hfsebi2yKRx5fhSJ03AllWOrFNdR9nQLDigH3chQI1Jh59R5KSCf
 cEMSl22+iljQFzKJsJcC2oip9XLiRr/t/Q9FgPvI+Fl1PKpvcgnJIUpvEnvDF3ttz0+5
 Cuyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796232995; x=1796837795;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dTLYHJyMd47usv3VlmgtpOJo8sRNBac+xOjwCrc6Q88=;
 b=govygD2o//euXDykWbwop37Ff6vbEBpMkZgnhL7pKRquAZu8/sOdQU1ONIt2I41t2z
 wCslRDzNCmuimESRNt6N0Wspg/XTNHmmSAxb4A1++UkH8X1OpmhViMVwLujoCBU/jbC3
 DOK627qLflh9jLhvYpYu11YgXEaqtmeU/BU1tDR+EhbRBoca2nPtZzrdoS7DYglizEN9
 A9UWnYRu7F35kEfryqrwgWKFhPAzYPau6vSjka31iZslgMPfiwEUX98swvFbCqC+puap
 MJ7emv/r+pCc2Ft5D60B3bG7Fkur0lwWELsP2BUBeudU7y87NfcrsjpfaRN9SVOq/1RZ
 MCjQ==
X-Gm-Message-State: APuU4Z9Ls28vVNabPeUnXkCQAglJKmEbPHw1K3fhfyz/GBD3j7fp5ogI
 BtQ2DECAuXWeWF4h/OTr+sskUh1WuKwHpPFb8GhdsjJYT6IFwd/Bx6Z8cVYK6+GRLfHh8lVqFOh
 +Kll38+Jt6WacPr0EGIswajZKdZUsIxrjmwFrIm88ug==
X-Gm-Gg: AZFdTZcHxid49aVIVIFRO6CZolCcFN91WnAJWfBVATZMUD3oDiHlnzmHfG9vUWGHrnE
 OYwIzEWmvfYpfkfqpwA1bocLRy4PESVVBf+m/St8eml7raXxmpMIHvscGf7R8/n8Mivoi3qv/6+
 GGbkpXIFdZUwZ3sLo4OXLdwxPMH5TYnaK3l+BXi9n86hu9l4CYl083hMHqSJCYJUGw7MSIDHnR4
 XbU1153RJHBIm9v0yallA2GjurtllCknnSrrcQmLG9xVcTJy3k3n621nQXco4LbU2xcdR5zEet0
 LdMDq4Gwyu3nywiMqRh37wKGWUE8JHbgAahdOMY30Ba5lLRu4yK7PVA3tcEj8mYCJoOhxLBQNeF
 s003mH9FF1PPiwom2dKAO6IBkb+iEArPAImSVUYXcOuEnBaOOQts3UhW0wXkT5XF9R/fm1A==
X-Received: by 2002:a17:902:f545:b0:2f0:3123:8995 with SMTP id
 d9443c01a7336-2f03f1e856dmr498771895ad.22.1796232995345; Wed, 02 Dec 2026
 09:36:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <3792703.R56niFO833@weasel>
In-Reply-To: <3792703.R56niFO833@weasel>
From: Warner Losh <imp@bsdimp.com>
Date: Wed, 2 Dec 2026 10:36:24 -0700
X-Gm-Features: Aa3M54o-9_r7MEovCWFZWHqziB_9YCqJ1HyQ7YbBGFzcgpGCUOedwjzpUSLsMIs
Message-ID: <CANCZdfqm7quLSrKa4j838q8SmKWNhA3utAW1N0_UkbW99Q5RFg@mail.gmail.com>
Subject: Re: [RFC] docs/code-provenance: Use of AI-generated content
To: Christian Schoenebeck <qemu_oss@crudebyte.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Greg Kurz <groug@kaod.org>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Content-Type: multipart/alternative; boundary="0000000000009f29bc0661aa1557"
Received-SPF: none client-ip=2607:f8b0:4864:20::62b;
 envelope-from=wlosh@bsdimp.com; helo=mail-pl1-x62b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001,
 T_KAM_HTML_FONT_INVALID=0.01 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000009f29bc0661aa1557
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:50=E2=80=AFAM Christian Schoenebeck <qemu_oss@crud=
ebyte.com>
wrote:

> Hi,
>
> may I ask for an update on how to handle A.I. generated content with QEMU=
?
>
> Because right now I am honestly puzzled how to proceed - like at all -
> given
> the mass of A.I. generated reports alone and looking on what QEMU's code
> provenance currently mandates [docs/devel/code-provenance.rst], quote:
>
> `Current QEMU project policy is to DECLINE any contributions which are
>  believed to include or *derive* from AI generated content.=C2=B4
>
> Then goes on with contradicting itself by:
>
> `This policy does not apply to other uses of AI, such as researching APIs
>  or algorithms, static analysis, or debugging, provided their output is n=
ot
>  included in contributions.=C2=B4
>
> And it ends with this inevitable burden:
>
> `In particular, the "Signed-off-by" label in a patch submission is a
> statement
>  that the author takes responsibility for the entire contents of the patc=
h,
>  including any parts that were *generated* or assisted by *AI* tools or
> other
>  tools.=C2=B4



> 1. So right now, QEMU submaintainers are told to throw away AI generated
> code
> contributions, and re-write them by hand. The problem: that is still
> *derived*
> from AI generated content.
>

No more so than my writing a FreeBSD driver from a GPL's Linux driver.
That's
not a derived work. If I see a solution and then write my own, the producer
of
the solution doesn't matter. I think this is an overly broad interpretation
of
'derived from'.

2. The conduct is not even clear on what "content" means. I think the
> intention was "code", but the word "content" legally includes bug reports=
,
> analysis/debugging results or any AI generated data in general actually.
>

I think that's an overly broad reading as well. I think the intent was the
common sense meaning.


> 3. And at the same time, submaintainers are asked to take personal
> *responsibility* for accepting parts being *derived* from AI sources via
> their
> "Signed-off-by" label.
>
> To be clear: I am not worried about the AI generated submissions violatin=
g
> copyright, because at least the ones I receive are fixes+test code like
> this:
>
>
> https://lore.kernel.org/all/20261109155503.2530430-1-gollenstede@ibr.cs.t=
u-bs.de/
>
> I don't see how these changes could violate somebody's copyright outside
> of QEMU.
>
> What I am *rather* worried about, is that current QEMU policies make sub-
> maintainers aggressively liable for violating QEMU's own policy.
>
> Because as a QEMU submaintainer, when I look at these project policies, I
> have
> no other chance than either discarding any AI generated report immediatel=
y
> (without even looking at it), or proceed the way it's currently habit, an=
d
> knowingly violating QEMU's policy and making myself liable.
>

That's a good thing to worry about. But SOBhas always been about
making one's best effort good faith judgement, not anything iron-clad. For
secondary
people in the chain, it's more of a 'looks good, and we can maintain this'
than a 'I
know for a fact that there's no way this can cause legal hassles'. I
don't think the
intent of the AI policy was to substantially change that.


> Keep in mind: even if you fixed the conduct wording of what was actually
> meant; all AI assisted/generated reports nowadays include code, and you
> have
> to look at this code to a) understand the issue and b) identify false
> positives. Often that code is even directly within the report, not just a=
s
> an
> attachment. And by just looking at that code, any code you'll come up wit=
h,
> will be "derived" from that AI generated code.
>

Have you seen the thread that includes
https://lore.kernel.org/qemu-devel/20260921075251.12831-1-pbonzini@redhat.c=
om/
yet? I think it might answer these concerns largely.

Warner

--0000000000009f29bc0661aa1557
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 2, =
2026 at 8:50=E2=80=AFAM Christian Schoenebeck &lt;<a href=3D"mailto:qemu_os=
s@crudebyte.com">qemu_oss@crudebyte.com</a>&gt; wrote:<br></div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px so=
lid rgb(204,204,204);padding-left:1ex">Hi,<br>
<br>
may I ask for an update on how to handle A.I. generated content with QEMU?<=
br>
<br>
Because right now I am honestly puzzled how to proceed - like at all - give=
n<br>
the mass of A.I. generated reports alone and looking on what QEMU&#39;s cod=
e<br>
provenance currently mandates [docs/devel/code-provenance.rst], quote:<br>
<br>
`Current QEMU project policy is to DECLINE any contributions which are<br>
=C2=A0believed to include or *derive* from AI generated content.=C2=B4<br>
<br>
Then goes on with contradicting itself by:<br>
<br>
`This policy does not apply to other uses of AI, such as researching APIs<b=
r>
=C2=A0or algorithms, static analysis, or debugging, provided their output i=
s not<br>
=C2=A0included in contributions.=C2=B4<br>
<br>
And it ends with this inevitable burden:<br>
<br>
`In particular, the &quot;Signed-off-by&quot; label in a patch submission i=
s a statement=C2=A0 <br>
=C2=A0that the author takes responsibility for the entire contents of the p=
atch,<br>
=C2=A0including any parts that were *generated* or assisted by *AI* tools o=
r other <br>
=C2=A0tools.=C2=B4</blockquote><div>=C2=A0</div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,=
204);padding-left:1ex">
1. So right now, QEMU submaintainers are told to throw away AI generated co=
de<br>
contributions, and re-write them by hand. The problem: that is still *deriv=
ed*<br>
from AI generated content.<br></blockquote><div><br></div><div>No more so t=
han my writing a FreeBSD driver from a GPL&#39;s Linux driver. That&#39;s</=
div><div>not a derived work. If I see a solution and then write my own, the=
 producer of</div><div>the solution doesn&#39;t matter. I think this is an =
overly broad interpretation of</div><div>&#39;derived from&#39;.</div><div>=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">2. The conduct =
is not even clear on what &quot;content&quot; means. I think the<br>
intention was &quot;code&quot;, but the word &quot;content&quot; legally in=
cludes bug reports,<br>
analysis/debugging results or any AI generated data in general actually.<br=
></blockquote><div><br></div><div>I think that&#39;s an overly broad readin=
g as well. I think the intent was the</div><div>common sense meaning.</div>=
<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
3. And at the same time, submaintainers are asked to take personal<br>
*responsibility* for accepting parts being *derived* from AI sources via th=
eir<br>
&quot;Signed-off-by&quot; label.<br>
<br>
To be clear: I am not worried about the AI generated submissions violating<=
br>
copyright, because at least the ones I receive are fixes+test code like thi=
s:<br>
<br>
<a href=3D"https://lore.kernel.org/all/20261109155503.2530430-1-gollenstede=
@ibr.cs.tu-bs.de/" rel=3D"noreferrer" target=3D"_blank">https://lore.kernel=
.org/all/20261109155503.2530430-1-gollenstede@ibr.cs.tu-bs.de/</a><br>
<br>
I don&#39;t see how these changes could violate somebody&#39;s copyright ou=
tside of QEMU.<br>
<br>
What I am *rather* worried about, is that current QEMU policies make sub-<b=
r>
maintainers aggressively liable for violating QEMU&#39;s own policy.<br>
<br>
Because as a QEMU submaintainer, when I look at these project policies, I h=
ave<br>
no other chance than either discarding any AI generated report immediately<=
br>
(without even looking at it), or proceed the way it&#39;s currently habit, =
and<br>
knowingly violating QEMU&#39;s policy and making myself liable.<br></blockq=
uote><div><br></div><div>That&#39;s a good thing to worry about. But SOBhas=
 always been about</div><div>making one&#39;s best effort good faith judgem=
ent, not anything iron-clad. For secondary</div><div>people in the chain, i=
t&#39;s more of a &#39;looks good, and we can maintain this&#39; than a &#3=
9;I</div><div>know for a fact that there&#39;s no way this can cause legal =
hassles&#39;. I don&#39;t=C2=A0think<span style=3D"background-color:transpa=
rent"> the</span></div><div><span style=3D"background-color:transparent">in=
tent of the AI policy was to substantially change that.=C2=A0</span></div><=
div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
Keep in mind: even if you fixed the conduct wording of what was actually<br=
>
meant; all AI assisted/generated reports nowadays include code, and you hav=
e<br>
to look at this code to a) understand the issue and b) identify false<br>
positives. Often that code is even directly within the report, not just as =
an<br>
attachment. And by just looking at that code, any code you&#39;ll come up w=
ith,<br>
will be &quot;derived&quot; from that AI generated code.<br></blockquote><d=
iv><br></div><div>Have you seen the thread that includes=C2=A0<a href=3D"ht=
tps://lore.kernel.org/qemu-devel/20260921075251.12831-1-pbonzini@redhat.com=
/">https://lore.kernel.org/qemu-devel/20260921075251.12831-1-pbonzini@redha=
t.com/</a></div><div>yet? I think it might answer these concerns largely.</=
div><div><br></div><div><span style=3D"background-color:transparent">Warner=
=C2=A0</span></div></div></div>

--0000000000009f29bc0661aa1557--

