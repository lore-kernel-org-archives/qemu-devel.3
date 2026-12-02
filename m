Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAB4606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=wIaHkdQx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYmZw-0002lp-Jq; Wed, 02 Dec 2026 10:49:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xYmZC-0002jm-FV
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:48:27 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xYmZA-0004hY-Cc
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:48:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:Message-ID:Date:Subject:Cc:To:From:References:In-Reply-To:
 Content-ID:Content-Description;
 bh=15c/QD845JlAOsJ3LAl4Ke1bsfWly2IAKEjq7Rxostk=; b=wIaHkdQxdYFj9vdK8bJk2BNYWl
 d2ah8tmsrLq8X9E8rnr9TrJ+4P+B5/ZAM9I43QgvNmBYeuayvAGgOt9XngdJoZX8MH2cCX2l36cF4
 c3Xw3byWZ5Tfyu3ZaMFnq4qwI0HOf9kb4GuPzBFr8GC1iBDNDrmR6cFNDYcnc8/3XJUufupTv7epC
 oniWqJSL833KDWE7bfxaLT3IaFAfK+UIEiCCeeKSCcGM4leuC30uR+kRpEuRC+BjNW67luq847Twj
 KOQco41ckoCw7dnWyN1zi+DxOn1noNU0TaGSekVq76m/HeKCPzZ2X6jqURcq3nhKvjxvDCpNBRtrs
 NfgMYPDHQfW3jKmYBd03a8jrEO7F6zGdQO0yiYU6hghhafrI5uQeP5e58ixGkXevxSJEPFbsK4/Bn
 Z8kwp1AdNZBE8R5oisPgo1BkPmWvwikQE0sWL48u59H0kP5rgJUrf8oHdKMINl3DXzW+JAVA8/MvW
 ATTdLHfBdCahkxsirZ9H0CNzBKCKWNPA6lofkdovVzxJK1+xFYWrsJ/xfQOjHw+1nHZ/zeBU2cs4k
 3zI1RWkMuJ7oD2DLJIDzzGdwmP/rhBEG2OBgfQr5vtK6k7WiDlJrhmdU5qe/97O18NfSipL6J1005
 fLhLS4lXcm5/lQv533CBPXMfdO2KUh5iDCdMzsf7Q=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Greg Kurz <groug@kaod.org>,
 Daniel =?UTF-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Subject: [RFC] docs/code-provenance: Use of AI-generated content
Date: Wed, 02 Dec 2026 16:48:16 +0100
Message-ID: <3792703.R56niFO833@weasel>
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

Hi,

may I ask for an update on how to handle A.I. generated content with QEMU?

Because right now I am honestly puzzled how to proceed - like at all - given
the mass of A.I. generated reports alone and looking on what QEMU's code
provenance currently mandates [docs/devel/code-provenance.rst], quote:

`Current QEMU project policy is to DECLINE any contributions which are
 believed to include or *derive* from AI generated content.=C2=B4

Then goes on with contradicting itself by:

`This policy does not apply to other uses of AI, such as researching APIs
 or algorithms, static analysis, or debugging, provided their output is not
 included in contributions.=C2=B4

And it ends with this inevitable burden:

`In particular, the "Signed-off-by" label in a patch submission is a statem=
ent =20
 that the author takes responsibility for the entire contents of the patch,
 including any parts that were *generated* or assisted by *AI* tools or oth=
er=20
 tools.=C2=B4

1. So right now, QEMU submaintainers are told to throw away AI generated co=
de
contributions, and re-write them by hand. The problem: that is still *deriv=
ed*
from AI generated content.

2. The conduct is not even clear on what "content" means. I think the
intention was "code", but the word "content" legally includes bug reports,
analysis/debugging results or any AI generated data in general actually.

3. And at the same time, submaintainers are asked to take personal
*responsibility* for accepting parts being *derived* from AI sources via th=
eir
"Signed-off-by" label.

To be clear: I am not worried about the AI generated submissions violating
copyright, because at least the ones I receive are fixes+test code like thi=
s:

https://lore.kernel.org/all/20261109155503.2530430-1-gollenstede@ibr.cs.tu-=
bs.de/

I don't see how these changes could violate somebody's copyright outside of=
 QEMU.

What I am *rather* worried about, is that current QEMU policies make sub-
maintainers aggressively liable for violating QEMU's own policy.

Because as a QEMU submaintainer, when I look at these project policies, I h=
ave
no other chance than either discarding any AI generated report immediately
(without even looking at it), or proceed the way it's currently habit, and
knowingly violating QEMU's policy and making myself liable.

Keep in mind: even if you fixed the conduct wording of what was actually
meant; all AI assisted/generated reports nowadays include code, and you have
to look at this code to a) understand the issue and b) identify false
positives. Often that code is even directly within the report, not just as =
an
attachment. And by just looking at that code, any code you'll come up with,
will be "derived" from that AI generated code.

/Christian



