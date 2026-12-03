Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5CC606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a1kXO6il
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ98P-0000PE-Hk; Thu, 03 Dec 2026 10:54:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xZ98J-0000Gt-KJ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:54:07 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xZ98H-0000vP-Q5
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:54:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796313244;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=hgjS1tEQ/ZARE0ACv7xnO5Ym6gi/9huchQULOjUZbX0=;
 b=a1kXO6ilqkDKWzjr6du/0qhl96whzOpUDtKSQommuzTXmc9llHiNEGg+emiSci8CWE1g8x
 iPgfqge31b8TKVxqNVjEyQixy6iuRq7Xkf+myD4rGCT5gKej+SrGk5ynP9gIlX6/xB6uRI
 GUtrSVvkPVSINPhwE0RPvXfmY/jys0Y=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-515-pBUe2PkFNxS0GiMAZelFEA-1; Thu,
 3 Dec 2026 15:53:57 +0000
X-MC-Unique: pBUe2PkFNxS0GiMAZelFEA-1
X-Mimecast-MFC-AGG-ID: pBUe2PkFNxS0GiMAZelFEA_1796313236
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 46FFC18D7253; Thu,  3 Dec 2026 15:53:56 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 088711955F17; Thu,  3 Dec 2026 15:53:53 +0000 (UTC)
Date: Thu, 3 Dec 2026 09:53:51 -0600
From: Eric Blake <eblake@redhat.com>
To: guillaume vincke <guillaume.vincke@ovhcloud.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, 
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>
Subject: Re: [PATCH v4 3/3] iotests: Add coverage for NBD connect thread
 start delay
Message-ID: <axGOvSJdyXaI7YtA@redhat.com>
References: <20261130124444.256725-1-guillaume.vincke@ovhcloud.com>
 <20261130124444.256725-4-guillaume.vincke@ovhcloud.com>
 <aw75OAttRL8QCaVW@redhat.com>
 <eda279c9-f9e2-4277-83fa-a5f48bc1bc9b@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <eda279c9-f9e2-4277-83fa-a5f48bc1bc9b@ovhcloud.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 3
X-Spam_score: 0.3
X-Spam_bar: /
X-Spam_report: (0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:31:08PM +0100, guillaume vincke wrote:
> > 
> > I'm impressed that you went ahead and basically implemented a
> > bare-bones TLS server just to test this. I don't know if it is worth
> > merging some of this implementation with
> > qemu-iotests/nbd-fault-injector.py to be more reusable across other
> > NBD TLS tests.  Still, './run tests/qemu-iotests/check 297' (our
> > linter test) didn't complain about too much code repetition, so I'm
> > not going to hold up this series by insisting on such refactoring.
> 
> I did not realize there was already an NBD server implementation in
> tests. Changing it to support TLS will be quite a refactor though. Would
> it be fine to implement that as a follow up? It could also address your
> next point.

No rush on refactoring nbd-fault-injector.py. I've had some of my
recent NBD CVE patches where I also looked at whether it was worth
refactoring the existing server or just implementing a bare-bones
one-shot second server for the bug in question (although with
plaintext, rather than with the additional complication of TLS). And
so far my answer has also been that a one-shot server per test (as you
did in this patch) is good enough.

True, we may be building up technical debt, where consolidating things
into a more parameterized single server that can meet the needs of
multiple tests would avoid duplication.  But that refactoring costs
more engineering effort, and that is effort spent on a unit test
rather than on QEMU proper.  So delaying to a later follow up series,
or not ever doing the refactoring, are both viable answers - I already
am at the point where I don't want to hold up THIS series by insisting
on such a refactoring, and I'm also trying to be explicit that I am
not demanding you volunteer for that as a follow up task (but if you
DO volunteer, I won't ignore the effort).

I am a bit worried that doing such a refactor (if we choose to) will
be easier with LLM tooling - but until the QEMU policy on LLM
contributions is more permissive, kicking the can of whether to
refactor to a point down the road is not hurting us.

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


