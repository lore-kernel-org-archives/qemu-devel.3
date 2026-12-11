Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0F7606A334
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MrORcV6D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbx3e-0001bD-DM; Fri, 11 Dec 2026 04:36:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xbx3b-0001ay-5J
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 04:36:51 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xbx3Y-0002FK-Q9
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 04:36:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796981808;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zPWC3aD431pk57GD/IoSqwvDtTfZPoYN7iPysVvPvT4=;
 b=MrORcV6DI32LHdJ37cotNTmdazC0tVghhWazF1SsqoIBLpzp7Mse8fDp9UF7ozG251Y+iU
 FwHyc15lC/xR24g6glp9aQps6ipCh9zQouASaWr79TiYZVgXK0NLxDHx0mg7nSotkpfPnc
 /lhib8AvMTyt6xwoR5CFT2r3VGYJHpk=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-106-Iggi7Kz7N-Ww9O5EWSrmPg-1; Fri,
 11 Dec 2026 09:36:40 +0000
X-MC-Unique: Iggi7Kz7N-Ww9O5EWSrmPg-1
X-Mimecast-MFC-AGG-ID: Iggi7Kz7N-Ww9O5EWSrmPg_1796981799
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AE7A31800471; Fri, 11 Dec 2026 09:36:38 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7A73E1800257; Fri, 11 Dec 2026 09:36:36 +0000 (UTC)
Date: Fri, 11 Dec 2026 09:36:33 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org, "Dr. David Alan Gilbert" <dave@treblig.org>,
 =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: Re: [PATCH 1/6] util: pull Location struct and APIs into
 location.{c,h}
Message-ID: <axvEIbTOIXjeUlhR@redhat.com>
References: <20261203172543.676434-1-berrange@redhat.com>
 <20261203172543.676434-2-berrange@redhat.com>
 <87h5gkcj0a.fsf@pond.sub.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87h5gkcj0a.fsf@pond.sub.org>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 09:35:17AM +0100, Markus Armbruster wrote:
> Daniel P. Berrangé <berrange@redhat.com> writes:
> 
> > The Location struct and APIs are currently alongside the
> > error report code, since the primary use of Location was
> > as error reporting.
> >
> > We need to reference the location APIs from the new
> > message output APIs, but the latter is in turn going to
> > be referenced from the error report APIs which sets up
> > a circular loop. Splitting off the location APIs keeps
> > the code loop-free.
> >
> > The new files are put under the existing MAINTAINERS
> > file entry for error reporting.
> >
> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> 
> $ tests/unit/test-error-report
> TAP version 14
> # random seed: R02S50350ce7bc8876247167a334ad29d965
> 1..5
> # Start of error-report tests
> ok 1 /error-report/simple
> # child process (/error-report/loc [3973803]) exit status: 0 (success)
> # child process (/error-report/loc [3973803]) stdout: ""
> # child process (/error-report/loc [3973803]) stderr: "test-error-report: some-file.c:7717: test error1\ntest-error-report: test error2\n"
> # stderr was:
> # test-error-report: some-file.c:7717: test error1
> # test-error-report: test error2
> # 
> **
> ERROR:../tests/unit/test-error-report.c:48:test_error_report_loc: stderr of child process (/error-report/loc [3973803]) failed to match: test-error-report:some-file.c:7717: test error1*test-error-report: test error2*
> not ok /error-report/loc - ERROR:../tests/unit/test-error-report.c:48:test_error_report_loc: stderr of child process (/error-report/loc [3973803]) failed to match: test-error-report:some-file.c:7717: test error1*test-error-report: test error2*
> Bail out!
> 
> Looks like a space crept in right before the location.

Urgh, I fixed a different bug in another test just before posting
where we needed a space before location. Now I look more closely,
we seem to have a space if the location is an cmd line arg and
don't have a space if it is a source file. Is that inconsistency
something we really need to preserve ? The new code would be simpler
to deal with if we always had a space.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


