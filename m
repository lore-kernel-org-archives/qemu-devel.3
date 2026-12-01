Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E34606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fy/S+jqV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMfU-0000q1-JV; Tue, 01 Dec 2026 07:09:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xYMfQ-0000nN-Fs
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:09:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xYMfO-0002lR-I7
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:09:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796126942;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=27dQzRGjlb78bW0R5bWliha00y5BPOnjmWLYK4vQMNk=;
 b=Fy/S+jqVYVI+LIyA6EEo7YqriDyuTp4z2Xil/H1iSIJYtYikulc7RbadTScSf3CUuMijzZ
 rBAuv+fwknpGHoKKU0mV/nSUo5B/ijzO5/3hOIdogHbi29v6VtNoaBBZVhJRjH0WPC0qsv
 c3AXs/g3FCV0Bx5DiyXmm75J6e7ryYA=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-182-bLVB4uzzM921Md3KnaHQpw-1; Tue,
 1 Dec 2026 12:08:57 +0000
X-MC-Unique: bLVB4uzzM921Md3KnaHQpw-1
X-Mimecast-MFC-AGG-ID: bLVB4uzzM921Md3KnaHQpw_1796126935
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 12A561944A8E; Tue,  1 Dec 2026 12:08:55 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AFD681955F78; Tue,  1 Dec 2026 12:08:52 +0000 (UTC)
Date: Tue, 1 Dec 2026 12:08:49 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Thomas Huth <thuth@redhat.com>
Cc: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Alex =?utf-8?Q?Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>,
 Niek Linnenbank <nieklinnenbank@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH for-11.2] tests/functional: skip tests using deleted
 Armbian package
Message-ID: <aw640Sf0Fe8q9ofJ@redhat.com>
References: <20261130162700.3580719-1-brian.cain@oss.qualcomm.com>
 <47c3dbf6-22d7-48c1-aace-888d58558252@oss.qualcomm.com>
 <87tsky45s4.fsf@draig.linaro.org>
 <69b696a1-4679-4d7c-ae72-cf3ec624f48e@oss.qualcomm.com>
 <083eb355-d3b5-4950-af5b-157fef57d4c6@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <083eb355-d3b5-4950-af5b-157fef57d4c6@redhat.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:04:33AM +0100, Thomas Huth wrote:
> Am 30.11.26 um 18:30 schrieb Philippe Mathieu-Daudé:
> > On 30/11/26 17:56, Alex BennÃ©e wrote:
> > > Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> writes:
> > > 
> > > > On 11/30/2026 8:27 AM, Brian Cain wrote:
> > > > > Link:
> > > > > https://lore.kernel.org/qemu-devel/20261123170050.4166517-4-
> > > > > berrange@redhat.com/
> > > > > Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> > > > > ---
> > > > >   tests/functional/arm/test_bpim2u.py     | 22 ++++++++++++++--------
> > > > >   tests/functional/arm/test_cubieboard.py | 15 ++++++++++-----
> > > > >   tests/functional/arm/test_orangepi.py   | 19 ++++++++++++-------
> > > > >   tests/functional/arm/test_replay.py     | 10 +++++++---
> > > > >   4 files changed, 43 insertions(+), 23 deletions(-)
> > 
> > 
> > > > I cached the asset at:
> > > > https://github.com/p-b-o/qemu-tests-cache/releases/download/cache/
> > > > d960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78.deb
> > > > 
> > > > I'll let the tests folks see if they want to use it, or update to
> > > > another location.
> > > 
> > > We should either update the tests to use an available package or drop
> > > the tests completely. It looks like Armbian is still going so it would
> > > at least be worth trying their trixie images.
> > 
> > These cases are useful for my area of maintenance please do not
> > drop them, it is still cached and working for maintainers and
> > developers to run tests since some time. OK to mark it skipped
> > on gitlab or if no cache available. It isn't because nobody is
> > willing to serve the files on public places that tests has to be
> > removed. This has be discussed over the last 5 years and there is
> > no official decision taken by the community on how to handle that.
> 
> IMHO tests need to be reproducible by everybody, so if the asset is not
> available in the internet anymore, it does not make too much sense to keep
> the test around for private use. Otherwise we also won't know when a test
> has been completely bitrotted unless one of the few private users tell us.
> 
> So we should either update this test to use Pierrick's copy, or update to a
> newer version of the asset on armbian.com. Could anybody propose a patch,
> please?

There is nothing particularly special about the 6.6.44 version that
I previously used, so I don't think we need to fixate on that. It
was just the next newest kernel image that still existed in Armbian
download site.

I've sent a newer patch that updates to 6.18.65 which is the newest
6.x  series available. Anything beyond that is a 'linux-image-edge'
.deb instead of 'linux-image-current' .deb

There is a minor caveat that they appear to have removed the gmac
driver, so I skip the gmac test function. The rest still works
as before though.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


