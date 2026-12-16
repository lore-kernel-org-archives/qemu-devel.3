Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4D7606A322
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CvJFE7HJ;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tY86thOD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdx3i-0001st-J9; Wed, 16 Dec 2026 17:01:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdx3g-0001rW-FK
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 17:01:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdx3d-00029T-RT
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 17:01:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797458467;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=oAnQqhawET2rDOVs/V26ginOjYDqeXhsWXP3F12ORSI=;
 b=CvJFE7HJDY+l+kNhH4sXtoWNT/to6akgGG4CIEVQyZeNFQemGThAbkj1P1rMCP3toltrwL
 uePaXxvER4xBWoC3i6rosF0/E4BECe6ysQ488bbyb9kj4nf+0kwvSWsrzcLAlUJ483Fg+v
 Gnowyh30so9l3rz8oXwTRMhY5hiBM/U=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-679-EA2jVza0P4WzioSpOnWm2w-1; Wed, 16 Dec 2026 22:01:06 +0000
X-MC-Unique: EA2jVza0P4WzioSpOnWm2w-1
X-Mimecast-MFC-AGG-ID: EA2jVza0P4WzioSpOnWm2w_1797458466
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5602c9d9e1aso2024871cf.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 14:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797458466; x=1798063266; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oAnQqhawET2rDOVs/V26ginOjYDqeXhsWXP3F12ORSI=;
 b=tY86thODy7j/+3IfJo/qdBczze7KjcyxKGCZePqSBLTHeL6HywQTVD6+5b9X6IFXRA
 sxe0+iU3PfW8uc8a0raaRT3XZJf+6qVhQnK/HXhNMefYgNahbdE0aINW7rC37WUZng3J
 fKOveVn8JEIogcrOoLacS21hAwIBAyFNLlYIm/9kjeEKArBLQFu/lZfY9IALtBcp3dKm
 Q5Wx7JWQARb0q6q0Ej/WFjFEgbhhNR7CYJ2yUSIOdzystLsb9nKoOC8Ys+qazx/AVeae
 YHpW5Ba9+H7N+IeTO/Ca8DnY+FMhV8IBLiIZt9DCuOglWeEvThCjwiL101A/rl8N9JIU
 +vnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797458466; x=1798063266;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oAnQqhawET2rDOVs/V26ginOjYDqeXhsWXP3F12ORSI=;
 b=MSbC8e+49UxqHoKvxEodE7WknMG4Ew9D1j15tL2d55IuH0eoUmzGw0kZXyZH7S6pBv
 ZbmOjTHfL3NEAhe5OUG3zu24KPi/eqssxxBta3z/Eac99ZuSvPQQYsmoCqVuRLNWsUal
 PVT2rLGJqxPtwJExjR7XgeilD2BgT69cS+pUGq8yOk4jP12o3UwzOz7Atq0XcccaL10h
 L30gSb2R5KbP+i73MjEO7LnhFwc8A4/NvRNWxIT2b7O9nRh/6nW5J6H1Shd0JhNt/IKB
 Jknyl8NdjuJ/hRRNBJqC4hZJZb2f13NLWOiND6yUqTNi/TgVvxFwLW3ETxqh02NVBpep
 7rWw==
X-Forwarded-Encrypted: i=1;
 AL+hErEQA9qD8PtVSm+fkJMDx9WhFMmxoY32C0r5mE6drl8gjcu/6V4uvl/F4jJyJz17oitQal9PneKoD+LW@nongnu.org
X-Gm-Message-State: AB4q+uHzB/3lSQNMusUni5NxNcAxMTrsZat8f7Ot63IZr/I7jg2T9c5Z
 3xKj3tJhcPAfKX3AZtnKJMrrqyvKG2cXf9ym1o4OtfuBQLtqMux1Nl5yqX1erUrY8wNXjrpiL/5
 /EEiHHf0RY0u6pdiG1QNZ3gWXY8Wc2hXxxI1O3LvTB38JjVYlUhmjAlEa
