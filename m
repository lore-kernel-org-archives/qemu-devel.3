Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE68606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=pP37U+23
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdj70-0000Gj-IK; Wed, 16 Dec 2026 02:07:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xdj6z-0000GU-94; Wed, 16 Dec 2026 02:07:41 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xdj6w-00039h-SL; Wed, 16 Dec 2026 02:07:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1797404836; bh=lNjSUMY7x30JmxLQqr31lugTNvH1dbuwKNLbpyrwvYE=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=pP37U+233i+pyndH2td+Ijw9xfPcDUPJMBldNLYJppmZ9iM0gfensNo1dW77hrq/s
 /QGM1C1uiN/d280kEt/aC8R6mnrIDm/eiQxXpfYKnkbLUwmrrUMJGpQwaNVarxAZc9
 kVvHDjREOcof2AbWn6NUZEQN3DB3+rTbSYyN9C+0=
Received: from blackfin.pond.sub.org
 (p200300d36f48e600030f207ad144a0d1.dip0.t-ipconnect.de
 [IPv6:2003:d3:6f48:e600:30f:207a:d144:a0d1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id BFF8420067;
 Wed, 16 Dec 2026 08:07:16 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 07BEB21E6A04; Wed, 16 Dec 2026 08:07:33 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: "Denis V. Lunev" <den@virtuozzo.com>
Cc: "Denis V. Lunev" <den@openvz.org>,  qemu-devel@nongnu.org,  "Dr. David
 Alan Gilbert" <dave@treblig.org>,  qemu-stable@nongnu.org
Subject: Re: [PATCH] monitor: fix abort when a rate-limited event races with
 its timer
In-Reply-To: <c5611d05-eaae-496d-8b5d-10b2c5f8ac2e@virtuozzo.com> (Denis
 V. Lunev's message of "Tue, 15 Dec 2026 13:00:15 +0100")
References: <20261123212957.242482-1-den@openvz.org>
 <c5611d05-eaae-496d-8b5d-10b2c5f8ac2e@virtuozzo.com>
Date: Wed, 16 Dec 2026 08:07:33 +0100
Message-ID: <87qzfhwvnu.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2a01:4f8:13b:3ad0:1::3;
 envelope-from=armbru@pond.sub.org; helo=oxygen.pond.sub.org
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Denis V. Lunev" <den@virtuozzo.com> writes:

> On 11/23/26 22:29, Denis V. Lunev wrote:
>> This email originated from an IP that might not be authorized by the domain it was sent from.
>> Do not click links or open attachments unless it is an email you expected to receive.
>> From: Denis V. Lunev <den@openvz.org>
>>
>> Rate-limited events can be raised from iothreads, outside the BQL.
>> QUORUM_REPORT_BAD always could be. Since 2155d2dd7f73 BLOCK_IO_ERROR is
>> rate limited too, and any disk on an iothread raises it.
>>
>> The rate-limit timer runs in the main loop. timerlist_run_timers()
>> takes it off the active list before it calls the handler, and only then
>> does the handler take monitor_lock. An iothread raising the same event
>> for the same device in between finds the rate-limit entry with a timer
>> that is no longer pending, and QEMU aborts with:
>>
>>   Assertion `!evstate || timer_pending(evstate->timer)' failed.
>>
>> This hits virtio-blk on an iothread with an error policy other than
>> stop when the storage goes away and every guest request fails.
>>
>> The state is fine, the assert is wrong. Once the timer has fired, the
>> handler is committed to run: it takes the lock as soon as the iothread
>> drops it, sends the stored event and re-arms the timer, exactly as for
>> an event stored while the timer was pending. The event goes out at the
>> same moment it would have had the iothread come in after the handler.
>> The entry is only created, re-armed and freed under monitor_lock, so it
>> cannot go away under the iothread. Drop the assert.
>>
>> Fixes: a24712af5425 ("monitor: Turn monitor_qapi_event_state[] into a hash table")
>> Fixes: 2155d2dd7f73 ("block-backend: per-device throttling of BLOCK_IO_ERROR reports")
>> Signed-off-by: Denis V. Lunev <den@openvz.org>
>> Cc: Markus Armbruster <armbru@redhat.com>
>> Cc: Dr. David Alan Gilbert <dave@treblig.org>
>> Cc: qemu-stable@nongnu.org
>> ---
>>  monitor/monitor.c | 7 ++++---
>>  1 file changed, 4 insertions(+), 3 deletions(-)
>>
>> diff --git a/monitor/monitor.c b/monitor/monitor.c
>> index 2654b81890..22c00b6195 100644
>> --- a/monitor/monitor.c
>> +++ b/monitor/monitor.c
>> @@ -360,13 +360,14 @@ monitor_qapi_event_queue_no_reenter(QAPIEvent event, QDict *qdict)
>>          MonitorQAPIEventState key = { .event = event, .data = data };
>>  
>>          evstate = g_hash_table_lookup(monitor_qapi_event_state, &key);
>> -        assert(!evstate || timer_pending(evstate->timer));
>>  
>>          if (evstate) {
>>              /*
>>               * Timer is pending for (at least) evconf->rate ns after
>> -             * last send.  Store event for sending when timer fires,
>> -             * replacing a prior stored event if any.
>> +             * last send, or it has expired and its handler has not
>> +             * taken monitor_lock yet. Either way the handler will
>> +             * send what is stored here. Store event for sending
>> +             * then, replacing a prior stored event if any.
>>               */
>>              qobject_unref(evstate->qdict);
>>              evstate->qdict = qobject_ref(qdict);
>>
>> base-commit: 8f66cb79044c370e3813c56ceb7a75a5ca2d0a0e
> hmmm, this seems not landed.
>
> I do not see in thread that I need to change something
> or I am missing thing.
>
> Can you pls take a look?

Looks like it fell through the cracks.  I am sorry.

I can get merged in the next cycle.  The Cc: qemu-stable should then get
it into 11.2.1.  Would that be okay for you?

