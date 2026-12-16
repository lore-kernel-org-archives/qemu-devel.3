Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D8B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:10:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdwGB-0008N8-Vy; Wed, 16 Dec 2026 16:10:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mhej@vps-ovh.mhejs.net>)
 id 1xdwG6-0008MT-K7; Wed, 16 Dec 2026 16:09:58 -0500
Received: from vps-ovh.mhejs.net ([145.239.82.108])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mhej@vps-ovh.mhejs.net>)
 id 1xdwG2-0007pw-Vv; Wed, 16 Dec 2026 16:09:58 -0500
Received: from MUA
 by vps-ovh.mhejs.net with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (Exim 4.100.1) (envelope-from <mhej@vps-ovh.mhejs.net>)
 id 1xdwFn-000000027ZJ-3MNA; Wed, 16 Dec 2026 22:09:39 +0100
Message-ID: <342a2251-08af-4da5-8f35-9f1dbbbdd6ad@maciej.szmigiero.name>
Date: Wed, 16 Dec 2026 22:09:34 +0100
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
 Narayana Murty N <nnmlinux@linux.ibm.com>,
 Stefan Hajnoczi <stefanha@redhat.com>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <eeedb2ec3c595fb060884d24733a0a4379322178.1792758436.git.maciej.szmigiero@oracle.com>
 <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <6c2fbd20-7631-4780-92ba-f34b1fc37b49@maciej.szmigiero.name>
 <ayBUFcXusABEyP6X@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <48b05bd3-4cf9-4714-aaef-66471c32fd2d@maciej.szmigiero.name>
 <ayGttgslFsC_iA2l@zhexu-thinkpadt14gen5.rmtcaon.csb>
