Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3386606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PRs2A2VI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZTqy-0006eG-Pt; Fri, 04 Dec 2026 09:01:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZTq4-0006Uk-Bi
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 09:00:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZTq2-0001xv-9O
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 09:00:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796392838;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hTt0CpUQAx6DDRUXgN2FH3U1MGhoaoFqhq5NXNVoX6o=;
 b=PRs2A2VIdkls6SOs+qg8W9JG8TXT87z3Klfd7EQVkAwv1L8tPttryEWLlz6JYnrjcn5/M7
 Ptan5ljfhPNwVZkyH31/3kvHCjx1eGquGTKz2LSFcly9OybT0sOJ8eYe0a73Gsc+6rUmgC
 ij8jUB7/UiZycEW/OEJ2B7Jjaz2TAp0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-230-5CXyjLZkNHOeATpa7EiU4Q-1; Fri,
 4 Dec 2026 14:00:29 +0000
X-MC-Unique: 5CXyjLZkNHOeATpa7EiU4Q-1
X-Mimecast-MFC-AGG-ID: 5CXyjLZkNHOeATpa7EiU4Q_1796392827
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 03FC1190E4B7; Fri,  4 Dec 2026 14:00:27 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 41D8D1954236; Fri,  4 Dec 2026 14:00:25 +0000 (UTC)
Date: Fri, 4 Dec 2026 14:00:23 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: qemu-devel@nongnu.org,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/4] crypto: robustness fixes to handling of SM3 hash
Message-ID: <axLHdw2i14Q7NxoW@redhat.com>
References: <20261102122343.3348956-1-berrange@redhat.com>
 <avX-p7BYUovjL7PB@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <avX-p7BYUovjL7PB@redhat.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Too late for 11.2 now, but if anyone can review, it'd be
appreciated.

On Thu, Nov 12, 2026 at 06:00:07PM +0000, Daniel P. Berrangé wrote:
> ping: i'd like to get this fix into 11.2
> 
> On Mon, Nov 02, 2026 at 12:23:39PM +0000, Daniel P. Berrangé wrote:
> > Note that patch 4 is best reviewed by applying to git and then using
> > 'git show -b' to hide the huge whitespace indentation change.
> > 
> > Changed in v2:
> > 
> >  * Use array range initializer for setting default value
> >  * Drop redundant countermeasures now we can gurantee a
> >    correct default initializer value
> >  * Drop SM3 conditions in tests
> >  * Refactor tests to register one test per algorithm
> > 
> > Daniel P. Berrangé (4):
> >   crypto: set default initializer hmac/hash arrays to -1
> >   crypto: unconditionally report SM3 hash length
> >   tests/unit: drop conditionals for SM3
> >   tests/unit: register one test per hash/hmac algorithm
> > 
> >  crypto/hash-glib.c            |   3 +-
> >  crypto/hash.c                 |   4 +-
> >  crypto/hmac-glib.c            |   4 +-
> >  tests/unit/test-crypto-hash.c | 325 +++++++++++++++-------------------
> >  tests/unit/test-crypto-hmac.c | 272 +++++++++++++---------------
> >  5 files changed, 275 insertions(+), 333 deletions(-)
> > 
> > -- 
> > 2.56.0
> > 
> 
> With regards,
> Daniel
> -- 
> |: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
> |: https://libvirt.org          ~~          https://entangle-photo.org :|
> |: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|
> 
> 

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


