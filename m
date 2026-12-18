Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687B5606A337
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZTqLoDNi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeeeI-0001w9-Kw; Fri, 18 Dec 2026 15:33:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <abdulnafaysarmad456@gmail.com>)
 id 1xedXG-0005Wi-Oa
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:22:35 -0500
Received: from mail-oa1-x2e.google.com ([2001:4860:4864:20::2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <abdulnafaysarmad456@gmail.com>)
 id 1xedXF-00074d-1c
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:22:34 -0500
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-50a3033c316so1436876fac.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:22:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621751; cv=none;
 d=google.com; s=arc-20260327;
 b=BY/aLZ8qurpBK/zwmCPIsvESLg/6H/Ez7RpZG9kJu3RQQXKKQH2HWDCv/Cq1+MCHpj
 q1/v1XLeuALOcyDzwgNEiabaI1r3pp7wgJOmQKOA7grnqw1tmOiFzLNVlwSentWd/z9V
 eTczRkGs9mm58UYXvMXFlUR/PfE/Tj6VM9HPBJ4g3KwOyMkfAk2RZT6Tyfkg6Ryach5l
 8lyZofoSyNwawR+qrNBwS4ReJrjkGB6kVcrZI6ZtAjdJoVuFqRy57oVcQaDy+GtUNg3z
 L5y8R4WVj7DD8mFXzQaYdgDwKmpnA6R0TDVXJPslUYLzNfJ4FcXT5QSQBis4Z2Xs3yWm
 mFMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=mrAKVfkhgAqUVUzYmAyLaDiOdfAFVc7Eau7EC9dUYX0=;
 fh=PnYt+qEB9tAfMKoqBm2xjKOFpYyFFGPudh5cVIoieJM=;
 b=gE7I35cYXloOQGt7BSXMCJOUDIAQxkGG98RctXeGQ0kLUHZzVI2zW1vXmjPYOfrEQY
 oTohjs2Sp9xFiOTmJCUk1D7O7nwCbaIKBvetm4qK/YO65eCFH/KfPcnkGquPrZlYfZkY
 IGQ92HSaX1TIfVQms5PSSRGRIZCX9PQqyoW6vAQo1MJEkYkjln0kyYlv0UiO5HmrHBk8
 YGqUMU1+NLBhUhhZEPgBgoRKmqXBH2B3nelFr3cwQ3b8+39Fp+4fTPci2nvLD886bCji
 HV8pKTofz1RQLydh4NMxjGrW59LEEL9vUxCVH/G/PHocXZPIJZIJb/yDnMLohCjIm55l
 mV9A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797621751; x=1798226551; darn=nongnu.org;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=mrAKVfkhgAqUVUzYmAyLaDiOdfAFVc7Eau7EC9dUYX0=;
 b=ZTqLoDNiwzfDd4OvfXjERgSVZYAUXO+nFo9BzA0JPgdhrP9dpSm52vKQweIdFjPYQg
 kr51h5ompvZ3/YzdFPYnOtP4pruj5SozpWDghvBaGIl30oYxT30Zci1q+K1UqRK79UKT
 xCapUpagSYnjftv+J8sPqoeS3AXWYH+kQXxO3F+oc+TyQgjguFu+wzqCKhchr8oDJNQD
 gvOs+Lk3YTjXm2imRaX9XXPpagBq9U6Wt+46X0b4kQ9TJkdhKr/glTRPR0H/IqaKi6Nz
 I7DI55yTntJ2C7HxXlKHtOOqslQgFrS1yyOQfhxQoWiM0usR3zgoH/PFzuC30/QgFOk0
 Ty4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621751; x=1798226551;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mrAKVfkhgAqUVUzYmAyLaDiOdfAFVc7Eau7EC9dUYX0=;
 b=GGewSbv388PGDMiV2+MPo5WwAg36390eXQiTK3LdDmV5g1+62+H1NiTg7DNTpQHVX0
 /zxtOlgl80IlrxzwhDtHY30oToSpql6LPIO15x+62RzOTTWVn63VbiI/oWh3FWtLtZbD
 G8ZEiwCibGwPMveWqPXoRWpAHEB5pjGDIf38l/X5uPv4m9YZUyWWypeIiXZCms/BBZnf
 +aKTB3jRnUVMfXT6Orfcx9hKk9h+hpdkGYDskSjmpDTPWRmwcLSJVhIQ+E6SAjO6hcyC
 aNPMUxcWiIWDpmQh9Cym3X3omlq98pGgJ5q5VVfBAO+skk8+7fDpwQgkr03kF7K2SHnh
 GYcA==
X-Gm-Message-State: AB4q+uHx2KTsQ2qdGvuuqxDeyl0YDmy1ybV/4lhXxUlquidra7oUHB92
 3++mT78sPlRZ55MFol4d2kLPdLjIQ30iwPt71YW3HefKEDifdGPZ7M4IbgW+0jV6xkd81Z2sg5L
 iJoWHGy42Mgh3EqAPpAPbZ6Oi6nuiqhSgdILF
X-Gm-Gg: AZFdTZey9YQVNI7akjs5XBgp2KLPBFDm85cUYIpgK+6XzgiSRfS1S3PUoh8dNYO3Sea
 jYHmfI+fCdM21McOGXXHGZOR7OdUNcGcwBxCsj6I+kcNmUK6/p8aI2h7lT2IyeEJ7GOJz9TSV2K
 OzGGAqsOuJk/b/MAh0yB5HAEW0Fxwf+tTgU9OrlE30FLpBvNe1xPDBMAgfD7pGnkNMNT4JcBamU
 +E2pHvMutr2RXWNHoKLm0HDZhBD6dcz5ZoGNGktk+7Pkjb4NjjX8YaITNMJiA+4bEKQcVIr+tLq
 24Tf3h0H5v5X2E8DCJmIGtZcGrU8fjrXY0lLTOAuu8E65pkIGoh4gqrXLLQuc4N3d5eBnMnIgPs
 Ur4MkUZswDYN5DhdKRlznMWzqymkkBdHkEq5k/vss1w0pPzQqErYyXD+YmPwno3o0HRWnqpyqUq
 csi2D1pFJ3grp7/L6bDepT9UkpZsIz080+JlfdMO1KNHiKB7DdfylCa/io7ADh23d4SqNo
X-Received: by 2002:a05:6870:b18:b0:4b5:9cb:5a1e with SMTP id
 586e51a60fabf-50f0fc88217mr2298614fac.0.1797621750833; Fri, 18 Dec 2026
 11:22:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Abdul Nafay Sarmad <abdulnafaysarmad456@gmail.com>
Date: Sat, 19 Dec 2026 00:22:19 +0500
X-Gm-Features: Aa3M54ohemxcOxL3TnNWAwNyMtJASj34owk4f8s15lT2JXIbT1hGWa3wT61qcfI
Message-ID: <CALTdkAqukV2Fwj9-5HY2-7-Bw8GunDiu4HonBavovMNKFSu8+w@mail.gmail.com>
Subject: New contributor seeking guidance on QEMU development
To: qemu-devel@nongnu.org
Content-Type: multipart/alternative; boundary="000000000000e6282f0662ed6dae"
Received-SPF: pass client-ip=2001:4860:4864:20::2e;
 envelope-from=abdulnafaysarmad456@gmail.com; helo=mail-oa1-x2e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 18 Dec 2026 15:33:53 -0500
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000e6282f0662ed6dae
Content-Type: text/plain; charset="UTF-8"

Hello QEMU community,

I'm Abdul Nafay, a computer science undergraduate from Pakistan with a
background in cybersecurity, software engineering, and systems programming.

My technical interests include:

   -

   Virtualization and hypervisor security
   -

   CPU emulation and computer architecture
   -

   Memory safety and vulnerability research
   -

   C/C++, Rust, and low-level systems programming
   -

   Secure infrastructure and hardware-software interactions

I'm interested in becoming a long-term QEMU contributor and potentially
participating in Google Summer of Code 2027, should QEMU participate.

I would appreciate some guidance on suitable starting points for new
contributors, particularly in areas involving virtualization security,
device emulation, fuzzing, and regression testing.

Are there any subsystems, outstanding bugs, or testing improvements where
additional community contributions would currently be useful?

I'm willing to spend time understanding the codebase, development workflow,
and testing infrastructure before progressing towards more complex
contributions.

Thank you for your time. I look forward to learning from and contributing
to the QEMU community.

Best regards,
Abdul Nafay

--000000000000e6282f0662ed6dae
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p>Hello QEMU community,</p><p>I&#39;m Abdul Nafay, a comp=
uter science undergraduate from Pakistan with a background in cybersecurity=
, software engineering, and systems programming.</p><p>My technical interes=
ts include:</p><ul><li><p>Virtualization and hypervisor security</p></li><l=
i><p>CPU emulation and computer architecture</p></li><li><p>Memory safety a=
nd vulnerability research</p></li><li><p>C/C++, Rust, and low-level systems=
 programming</p></li><li><p>Secure infrastructure and hardware-software int=
eractions</p></li></ul><p>I&#39;m interested in becoming a long-term QEMU c=
ontributor and potentially participating in Google Summer of Code 2027, sho=
uld QEMU participate.</p><p>I would appreciate some guidance on suitable st=
arting points for new contributors, particularly in areas involving virtual=
ization security, device emulation, fuzzing, and regression testing.</p><p>=
Are there any subsystems, outstanding bugs, or testing improvements where a=
dditional community contributions would currently be useful?</p><p>I&#39;m =
willing to spend time understanding the codebase, development workflow, and=
 testing infrastructure before progressing towards more complex contributio=
ns.</p><p>Thank you for your time. I look forward to learning from and cont=
ributing to the QEMU community.</p><p>Best regards,<br>Abdul Nafay</p></div=
>

--000000000000e6282f0662ed6dae--

