Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6623606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=f+lDaiso
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbuUQ-0006m5-QO; Fri, 11 Dec 2026 01:52:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbuUJ-0006lq-N0
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:52:15 -0500
Received: from oxygen.pond.sub.org ([94.130.129.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbuUG-0001Mf-Or
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:52:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796971913; bh=kN75vzavQ4VwuROPNazlcSu1BKle5jvdTd5VQdULXI0=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=f+lDaisok9khfXaXe0Z8rlk8hQmWa7l3y7ODhgRFlS7M24VJz05dCXmJFEgiJUSRb
 KdravJ6phxSyxueSRpxPu3bKU+p6qx7gPJpdFF9YFdqaOopBxaWOAqZOJ9hbMEST/Z
 m1Ivh5vvWxszlSYQpE0jtpX9D2WMZmdTLoijsp6E=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 1F558212D0;
 Fri, 11 Dec 2026 07:51:53 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 85B8121E6A04; Fri, 11 Dec 2026 07:52:07 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: QEMU Developers <qemu-devel@nongnu.org>,  Philippe =?utf-8?Q?Mathieu-D?=
 =?utf-8?Q?aud=C3=A9?=
 <philmd@oss.qualcomm.com>,  Paolo Bonzini <pbonzini@redhat.com>,  Thomas
 Huth <thuth@redhat.com>,  "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: Who should be allowed to unrealize a device, and what can you
 still do with it afterwards?
In-Reply-To: <CAFEAcA9Ob8CsaufaAZ6jUhrKkxSfCkcig3ciG5LK_WCNCi14NA@mail.gmail.com>
 (Peter Maydell's message of "Fri, 13 Nov 2026 17:08:16 +0000")
References: <CAFEAcA9Ob8CsaufaAZ6jUhrKkxSfCkcig3ciG5LK_WCNCi14NA@mail.gmail.com>
Date: Fri, 11 Dec 2026 07:52:07 +0100
Message-ID: <871p7oe2co.fsf@pond.sub.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I finally found time to think and write.  Hope it's still useful.

Peter Maydell <peter.maydell@linaro.org> writes:

> We give QOM objects a reference count. This means that if you are
> going to try to use one, you can take a ref to it, and then you're
> guaranteed that it won't disappear while you're working with it.
>
> For QDEV devices, we add the "realize" and "unrealize" steps to
> the lifecycle. There is no "reference count for having a realized
> device". So what do we intend here?

Qdev predates QOM.  Reference counts were added in commit 85ed303bfe1
(dated 2011-12-12) to prepare for QOM integration starting at commit
32fea4025bf (2011-12-16).

Pre-QOM qdev has a rudimentary life cycle, tracked in DeviceState member
@state:

1. qdev_create()

   Cannot fail.  Unwritten contract: must not have guest-visible side
   effects.  @state is initialized to DEV_STATE_CREATED.

2. Configure

   Set properties one after the other.  Each set may fail.  Constraints
   involving multiple properties often need to be checked in the next
   step.

3. qdev_init()

   Runs callback init(), may fail.  Unwritten contract: device becomes
   guest-visible.  @state becomes DEV_STATE_INITIALIZED.

4. qdev_free()

   Runs callback exit() in state DEV_STATE_INITIALIZED, and callback
   free() always.  Cannot fail.  Unwritten contract: must cleanly undo
   qdev_create() and, in DEV_STATE_INITIALIZED, qdev_init().

I'm glossing over reset and hot unplug here.

The intent is clear enough, I think.

If I remember correctly, we mostly didn't bother with qdev_free(),
except when 2. Configure failed.  I'm again glossing over unplug.  The
code undoing qdev_init() was mostly unused / missing.

During QOM integration, @state became property "realized", init became
realize, create became init and acquired callback instance_init(), and
free got split into unrealize and automatic destruction on reference
count dropping to zero.  Intent became less than clear, as you pointed
out.

We never spelled out how initialization work should be split between the
instance_init() and the realize callback.  Much confusion.

Splitting qdev_free() also splits its unwritten contract.  On the
reasonable basis of "unrealize undoes realize", we get "device ceases to
be guest-visible".

QOM introspection added the constraint that init followed by destruction
must be a no-op.  Fertile source of bugs.

In theory, a device can be unrealized and then re-realized.  I believe
this is never done in practice, thus unlikely to work.

I'm not 100% sure what exactly the split into unrealize and destruction
was supposed to accomplish.  My best guess is the ability to unrealize
immediately.  More on that below.

> (1) We could say that if you have a reference to the device then you
> can assume it's not going to be unrealized under your feet, and have
> very careful rules about who can unrealize a device and when.
>
> (2) We could say that if you have a reference to the device then it
> might be unrealized, but it won't be deinitialized, and you can assume
> that all the API calls you might make on it will in some sense still
> work, and at any rate at least won't try to access memory that's been
> freed or crash.
>
> In fact we don't say either of those. What we have instead is:
> (a) Some devices will free memory in unrealize, so aren't safe to
> make calls on after unrealize

As long as they only free memory allocated in realize, "after unrealize"
is the same as "before realize".  The actual difference: "don't do this"
is easy before realize simply because we don't do much then.

> (b) Some code will call qdev_unrealize() on a device even if it has
> a ton of references on it and is likely still in use by unrelated code.

We need a way to make the device invisible to the guest.  This is
unrealize.  I don't think we can delay that until everything else
dropped their references.

Certain operations on a device are only valid in certain device states.
This is not specific to the "after unrealize" state.  I acknowledge that
devices changing "is realized" state behind your back while you work
with them can be a problem.  A synchronization problem we pretty much
ignore, to be specific.

Holding a reference keeps the referenced object alive.  It does not
freeze the referenced object's state.  This includes "device is
realized".  If you need to prevent certain state changes within some
critical section, you have to synchronize somehow.

> The specific example here is the problem described in
> https://gitlab.com/qemu-project/qemu/-/work_items/4854
> where if something writes to the PCI hot-unplug memory mapped register
> then the PCIe code will immediately call pcie_cap_slot_unplug_cb(),
> which calls qdev_unrealize on the PCI device. For PCI devices,
> pci_config_free() gets called in the PCI base class unrealize, which
> means that all the PCI functions which look at e.g. pci_dev->config
> are now instantly not valid to call (the one that gets called in this
> example is pci_set_irq()). So if you can get a PCI device to do
> DMA to its own hot-unplug register then it's probably going to fall
> over.
>
> Should the PCIe hot-unplug code be more cautious about when it actually
> unrealizes the device being hot-unplugged? Or should the PCI base class
> code be being careful to make sure that all its functions continue to
> work right up until the device is deinited? (Or both, or something else?)

The device is supposed to become not visible to the guest on unrealize.
This should include DMA, shouldn't it?  If you unplug a physical device
while it's doing DMA, it stops doing DMA.  If you unplug a physical
device while DMA is writing to it, the writes stop going to it.

Saying what should happen can be a lot easier than making it happen, of
course.

What exactly takes references (and might be unprepared for surprise
unrealize)?

The QOM core (qom/object.c) naturally creates objects with a reference
count of one.  Adding a child to a parent increments the child's
reference count.  Setting a link property increments the link target's
reference count if flag OBJ_PROP_LINK_STRONG is set.
object_property_set_alias() can also take one, but I can't tell offhand
what exactly is going on there.

Other than that, I can see five calls of object_ref() in hw/core/qdev*,
thirteen elsewhere in hw/, and some sixty calls outside hw/.  What for?

> My fix for #4854, now on-list at:
> https://lore.kernel.org/qemu-devel/20261113165015.1150646-1-peter.maydell@linaro.org/
> is "make sure this particular device can't do DMA to non-memory", but
> I feel like this is pointing to an entire class of bugs where the
> underlying problem is "hot-unplug can make things vanish under your
> feet". We already put a bandaid on the hcd-xhci USB controller in
> commit 89e653b773 and the lsi53c895a in commit 4862d2c95104d, and no
> doubt there are more...

After all these years, QOM (including qdev) still feels seriously
underbaked.