From: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Content-Language: en-US, pl-PL
Autocrypt: addr=mail@maciej.szmigiero.name; keydata=
 xsFNBFpGusUBEADXUMM2t7y9sHhI79+2QUnDdpauIBjZDukPZArwD+sDlx5P+jxaZ13XjUQc
 6oJdk+jpvKiyzlbKqlDtw/Y2Ob24tg1g/zvkHn8AVUwX+ZWWewSZ0vcwp7u/LvA+w2nJbIL1
 N0/QUUdmxfkWTHhNqgkNX5hEmYqhwUPozFR0zblfD/6+XFR7VM9yT0fZPLqYLNOmGfqAXlxY
 m8nWmi+lxkd/PYqQQwOq6GQwxjRFEvSc09m/YPYo9hxh7a6s8hAP88YOf2PD8oBB1r5E7KGb
 Fv10Qss4CU/3zaiyRTExWwOJnTQdzSbtnM3S8/ZO/sL0FY/b4VLtlZzERAraxHdnPn8GgxYk
 oPtAqoyf52RkCabL9dsXPWYQjkwG8WEUPScHDy8Uoo6imQujshG23A99iPuXcWc/5ld9mIo/
 Ee7kN50MOXwS4vCJSv0cMkVhh77CmGUv5++E/rPcbXPLTPeRVy6SHgdDhIj7elmx2Lgo0cyh
 uyxyBKSuzPvb61nh5EKAGL7kPqflNw7LJkInzHqKHDNu57rVuCHEx4yxcKNB4pdE2SgyPxs9
 9W7Cz0q2Hd7Yu8GOXvMfQfrBiEV4q4PzidUtV6sLqVq0RMK7LEi0RiZpthwxz0IUFwRw2KS/
 9Kgs9LmOXYimodrV0pMxpVqcyTepmDSoWzyXNP2NL1+GuQtaTQARAQABzTBNYWNpZWogUy4g
 U3ptaWdpZXJvIDxtYWlsQG1hY2llai5zem1pZ2llcm8ubmFtZT7CwZQEEwEIAD4CGwMFCwkI
 BwIGFQoJCAsCBBYCAwECHgECF4AWIQRyeg1N257Z9gOb7O+Ef143kM4JdwUCaZD5QgUJESzD
 fQAKCRCEf143kM4JdxkAEAC9cPa1ONCizZerNCJR9fI1ezsYWjNYpTWoYWT2vWug8repG8EJ
 E6/l300/TRf0kYy9vNC0PUe+uJeJig2HxfwuCAHECobvvANSEq+KTUXq1sE3tJ7ZKCZwDiR/
 zs4axmFlZVzFUHkzCqH/y7xBBHHQJrtSD0W/Gs1DbCb1xCblyE4uzQ9DytlxkZdVgXt3Fmm8
 Xa6JAxoDnUktl6LWpQ4tW6IRXN4gOQeRQKzREIIbk1gEvba/60JvuS1GX2KK2/SRODspF9TV
 5IKHmnepKOSpwLhkR3U4uV1D/4aqcJaDsH1krdAse5nkyXXQ7aBMvGLx2KADaoq6uhBFswyZ
 L7/AuhKEq4+YTuvE+EBYJS1YXFCisqQgG2zDGQc2I5AVpQlF6isKa+kcQBT7V27XuSrcsYdH
 Op7nJynlyBg7nYkgAdy+zLgQ+0fgCmtWha5qJUP6oVWcMfA6btSiN+rNkMylqgXbkeHgdDkr
 1+VshxGvQSMm/4DStFJwZ7zEln9qxr4AQbfdugNZmMb3F/haKvUuNh2TJHICgbwjEDryZipf
 2iUjqBVVzW4ut7fgHkBq9yw2Vy5ryr+R/N/1Pja6gvtvU53dfDIGXxBRGTQFD92xXVd/Ml8/
 G0QvpiUCuUBvVGJb8k0Xlx9CYWlyFqoNUevPW8e8CCw+j3i+H9tMPuvJjs7AzQRaRrwiAQwA
 xnVmJqeP9VUTISps+WbyYFYlMFfIurl7tzK74bc67KUBp+PHuDP9p4ZcJUGC3UZJP85/GlUV
 dE1NairYWEJQUB7bpogTuzMI825QXIB9z842HwWfP2RW5eDtJMeujzJeFaUpmeTG9snzaYxY
 N3r0TDKj5dZwSIThIMQpsmhH2zylkT0jH7kBPxb8IkCQ1c6wgKITwoHFjTIO0B75U7bBNSDp
 XUaUDvd6T3xd1Fz57ujAvKHrZfWtaNSGwLmUYQAcFvrKDGPB5Z3ggkiTtkmW3OCQbnIxGJJw
 /+HefYhB5/kCcpKUQ2RYcYgCZ0/WcES1xU5dnNe4i0a5gsOFSOYCpNCfTHttVxKxZZTQ/rxj
 XwTuToXmTI4Nehn96t25DHZ0t9L9UEJ0yxH2y8Av4rtf75K2yAXFZa8dHnQgCkyjA/gs0ujG
 wD+Gs7dYQxP4i+rLhwBWD3mawJxLxY0vGwkG7k7npqanlsWlATHpOdqBMUiAR22hs02FikAo
 iXNgWTy7ABEBAAHCwXwEGAEIACYCGwwWIQRyeg1N257Z9gOb7O+Ef143kM4JdwUCaZD5YwUJ
 ESzCOAAKCRCEf143kM4Jd4+KEADEBLxVKXGqinMD1nb/QPA0Rj35WluRdPIB2dcDcyTOtiyN
 ErIQQMhr0W4sxZOd741a2nv89VZKjzBNjihOZgbEuHfG/0lhIZ5t6aF7k4gbMctzQT7utzmD
 y5OoV+/VFHguLThwxRvCMkGEieE8Cb4muYdQgaq1s5ipV1IqF3cDYg2iGupnsYSgOfw7ZyvG
 9c7Fxn7jiD/wI9eL3AesCkVFbF0r/9yLbuW6vh3kd/+bORO1GK4snSjrZLi04bnihnDfa33N
 Pik3cmUZZANzo+HkADZjJ1pl3DZn1Qj8STk6YhaTtJhLKH4lteAlSS4xRIeoiw/2hbzbRr4j
 hnu96hf6ukM7E7oC89SfWGXZHbUds77MFyKvBTCMJnkQq+PbmYp1vgTnOl3JO7ARZ3rNPkHE
 IpOWDjHRyDiKVVxt2bKaELZrFGcYYTVXt9pUfY1xFt76G0piVr50+jTezgMmZYr7aZOrqlUi
 WHQjcZZbROLql/+ngphSgdthGIhVWrIMHJu1UxnRiwKc/fzDFUZ9hFL+W4ZLm+52TzMatpta
 oNdcP9rtsQjdYMNLuwysP4keDX8yBXADwJD7eQ+ryIIKh6X1lBMIWxeZG5W0DQ6/4BCUEbCe
 1DqkYRtZyUEzgAbaHliaa5t3dfCtSMz5cAbGqxarXc7bKOjA6P8hCwgP0tEypA==
