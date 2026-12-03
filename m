Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFBC606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=lDX2yxp+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ6OC-0002VQ-2S; Thu, 03 Dec 2026 07:58:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xZ6O9-0002Uk-Hm
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:58:17 -0500
Received: from 1.mo15.mail-out.ovh.net ([5.135.90.178])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xZ6O7-0007sH-F5
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:58:17 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.54.140])
 by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jgF6W61j2z3wlp;
 Thu,  3 Dec 2026 12:58:11 +0000 (UTC)
Received: from [10.46.75.214] (109.190.254.5) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 13:58:11 +0100
Message-ID: <f1d92d1b-aa61-4abf-8015-ccd703e9b987@ovhcloud.com>
Date: Thu, 3 Dec 2026 13:57:44 +0100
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
Content-Language: en-US
From: guillaume vincke <guillaume.vincke@ovhcloud.com>
In-Reply-To: <aw8AZvHZeLu3DpCM@redhat.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CAS2.OVH.local (172.16.1.2) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 7450079684491428135
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEYckD+l9yeJKj0zVMR6zaFBEmGeCuD/NRyRM5naOvV/+5RHbJyYvGgP9dFcq+9bjLcVO3Ov+/ZVrrq1cym6tKeW2w+PU/bqiE/KjDsCTBVZLv2+/ff8OnzSoBihzwqMoYjfZmwuAy/R2Wz5ks25xL26HckcopPQeyUKaiboJ5gMja/InmODq1caEb5iV1dflvrmEH5GrjEAjERBFf9PLAbkscnR9sUScIRm+bQd6KkDQlhhztbK6JruEBh3fh4RY2PNSc2PPDHPmIHItGwHBOZhPqsmRtx6WT3YgD8WovcPe/zuC+LUHxjoCTehjLoa7QjW4XrOHJgdYXMq07hncOjA+riwJ9BoNyV77ffPmm+fqSWfL6Esi1TE6Um6t+h/27x6hWRaMTAOVcNKv5WjXw8uEqH3Z5C5Y91Hr/P1EpEjKIDMUAF6RjC3k+FDw7VXKsTVavZdwfqBxNSi4btgyQFiwHVDtL53VRKW3kMZjfbCFLpyOzC0cyiPm31TP6BYVqowZmrO+rDmKwC0y8UAtGjI+gZb8ag7mYsX2pPE+UOBsH1hZbiHPbiJsyVirL69KmCzC7fm0891HCWMy30s5I2jl+sV38Xz0saAbN529EikCSPPe+CRZi32tsZktgdZWkeAbds84Ym8eQnmaB6kaMYiJyYNMAMISJHJDVWzVeF8g
DKIM-Signature: a=rsa-sha256; bh=k2yc6EUrlW3W+UdQKkFS2dI/EOv/wKUlIeDG4wJmP14=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796302692; v=1; 
 b=lDX2yxp+2QESZkHIwWPSNa2Zt9/vPu/Pscsmp/FQ6szJdE3sqnpDDO39tono4STF0MQJvco8
 8x+dOCcDgtCU7yTKUkSiDk+svnNvseEU8HTNmXHqt96oql47Pz0GSAQoOxNMXe/3PEP+aNZuQK2
 OHY0l0rG/YrRBbtlU+bL0zMQ=
Received-SPF: pass client-ip=5.135.90.178;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=1.mo15.mail-out.ovh.net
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 18:14, Daniel P. Berrangé wrote:
> On Mon, Nov 30, 2026 at 01:44:42PM +0100, Guillaume Vincke wrote:
>> When a server closes the connection after a successful handshake but
>> before running any operations, the channel returned by
>> nbd_co_establish_connection() is the closed one and the connect thread
>> is not started.
>>
>> When configured with reconnect-delay=0 (the default), this situation
>> generates at least two IO errors. The first one happens when trying to
>> issue an operation to the closed socket. The connect thread will be
>> started on the next request, which may happen long after, and will
>> create the second error as nbd_co_establish_connection() returns a NULL
>> channel.
>>
>> Peeking the channel to detect FIN or RST avoids the first IO error and
>> does not delay the starting of the connect thread.
>>
>> Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
>> Reviewed-by: Eric Blake <eblake@redhat.com>
>> ---
>>   nbd/client-connection.c | 32 ++++++++++++++++++++++++++++++++
>>   1 file changed, 32 insertions(+)
>>
>> diff --git a/nbd/client-connection.c b/nbd/client-connection.c
>> index 580ebe160b..78caea3c37 100644
>> --- a/nbd/client-connection.c
>> +++ b/nbd/client-connection.c
>> @@ -296,6 +296,23 @@ void nbd_client_connection_release(NBDClientConnection *conn)
>>       }
>>   }
>>   
>> +/* Only true when the peer closed the channel. Does not detect if dead. */
>> +static bool nbd_channel_is_closed(QIOChannel *ioc)
>> +{
>> +    char data;
>> +    struct iovec iov = { .iov_base = &data, .iov_len = 1 };
>> +    ssize_t len = -1;
>> +
>> +    if (!qio_channel_has_feature(ioc, QIO_CHANNEL_FEATURE_READ_MSG_PEEK)) {
>> +        return false;
>> +    }
>> +
>> +    len = qio_channel_readv_full(
>> +        ioc, &iov, 1, NULL, NULL, QIO_CHANNEL_READ_FLAG_MSG_PEEK, NULL);
>> +
>> +    return len == 0 || (len < 0 && len != QIO_CHANNEL_ERR_BLOCK);
>> +}
>> +
>>   /*
>>    * Get a new connection in context of @conn:
>>    *   if the thread is running, wait for completion
>> @@ -317,6 +334,7 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
>>                               bool blocking, Error **errp)
>>   {
>>       QemuThread thread;
>> +    QIOChannel *ioc;
>>   
>>       if (conn->do_negotiation) {
>>           assert(info);
>> @@ -330,6 +348,20 @@ nbd_co_establish_connection(NBDClientConnection *conn, NBDExportInfo *info,
>>           assert(!conn->wait_co);
>>   
>>           if (!conn->running) {
>> +            if (conn->sioc) {
>> +                /* discard if the socket got closed by its peer */
>> +                ioc = QIO_CHANNEL(conn->sioc);
>> +                if (!qio_channel_set_blocking(ioc, false, NULL) ||
>> +                    nbd_channel_is_closed(ioc)) {
>> +
>> +                    qio_channel_close(ioc, NULL);
>> +                    object_unref(OBJECT(conn->sioc));
>> +                    conn->sioc = NULL;
>> +                    object_unref(OBJECT(conn->ioc));
>> +                    conn->ioc = NULL;
>> +                }
>> +            }
> 
>   nbd_channel_is_closed() could return "FALSE", and then the
> client could go away, before we get to this next part.
> 
> IOW, peeking at the channel doesn't look like it is inherently
> fixing anything, instead it is playing with a race condition
> for when the peer closed the connection.
> 

Thanks for the review.
You are right on this. It does not prevent using a channel closed after
the check but it considerably reduces the window. Without that patch, we
always get a closed channel if the server closes the connection while it
is parked. The channel stays parked as long as the device is idle. The
race condition you describe represents the short window between the
check and the first request. So, the patch addresses the certain
failure, not the residual race.

> 
> 
>> +
>>               if (conn->sioc) {
> 
> Identical condition to the newly added one above, so they
> could be one single condition

Will handle that in v5.

> 
>>                   /* Previous attempt finally succeeded in background */
>>                   if (conn->do_negotiation) {
>> -- 
>> 2.43.0
>>
>>
>>
> 
> With regards,
> Daniel


