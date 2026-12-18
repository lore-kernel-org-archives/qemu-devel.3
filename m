Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C083F606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tu7KLNz5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYxL-0000J4-Dy; Fri, 18 Dec 2026 09:29:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xeYxE-0000Ge-3R
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:29:05 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xeYxC-00054K-6Z
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:29:03 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8e23e2f6fb2so888390b3a.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 06:29:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797604140; cv=none;
 d=google.com; s=arc-20260327;
 b=EQTnG3ZFq4cchteZA3+9Pw4Gqf4fznA9t7eERe8N4Sl7coGKWGiJJXyNbJpPwsTLnZ
 mg0Bm6uvf/3bRTDbmMC4Zv8LRYMgB47zR1iUlwT7fUoBlEzibM3gMDczy2gUdi4g24ky
 EyLuPGoSkE/pb5u9KdAdIIcLV+UjdTAD2yBLJGQyhcLJaLZTcD4hlK6VPQfet7R7pXaB
 eIsZsxaKhepp50qR5jtdE1uEXD0xf1zrHA1t8hIJYvUVfc78uQ5uOqKT6c6gjF2P4Cx/
 7X+Yp/TXBM3gGo1PNMXfGC6UcjAp8/4+SZUDI2oKnInwB2p1zZAywdQ4n0ZAEXUpMHVb
 nS9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=6PUt1YNZLtZOnf5J4ada0ETwxWX3Pyll3Bc+50jJMRo=;
 fh=OMr8FNoHe8n1pSB9hn8+RZZXHqPVXQwXRqqiWTJiC6g=;
 b=TyxRvBtLOgpgYw/a6H4GeRxIU4F0g6mvJs5gYn6bBLDbUvvy60rPkl04ogaWS8E4qd
 p/2KjbmzDp/7B1oTxian9nbB1auhNdVKQXb9fvxbRCDa2CDYdN/OHAOJvkWHw2lgcOLd
 Uj1704BI3Yr39ZVJBc/M5WimwNYC0u8t7L9n30ymnAIcfaVlcGA1ishWUmu+h41Ojb82
 b3tssU4qk54xiLS/NpUb+96/PvrLI0VDOQYk14EuOjdYNCVa/Ucehh5BMkQjK2Wbudiy
 CmrRY16O9I4Anregug5MuiJiAicBX+cCpzCiR2JaZiEgZqaRvEC0sspEQ9VbauhfJJTn
 YlkA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797604140; x=1798208940; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6PUt1YNZLtZOnf5J4ada0ETwxWX3Pyll3Bc+50jJMRo=;
 b=Tu7KLNz5aUEB8A9Sdc4N2bJXn02QKw3d3FLUMyPRZzLhsnniZiDcNk+eDnj5pw3LWI
 xVT/471VRuTC9WO/jnh35gxbgwoCEvM2KgVhk2Unndfe3YyPgiaL0WADp1QXOGolWpCh
 T94tcKdOOD2RijyblgXXS3UaakDJiMQrE4DAkZfGz7DoHhj5Be+f/zMUuswKkbb0xPYy
 3c3jTFgbjou5s1iXMduBHsCAHvMHdwGecPHW0MUgr+xEAuzXvn5bRJDjREOT1a8YJwDZ
 +ySQ/LOJlVLTsjAyGa42Llc5pDi5p7TyWl+om+U/jFLD1giEQH7gucs3/nferkJqtNgl
 2sqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797604140; x=1798208940;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6PUt1YNZLtZOnf5J4ada0ETwxWX3Pyll3Bc+50jJMRo=;
 b=Ukz1hJSMyD2D2js37kf8O8+HUHahWRVughozc0uxvmWQKVG2xZXrfiTyXc28LIi1G9
 glH5ZTalhOD/mQlzbyUeYVT7lUpMSgZU3flpnz4x6uauKDG8LyiY33xoVr6RAbkifOjU
 HqUSsB/vcPnS5PUnEhOvq1eezFdgOYA76Tu6dCdJEwo9Y99srav0ZnhpndJeZocAo+Uz
 AFqrPLNgrZp5TtvI89fILGzNCNl3+R6eo1yvMT7uNd65Qw1cNn6P3CyKdWQ8861VkZvY
 Trt7YL+AmOYLwkEyRNB7EGCMhDnE8+btKU1EsP2kuB+IQ0vwHRT97MfDkUUgwVlxgw0h
 PMkg==
X-Gm-Message-State: AB4q+uHAoq3l6Dp5wcUkNjUJ+UQEyK5Nqgk0ZkQrigNRszXkifb8xZOJ
 mHpyYP5uS++tB5ZulMfD+BqjsQTJHf+mS5PMOhoWMptEnwElFoUJa/YjrSo4E3+FAiE+2nlf4Qk
 8OdWiGZohQugXc4KfE5XhN+5mzx4P67I=
X-Gm-Gg: AZFdTZeNtm7zODBHsDUVl5trvo3OiXyNKCkqIoTum8oqMmAAHPv2p8XiEtPNA5m14n1
 v2nao2kjU0va/+uvbVKSFzlY+hySbFGHdQ02xoP/dvM0QCbeRUqs2FFGLOiM9VkEUqVVVbyL2Gl
 QzAepO1TGUlaDO3Q6hhu0vpV3i5qPS81QjKEsVVqDwCl/l4s1l7BEA38c6hhsHu3MLYMbA9nx0L
 0efmVtmwxjtzAXAZmoHWyb1LIUmsZcS+EOe3bX18e236hfPAj8lMJBM+BIXbOpA+aSmBvaw4gOn
 fDYJtgQlp9R8ul377QsysmIfOuYa9oANsElFdzPESLun5LC8Z/bTmsSRa985c49mAddwWCGNEfB
 p2RM1QkGP+vZy/5SLzUOOzc1g3pLfRRCddcIhul2Z1aFRqK1lACPBuVreku33MsD+V9s44iU7Gt
 Qaw29VBNSl8vSa5Q==
