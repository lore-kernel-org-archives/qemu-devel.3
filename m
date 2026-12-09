Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68135606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:21:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbP5A-0006KW-Bb; Wed, 09 Dec 2026 16:20:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mhej@vps-ovh.mhejs.net>)
 id 1xbP56-0006Jm-OU; Wed, 09 Dec 2026 16:20:09 -0500
Received: from vps-ovh.mhejs.net ([145.239.82.108])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mhej@vps-ovh.mhejs.net>)
 id 1xbP54-0008Df-Ah; Wed, 09 Dec 2026 16:20:08 -0500
Received: from MUA
 by vps-ovh.mhejs.net with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (Exim 4.100.1) (envelope-from <mhej@vps-ovh.mhejs.net>)
 id 1xbP4o-00000001qoe-37WA; Wed, 09 Dec 2026 22:19:50 +0100
Message-ID: <6c2fbd20-7631-4780-92ba-f34b1fc37b49@maciej.szmigiero.name>
Date: Wed, 9 Dec 2026 22:19:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/13] runstate: Start/stop interrupt controllers
 before/after ordinary devices
To: Peter Xu <peterx@redhat.com>
Cc: Alex Williamson <alex@shazbot.org>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?=
 <clg@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Paolo Bonzini <pbonzini@redhat.com>, Avihai Horon <avihaih@nvidia.com>,
 Peter Maydell <peter.maydell@linaro.org>, Glenn Miles
 <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, qemu-devel@nongnu.org,
 Narayana Murty N <nnmlinux@linux.ibm.com>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <eeedb2ec3c595fb060884d24733a0a4379322178.1792758436.git.maciej.szmigiero@oracle.com>
 <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
From: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Content-Language: en-US, pl-PL
Autocrypt: addr=mail@maciej.szmigiero.name; keydata=
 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
In-Reply-To: <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=145.239.82.108;
 envelope-from=mhej@vps-ovh.mhejs.net; helo=vps-ovh.mhejs.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8.12.2026 22:25, Peter Xu wrote:
> On Fri, Oct 23, 2026 at 09:16:18PM +0200, Maciej S. Szmigiero wrote:
>> @@ -813,8 +803,12 @@ int kvmppc_xive_connect(SpaprInterruptController *intc, uint32_t nr_servers,
>>       memory_region_add_subregion_overlap(&xive->tm_mmio, 0,
>>                                           &xive->tm_mmio_kvm, 1);
>>   
>> -    xive->change = qemu_add_vm_change_state_handler(
>> -        kvmppc_xive_change_state_handler, xive);
>> +    xive->change_start = qemu_add_vm_change_state_handler_prio_full(
>> +        kvmppc_xive_change_state_start, NULL, xive,
>> +        VM_CHANGE_STATE_PRI_HIGH, VM_CHANGE_STATE_DEPTH_XIVE);
>> +    xive->change_stop = qemu_add_vm_change_state_handler_prio_full(
>> +        kvmppc_xive_change_state_stop, NULL, xive,
>> +        VM_CHANGE_STATE_PRI_NORMAL, VM_CHANGE_STATE_DEPTH_XIVE);
> 
> So this is one example I start to question myself, on why we needed this if
> we have the depth info.  I meant, why we still need to specify two
> different priorities for a same type of device.  We shouldn't.
> 
> The depth is exactly the info needed to solve this ordering problem.
> 
> I believe it is because we do priority-first approach, which makes sense
> when we only think about VFIO and its trick on threadify the state
> transition.  But then it stops making a lot of sense here.. and then it
> also makes these changes very weird, requiring different PRIORITY passed
> into vmstate handlers, and split start/stop.
> 
> So I'm exploring if we can still make it depth-first, then such issue
> should go away.  At least, avoid specifying different priorities.
> 
> If we go back and think about the VFIO problem, it's fundamentally not
> about priority, it's about asynchronous.
> 
> So I have another thought.  I apologize if I'm asking different things
> during review, but essentailly I'm thinking with you together to figure out
> the right approach, and it looks like the problem isn't that trivial to
> notice what is right upfront..

Figuring out all possible ordering dependencies between various VM state
change handlers for this v2 took quite a bit of work...

Hopefully this new overall design will turn out to be the final one.

> 
> So... How about we don't introduce priority at all, but instead this?
> 
>    (1) Provide async support for vmstate notifiers
> 
>    It means, when an notifier->async is set, vm_state_notify() will create a
>    thread, let it run, and move on running all the rest notifiers with the
>    same depth, then before moving to the next depth, join() all the async
>    notifier threads.  We should likely declare that no BQL is allowed or it
>    doesn't make sense doing async at all (and vm_state_notify holds it).
> 
>    (2) Merge VFIO's prepare_cb() and cb() into one async notifier
> 
>    In the notifier, it needs to do the trick I mentioned while discussing
>    with you on v1, roughly:
> 
>    [1] https://lore.kernel.org/qemu-devel/ah86Z0r5sMnxwgo-@x1.local/
> 
>    There, sem can't work because we don't have the main thread doing SYNC,
>    so we need N vfio threads sync itself, start with moving to P2P, all wait
>    on vfio_p2p_done_event, then moving to PRECOPY_STOP together.
> 
>    With this, we can also drop the prepare_cb() completely from the notifier
>    core when doing this, similarly like what this series do, but without
>    introducing a new priority concept: just do it in the same notifier with
>    the sync trick above [1].

Unless I missed something we still need prepare_cb() (or its equivalent of
HIGH priority) for implementing the old non-parallelized
(x-migration-parallel-states=off) mode for benchmarking/debugging/working
around bugs here and there.

> 
>    (3) We need to enable special depth variables similarly as what you
>    proposed
> 
>    Perhaps starting with throttling qdev_get_dev_tree_depth() to only allow
>    returning 1<=depth<1000, then we can reuse anything <=0 and >=1000.  Then
>    we should define:
> 
>    - IRQ chips, etc. to use -1/-2/... as you suggested
> 
>    - VFIO may need to stick with some constant depth to make sure when
>      different vfio devices exist at different pci depth they got properly
>      ordered, say, all with depth 0 enforced (or -1,-2,... but needs to be
>      lower than irq chips)

This assumes that there won't ever be need to strictly order VFIO devices
against VFIO devices at different qdev depths (besides making sure that for any
two VFIO devices in the system their second state transitions will only start
after their first state transitions finish) - since their qdev depth will now
be effectively ignored.

Or thet we won't need to strictly order in the qdev tree depth VFIO devices
against non-VFIO devices that have VM state change handlers.

To be fair, these two observations should not cause problems in the current
QEMU code AFAIK - just making sure that the trade-offs with respect to future
enhancements are noted.

Also, there are still handlers registered without explicit depth (so
effectively at depth 0) - I presume these should still be ordered with
respect to VFIO so VFIO should really be at depth 1.

> 
>    - backends (net, audio, etc.) to be 1000

For the net backend, this will reverse the ordering versus the virtio(-net)
handler.
Looks risky, so net handler may need to go between the VFIO depth and qdev
base depth - so if VFIO will be at depth 1, net will be at depth 2 and qdev
depths will then start at depth 3.

There are also some handlers that currently use 0 but will probably need
moving to 1000 too as they may do DMA: USB EHCI, virtio-rng...

But this all can be done.

> 
> Thanks,
> 

Thanks,
Maciej


