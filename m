Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EAA606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ggkxF/bB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbfEs-0006up-BJ; Thu, 10 Dec 2026 09:35:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xbfEp-0006uS-1Q
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 09:35:15 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xbfEl-0002Xx-Hz
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 09:35:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796913311;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fa6zeE8755z2a2vSxI0/5pENCx7pRpzXgvedumYI0c8=;
 b=ggkxF/bBffW8R3+zAn2L+YuMXGZvE3hfB/ktxkxhF7QoJRjKXMh1fsgDjStooe+x68dSAI
 w7lQyWSZp0ogsI9JOqjpbxGFFBzCdxfaijM+oMwcWWQlsdkJx/ad2pvfH7Jvj39i/MjW26
 34wVpR3vmHZNh1Ri/H1RlQ+wIoiocqY=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-2-oN2_vHMmOBqjRZTK59JXTw-1; Thu,
 10 Dec 2026 14:35:06 +0000
X-MC-Unique: oN2_vHMmOBqjRZTK59JXTw-1
X-Mimecast-MFC-AGG-ID: oN2_vHMmOBqjRZTK59JXTw_1796913303
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6673D1833CAD; Thu, 10 Dec 2026 14:35:03 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1173518046DB; Thu, 10 Dec 2026 14:35:00 +0000 (UTC)
Date: Thu, 10 Dec 2026 08:34:58 -0600
From: Eric Blake <eblake@redhat.com>
To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Cc: Guillaume Vincke <guillaume.vincke@ovhcloud.com>, 
 qemu-devel@nongnu.org, qemu-block@nongnu.org, 
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>
Subject: Re: [PATCH v5 2/3] nbd/client-connection: Fix client returning a
 closed channel
Message-ID: <axq3rkalb2VrspuG@redhat.com>
References: <20261207154749.2403703-1-guillaume.vincke@ovhcloud.com>
 <20261207154749.2403703-3-guillaume.vincke@ovhcloud.com>
 <axmtth2F5aUP3UML@redhat.com> <axppPiU5oPpquZab@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axppPiU5oPpquZab@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 08:56:30AM +0000, Daniel P. Berrangé wrote:
> > 
> > I'm currently playing with an LLM to see if I can provoke a UAF with
> > an artificially larger window with a (temporary) well-placed sleep
> > when compiled under ASAN; if I can prove a race, I'll follow up with
> > the demo patch I used for that purpose.
> > 
> > > +        assert(!conn->running && conn->sioc);
> > 
> > The rest of your callback was relying on the GSource not yet being
> > destroyed as evidence that the conn is still alive; and that makes
> > sense for the normal case, but is more evidence for why we need to be
> > careful that the conn lifetime is guaranteed even on the early-exit
> > case.
> 
> I'm not seeing why we need  the "g_source_is_destroyed" check at
> all. As long as the GSource's dispatch function is executing, the
> GSource will remain alive. The return value from the dispatch
> function is what tells Glib whether to destroy the source or keep
> it registered in the main loop.

And so far I've been unable to provoke any sort of race condition
where instrumented traces can actually enter the code for
g_source_is_destroyed being true during the callback.

> > What I'm wondering, then, is whether conn should have its own
> > ref-count semantics, where calling qio_channel_add_watch() is only
> > done after increasing the refcount on conn, and then where we register
> > a cleanup function that glib runs only after the callback is torn down
> > that finally drops the refcount. Therefore, no matter whether normal
> > shutdown or glib's watch point triggering on a detected client exit
> > happens first, the refcount on conn does not drop to zero until
> > EVERYTHING using conn is guaranteed to have run to completion.

For code maintenance purposes with an eye towards eventually letting
QEMU spawn multiple parallel client connections when the server
advertises MULTI_CONN, I may independently try to move over to a
ref-counted connection model anyway, but I'm less certain that we need
it immediately for the sake of this patch.

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