X-Gm-Gg: AZFdTZeSS4wPCHYy28PesmYppDpnRraOzBBcCOQm3Rub69tAe7jQfbdzcsKuAvjz9r/
 2S/TwEoP5QaZuBwyvT6eSy9dvgmJNJKhcN8ibnZ+r+crqfz4Q7zaqCBKjer1/CchufQWjfRqGdo
 tHcAg064WZf3E96A2x2sZj//pfgn9retzzaRyafsvfkeGY5c4GgkY+0ghtS6Upnt4h0kjeTS1gc
 YES8xU2Xpzdq9rePhtCzrYByVR/qWGC4YS3EbD6AXfTtIMmbRM+M3NU7clCo/Hi8myYWCd7g7aA
 ZK0SPvNvS3v9b3SwDcxRf6Pi8JXUDzMvgEf8OTImfqeffZVf26If75t5kay+izElRYr+9ak8C6v
 oN1hrBIi/NfR/Q1OASSmStSCEz1Y8YVCG0IqM4MiYqapIrPvbEz5XRBw=
X-Received: by 2002:a05:622a:7d8c:b0:54f:783a:f8d2 with SMTP id
 d75a77b69052e-5604002c8c6mr52465141cf.62.1797458465597; 
 Wed, 16 Dec 2026 14:01:05 -0800 (PST)
X-Received: by 2002:a05:622a:7d8c:b0:54f:783a:f8d2 with SMTP id
 d75a77b69052e-5604002c8c6mr52464321cf.62.1797458464868; 
 Wed, 16 Dec 2026 14:01:04 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243581f10csm28795716d6.30.2026.12.16.14.01.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 14:01:04 -0800 (PST)
Date: Wed, 16 Dec 2026 17:01:03 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Glenn Miles <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, qemu-devel@nongnu.org,
 Narayana Murty N <nnmlinux@linux.ibm.com>,
 Stefan Hajnoczi <stefanha@redhat.com>
Subject: Re: [PATCH v2 07/13] runstate: Start/stop interrupt controllers
 before/after ordinary devices
Message-ID: <ayMKH1LfTN0PeTD0@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <eeedb2ec3c595fb060884d24733a0a4379322178.1792758436.git.maciej.szmigiero@oracle.com>
 <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <6c2fbd20-7631-4780-92ba-f34b1fc37b49@maciej.szmigiero.name>
 <ayBUFcXusABEyP6X@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <48b05bd3-4cf9-4714-aaef-66471c32fd2d@maciej.szmigiero.name>
 <ayGttgslFsC_iA2l@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <342a2251-08af-4da5-8f35-9f1dbbbdd6ad@maciej.szmigiero.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <342a2251-08af-4da5-8f35-9f1dbbbdd6ad@maciej.szmigiero.name>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:09:34PM +0100, Maciej S. Szmigiero wrote:
> On 15.12.2026 22:14, Peter Xu wrote:
> > On Tue, Dec 15, 2026 at 03:47:32PM +0100, Maciej S. Szmigiero wrote:
> > > > The question is whether those depth=0 notifiers need to be ordered at all.
> > > > 
> > > > I had this impression that they're depth=0 only because they never cared.
> > > > But it's a good question asked now.  So IMO one way is we ignore them until
> > > > needed.
> > > 
> > > I think depth=0 handlers do not care about ordering with respect to other
> > > depth=0 handlers.
> > > 
> > > But the same can't be said about ordering wrt to positive depth handlers -
> > > I think certainly handler like net does care about ordering with respect to
> > > virtio-net (besides the DMA started/stopped by depth=0 handlers ordering
> > > requirement vs VFIO devices).
> > 
> > IIUC this is fine.  Note that before Stefan's work at [1] below, there's no
> > depth concept at all, it means the virtio_init() vmstate handler and the
> > net one were both using the same depth.
> 
> Stefan's work was in 2019, I presume complex QEMU live migration wasn't
> in such wide use yet - for example, at that point there wasn't VFIO live
> migration support at all.
> 
> Also, these issues can be very subtle and specific to particular
> (possibly not very common) VM configuration.
> 
> With respect to virtio-net, it definitely behaves differently depending
> on whether virtio is ordered *after* global net in VM start order
> (like in the current git master and in v2) or reversed like in this
> new proposal.
> 
> The virtio VM state change handler sets the virtio device vm_running
> flag appropriately.
> This flag is tested by virtio_net_can_receive() and
> virtio_net_do_receive() returns -1 immediately if it is false.
> 
> The global net handler on VM stop tries to deliver all queued packets
> to the VM via virtio_net_do_receive().
> In the current and v2 code it wouldn't actually do that since
> virtio_net_do_receive() returns -1 without doing anything if
> virtio_net_can_receive() returns false.
> 
> But in the new handler design it would instead try to deliver
> these packets to the VM - it's probably *not* a good idea to try
> to deliver packets to a stopped VM mid-switchover.
> 
> 
> However, there seems to be another ordering issue in the
> new/discussed handler design for the recently introduced TAP
> handler with respect to virtio handler - assuming the TAP handler
> is assigned VM_CHANGE_STATE_DEPTH_BACKEND and virtio is assigned
> VM_CHANGE_STATE_DEPTH_BUS.
> 
> This is caused by subtle dependency between vhost-net and TAP:
> virtio VM state change handler has to be ordered *after* the TAP one
> on a VM start since the TAP handler attaches its own TAP FD handlers in
> tap_read_poll(true) -> tap_update_fd_handler() while vhost-net in
> vhost_net_start_one() detaches such FD handlers by calling tap_read_poll(false)
> and instead provides that TAP FD to kernel to set it as vhost-net backend.
> 
> I presume bad things can happen if these start handlers execute in
> the opposite order (for example, when restarting the VM on switchover
> failure) and TAP FD ends up being serviced both by userspace TAP handler
> *and* kernel vhost-net code.
> 
> 
> These two issues can be fixed by introducing a new
> VM_CHANGE_STATE_DEPTH_BACKEND_NET (or VM_CHANGE_STATE_DEPTH_BACKEND_PRE_BUS
> VM_CHANGE_STATE_DEPTH_BACKEND_HIGH...)
> between the proposed VM_CHANGE_STATE_DEPTH_VFIO and VM_CHANGE_STATE_DEPTH_BUS
> depths and putting global net and TAP handlers there.

