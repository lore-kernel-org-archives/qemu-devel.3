Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC263606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ILwuZ1zk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYRd4-0002em-FW; Tue, 01 Dec 2026 12:27:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYRcy-0002du-Vc
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 12:26:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYRcx-0004FM-2O
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 12:26:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796146009;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/spOu44qG+Rj8krLWu0Phoa3+sgz3pGwnvYo/yAkhqA=;
 b=ILwuZ1zk/AhmZ7rpb67EWbU93O1/4puFm7IFADP01r0v45rC7k/Q3fNzzXCldBVA+GRRg7
 9PBBLT3la7gp+Q4IhJnect/T3Ycfmh01y50SiY/GomS9YGrugnyQOvbd6/NrCStZqJwB5A
 uL2T5iH/o3zch3Vf+sz1od4piUKJs0k=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-453-We-sep6yN9-HTU2kCVdWUg-1; Tue,
 1 Dec 2026 17:26:42 +0000
X-MC-Unique: We-sep6yN9-HTU2kCVdWUg-1
X-Mimecast-MFC-AGG-ID: We-sep6yN9-HTU2kCVdWUg_1796146000
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4943B197758B; Tue,  1 Dec 2026 17:26:40 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id CBC201955F0E; Tue,  1 Dec 2026 17:26:37 +0000 (UTC)
Date: Tue, 1 Dec 2026 11:26:35 -0600
From: Eric Blake <eblake@redhat.com>
To: guillaume vincke <guillaume.vincke@ovhcloud.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, 
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>
Subject: Re: [PATCH v3 1/2] nbd: Add an unstable query for the client state
Message-ID: <aw8CmBdg3a-mkbl1@redhat.com>
References: <20261130111327.178850-1-guillaume.vincke@ovhcloud.com>
 <20261130111327.178850-2-guillaume.vincke@ovhcloud.com>
 <aw7amVX7A5ibWgTw@redhat.com>
 <d304f23f-5cfa-48b4-8645-e68e68637736@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d304f23f-5cfa-48b4-8645-e68e68637736@ovhcloud.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:08:33PM +0100, guillaume vincke wrote:
> On 12/1/26 15:59, Eric Blake wrote:
> > On Mon, Nov 30, 2026 at 12:13:26PM +0100, Guillaume Vincke wrote:
> > > At the moment, NBD client internals cannot be accessed. Therefore,
> > > tests have to infer the client state from I/O results and wait with
> > > sleeps, which is racy.
> > > 
> > > Add the x-debug-query-nbd-client QMP command that reports the state of
> > > the client's connection and of its connector. Other fields will be
> > > added when needed.
> > > 
> > > Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
> > > Acked-by: Markus Armbruster <armbru@redhat.com>
> > > ---
> > >   qapi/block-core.json    | 87 +++++++++++++++++++++++++++++++++++++++++
> > >   include/block/nbd.h     |  9 +++++
> > >   block/nbd.c             | 57 +++++++++++++++++++++++++++
> > >   nbd/client-connection.c | 22 +++++++++++
> > >   4 files changed, 175 insertions(+)
> > > 
> > 
> > > +++ b/qapi/block-core.json
> > 
> > > +##
> > > +{ 'enum': 'XDbgNbdClientConnectorState',
> > > +  'data': [ 'idle', 'running', 'parked' ] }
> > 
> > QAPI gives us an enum,...
> > 
> > > +++ b/include/block/nbd.h
> > > @@ -492,6 +492,15 @@ const char *nbd_mode_lookup(NBDMode mode);
> > >   /* nbd/client-connection.c */
> > >   void nbd_client_connection_enable_retry(NBDClientConnection *conn);
> > > +typedef enum NBDClientConnectionThreadState {
> > > +    NBD_CLIENT_CONNECTION_THREAD_IDLE,
> > > +    NBD_CLIENT_CONNECTION_THREAD_RUNNING,
> > > +    NBD_CLIENT_CONNECTION_THREAD_PARKED,
> > > +} NBDClientConnectionThreadState;
> > 
> > ...but you are defining yet another one with similar naming. Is there
> > a reason we can't reuse the generated enum from QAPI?
> 
> My goal was to be consistent for both enums and decided to go with the
> extra one. I will remove it in v4.
> 

> > > +        case NBD_CLIENT_QUIT:
> > > +            info->state = XDBG_NBD_CLIENT_STATE_QUIT;
> > > +            break;
> > > +        }
> > 
> > Another example of mapping between an existing enum and a
> > QAPI-generated one; would it be smarter to just use the QAPI-generated
> > one everywhere? Although in that case, we would want naming better
> > than the XDBG_ prefix.
> 
> I'd be happy to replace the NBDClientState with the QAPI enum if you
> think the XDBG prefix can be removed.
> Markus, would that be acceptable for the QAPI schema ?

The type names in QAPI are flexible and don't get exposed to the end
user over introspection. I get why you initially used the XDbg prefix
on the types, to make it easier to match the x-debug- command you
added; but unless Markus sees a problem that I'm overlooking, there's
nothing that prevents you from just naming the new enum type
NbdClientConnectorState instead of XDbgNbdClientConnectorState, since
you would then be using the type in more use cases than just the
x-debug- command.

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


