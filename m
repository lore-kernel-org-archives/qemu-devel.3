Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C2E606A323
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=Fez2eDaB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYfqt-00013x-D9; Wed, 02 Dec 2026 03:38:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xYfqr-00011H-8n; Wed, 02 Dec 2026 03:38:09 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xYfqp-000736-3j; Wed, 02 Dec 2026 03:38:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796200670; bh=WqUH8U+26m4I2BsOXiCbKF5lg9H9oWwyPF01VP+P5ec=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=Fez2eDaBxTOHdWfuIO9sJ6onhfDwRWDgsrNgti+pB2JtpKAgLVNfF29O/mVj/LRwP
 AZ9Aa+69I5YNmsRlhpcDGup8j1YI2Hfae1oYCx+ybI2/MSvF41a0vx9f6TaJdLaoeh
 RWBYgN++CpnXg0/ZsfVaXUAV9jyHIHHXpFhwWsRA=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 1CEB320F0F;
 Wed, 02 Dec 2026 09:37:49 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 8CE1B21E6A04; Wed, 02 Dec 2026 09:37:58 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Eric Blake <eblake@redhat.com>
Cc: guillaume vincke <guillaume.vincke@ovhcloud.com>,
 qemu-devel@nongnu.org,  qemu-block@nongnu.org,  Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,  Kevin Wolf
 <kwolf@redhat.com>,  Hanna Reitz <hreitz@redhat.com>
Subject: Re: [PATCH v3 1/2] nbd: Add an unstable query for the client state
In-Reply-To: <aw8CmBdg3a-mkbl1@redhat.com> (Eric Blake's message of "Tue, 1
 Dec 2026 11:26:35 -0600")
References: <20261130111327.178850-1-guillaume.vincke@ovhcloud.com>
 <20261130111327.178850-2-guillaume.vincke@ovhcloud.com>
 <aw7amVX7A5ibWgTw@redhat.com>
 <d304f23f-5cfa-48b4-8645-e68e68637736@ovhcloud.com>
 <aw8CmBdg3a-mkbl1@redhat.com>
Date: Wed, 02 Dec 2026 09:37:58 +0100
Message-ID: <87v75cdqmx.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=94.130.129.15; envelope-from=armbru@pond.sub.org;
 helo=oxygen.pond.sub.org
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Eric Blake <eblake@redhat.com> writes:

> On Tue, Dec 01, 2026 at 06:08:33PM +0100, guillaume vincke wrote:
>> On 12/1/26 15:59, Eric Blake wrote:
>> > On Mon, Nov 30, 2026 at 12:13:26PM +0100, Guillaume Vincke wrote:
>> > > At the moment, NBD client internals cannot be accessed. Therefore,
>> > > tests have to infer the client state from I/O results and wait with
>> > > sleeps, which is racy.
>> > > 
>> > > Add the x-debug-query-nbd-client QMP command that reports the state of
>> > > the client's connection and of its connector. Other fields will be
>> > > added when needed.
>> > > 
>> > > Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
>> > > Acked-by: Markus Armbruster <armbru@redhat.com>
>> > > ---
>> > >   qapi/block-core.json    | 87 +++++++++++++++++++++++++++++++++++++++++
>> > >   include/block/nbd.h     |  9 +++++
>> > >   block/nbd.c             | 57 +++++++++++++++++++++++++++
>> > >   nbd/client-connection.c | 22 +++++++++++
>> > >   4 files changed, 175 insertions(+)
>> > > 
>> > 
>> > > +++ b/qapi/block-core.json
>> > 
>> > > +##
>> > > +{ 'enum': 'XDbgNbdClientConnectorState',
>> > > +  'data': [ 'idle', 'running', 'parked' ] }
>> > 
>> > QAPI gives us an enum,...
>> > 
>> > > +++ b/include/block/nbd.h
>> > > @@ -492,6 +492,15 @@ const char *nbd_mode_lookup(NBDMode mode);
>> > >   /* nbd/client-connection.c */
>> > >   void nbd_client_connection_enable_retry(NBDClientConnection *conn);
>> > > +typedef enum NBDClientConnectionThreadState {
>> > > +    NBD_CLIENT_CONNECTION_THREAD_IDLE,
>> > > +    NBD_CLIENT_CONNECTION_THREAD_RUNNING,
>> > > +    NBD_CLIENT_CONNECTION_THREAD_PARKED,
>> > > +} NBDClientConnectionThreadState;
>> > 
>> > ...but you are defining yet another one with similar naming. Is there
>> > a reason we can't reuse the generated enum from QAPI?

Eric has a point there.  I didn't see this because I only looked at the
QAPI schema.

>> My goal was to be consistent for both enums and decided to go with the
>> extra one. I will remove it in v4.
>> 
>
>> > > +        case NBD_CLIENT_QUIT:
>> > > +            info->state = XDBG_NBD_CLIENT_STATE_QUIT;
>> > > +            break;
>> > > +        }
>> > 
>> > Another example of mapping between an existing enum and a
>> > QAPI-generated one; would it be smarter to just use the QAPI-generated
>> > one everywhere? Although in that case, we would want naming better
>> > than the XDBG_ prefix.
>> 
>> I'd be happy to replace the NBDClientState with the QAPI enum if you
>> think the XDBG prefix can be removed.
>> Markus, would that be acceptable for the QAPI schema ?
>
> The type names in QAPI are flexible and don't get exposed to the end
> user over introspection.

Correct.

>                          I get why you initially used the XDbg prefix
> on the types, to make it easier to match the x-debug- command you
> added; but unless Markus sees a problem that I'm overlooking, there's
> nothing that prevents you from just naming the new enum type
> NbdClientConnectorState instead of XDbgNbdClientConnectorState, since
> you would then be using the type in more use cases than just the
> x-debug- command.

Renaming types is fine.  Use the type name that makes the most sense.