Thanks for figuring out the net details.  I didn't try to read deep into
the net device problem, but I almost assumed what you meant is "it used to
work, but by accident".

If so, it's definitely great opportunity we pay the debt now making it
solidly working by using the pre-defined depths too, rather than relying on
sheer luck.

> 
> > > > Now thinking again, if the initial problem was only about iothread and so
> > > > only that scsi bus & device depth matters:
> > > > 
> > > > https://lore.kernel.org/qemu-devel/20190620173709.14753-4-stefanha@redhat.com/
> > 
> > [1]
> > 
> > > > 
> > > > Then I wonder if we can assume that most of the rest do not care, and then
> > > > we can also explicitly define the depth always, even including the iothread
> > > > problem, where we can define depth for the scsi bus and scsi device.
> > > > 
> > > > The point is to avoid a mixture of definition of depth to be either one of
> > > > (1) qom depth, (2) custom.
> > > 
> > > I'm not sure I fully understand what's your proposal here - as you wrote above,
> > > there's need for ordering between SCSI device handler and its parent SCSI
> > > controller/bus handler (like virtio-scsi).
> > > So some kind of "depth" mechanism is necessary for these.
> > 
> > Yes.  What I was proposing is still relying on the depth, but do not mix
> > use QOM depth and custom depth, but stick with custom depth always.
> > 
> > > 
> > > Then there's VFIO ordering dependency vs IRQ controllers and DMA-producing
> > > devices.
> > 
> > True.
> > 
> > > 
> > > Then there's a ordering dependency of global net handler and virtio-net.
> > 
> > I assume not true on this one, as discussed above.
> > 
> > > 
> > > That's not necessary an exhaustive list - one of the issues there is that
> > > finding such dependencies reliably isn't easy.
> > 
> > The same reasoning should apply here: all notifiers before Stefan's work
> > used to have totally no ordering, depth wasn't even there.  So I don't
> > worry too much on this yet, unless you have an explicit reason to.
> > 
> > Said that, there is one qdev_add_vm_change_state_handler() that needs
> > special care I think (virtio_blk_device_realize), it has one line comment:
> > 
> >      /*
> >       * This must be after virtio_init() so virtio_blk_dma_restart_cb() gets
> >       * called after ->start_ioeventfd() has already set blk's AioContext.
> >       */
> >      s->change =
> >          qdev_add_vm_change_state_handler(dev, virtio_blk_dma_restart_cb, NULL, s);
> > 
> > So IIUC it needs to happen after virtio_init()'s handler.
> > 
> > > 
> > > > We could break things if some silent dependency introduced after Stefan's
> > > > depth work, but then we trying to maintain old behavior forever will also
> > > > be a burden to QEMU.  I actually now slightly prefer doing it the right way
> > > > we think.
> > > > 
> > > > If so, it'll be clearer IMO, comparing to hard-coding depth for VFIO, which
> > > > I'd confess is another way of hack that I proposed before..
> > > 
> > > If don't want to hardcode depth for VFIO then let's just use its native qdev
> > > depth with HIGH/MEDIUM/LOW handler priorities...
> > 
> > We need to hard-code VFIO.
> > 
> > So here is a rephrased proposal, with more explanations below.
> > 
> > The native qdev depth doesn't work for VFIO otherwise when VFIO devices put
> > under different levels will report different depths.  We need them to
> > report the same thing to do proper concurrency with two stages.
> > 
> > We need to drop the API, qdev_add_vm_change_state_handler(), because the
> > QOM depth is enough for the two block layer requirements, but it's not
> > enough for VFIO and the rest because they need not only order between
> > directly attached devices (which QOM depth guarantees, say, bus / devices
> > under it) but also globally too (which QOM depth doesn't gurarantee
> > anymore).
> > 
> > And, the goal is to remove prepare_cb() along the way too, the same VFIO
> > depth is required to support async and finally drop prepare_cb().
> > 
> > Firstly, I think we can drop qdev depth completely and still covering the
> > two known depth orders.  The two known depth orders are all covered by the
> > existing user of the API qdev_add_vm_change_state_handler():
> > 
> >    - Stefan's original commit 1a8c091c4ea5db in 2019, which requires depth
> >      of scsi_dma_restart_cb() to be higher than virtio_init().
> > 
> >    - Stefan's latter commit a937f8e8577b in 2022, which requires depth of
> >      virtio_blk_dma_restart_cb() to be higher than virtio_init().
> > 
> > So the idea is to have exactly one scheme, an explicit set of levels, no
> > qdev tree depth anywhere.  Something like:
> > 
> >      typedef enum VMChangeStateHandlerDepth {
> >          VM_CHANGE_STATE_DEPTH_IRQ       = -300, /* this can be multiple */
> >          VM_CHANGE_STATE_DEPTH_VFIO      = -200,
> >          VM_CHANGE_STATE_DEPTH_BUS       = -100,
> >          VM_CHANGE_STATE_DEPTH_DEVICE    = 0,    /* default, all uses 0, rather than QOM depth */
> >          VM_CHANGE_STATE_DEPTH_BACKEND   = 100,
> >      } VMChangeStateHandlerDepth;
> > 
> > And since we don't mix use QOM depth, we can even start with zero or
> > anything, not negative.  Doesn't matter now.
> > 
> > VM start goes low to high, stop goes high to low, as today.
> > 
> > Above should explain the depth design.
> > 
> > For async: we still need support of it to get rid of prepare_cb().  Now
> > with all VFIO devices under the same level, we can define the async logic
> > as discussed previously, so that we join() all the async work after
> > traversing all the handlers at the same depth.  Then in the async handler
> > for VFIO, we do the trick I mentioned to synchronize between VFIO handlers,
> > moving P2P to STOP_COPY, then report to join()s.
> > 
> > Then if we plus what Avihai suggested on the debuggability, we'd add a
> > mutex controlled by a vfio flag, serialize async tasks only for VFIO's,
> > default off.
> > 
> > Please review above to see if it makes sense to you.
> 
> The overall design definitely makes sense to me, but to be honest, there
> was a bit more parallelism in v2 since the VFIO threads were joined on
> VM_CHANGE_STATE_PRI_NORMAL, where they sit together with other qdev handlers.
> So possibly these other qdev handlers could run in parallel with the second
> VFIO state transition.
> 
> But I guess for now I can live with this parallelism difference - unless
> runtime tests on future v3 show significant performance regression due to
> that, of course.

Yes, the hope is we don't need to bother..

Just to say, if you want, you can also define the depth in a way that
whatever you prefer running in parallel with VFIO share the same.  IIUC,
it's not a must that VFIO must have its separate depth number.

I think it works as long as: (1) All VFIO devices share whatever depth VFIO
will use, and (2) whatever devices that need to order with VFIO's state
transitions use different depth number.

> 
> However, I still think that a new VM_CHANGE_STATE_DEPTH_BACKEND_NET (or
> whatever it ends up being called) for TAP and net is very desirable
> (if not outright necessary) due to the issues I described above.

Yes, please.

Note that what I raised for discussion was only the rough idea. It doesn't
need to be strictly what to repost: please take whatever you think useful
and change whatever you see fit.  The important part is you agree with the
high level approach.

Thanks,

-- 
Peter Xu

