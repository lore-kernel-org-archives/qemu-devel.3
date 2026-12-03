Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C78D606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iZTwEAtM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAcV-00066Q-PM; Thu, 03 Dec 2026 12:29:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZAcT-00063J-Qm
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:29:21 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZAcR-00047Q-Fi
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:29:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796318959;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=snmhk+dXzZdnc4vYmRrckNxE/el5TyVwQf4bVLmleh4=;
 b=iZTwEAtMrtCFcJc9Yrksi22F8mMtYhi/BGENUV/gpXD0OrBVtA9mGGsU4JB9R8uXZW+ZfO
 WZCoU8E65+Oh9ZboCWcHesdCU8mGAYYp7p95O2NGvdaCXd7HtFfZlxDCew82uRgBXG04mr
 cGDWahyu7hW0biVegZq912mb2F8RLQA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-83-U-0o7swHPUunf8NHHYk2vA-1; Thu,
 3 Dec 2026 17:29:11 +0000
X-MC-Unique: U-0o7swHPUunf8NHHYk2vA-1
X-Mimecast-MFC-AGG-ID: U-0o7swHPUunf8NHHYk2vA_1796318950
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 007A219056B1; Thu,  3 Dec 2026 17:29:10 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 98B9D1809B52; Thu,  3 Dec 2026 17:29:07 +0000 (UTC)
Date: Thu, 3 Dec 2026 17:29:04 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: guillaume vincke <guillaume.vincke@ovhcloud.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org,
 Eric Blake <eblake@redhat.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>
Subject: Re: [PATCH v4 1/3] nbd/client-connection: Fix client returning a
 closed channel
Message-ID: <axGm4IBOQWFYJrt0@redhat.com>
References: <20261130124444.256725-1-guillaume.vincke@ovhcloud.com>
 <20261130124444.256725-2-guillaume.vincke@ovhcloud.com>
 <aw8AZvHZeLu3DpCM@redhat.com>
 <f1d92d1b-aa61-4abf-8015-ccd703e9b987@ovhcloud.com>
 <axGSssP-neHaNj8Z@redhat.com>
 <44fba603-aeec-42ed-9ade-632dd52fc63f@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <44fba603-aeec-42ed-9ade-632dd52fc63f@ovhcloud.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 06:17:26PM +0100, guillaume vincke wrote:
