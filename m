Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49881606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=Osfi+XVX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZARY-0000mT-JE; Thu, 03 Dec 2026 12:18:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xZAR3-0000Vu-Ew
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:17:33 -0500
Received: from 2.mo508.mail-out.ovh.net ([5.135.90.177])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xZAR1-0007PF-Aw
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:17:33 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.37.65])
 by mo508.mail-out.ovh.net (Postfix) with ESMTPS id 4jgLsg3RbXz7t7P;
 Thu,  3 Dec 2026 17:17:27 +0000 (UTC)
Received: from [10.46.75.214] (109.190.254.5) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 18:17:26 +0100
Message-ID: <44fba603-aeec-42ed-9ade-632dd52fc63f@ovhcloud.com>
Date: Thu, 3 Dec 2026 18:17:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/3] nbd/client-connection: Fix client returning a
 closed channel
To: <berrange@redhat.com>
CC: <qemu-devel@nongnu.org>, <qemu-block@nongnu.org>, Eric Blake
 <eblake@redhat.com>, Vladimir Sementsov-Ogievskiy
 <vsementsov@yandex-team.ru>, Kevin Wolf <kwolf@redhat.com>, Hanna Reitz
 <hreitz@redhat.com>
References: <20261130124444.256725-1-guillaume.vincke@ovhcloud.com>
 <20261130124444.256725-2-guillaume.vincke@ovhcloud.com>
 <aw8AZvHZeLu3DpCM@redhat.com>
 <f1d92d1b-aa61-4abf-8015-ccd703e9b987@ovhcloud.com>
 <axGSssP-neHaNj8Z@redhat.com>
Content-Language: en-US
From: guillaume vincke <guillaume.vincke@ovhcloud.com>
In-Reply-To: <axGSssP-neHaNj8Z@redhat.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CAS2.OVH.local (172.16.1.2) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 11828422949744034087
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTE1vIBvkJhzYqRlcb5zcp7ke5OEniRvOZ6yUBU4iOlwtyBR2F2TzWeDKSl9jjRXRCD6yJZr9YN4thHQUpnkLErgdnd/vOBwYe1yflW0PN+V6JHDkPFS78X/aWcPSW/Mv8iaeV/W/Mgr40X8mNeCCbaDxtjtrQnusu2CLIK9T+C1/jW1iiDPchjgHYV469U+SU1cxJa5O96qT4izArOhsYCDbh8G0PnM4yA8BMfw5N2ta8Kx8jeYwcu47uyI50Ihc1261y4VTyWLZzYzhcGJN5G1Gh3QOi1iT2l4EflgyVb4X2bLHDJsIY6f18CDbhY+DUKwOlqEWhViSp0BtRwoU8T0Hgg9vaYgBPtwHSVuMt9ZEVTVhsYWtRwyyzLphxO4h8HM9YX+3srT22xAV7oP76srRqsB63FR7RlPTixWZOKwdkPlSnaoZh1dY88Xpx72MkXdkvC6u2SuJOv4l4NG1JmDgs8+cohCt/opVznwyEjqiKj9c4+a4BGCekAVKkfbdAWmhYwv9RQhNijsr/l1swV4nhan3qRveUgX3F3ULKlvTd1UvYTRT8y33ZFCeqcwsyPcmJxULOXiw/0zHiz3ordcGqJ/pxo96sxM2herX3bl0L+sibn2+LO8eEtuWBickFAKOLXN3Y/sCbQvp5+sKwShTMHhm/CmVbZzLvKtAUnJag
DKIM-Signature: a=rsa-sha256; bh=gC0U+8U27LwuqYj811UtGHJ4Wv6U0k9dGaVinryclwc=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796318247; v=1; 
 b=Osfi+XVXBJuMlWf99nNFCRgg4jsCjumRTh5OEgwZjYeplPPpTToptvEG8+boloA+hj1aKjG9
 VOZyH7FT5NWP9QeVP/mdqRnM9b7wVhVgnXTWZOimsm/ojrLqEFELKrfKLy0Cnh7e35I2S0RDoyJ
 oh9uU58U/y53kqnNwGBjTq8E=
