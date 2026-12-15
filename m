Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3C0606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hpWVLcrH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdaLX-0002BH-BM; Tue, 15 Dec 2026 16:46:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@redhat.com>)
 id 1xdaLV-0002AU-KY
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:46:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@redhat.com>)
 id 1xdaLT-0000Do-Cz
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:46:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797371161;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/JBcvXdk5YCGjHv6zqrdKkYKuPxq3vF0/FjlSlS4oEU=;
 b=hpWVLcrHX2CHafh6jBCOyQs5JmlFRMI120y94Ss/zqW41ITW7dzQHXS2v8mS4ryEmf3Sde
 9PV5Z77Kwd1vW7jRBXWzBmUgU6yiwSg0cTpthg5ql7NIsetml5DlO576WvsVs1OOLdQyS5
 1Mo7SF+FxU36Kjk4j/Nx/gZq5Rq+fUw=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-605-nwVeGASQMHyelEiVrwvTvw-1; Tue,
 15 Dec 2026 21:45:59 +0000
X-MC-Unique: nwVeGASQMHyelEiVrwvTvw-1
X-Mimecast-MFC-AGG-ID: nwVeGASQMHyelEiVrwvTvw_1797371158
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8DF0B19560AF; Tue, 15 Dec 2026 21:45:57 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A2FED1800257; Tue, 15 Dec 2026 21:45:56 +0000 (UTC)
Date: Tue, 15 Dec 2026 16:45:55 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: kenneth johansson <ken@kenjo.org>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org,
 Fam Zheng <fam@euphon.net>, Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH 0/2] io-uring missed wakeup.
Message-ID: <20261215214555.GA1178422@shajnocz.csb>
References: <20261124010351.3166118-1-ken@kenjo.org>
 <b5326111-320f-4234-aaa0-559223c9e1c2@kenjo.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b5326111-320f-4234-aaa0-559223c9e1c2@kenjo.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124; envelope-from=stefanha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:28:36AM +0100, kenneth johansson wrote:
> The problem is still there.
> 
> On 2026-11-24 02:03, Kenneth Johansson wrote:
> > When running code under qemu-system-arm a timer calibration loop early
> > in the startup that takes a few milliseconds on hardware took 4-7s and
> > sometimes over 60 seconds to finish.
> > 
> > This stall did go away if qemu was compiled with --disable-linux-io-uring.
> > This is an attempt creating a testcase showing the issue and a fix.
> > 
> > Problem looks to be present for about a year. introduced in
> > commit ded29e64c6f3 ("aio-posix: integrate fdmon into glib event loop")
> > 
> > Kenneth Johansson (2):
> >    tests/unit/test-aio: aio_notify() after aio_poll() in the glib loop
> >    fdmon-io_uring: submit re-armed poll sqes after dispatching handlers
> > 
> >   include/qemu/aio.h    | 10 ++++++++++
> >   tests/unit/test-aio.c | 33 +++++++++++++++++++++++++++++++++
> >   util/aio-posix.c      |  4 ++++
> >   util/fdmon-io_uring.c | 15 +++++++++++++++
> >   4 files changed, 62 insertions(+)

Hi Kenneth,
Thanks for looking into this bug!

fdmon-io_uring.c takes advantage of io_uring_enter(2)'s design where
submission and completion are performed in a single syscall instead of
two syscalls. Patch 2's post_dispatch() callback in its current form
adds an extra syscall for every iothread.c:iothread_run() event loop
iteration that I'd like to avoid.

In the case where aio_poll() is used outside the glib event loop there
is no need to submit SQEs at the end of aio_poll() because aio_poll()
will be called again for the next event loop iteration().

It's only in the case where aio_poll() is called while the glib event
loop is waiting that aio_poll() needs to submit SQEs before returning.
aio_ctx_prepare() sets the lowest bit in ctx->notify_me so that
aio_notify() knows the full event_notifier_set() (an eventfd write) is
needed because the event loop is blocked waiting for the fd to become
readable.

I suggest checking the lowest bit in notify_me to determine whether it
is necessary to submit SQEs while returning from aio_poll(). That way
the non-glib event loop avoids the extra io_uring_enter(2) syscall.

Other things I noticed:

- Please swap the order of patches 1 & 2 so that the test is only
  introduced once the bug has been fixed. This preserves bisectability
  (tests must not fail when you check out an arbitrary commit).

- Please take a look at commit d8be4d3166ae ("fdmon-io_uring: avoid idle
  event loop being accounted as IO wait"). It is necessary to call
  configure_iowait_accounting() before io_uring_submit() now.

Stefan


