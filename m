Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492B8606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b9er777J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbZxE-0007IT-SQ; Thu, 10 Dec 2026 03:56:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xbZxD-0007IJ-Ks
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 03:56:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xbZxB-0000Xs-3m
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 03:56:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796892999;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:in-reply-to:in-reply-to:  references:references;
 bh=/pNGP/ZFW6TPst3GOboeDT/OdxpCmVPAVM8pgUhxPiY=;
 b=b9er777JiaWEfhXteOg+F7HxKDd0yCRjWgwzGaGSUIKPX3PqnVODkDafagUHIhZ9v/8Lf3
 9ZoF/kiUKcXcq2QuNgXstLXtC+o7i/PA6tsubZ+pI56229GyTsPMn6HvYvTSI6Pk3obV8s
 ZOK1xpF/DoONEE364bleSRIETPfEkRA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-403-ohdc-TIrP9-iGlLkAA69FQ-1; Thu,
 10 Dec 2026 08:56:37 +0000
X-MC-Unique: ohdc-TIrP9-iGlLkAA69FQ-1
X-Mimecast-MFC-AGG-ID: ohdc-TIrP9-iGlLkAA69FQ_1796892996
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AF77A188D261; Thu, 10 Dec 2026 08:56:35 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6C1FB1955F54; Thu, 10 Dec 2026 08:56:33 +0000 (UTC)
Date: Thu, 10 Dec 2026 08:56:30 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Eric Blake <eblake@redhat.com>
Cc: Guillaume Vincke <guillaume.vincke@ovhcloud.com>, qemu-devel@nongnu.org,
 qemu-block@nongnu.org,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>
Subject: Re: [PATCH v5 2/3] nbd/client-connection: Fix client returning a
 closed channel
Message-ID: <axppPiU5oPpquZab@redhat.com>
References: <20261207154749.2403703-1-guillaume.vincke@ovhcloud.com>
 <20261207154749.2403703-3-guillaume.vincke@ovhcloud.com>
 <axmtth2F5aUP3UML@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axmtth2F5aUP3UML@redhat.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:40:51PM -0600, Eric Blake wrote:
