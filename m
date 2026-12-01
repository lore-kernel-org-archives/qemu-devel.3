Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFB4606A684
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AFHQ4+g3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQec-0001R1-Eg; Tue, 01 Dec 2026 11:24:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYQeW-0001NK-Ro
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:24:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYQeU-0004uj-4e
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:24:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796142259;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=bqhqOMleWeBRINwRVQoZinxTTs90kQrFeGtHyW7e2Y4=;
 b=AFHQ4+g3oSPt6JizPrgpapjdWVUId3hmBhzVvrOVI0ifF+eRw08Qgbyip2lHLbUnTjUPr7
 E+PKofAPId4Najw2bUn2bFkzXnjrbaXvlVOUzKxwtcYSvLjSGgwLVVo6WfMTfatV7Lp4dU
 OmiJTGW61ai4DX0C6T7GYr4zYpc9zRs=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-240-YM6QR0ipO6yeWnOIvvsAWg-1; Tue,
 1 Dec 2026 16:24:15 +0000
X-MC-Unique: YM6QR0ipO6yeWnOIvvsAWg-1
X-Mimecast-MFC-AGG-ID: YM6QR0ipO6yeWnOIvvsAWg_1796142254
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E3A9D18DEBA0; Tue,  1 Dec 2026 16:23:38 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 90CF018011FF; Tue,  1 Dec 2026 16:23:36 +0000 (UTC)
Date: Tue, 1 Dec 2026 10:23:32 -0600
From: Eric Blake <eblake@redhat.com>
To: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, 
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>
Subject: Re: [PATCH v4 2/3] nbd/client-connection: Fix client returning a
 closed TLS channel
Message-ID: <aw7uVJ8B32lBzzJj@redhat.com>
References: <20261130124444.256725-1-guillaume.vincke@ovhcloud.com>
 <20261130124444.256725-3-guillaume.vincke@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130124444.256725-3-guillaume.vincke@ovhcloud.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:44:43PM +0100, Guillaume Vincke wrote:
> The previous patch adds a verification on the client connection parked
> channel to reconnect it when closed instead of returning it. That patch
> handles plain channels but fails TLS as a server may send a
> close_notify, or TLS 1.3 records before closing, leaving bytes in the
> socket and reporting the closed channel as alive.
> 
> Add the nbd_idle_tls_channel_is_closed() function which is the TLS
> counterpart of nbd_channel_is_closed(). As gnutls handles one record
> per read, it reads until the socket is empty, to reach a close queued
> behind other records. The fact that it needs to process the whole
> content makes this function only safe when the channel is idle, which
> is our case because the parked channel is negotiated and has not
> carried any request yet.
> 
> The nbd_parked_channel_is_closed() function is also added to switch
> between the two cases.
> 
> Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
> ---
>  nbd/client-connection.c | 54 ++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 53 insertions(+), 1 deletion(-)

> 
> diff --git a/nbd/client-connection.c b/nbd/client-connection.c
> index 78caea3c37..0a8a0d836d 100644
> --- a/nbd/client-connection.c
> +++ b/nbd/client-connection.c
> @@ -313,6 +313,58 @@ static bool nbd_channel_is_closed(QIOChannel *ioc)
>      return len == 0 || (len < 0 && len != QIO_CHANNEL_ERR_BLOCK);
>  }
>  
> +/*
> + * Only called on a non-blocking channel while the thread isn't running.
> + * Only true when the peer closed the channel. Does not detect if dead.
> + */
> +static bool nbd_idle_tls_channel_is_closed(QIOChannelTLS *tioc)
> +{
> +    char data;
> +    struct iovec iov = { .iov_base = &data, .iov_len = 1 };
> +    QIOChannel *ioc = QIO_CHANNEL(tioc);
> +    ssize_t len;
> +
> +    for (;;) {
> +        if (qio_channel_readv(ioc, &iov, 1, NULL) != QIO_CHANNEL_ERR_BLOCK) {
> +            /* Reached EOF, got an error or got unexpected data */
> +            return true;
> +        }

So if I understand correctly, this ignores whatever data byte was
actually read, if any, on the grounds that if there WERE a data byte
at this point in the protocol the server is not doing what we expect -
during handshake, the server should not be sending us data bytes
except in response to our queries, but we are idle so no query is
outstanding. The reason we have to try a read, even though we will be
ignoring any byte, is that the TLS code may be processing out-of-band
data that was present on the line but does not show up as data bytes
to this consumption endpoint (such as the out-of-band request to close
the channel).

Reviewed-by: Eric Blake <eblake@redhat.com>

> +
> +        len = qio_channel_readv_full(tioc->master,
> +                                     &iov,
> +                                     1,
> +                                     NULL,
> +                                     NULL,
> +                                     QIO_CHANNEL_READ_FLAG_MSG_PEEK,
> +                                     NULL);
> +        if (len == QIO_CHANNEL_ERR_BLOCK) {
> +            return false;
> +        }
> +        /* Channel is not empty. Continue with the next record */
> +    }
> +}
> +
> +/*
> + * Called with a non-blocking channel, conn->mutex held and the thread not
> + * running.
> + * Only true when the peer closed the channel. Does not detect if dead.
> + */
> +static bool nbd_parked_channel_is_closed(NBDClientConnection *conn)
> +{
> +    if (conn->ioc) {
> +        /*
> +         * To check if a TLS channel is closed, we need it to be idle.
> +         * If do_negotiation is false, the server already sent the greetings
> +         * but the client did not handle it.
> +         * An assert is safe because at the moment, a TLS channel cannot be
> +         * initialized without do_negotiation.
> +         */
> +        assert(conn->do_negotiation);
> +        return nbd_idle_tls_channel_is_closed(QIO_CHANNEL_TLS(conn->ioc));
> +    }
> +    return nbd_channel_is_closed(QIO_CHANNEL(conn->sioc));
> +}
> +
>  /*
>   * Get a new connection in context of @conn:
>   *   if the thread is running, wait for completion
> @@ -352,7 +404,7 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
>                  /* discard if the socket got closed by its peer */
>                  ioc = QIO_CHANNEL(conn->sioc);
>                  if (!qio_channel_set_blocking(ioc, false, NULL) ||
> -                    nbd_channel_is_closed(ioc)) {
> +                    nbd_parked_channel_is_closed(conn)) {
>  
>                      qio_channel_close(ioc, NULL);
>                      object_unref(OBJECT(conn->sioc));
> -- 
> 2.43.0
> 

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