> On 12/3/26 17:02, Daniel P. Berrangé wrote:
> > On Thu, Dec 03, 2026 at 01:57:44PM +0100, guillaume vincke wrote:
> > > On 12/1/26 18:14, Daniel P. Berrangé wrote:
> > > > On Mon, Nov 30, 2026 at 01:44:42PM +0100, Guillaume Vincke wrote:
> > > > > When a server closes the connection after a successful handshake but
> > > > > before running any operations, the channel returned by
> > > > > nbd_co_establish_connection() is the closed one and the connect thread
> > > > > is not started.
> > > > > 
> > > > > When configured with reconnect-delay=0 (the default), this situation
> > > > > generates at least two IO errors. The first one happens when trying to
> > > > > issue an operation to the closed socket. The connect thread will be
> > > > > started on the next request, which may happen long after, and will
> > > > > create the second error as nbd_co_establish_connection() returns a NULL
> > > > > channel.
> > > > > 
> > > > > Peeking the channel to detect FIN or RST avoids the first IO error and
> > > > > does not delay the starting of the connect thread.
> > > > > 
> > > > > Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
> > > > > Reviewed-by: Eric Blake <eblake@redhat.com>
> > > > > ---
> > > > >    nbd/client-connection.c | 32 ++++++++++++++++++++++++++++++++
> > > > >    1 file changed, 32 insertions(+)
> > > > > 
> > > > > diff --git a/nbd/client-connection.c b/nbd/client-connection.c
> > > > > index 580ebe160b..78caea3c37 100644
> > > > > --- a/nbd/client-connection.c
> > > > > +++ b/nbd/client-connection.c
> > > > > @@ -296,6 +296,23 @@ void nbd_client_connection_release(NBDClientConnection *conn)
> > > > >        }
> > > > >    }
> > > > > +/* Only true when the peer closed the channel. Does not detect if dead. */
> > > > > +static bool nbd_channel_is_closed(QIOChannel *ioc)
> > > > > +{
> > > > > +    char data;
> > > > > +    struct iovec iov = { .iov_base = &data, .iov_len = 1 };
> > > > > +    ssize_t len = -1;
> > > > > +
> > > > > +    if (!qio_channel_has_feature(ioc, QIO_CHANNEL_FEATURE_READ_MSG_PEEK)) {
> > > > > +        return false;
> > > > > +    }
> > > > > +
> > > > > +    len = qio_channel_readv_full(
> > > > > +        ioc, &iov, 1, NULL, NULL, QIO_CHANNEL_READ_FLAG_MSG_PEEK, NULL);
> > > > > +
> > > > > +    return len == 0 || (len < 0 && len != QIO_CHANNEL_ERR_BLOCK);
> > > > > +}
> > > > > +
> > > > >    /*
> > > > >     * Get a new connection in context of @conn:
> > > > >     *   if the thread is running, wait for completion
> > > > > @@ -317,6 +334,7 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
> > > > >                                bool blocking, Error **errp)
> > > > >    {
> > > > >        QemuThread thread;
> > > > > +    QIOChannel *ioc;
> > > > >        if (conn->do_negotiation) {
> > > > >            assert(info);
> > > > > @@ -330,6 +348,20 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
> > > > >            assert(!conn->wait_co);
> > > > >            if (!conn->running) {
> > > > > +            if (conn->sioc) {
> > > > > +                /* discard if the socket got closed by its peer */
> > > > > +                ioc = QIO_CHANNEL(conn->sioc);
> > > > > +                if (!qio_channel_set_blocking(ioc, false, NULL) ||
> > > > > +                    nbd_channel_is_closed(ioc)) {
> > > > > +
> > > > > +                    qio_channel_close(ioc, NULL);
> > > > > +                    object_unref(OBJECT(conn->sioc));
> > > > > +                    conn->sioc = NULL;
> > > > > +                    object_unref(OBJECT(conn->ioc));
> > > > > +                    conn->ioc = NULL;
> > > > > +                }
> > > > > +            }
> > > > 
> > > >    nbd_channel_is_closed() could return "FALSE", and then the
> > > > client could go away, before we get to this next part.
> > > > 
> > > > IOW, peeking at the channel doesn't look like it is inherently
> > > > fixing anything, instead it is playing with a race condition
> > > > for when the peer closed the connection.
> > > > 
> > > 
> > > Thanks for the review.
> > > You are right on this. It does not prevent using a channel closed after
> > > the check but it considerably reduces the window. Without that patch, we
> > > always get a closed channel if the server closes the connection while it
> > > is parked. The channel stays parked as long as the device is idle. The
> > > race condition you describe represents the short window between the
> > > check and the first request. So, the patch addresses the certain
> > > failure, not the residual race.
> > 
> > I'm still struggling to understand why we need to create all these
> > hacks for detecting EOF by peeking at incoming bytes at only one
> > specific place int he code, when the QIOChannel  code has a well
> > defined mechanism to detect it - create a I/O watch and look for
> > G_IO_HUP to be signalled.
> > 
> 
> I did not know this was the expected mechanism. Thanks for pointing
> that out.
> I understand that you consider the peeking to be a hack. The problem
> with TLS is that a read stops after each non-data record so a one-shot
> check cannot tell whether a close_notify is still queued without
> looking at the underlying socket. Your solution would avoid all that
> but it requires attaching the parked channel to the AioContext which
> looks like a bigger change. Would you prefer that solution ?

I can just say that's the recommended approach from the I/O channel
API design. I don't know enough about the block/nbd code to give advice
on the specific challenges/tradeoffs of integration. So I'll defer to
Eric to give an opinion on this alternative implementation idea.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