In-Reply-To: <ayGttgslFsC_iA2l@zhexu-thinkpadt14gen5.rmtcaon.csb>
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15.12.2026 22:14, Peter Xu wrote:
> On Tue, Dec 15, 2026 at 03:47:32PM +0100, Maciej S. Szmigiero wrote:
>>> The question is whether those depth=0 notifiers need to be ordered at all.
>>>
>>> I had this impression that they're depth=0 only because they never cared.
>>> But it's a good question asked now.  So IMO one way is we ignore them until
>>> needed.
>>
>> I think depth=0 handlers do not care about ordering with respect to other
>> depth=0 handlers.
>>
>> But the same can't be said about ordering wrt to positive depth handlers -
>> I think certainly handler like net does care about ordering with respect to
>> virtio-net (besides the DMA started/stopped by depth=0 handlers ordering
>> requirement vs VFIO devices).
> 
> IIUC this is fine.  Note that before Stefan's work at [1] below, there's no
> depth concept at all, it means the virtio_init() vmstate handler and the
> net one were both using the same depth.

Stefan's work was in 2019, I presume complex QEMU live migration wasn't
in such wide use yet - for example, at that point there wasn't VFIO live
migration support at all.

Also, these issues can be very subtle and specific to particular
(possibly not very common) VM configuration.

With respect to virtio-net, it definitely behaves differently depending
on whether virtio is ordered *after* global net in VM start order
(like in the current git master and in v2) or reversed like in this
new proposal.

The virtio VM state change handler sets the virtio device vm_running
flag appropriately.
This flag is tested by virtio_net_can_receive() and
virtio_net_do_receive() returns -1 immediately if it is false.

The global net handler on VM stop tries to deliver all queued packets
to the VM via virtio_net_do_receive().
In the current and v2 code it wouldn't actually do that since
virtio_net_do_receive() returns -1 without doing anything if
virtio_net_can_receive() returns false.

But in the new handler design it would instead try to deliver
these packets to the VM - it's probably *not* a good idea to try
to deliver packets to a stopped VM mid-switchover.


However, there seems to be another ordering issue in the
new/discussed handler design for the recently introduced TAP
handler with respect to virtio handler - assuming the TAP handler
is assigned VM_CHANGE_STATE_DEPTH_BACKEND and virtio is assigned
VM_CHANGE_STATE_DEPTH_BUS.

This is caused by subtle dependency between vhost-net and TAP:
virtio VM state change handler has to be ordered *after* the TAP one
on a VM start since the TAP handler attaches its own TAP FD handlers in
tap_read_poll(true) -> tap_update_fd_handler() while vhost-net in
vhost_net_start_one() detaches such FD handlers by calling tap_read_poll(false)
and instead provides that TAP FD to kernel to set it as vhost-net backend.

I presume bad things can happen if these start handlers execute in
the opposite order (for example, when restarting the VM on switchover
failure) and TAP FD ends up being serviced both by userspace TAP handler
*and* kernel vhost-net code.


These two issues can be fixed by introducing a new
VM_CHANGE_STATE_DEPTH_BACKEND_NET (or VM_CHANGE_STATE_DEPTH_BACKEND_PRE_BUS
VM_CHANGE_STATE_DEPTH_BACKEND_HIGH...)
between the proposed VM_CHANGE_STATE_DEPTH_VFIO and VM_CHANGE_STATE_DEPTH_BUS
depths and putting global net and TAP handlers there.