> On Mon, Dec 07, 2026 at 04:47:48PM +0100, Guillaume Vincke wrote:
> > When a server closes the connection after a successful handshake but
> > before running any operations, the channel returned by
> > nbd_co_establish_connection() is the closed one and the connect thread
> > is not started.
> > 
> > When configured with reconnect-delay=0 (the default), this situation
> > generates at least two IO errors. The first one happens when trying to
> > issue an operation to the closed socket. The connect thread will be
> > started on the next request, which may happen long after, and will
> > create the second error as nbd_co_establish_connection() returns a NULL
> > channel.
> > 
> > Use qio_channel_add_watch() to watch the parked channel and drop it
> > when its peer closes it.
> > 
> > G_IO_HUP is raised when the server disconnects using UNIX sockets but
> > on TCP it is only raised once both directions are shut down so a peer
> > FIN does not raise it. To cope with that limitation, G_IO_IN is also
> > watched. A parked channel is not expected to receive anything, so any
> > read that does not result in a "would block" means that the channel can
> > be dropped.
> > 
> > With TLS, G_IO_IN also fires for non-data records. Reading through the
> > TLS channel consumes them, and the channel is only kept when the read
> > would block.
> > 
> > Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
> > ---
> >  nbd/client-connection.c | 90 ++++++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 88 insertions(+), 2 deletions(-)
> 
> I'm worried that we have a potential use-after-free scenario in the callback:
> 
> > 
> > diff --git a/nbd/client-connection.c b/nbd/client-connection.c
> > index af92f607b8..25d89b4659 100644
> > --- a/nbd/client-connection.c
> > +++ b/nbd/client-connection.c
> > @@ -65,6 +65,7 @@ struct NBDClientConnection {
> >      /* All further fields are accessed only under mutex */
> >      bool running; /* thread is running now */
> >      bool detached; /* thread is detached and should cleanup the state */
> > +    guint channel_tag; /* parked channel watched tag, 0 if not watched */
> >  
> >      /*
> >       * wait_co: if non-NULL, which coroutine to wake in
> > @@ -128,11 +129,42 @@ NBDClientConnection *nbd_client_connection_new(const SocketAddress *saddr,
> >      return conn;
> >  }
> >  
> > +/* Called with conn->mutex held. */
> > +static void nbd_client_connection_unwatch_close(NBDClientConnection *conn)
> > +{
> > +    if (conn->channel_tag == 0) {
> > +        return;
> > +    }
> > +
> > +    g_source_remove(conn->channel_tag);
> > +    conn->channel_tag = 0;
> > +}
> > +
> > +/*
> > + * Called with conn->mutex held, or by the connect thread while it owns the
> > + * channels.
> > + */
> > +static void nbd_client_connection_drop_channel(NBDClientConnection *conn)
> > +{
> > +    QIOChannel *ioc;
> > +
> > +    assert(conn->sioc);
> > +    ioc = conn->ioc ?: QIO_CHANNEL(conn->sioc);
> > +
> > +    nbd_client_connection_unwatch_close(conn);
> > +
> > +    qio_channel_close(ioc, NULL);
> > +    object_unref(OBJECT(conn->ioc));
> > +    object_unref(OBJECT(conn->sioc));
> 
> Notice how we are using reference counting on the ioc/sioc objects;
> they are guaranteed to live for as long as glib is preparing to do
> callbacks related to them.
> 
> > +
> > +    conn->ioc = NULL;
> > +    conn->sioc = NULL;
> > +}
> > +
> >  static void nbd_client_connection_do_free(NBDClientConnection *conn)
> >  {
> >      if (conn->sioc) {
> > -        qio_channel_close(QIO_CHANNEL(conn->sioc), NULL);
> > -        object_unref(OBJECT(conn->sioc));
> > +        nbd_client_connection_drop_channel(conn);
> >      }
> >      error_free(conn->err);
> >      qapi_free_SocketAddress(conn->saddr);
> > @@ -143,6 +175,50 @@ static void nbd_client_connection_do_free(NBDClientConnection *conn)
> >      g_free(conn);
> >  }
> >  
> > +static gboolean nbd_client_connection_watch_close_cb(QIOChannel *ioc,
> > +                                                     GIOCondition cond,
> > +                                                     gpointer opaque)
> > +{
> > +    NBDClientConnection *conn = opaque;
> > +    char c;
> > +    ssize_t len;
> > +    QIOChannel *conn_ioc;
> > +
> > +    WITH_QEMU_LOCK_GUARD(&conn->mutex) {
> > +        if (g_source_is_destroyed(g_main_current_source())) {
> > +            return G_SOURCE_REMOVE;   /* stale: don't touch conn */
> > +        }
> 
> But here, inside the callback function, you are dependent on
> dereferencing conn->mutex before you can learn whether the GSource has
> been destroyed.  Yet, it appears that the callback can be reached at
> any point after glib finally detects that we are tearing down the
> sockets; I'm not seeing anything that prevents us from having first
> freed conn prior to the point that the callback is finally invoked, at
> which point conn->mutex is a UAF.
> 
> I'm currently playing with an LLM to see if I can provoke a UAF with
> an artificially larger window with a (temporary) well-placed sleep
> when compiled under ASAN; if I can prove a race, I'll follow up with
> the demo patch I used for that purpose.
> 
> > +        assert(!conn->running && conn->sioc);
> 
> The rest of your callback was relying on the GSource not yet being
> destroyed as evidence that the conn is still alive; and that makes
> sense for the normal case, but is more evidence for why we need to be
> careful that the conn lifetime is guaranteed even on the early-exit
> case.

I'm not seeing why we need  the "g_source_is_destroyed" check at
all. As long as the GSource's dispatch function is executing, the
GSource will remain alive. The return value from the dispatch
function is what tells Glib whether to destroy the source or keep
it registered in the main loop.

> 
> > +
> > +        if (cond & G_IO_IN) {
> > +            conn_ioc = conn->ioc ?: QIO_CHANNEL(conn->sioc);
> > +            len = qio_channel_read(conn_ioc, &c, 1, NULL);
> > +            if (len == QIO_CHANNEL_ERR_BLOCK) {
> > +                return G_SOURCE_CONTINUE;
> > +            }
> > +        }
> > +
> > +        nbd_client_connection_drop_channel(conn);
> > +    }
> > +    return G_SOURCE_REMOVE;
> > +}
> > +
> > +/* Called with conn->mutex held. */
> > +static void nbd_client_connection_watch_close(NBDClientConnection *conn)
> > +{
> > +    QIOChannel *ioc;
> > +
> > +    if (!conn->sioc || !conn->do_negotiation) {
> > +        return;
> > +    }
> > +
> > +    ioc = conn->ioc ?: QIO_CHANNEL(conn->sioc);
> > +    assert(!conn->channel_tag);
> > +    conn->channel_tag = qio_channel_add_watch(
> > +        ioc, G_IO_HUP | G_IO_IN,
> > +        nbd_client_connection_watch_close_cb, conn, NULL);
> 
> What I'm wondering, then, is whether conn should have its own
> ref-count semantics, where calling qio_channel_add_watch() is only
> done after increasing the refcount on conn, and then where we register
> a cleanup function that glib runs only after the callback is torn down
> that finally drops the refcount. Therefore, no matter whether normal
> shutdown or glib's watch point triggering on a detected client exit
> happens first, the refcount on conn does not drop to zero until
> EVERYTHING using conn is guaranteed to have run to completion.
> 
> > +}
> > +
> >  /*
> >   * Connect to @addr and do NBD negotiation if @info is not null. If @tlscreds
> >   * are given @outioc is returned. @outioc is provided only on success.  The call
> > @@ -217,6 +293,13 @@ static void *connect_thread_func(void *opaque)
> >                            conn->tlscreds, conn->tlshostname,
> >                            &conn->ioc, &local_err);
> >  
> > +        if (ret == 0 &&
> > +            !qio_channel_set_blocking(
> > +                conn->ioc ?: QIO_CHANNEL(conn->sioc), false, &local_err)) {
> > +            nbd_client_connection_drop_channel(conn);
> > +            ret = -1;
> 
> One other thing to check - are we positive that there are no cases
> where the channel is now left nonblocking where it used to remain
> blocking, and where that could interrupt behavior? I know we want
> non-blocking during transmission phase (when we successfully grab a
> parked connection and start it running); and that during negotation,
> nbd_co_establish_connection() already has a blocking parameter that it
> honors to decide whether to wait for handshake to complete on a given
> connection attempt. And on failure, we don't plan to read the socket
> again, so changing its state doesn't matter.  But if I'm overlooking
> any code that assumes that the socket will be blocking for continued
> negotiation efforts, and now encounters the socket changed to
> nonblocking behind its back, it may break things.  Also, I don't know
> if we need to be careful about the TLS case where conn->ioc has a
> different blocking status than conn->sioc.
> 
> > +        }
> > +
> >          /*
> >           * conn->updated_info will finally be returned to the user. Clear the
> >           * pointers to our internally allocated strings, which are IN parameters
> > @@ -248,6 +331,7 @@ static void *connect_thread_func(void *opaque)
> >              }
> >          }
> >  
> > +        nbd_client_connection_watch_close(conn);
> >          break;
> >      }
> >  
> > @@ -301,6 +385,8 @@ static QIOChannel *
> >  nbd_client_connection_take_channel(NBDClientConnection *conn,
> >                                     NBDExportInfo *info)
> >  {
> > +    nbd_client_connection_unwatch_close(conn);
> > +
> >      if (conn->do_negotiation) {
> >          memcpy(info, &conn->updated_info, sizeof(*info));
> >          if (conn->ioc) {
> > -- 
> > 2.43.0
> > 
> 
> -- 
> Eric Blake, Principal Software Engineer
> Red Hat, Inc.
> Virtualization:  qemu.org | libguestfs.org
> 

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


