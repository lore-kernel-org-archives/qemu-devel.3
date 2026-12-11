Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B677A606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=FEW/z/WE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc03e-0000fO-Cl; Fri, 11 Dec 2026 07:49:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xc03U-0000Pr-UK
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:48:59 -0500
Received: from 1.mo508.mail-out.ovh.net ([5.135.90.176])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xc03R-00085k-Ub
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:48:56 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.58.157])
 by mo508.mail-out.ovh.net (Postfix) with ESMTPS id 4jm8Wt2CL7z7tFg;
 Fri, 11 Dec 2026 12:48:42 +0000 (UTC)
Received: from [10.15.146.202] (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 13:48:41 +0100
Message-ID: <be601430-fdb7-4cfc-99b5-a865170dd6ab@ovhcloud.com>
Date: Fri, 11 Dec 2026 13:48:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/3] nbd/client-connection: Fix client returning a
 closed channel
To: <berrange@redhat.com>, Eric Blake <eblake@redhat.com>
CC: <qemu-devel@nongnu.org>, <qemu-block@nongnu.org>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>
References: <20261207154749.2403703-1-guillaume.vincke@ovhcloud.com>
 <20261207154749.2403703-3-guillaume.vincke@ovhcloud.com>
 <axmtth2F5aUP3UML@redhat.com> <axppPiU5oPpquZab@redhat.com>
Content-Language: en-US
From: guillaume vincke <guillaume.vincke@ovhcloud.com>
In-Reply-To: <axppPiU5oPpquZab@redhat.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 17377702113349615911
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGR8BqOIEiRQK30DWyttdspsNSpt1GOQcpt73EkBje0Xjd6C7T+YVHomJYHn6+7omDpnYDi/G6eRs9zNbnVH8FctS4Qf6mnaS2FVt54LL5OoYzQHTml+geyT5zdXT62Lt4BCQMEVUMAQa6xvTijekB/5WhZ845f35lOTl7dH/MU+k+xxG1MdTsoJXt+fBu/aP2Y8lXamOwWKoQBMQGzlqdSKGO681AJSi9e4Lpld6KsnaDv9hOl085QMBQIYT0DiqPzC+W4TmNDaU+ZCyKyzfZZbKr18AmKFV98+MuQKQmSR9rWH3+ZzqbjCuCxC5fqQ2V2fiUx03Ch7Ixkl62HMqOeEB8S38xo1+4AZFiMeGoy5Rw8E1D2Lx08ockyvgjsZLap+kEQg7Rv+z5ROM6t82rsV23Int6suoxUdxq+yWrxm3tvtRwp24BM13k/aaz3UDBDx9XJq5xLVH3tYEqy0rH9hzgAC8fQPRtao5qFeXph4pukRjHW/fnpDr22pUkgNGePBihG4JPoIjULg1rtwbS/J3Fh6EqXR0+VhSAEbL+l7LQdc3EWYKOLsZAO50tvWkuSrgPisAxZ76ikWy+v+9BUVVkFema6eivr/eiUBDeJggs0xfTjgv2/JWQ9ZKZXg6aF1n20poPTRRb+TwM+GEW6Ot38wPwS5wPRKWzE4Kestw
DKIM-Signature: a=rsa-sha256; bh=1ILNVrM9Bk8rysDYp9KmhwWPGsnoNrTbXIXMicJsu1g=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796993322; v=1; 
 b=FEW/z/WE8mqNlbeMo+uvGxnBnWmUvT7M0saP6vVpDvnaSk4fFUFUbsiXEBKUn1exjL4Z9wPe
 5nGnGWxUdV5wjMdS5w7PiJWv+Qa+sOBGlGq6sYEOuS8KXLrwS3M3meQM7Do15O2BTY+Va0coO+2
 ht0uPM4Cz7iBr6s1iMF8Rvag=
Received-SPF: pass client-ip=5.135.90.176;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=1.mo508.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 09:56, Daniel P. Berrangé wrote:
> On Wed, Dec 09, 2026 at 02:40:51PM -0600, Eric Blake wrote:
>> On Mon, Dec 07, 2026 at 04:47:48PM +0100, Guillaume Vincke wrote:

