Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2562C606A329
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eYOtJZJa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPKm-0007LN-2Q; Tue, 01 Dec 2026 09:59:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYPKc-0007Im-CP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:59:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYPKa-0000dm-P1
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:59:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796137183;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=W/qVKkxYvR5q/yzP2y1pguXS8H2O2KB2RKzVmxovm4g=;
 b=eYOtJZJa1YsXzad1RNhBuu8aLxt82Cs+74m/ZO3ho8UZzI+wQFXZHhDo6TFuZraJQFI+cv
 lg79EZzl7nHU3lrAiJshzYMJAFuaMTkoNyNrf2aGR7jQvD4gEhSHi4jaF8FDGXSfbhszHJ
 TuetVO3FYf3EmoOj7R6p9wZXW1otnYY=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-684-LK062kIZO8O-jRVL-c4y4w-1; Tue,
 1 Dec 2026 14:59:39 +0000
X-MC-Unique: LK062kIZO8O-jRVL-c4y4w-1
X-Mimecast-MFC-AGG-ID: LK062kIZO8O-jRVL-c4y4w_1796137175
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id ADF97180A9E0; Tue,  1 Dec 2026 14:59:34 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A90D81955F0E; Tue,  1 Dec 2026 14:59:30 +0000 (UTC)
Date: Tue, 1 Dec 2026 08:59:25 -0600
From: Eric Blake <eblake@redhat.com>
To: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, 
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>
Subject: Re: [PATCH v3 1/2] nbd: Add an unstable query for the client state
Message-ID: <aw7amVX7A5ibWgTw@redhat.com>
References: <20261130111327.178850-1-guillaume.vincke@ovhcloud.com>
 <20261130111327.178850-2-guillaume.vincke@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130111327.178850-2-guillaume.vincke@ovhcloud.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On Mon, Nov 30, 2026 at 12:13:26PM +0100, Guillaume Vincke wrote:
> At the moment, NBD client internals cannot be accessed. Therefore,
> tests have to infer the client state from I/O results and wait with
> sleeps, which is racy.
> 
> Add the x-debug-query-nbd-client QMP command that reports the state of
> the client's connection and of its connector. Other fields will be
> added when needed.
> 
> Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
> Acked-by: Markus Armbruster <armbru@redhat.com>
> ---
>  qapi/block-core.json    | 87 +++++++++++++++++++++++++++++++++++++++++
>  include/block/nbd.h     |  9 +++++
>  block/nbd.c             | 57 +++++++++++++++++++++++++++
>  nbd/client-connection.c | 22 +++++++++++
>  4 files changed, 175 insertions(+)
> 

> +++ b/qapi/block-core.json

> +##
> +{ 'enum': 'XDbgNbdClientConnectorState',
> +  'data': [ 'idle', 'running', 'parked' ] }

QAPI gives us an enum,...

> +++ b/include/block/nbd.h
> @@ -492,6 +492,15 @@ const char *nbd_mode_lookup(NBDMode mode);
>  /* nbd/client-connection.c */
>  void nbd_client_connection_enable_retry(NBDClientConnection *conn);
>  
> +typedef enum NBDClientConnectionThreadState {
> +    NBD_CLIENT_CONNECTION_THREAD_IDLE,
> +    NBD_CLIENT_CONNECTION_THREAD_RUNNING,
> +    NBD_CLIENT_CONNECTION_THREAD_PARKED,
> +} NBDClientConnectionThreadState;

...but you are defining yet another one with similar naming. Is there
a reason we can't reuse the generated enum from QAPI?

> +++ b/block/nbd.c

> +XDbgNbdClient *qmp_x_debug_query_nbd_client(const char *node_name,
> +                                            Error **errp)
> +{
> +    BlockDriverState *bs;
> +    BDRVNBDState *s;
> +    XDbgNbdClient *info;
> +
> +    bs = bdrv_find_node(node_name);
> +    if (!bs) {
> +        error_setg(errp, "Node '%s' not found", node_name);
> +        return NULL;
> +    }
> +
> +    if (bs->drv != &bdrv_nbd &&
> +        bs->drv != &bdrv_nbd_tcp &&
> +        bs->drv != &bdrv_nbd_unix) {
> +        error_setg(errp, "Node '%s' is not an NBD client", node_name);
> +        return NULL;
> +    }
> +
> +    s = bs->opaque;
> +    info = g_new0(XDbgNbdClient, 1);
> +    WITH_QEMU_LOCK_GUARD(&s->requests_lock) {
> +        switch (s->state) {
> +        case NBD_CLIENT_CONNECTING_WAIT:
> +            info->state = XDBG_NBD_CLIENT_STATE_CONNECTING_WAIT;
> +            break;
> +        case NBD_CLIENT_CONNECTING_NOWAIT:
> +            info->state = XDBG_NBD_CLIENT_STATE_CONNECTING_NOWAIT;
> +            break;
> +        case NBD_CLIENT_CONNECTED:
> +            info->state = XDBG_NBD_CLIENT_STATE_CONNECTED;
> +            break;
> +        case NBD_CLIENT_QUIT:
> +            info->state = XDBG_NBD_CLIENT_STATE_QUIT;
> +            break;
> +        }

Another example of mapping between an existing enum and a
QAPI-generated one; would it be smarter to just use the QAPI-generated
one everywhere? Although in that case, we would want naming better
than the XDBG_ prefix.

> +++ b/nbd/client-connection.c
> @@ -42,6 +42,10 @@ struct NBDClientConnection {
>      bool do_negotiation;
>      bool do_retry;
>  
> +    /*
> +     * @mutex is taken under BDRVNBDState.requests_lock. Calling back into the
> +     * block driver with it held is unsafe.
> +     */
>      QemuMutex mutex;
>  
>      NBDExportInfo updated_info;
> @@ -78,6 +82,24 @@ void nbd_client_connection_enable_retry(NBDClientConnection *conn)
>      conn->do_retry = true;
>  }
>  
> +NBDClientConnectionThreadState
> +nbd_client_connection_get_thread_state(NBDClientConnection *conn)
> +{
> +    NBDClientConnectionThreadState ret;
> +
> +    WITH_QEMU_LOCK_GUARD(&conn->mutex) {
> +        if (conn->running) {
> +            ret = NBD_CLIENT_CONNECTION_THREAD_RUNNING;
> +        } else if (conn->sioc) {
> +            ret = NBD_CLIENT_CONNECTION_THREAD_PARKED;
> +        } else {
> +            ret = NBD_CLIENT_CONNECTION_THREAD_IDLE;
> +        }
> +    }
> +
> +    return ret;
> +}

Overall, the idea makes sense.

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