Received-SPF: pass client-ip=5.135.90.177;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=2.mo508.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On 12/3/26 17:02, Daniel P. Berrangé wrote:
> On Thu, Dec 03, 2026 at 01:57:44PM +0100, guillaume vincke wrote:
>> On 12/1/26 18:14, Daniel P. Berrangé wrote:
>>> On Mon, Nov 30, 2026 at 01:44:42PM +0100, Guillaume Vincke wrote:
>>>> When a server closes the connection after a successful handshake but
>>>> before running any operations, the channel returned by
>>>> nbd_co_establish_connection() is the closed one and the connect thread
>>>> is not started.
>>>>
>>>> When configured with reconnect-delay=0 (the default), this situation
>>>> generates at least two IO errors. The first one happens when trying to
>>>> issue an operation to the closed socket. The connect thread will be
>>>> started on the next request, which may happen long after, and will
>>>> create the second error as nbd_co_establish_connection() returns a NULL
>>>> channel.
>>>>
>>>> Peeking the channel to detect FIN or RST avoids the first IO error and
>>>> does not delay the starting of the connect thread.
>>>>
>>>> Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
>>>> Reviewed-by: Eric Blake <eblake@redhat.com>
>>>> ---
>>>>    nbd/client-connection.c | 32 ++++++++++++++++++++++++++++++++
>>>>    1 file changed, 32 insertions(+)
>>>>
>>>> diff --git a/nbd/client-connection.c b/nbd/client-connection.c
>>>> index 580ebe160b..78caea3c37 100644
>>>> --- a/nbd/client-connection.c
>>>> +++ b/nbd/client-connection.c
>>>> @@ -296,6 +296,23 @@ void nbd_client_connection_release(NBDClientConnection *conn)
>>>>        }
>>>>    }
>>>> +/* Only true when the peer closed the channel. Does not detect if dead. */
>>>> +static bool nbd_channel_is_closed(QIOChannel *ioc)
>>>> +{
>>>> +    char data;
>>>> +    struct iovec iov = { .iov_base = &data, .iov_len = 1 };
>>>> +    ssize_t len = -1;
>>>> +
>>>> +    if (!qio_channel_has_feature(ioc, QIO_CHANNEL_FEATURE_READ_MSG_PEEK)) {
>>>> +        return false;
>>>> +    }
>>>> +
>>>> +    len = qio_channel_readv_full(
>>>> +        ioc, &iov, 1, NULL, NULL, QIO_CHANNEL_READ_FLAG_MSG_PEEK, NULL);
>>>> +
>>>> +    return len == 0 || (len < 0 && len != QIO_CHANNEL_ERR_BLOCK);
>>>> +}
>>>> +
>>>>    /*
>>>>     * Get a new connection in context of @conn:
>>>>     *   if the thread is running, wait for completion
>>>> @@ -317,6 +334,7 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
>>>>                                bool blocking, Error **errp)
>>>>    {
>>>>        QemuThread thread;
>>>> +    QIOChannel *ioc;
>>>>        if (conn->do_negotiation) {
>>>>            assert(info);
>>>> @@ -330,6 +348,20 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
>>>>            assert(!conn->wait_co);
>>>>            if (!conn->running) {
>>>> +            if (conn->sioc) {
>>>> +                /* discard if the socket got closed by its peer */
>>>> +                ioc = QIO_CHANNEL(conn->sioc);
>>>> +                if (!qio_channel_set_blocking(ioc, false, NULL) ||
>>>> +                    nbd_channel_is_closed(ioc)) {
>>>> +
>>>> +                    qio_channel_close(ioc, NULL);
>>>> +                    object_unref(OBJECT(conn->sioc));
>>>> +                    conn->sioc = NULL;
>>>> +                    object_unref(OBJECT(conn->ioc));
>>>> +                    conn->ioc = NULL;
>>>> +                }
>>>> +            }
>>>
>>>    nbd_channel_is_closed() could return "FALSE", and then the
>>> client could go away, before we get to this next part.
>>>
>>> IOW, peeking at the channel doesn't look like it is inherently
>>> fixing anything, instead it is playing with a race condition
>>> for when the peer closed the connection.
>>>
>>
>> Thanks for the review.
>> You are right on this. It does not prevent using a channel closed after
>> the check but it considerably reduces the window. Without that patch, we
>> always get a closed channel if the server closes the connection while it
>> is parked. The channel stays parked as long as the device is idle. The
>> race condition you describe represents the short window between the
>> check and the first request. So, the patch addresses the certain
>> failure, not the residual race.
> 
> I'm still struggling to understand why we need to create all these
> hacks for detecting EOF by peeking at incoming bytes at only one
> specific place int he code, when the QIOChannel  code has a well
> defined mechanism to detect it - create a I/O watch and look for
> G_IO_HUP to be signalled.
> 

I did not know this was the expected mechanism. Thanks for pointing
that out.
I understand that you consider the peeking to be a hack. The problem
with TLS is that a read stops after each non-data record so a one-shot
check cannot tell whether a close_notify is still queued without
looking at the underlying socket. Your solution would avoid all that
but it requires attaching the parked channel to the AioContext which
looks like a bigger change. Would you prefer that solution ?

> 
> With regards,
> Daniel


