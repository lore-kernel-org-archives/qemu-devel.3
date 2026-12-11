Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7B0606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=Ykb6qIoo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbxxY-0007FH-US; Fri, 11 Dec 2026 05:34:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbxxW-0007Ew-EZ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:34:38 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbxxT-0000sf-RQ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:34:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796985256; bh=UotjcjZyZNohRdA3HdP3lcYXpxaek75a45HD4zabd1k=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=Ykb6qIoosEg9UEqVlMA3EOsYzTNAhVSUUqkbyqr6HizbWZKwvkUoge7TEmW4bzuGo
 PE9xu0xITf6CQFYHXVIdTKunQH8VG/YYgPiLrKJzqF1CTemLLQBJ8/JZPSSeylsl4/
 5LOTbKYb6inQbokZ8rBdtTYTrdC0buriTsjOK7h4=
Received: from blackfin.pond.sub.org
 (p200300d36f05b900e5f885c0cd39d8e9.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f05:b900:e5f8:85c0:cd39:d8e9])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id AF035212CA;
 Fri, 11 Dec 2026 11:34:16 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 5E6F421E6A04; Fri, 11 Dec 2026 11:34:31 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Daniel P. =?utf-8?Q?Berrang=C3=A9?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org,  "Dr. David Alan Gilbert" <dave@treblig.org>,
 =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>,  Paolo
 Bonzini
 <pbonzini@redhat.com>,  Peter Maydell <peter.maydell@linaro.org>,  Richard
 Henderson <richard.henderson@linaro.org>
Subject: Re: [PATCH 1/6] util: pull Location struct and APIs into
 location.{c,h}
In-Reply-To: <axvEIbTOIXjeUlhR@redhat.com> ("Daniel P. =?utf-8?Q?Berrang?=
 =?utf-8?Q?=C3=A9=22's?= message of
 "Fri, 11 Dec 2026 09:36:33 +0000")
References: <20261203172543.676434-1-berrange@redhat.com>
 <20261203172543.676434-2-berrange@redhat.com>
 <87h5gkcj0a.fsf@pond.sub.org> <axvEIbTOIXjeUlhR@redhat.com>
Date: Fri, 11 Dec 2026 11:34:31 +0100
Message-ID: <87se04ayx4.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a01:4f8:13b:3ad0:1::3;
 envelope-from=armbru@pond.sub.org; helo=oxygen.pond.sub.org
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Daniel P. Berrang=C3=A9 <berrange@redhat.com> writes:

> On Fri, Dec 11, 2026 at 09:35:17AM +0100, Markus Armbruster wrote:
>> Daniel P. Berrang=C3=A9 <berrange@redhat.com> writes:
>>=20
>> > The Location struct and APIs are currently alongside the
>> > error report code, since the primary use of Location was
>> > as error reporting.
>> >
>> > We need to reference the location APIs from the new
>> > message output APIs, but the latter is in turn going to
>> > be referenced from the error report APIs which sets up
>> > a circular loop. Splitting off the location APIs keeps
>> > the code loop-free.
>> >
>> > The new files are put under the existing MAINTAINERS
>> > file entry for error reporting.
>> >
>> > Signed-off-by: Daniel P. Berrang=C3=A9 <berrange@redhat.com>
>>=20
>> $ tests/unit/test-error-report
>> TAP version 14
>> # random seed: R02S50350ce7bc8876247167a334ad29d965
>> 1..5
>> # Start of error-report tests
>> ok 1 /error-report/simple
>> # child process (/error-report/loc [3973803]) exit status: 0 (success)
>> # child process (/error-report/loc [3973803]) stdout: ""
>> # child process (/error-report/loc [3973803]) stderr: "test-error-report=
: some-file.c:7717: test error1\ntest-error-report: test error2\n"
>> # stderr was:
>> # test-error-report: some-file.c:7717: test error1
>> # test-error-report: test error2
>> #=20
>> **
>> ERROR:../tests/unit/test-error-report.c:48:test_error_report_loc: stderr=
 of child process (/error-report/loc [3973803]) failed to match: test-error=
-report:some-file.c:7717: test error1*test-error-report: test error2*
>> not ok /error-report/loc - ERROR:../tests/unit/test-error-report.c:48:te=
st_error_report_loc: stderr of child process (/error-report/loc [3973803]) =
failed to match: test-error-report:some-file.c:7717: test error1*test-error=
-report: test error2*
>> Bail out!
>>=20
>> Looks like a space crept in right before the location.
>
> Urgh, I fixed a different bug in another test just before posting
> where we needed a space before location. Now I look more closely,
> we seem to have a space if the location is an cmd line arg and
> don't have a space if it is a source file. Is that inconsistency
> something we really need to preserve ? The new code would be simpler
> to deal with if we always had a space.

I picked the format for LOC_FILE to match what other programs I use do:

    program:sourcefile:lineno: message

    program:sourcefile: message

    program: message

For LOC_CMDLINE, I went with

    program: arg(s): message

I'd prefer to keep this as is.