>>> Now thinking again, if the initial problem was only about iothread and so
>>> only that scsi bus & device depth matters:
>>>
>>> https://lore.kernel.org/qemu-devel/20190620173709.14753-4-stefanha@redhat.com/
> 
> [1]
> 
>>>
>>> Then I wonder if we can assume that most of the rest do not care, and then
>>> we can also explicitly define the depth always, even including the iothread
>>> problem, where we can define depth for the scsi bus and scsi device.
>>>
>>> The point is to avoid a mixture of definition of depth to be either one of
>>> (1) qom depth, (2) custom.
>>
>> I'm not sure I fully understand what's your proposal here - as you wrote above,
>> there's need for ordering between SCSI device handler and its parent SCSI
>> controller/bus handler (like virtio-scsi).
>> So some kind of "depth" mechanism is necessary for these.
> 
> Yes.  What I was proposing is still relying on the depth, but do not mix
> use QOM depth and custom depth, but stick with custom depth always.
> 
>>
>> Then there's VFIO ordering dependency vs IRQ controllers and DMA-producing
>> devices.
> 
> True.
> 
>>
>> Then there's a ordering dependency of global net handler and virtio-net.
> 
> I assume not true on this one, as discussed above.
> 
>>
>> That's not necessary an exhaustive list - one of the issues there is that
>> finding such dependencies reliably isn't easy.
> 
> The same reasoning should apply here: all notifiers before Stefan's work
> used to have totally no ordering, depth wasn't even there.  So I don't
> worry too much on this yet, unless you have an explicit reason to.
> 
> Said that, there is one qdev_add_vm_change_state_handler() that needs
> special care I think (virtio_blk_device_realize), it has one line comment:
> 
>      /*
>       * This must be after virtio_init() so virtio_blk_dma_restart_cb() gets
>       * called after ->start_ioeventfd() has already set blk's AioContext.
>       */
>      s->change =
>          qdev_add_vm_change_state_handler(dev, virtio_blk_dma_restart_cb, NULL, s);
> 
> So IIUC it needs to happen after virtio_init()'s handler.
> 
>>
>>> We could break things if some silent dependency introduced after Stefan's
>>> depth work, but then we trying to maintain old behavior forever will also
>>> be a burden to QEMU.  I actually now slightly prefer doing it the right way
>>> we think.
>>>
>>> If so, it'll be clearer IMO, comparing to hard-coding depth for VFIO, which
>>> I'd confess is another way of hack that I proposed before..
>>
>> If don't want to hardcode depth for VFIO then let's just use its native qdev
>> depth with HIGH/MEDIUM/LOW handler priorities...
> 
> We need to hard-code VFIO.
> 
> So here is a rephrased proposal, with more explanations below.
> 
> The native qdev depth doesn't work for VFIO otherwise when VFIO devices put
> under different levels will report different depths.  We need them to
> report the same thing to do proper concurrency with two stages.
> 
> We need to drop the API, qdev_add_vm_change_state_handler(), because the
> QOM depth is enough for the two block layer requirements, but it's not
> enough for VFIO and the rest because they need not only order between
> directly attached devices (which QOM depth guarantees, say, bus / devices
> under it) but also globally too (which QOM depth doesn't gurarantee
> anymore).
> 
> And, the goal is to remove prepare_cb() along the way too, the same VFIO
> depth is required to support async and finally drop prepare_cb().
> 
> Firstly, I think we can drop qdev depth completely and still covering the
> two known depth orders.  The two known depth orders are all covered by the
> existing user of the API qdev_add_vm_change_state_handler():
> 
>    - Stefan's original commit 1a8c091c4ea5db in 2019, which requires depth
>      of scsi_dma_restart_cb() to be higher than virtio_init().
> 
>    - Stefan's latter commit a937f8e8577b in 2022, which requires depth of
>      virtio_blk_dma_restart_cb() to be higher than virtio_init().
> 
> So the idea is to have exactly one scheme, an explicit set of levels, no
> qdev tree depth anywhere.  Something like:
> 
>      typedef enum VMChangeStateHandlerDepth {
>          VM_CHANGE_STATE_DEPTH_IRQ       = -300, /* this can be multiple */
>          VM_CHANGE_STATE_DEPTH_VFIO      = -200,
>          VM_CHANGE_STATE_DEPTH_BUS       = -100,
>          VM_CHANGE_STATE_DEPTH_DEVICE    = 0,    /* default, all uses 0, rather than QOM depth */
>          VM_CHANGE_STATE_DEPTH_BACKEND   = 100,
>      } VMChangeStateHandlerDepth;
> 
> And since we don't mix use QOM depth, we can even start with zero or
> anything, not negative.  Doesn't matter now.
> 
> VM start goes low to high, stop goes high to low, as today.
> 
> Above should explain the depth design.
> 
> For async: we still need support of it to get rid of prepare_cb().  Now
> with all VFIO devices under the same level, we can define the async logic
> as discussed previously, so that we join() all the async work after
> traversing all the handlers at the same depth.  Then in the async handler
> for VFIO, we do the trick I mentioned to synchronize between VFIO handlers,
> moving P2P to STOP_COPY, then report to join()s.
> 
> Then if we plus what Avihai suggested on the debuggability, we'd add a
> mutex controlled by a vfio flag, serialize async tasks only for VFIO's,
> default off.
> 
> Please review above to see if it makes sense to you.

The overall design definitely makes sense to me, but to be honest, there
was a bit more parallelism in v2 since the VFIO threads were joined on
VM_CHANGE_STATE_PRI_NORMAL, where they sit together with other qdev handlers.
So possibly these other qdev handlers could run in parallel with the second
VFIO state transition.

But I guess for now I can live with this parallelism difference - unless
runtime tests on future v3 show significant performance regression due to
that, of course.

However, I still think that a new VM_CHANGE_STATE_DEPTH_BACKEND_NET (or
whatever it ends up being called) for TAP and net is very desirable
(if not outright necessary) due to the issues I described above.

> Thanks,
> 

Thanks,
Maciej