Thanks for the review !
>>> +static gboolean nbd_client_connection_watch_close_cb(QIOChannel *ioc,
>>> +                                                     GIOCondition cond,
>>> +                                                     gpointer opaque)
>>> +{
>>> +    NBDClientConnection *conn = opaque;
>>> +    char c;
>>> +    ssize_t len;
>>> +    QIOChannel *conn_ioc;
>>> +
>>> +    WITH_QEMU_LOCK_GUARD(&conn->mutex) {
>>> +        if (g_source_is_destroyed(g_main_current_source())) {
>>> +            return G_SOURCE_REMOVE;   /* stale: don't touch conn */
>>> +        }
>>
>> But here, inside the callback function, you are dependent on
>> dereferencing conn->mutex before you can learn whether the GSource has
>> been destroyed.  Yet, it appears that the callback can be reached at
>> any point after glib finally detects that we are tearing down the
>> sockets; I'm not seeing anything that prevents us from having first
>> freed conn prior to the point that the callback is finally invoked, at
>> which point conn->mutex is a UAF.

I assumed conn was only ever freed in the main loop thread which is not
right. With that in mind, qio_channel_add_watch() attaches to the main
context, so I thought the callback and the free would run in the same
thread.

>>
>> I'm currently playing with an LLM to see if I can provoke a UAF with
>> an artificially larger window with a (temporary) well-placed sleep
>> when compiled under ASAN; if I can prove a race, I'll follow up with
>> the demo patch I used for that purpose.
>>
>>> +        assert(!conn->running && conn->sioc);
>>
>> The rest of your callback was relying on the GSource not yet being
>> destroyed as evidence that the conn is still alive; and that makes
>> sense for the normal case, but is more evidence for why we need to be
>> careful that the conn lifetime is guaranteed even on the early-exit
>> case.
> 
> I'm not seeing why we need  the "g_source_is_destroyed" check at
> all. As long as the GSource's dispatch function is executing, the
> GSource will remain alive. The return value from the dispatch
> function is what tells Glib whether to destroy the source or keep
> it registered in the main loop.
> 

My idea was that, when the node is in an iothread, the unwatch in
take_channel() and the callback do not run in the same thread. Since
GLib does not wait for a callback that is about to run when its source
is removed, the callback could still run after taking the channel. I
did not observe that case though. I might be trying to solve a problem
that cannot happen.
With the handler in the node's AioContext as explained below,
take_channel() and the callback would run in the same thread anyway. In
that case, the check can be dropped.

>>
>>> +
>>> +        if (cond & G_IO_IN) {
>>> +            conn_ioc = conn->ioc ?: QIO_CHANNEL(conn->sioc);
>>> +            len = qio_channel_read(conn_ioc, &c, 1, NULL);
>>> +            if (len == QIO_CHANNEL_ERR_BLOCK) {
>>> +                return G_SOURCE_CONTINUE;
>>> +            }
>>> +        }
>>> +
>>> +        nbd_client_connection_drop_channel(conn);
>>> +    }
>>> +    return G_SOURCE_REMOVE;
>>> +}
>>> +
>>> +/* Called with conn->mutex held. */
>>> +static void nbd_client_connection_watch_close(NBDClientConnection *conn)
>>> +{
>>> +    QIOChannel *ioc;
>>> +
>>> +    if (!conn->sioc || !conn->do_negotiation) {
>>> +        return;
>>> +    }
>>> +
>>> +    ioc = conn->ioc ?: QIO_CHANNEL(conn->sioc);
>>> +    assert(!conn->channel_tag);
>>> +    conn->channel_tag = qio_channel_add_watch(
>>> +        ioc, G_IO_HUP | G_IO_IN,
>>> +        nbd_client_connection_watch_close_cb, conn, NULL);
>>
>> What I'm wondering, then, is whether conn should have its own
>> ref-count semantics, where calling qio_channel_add_watch() is only
>> done after increasing the refcount on conn, and then where we register
>> a cleanup function that glib runs only after the callback is torn down
>> that finally drops the refcount. Therefore, no matter whether normal
>> shutdown or glib's watch point triggering on a detected client exit
>> happens first, the refcount on conn does not drop to zero until
>> EVERYTHING using conn is guaranteed to have run to completion.
>>

I believe adding a ref-count for this patch is a bit much. I still
think that having the callback run on the same thread as the free would
be the right idea. I would rather use qio_channel_set_aio_fd_handler()
on the node's AioContext, moved by nbd_attach/detach_aio_context(). The
handler would then always be removed from its own AioContext before
conn is freed. Would that be a good design ?

It does not seem to conflict with a potential ref-count addition when
you get to MULTI_CONN either.

>>> +}
>>> +
>>>   /*
>>>    * Connect to @addr and do NBD negotiation if @info is not null. If @tlscreds
>>>    * are given @outioc is returned. @outioc is provided only on success.  The call
>>> @@ -217,6 +293,13 @@ static void *connect_thread_func(void *opaque)
>>>                             conn->tlscreds, conn->tlshostname,
>>>                             &conn->ioc, &local_err);
>>>   
>>> +        if (ret == 0 &&
>>> +            !qio_channel_set_blocking(
>>> +                conn->ioc ?: QIO_CHANNEL(conn->sioc), false, &local_err)) {
>>> +            nbd_client_connection_drop_channel(conn);
>>> +            ret = -1;
>>
>> One other thing to check - are we positive that there are no cases
>> where the channel is now left nonblocking where it used to remain
>> blocking, and where that could interrupt behavior? I know we want
>> non-blocking during transmission phase (when we successfully grab a
>> parked connection and start it running); and that during negotation,
>> nbd_co_establish_connection() already has a blocking parameter that it
>> honors to decide whether to wait for handshake to complete on a given
>> connection attempt. And on failure, we don't plan to read the socket
>> again, so changing its state doesn't matter.  But if I'm overlooking
>> any code that assumes that the socket will be blocking for continued
>> negotiation efforts, and now encounters the socket changed to
>> nonblocking behind its back, it may break things.  Also, I don't know
>> if we need to be careful about the TLS case where conn->ioc has a
>> different blocking status than conn->sioc.
>>

As far as I can tell, nothing relies on this today. That being said, I
believe updating the state when installing and removing the watch, so
the channel would only be non-blocking while it is watched, would be
clearer. Would that suit you ?

For TLS, qio_channel_tls_set_blocking() only forwards to the master
channel, so I guess they cannot have a different blocking state.


