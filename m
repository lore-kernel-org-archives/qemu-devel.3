Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4124606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=qBAhNwQs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYpek-0000GN-4Z; Wed, 02 Dec 2026 14:06:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xYpei-0000G3-6U
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 14:06:16 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xYpeg-0002GX-9g
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 14:06:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=GEmJm3kkEcJXNDZHP9w55kHHpB2Z/7m/qOT3aEKPjtg=; b=qBAhNwQs5sGpucL/jTMyqqKTWa
 YrSUoIpQiNiQWk/pccXDnEBAbmG7JMoHmRm4rHAHq06OSm6Q3DsM6/Q7IFBCSiSlAhcPnKyqfJCXx
 591L9WQtCZz6ezTPbWS8WVDviaD1moQz34vrvUPBVriqzGZc0LXgXeD+7odXvWZzCfmpHKhJc7sbs
 1MP4azoR/06/RG7RTJZSNELVVhIEhZlNy3o9A83SzuRqziJkg8SzWIyVMRbg6QUYCU0d1VFAH26TW
 lj2Ui3A5zfpgK1Ln32XnNC3pNfzUKJVpefUPgOzdaROwpWPi1CUQmnwrVDKudhzkt7pAuBOOBNdAy
 I71SowHGMRDQA5dlZLXzSL8DDE81hM3p3bKxt+dK+4nf0rnWYLqxsaGghXhbuPjioXmajc8sFw4s9
 ZVWJAXKm0bjUB4DgC796JiWVqJ9lNg2kWTN21rYyiCdFKiA0ZseWQco3kZSYWEZNo1leCPLYkDjpf
 dfrbAIbUyVVWXDsvG1/Vjvxvno6MlZiL9kbm86H3ktYNASgT6or03vD6r0GJq1No5UpQqcPTebHWJ
 jl8tfZxGDH0a5/Y52xcrD5i3uyh5CwZUkmTa44sBoWSNcZLt8vCKr837nUFukSJkW8UVJ1YqM8bP9
 phhCtq1Hye7NUWk31S6YWbwexl/inCMW8uPwjAmME=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Greg Kurz <groug@kaod.org>,
 Daniel =?UTF-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>,
 Warner Losh <imp@bsdimp.com>
Subject: Re: [RFC] docs/code-provenance: Use of AI-generated content
Date: Wed, 02 Dec 2026 20:06:10 +0100
Message-ID: <5224819.0VBMTVartN@weasel>
In-Reply-To: <CANCZdfqm7quLSrKa4j838q8SmKWNhA3utAW1N0_UkbW99Q5RFg@mail.gmail.com>
References: <3792703.R56niFO833@weasel>
 <CANCZdfqm7quLSrKa4j838q8SmKWNhA3utAW1N0_UkbW99Q5RFg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=qemu_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wednesday, 2 December 2026 18:36:24 CET Warner Losh wrote:
> On Wed, Dec 2, 2026 at 8:50=E2=80=AFAM Christian Schoenebeck
> <qemu_oss@crudebyte.com> wrote:
[...]
> > 1. So right now, QEMU submaintainers are told to throw away AI generated
> > code
> > contributions, and re-write them by hand. The problem: that is still
> > *derived*
> > from AI generated content.
>=20
> No more so than my writing a FreeBSD driver from a GPL's Linux driver.
> That's
> not a derived work. If I see a solution and then write my own, the produc=
er
> of
> the solution doesn't matter. I think this is an overly broad interpretati=
on
> of
> 'derived from'.

That's a different thing: you adapted an "idea" and ported that from one=20
system to another, without retaining its original structure.

If I handle AI generated contributions for QEMU - especially fixes - I=20
inevitably end up retaining their structure. And that *is* derivative work.

> > Keep in mind: even if you fixed the conduct wording of what was actually
> > meant; all AI assisted/generated reports nowadays include code, and you
> > have
> > to look at this code to a) understand the issue and b) identify false
> > positives. Often that code is even directly within the report, not just=
 as
> > an
> > attachment. And by just looking at that code, any code you'll come up
> > with,
> > will be "derived" from that AI generated code.
>=20
> Have you seen the thread that includes
> https://lore.kernel.org/qemu-devel/20260921075251.12831-1-pbonzini@redhat=
=2Eco
> m/ yet? I think it might answer these concerns largely.

That is useful and sounds much better, thanks! But it is from September. So=
=20
will this eventually land as official new QEMU policy?

/Christian