X-Received: by 2002:a05:6a00:f95:b0:881:8b53:f64 with SMTP id
 d2e1a72fcca58-8f22c5a86c0mr1918370b3a.59.1797604140002; Fri, 18 Dec 2026
 06:29:00 -0800 (PST)
Received: from unknown named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 06:28:58 -0800
Received: from unknown named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 06:28:58 -0800
From: Xudong Zhang <boxzxd@gmail.com>
In-Reply-To: <CAFEAcA9jiUs8ZczXrAmon35AfbVr_iFBFUErnRjmCuaHDpEg9w@mail.gmail.com>
References: <CAFEAcA9jiUs8ZczXrAmon35AfbVr_iFBFUErnRjmCuaHDpEg9w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 06:28:58 -0800
X-Gm-Features: Aa3M54oENwHh-TK_EqkqEbTqEq9Sjzv3EWxeFNEvf586-9aZ253VKQ7ZZKCK_Sc
Message-ID: <CACQNPNS4ukr=vquRToVP9qz2cZh0s9v7UY8GVBJ0x27xXYpybA@mail.gmail.com>
Subject: Re: [PATCH] target/arm: propagate caller endianness on PSCI CPU_ON
To: peter.maydell@linaro.org
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: multipart/alternative; boundary="0000000000003632cb0662e9543d"
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=boxzxd@gmail.com; helo=mail-pf1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000003632cb0662e9543d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Peter,

Not a production workload =E2=80=94 I ran into this while doing bare-metal
multi-core conformance testing across Arm emulators, where a secondary
PE brought up via PSCI CPU_ON from a big-endian caller didn't match
the PSCI spec (DEN 0022D.b =C2=A76.4.3.2) or the Arm FVP.

I know big-endian Arm isn't widely used anymore; since QEMU already
supports SCTLR_ELx.EE / CPSR.E and arm_handle_psci_call() already
passes the target EL and AArch64 state, it looked like a small fix to
keep the PSCI emulation consistent. Happy to simplify it (e.g. without
the extra arm_set_cpu_on_with_endian() wrapper) if you'd prefer.

Thanks,
Xudong

On Fri, Dec 18, 2026 06:24 PM, Peter Maydell <peter.maydell@linaro.org>
wrote:

> On Thu, 3 Dec 2026 at 11:10, Xudong Zhang <boxzxd@gmail.com> wrote:
> >
> > Sample the calling PE's effective data endianness via
> > arm_cpu_data_is_big_endian(env) in arm_handle_psci_call() and apply it
> to
> > SCTLR_ELx.EE (AArch64) or CPSR.E (AArch32) on the target PE per Arm PSC=
I
> > (DEN 0022D.b) =C2=A76.4.3.2.
> >
> > Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5092
> > Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
>
> Big-endian Arm is very close to dead. Is this actually
> a practical problem you've run into ?
>
> -- PMM
>

--0000000000003632cb0662e9543d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Peter,<br><br>Not a production workload =
=E2=80=94 I ran into this while doing bare-metal<br>multi-core conformance =
testing across Arm emulators, where a secondary<br>PE brought up via PSCI C=
PU_ON from a big-endian caller didn&#39;t match<br>the PSCI spec (DEN 0022D=
.b =C2=A76.4.3.2) or the Arm FVP.<br><br>I know big-endian Arm isn&#39;t wi=
dely used anymore; since QEMU already<br>supports SCTLR_ELx.EE / CPSR.E and=
 arm_handle_psci_call() already<br>passes the target EL and AArch64 state, =
it looked like a small fix to<br>keep the PSCI emulation consistent. Happy =
to simplify it (e.g. without<br>the extra arm_set_cpu_on_with_endian() wrap=
per) if you&#39;d prefer.<br><br>Thanks,<br>Xudong</div></body></html><br><=
div class=3D"gmail_extra"><div>On Fri, Dec 18, 2026 06:24 PM, Peter Maydell=
 &lt;<a href=3D"mailto:peter.maydell@linaro.org">peter.maydell@linaro.org</=
a>&gt; wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">On Thu, 3 Dec 2026 at 11:10=
, Xudong Zhang &lt;<a href=3D"mailto:boxzxd@gmail.com" target=3D"_blank">bo=
xzxd@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Sample the calling PE&#39;s effective data endianness via<br>
&gt; arm_cpu_data_is_big_endian(env<wbr>) in arm_handle_psci_call() and app=
ly it to<br>
&gt; SCTLR_ELx.EE (AArch64) or CPSR.E (AArch32) on the target PE per Arm PS=
CI<br>
&gt; (DEN 0022D.b) =C2=A76.4.3.2.<br>
&gt;<br>
&gt; Resolves: <a href=3D"https://gitlab.com/qemu-project/qemu/-/issues/509=
2" rel=3D"noreferrer" target=3D"_blank">https://gitlab.com/qemu-projec<wbr>=
t/qemu/-/issues/5092</a><br>
&gt; Signed-off-by: Xudong Zhang &lt;<a href=3D"mailto:boxzxd@gmail.com" ta=
rget=3D"_blank">boxzxd@gmail.com</a>&gt;<br>
<br>
Big-endian Arm is very close to dead. Is this actually<br>
a practical problem you&#39;ve run into ?<br>
<br>
-- PMM<br>
</blockquote></div></div>

--0000000000003632cb0662e9543d--

