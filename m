Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B51B606A690
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=VPQxA9+y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc1Yb-0005IO-7j; Fri, 11 Dec 2026 09:25:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xc1YW-0005GV-5s
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 09:25:05 -0500
Received: from zero.eik.bme.hu ([152.66.115.2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xc1YQ-0001hV-GC
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 09:25:02 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id C900560C93E;
 Fri, 11 Dec 2026 15:24:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1796999094;
 bh=Z3mM/MeV6HLzQ4yKEQEcLlGxVmWnbqUdaeSTfIEOTu0=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=VPQxA9+y7ifp9ioJY8K2O9TMrTm6AOIKsIRG0I5PS4vlB6AtkYaSe+CuVH9SNgSzn
 35k6/BtMuH0HEFZyIqGRJEyAaT/9OE6Ovl78/79YbxJ1aTGCbQBP4PJjB7cbZemNbb
 RE//fBOAnAZm1eZoIHMEADWe1D32mWSJ/rM4ebFhBWuy3RsDKAry9/CubnEnyComOf
 /NUtrmxfxhHk2jLUiRrcjY38FSD/Rl3By3ONiBnOhWSUvQ8mxXdlg1bouItxSvSq2n
 azfQtCnOgQcJEq3IMuu/cw+ID4JMEuDov0W3zR9YxhD5fuAC4aQJARYeTEtm49ZEew
 iVfYZ7wnsHkgg==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id yzoMSztU20NN; Fri, 11 Dec 2026 15:24:52 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id C5ADD60C937; Fri, 11 Dec 2026 15:24:52 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id C3F691398B0;
 Fri, 11 Dec 2026 15:24:52 +0100 (CET)
Date: Fri, 11 Dec 2026 15:24:52 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: Markus Armbruster <armbru@pond.sub.org>
cc: Peter Maydell <peter.maydell@linaro.org>, 
 QEMU Developers <qemu-devel@nongnu.org>, 
 =?ISO-8859-15?Q?Philippe_Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: Who should be allowed to unrealize a device, and what can you
 still do with it afterwards?
In-Reply-To: <e91c8d5e-99e2-6a3f-0e51-c8a5e71d9899@eik.bme.hu>
Message-ID: <076ad54f-2087-928f-3e3f-397f4d68bbe3@eik.bme.hu>
References: <CAFEAcA9Ob8CsaufaAZ6jUhrKkxSfCkcig3ciG5LK_WCNCi14NA@mail.gmail.com>
 <871p7oe2co.fsf@pond.sub.org>
 <e91c8d5e-99e2-6a3f-0e51-c8a5e71d9899@eik.bme.hu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII; format=flowed
Received-SPF: pass client-ip=152.66.115.2; envelope-from=balaton@eik.bme.hu;
 helo=zero.eik.bme.hu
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026, BALATON Zoltan wrote:
> On Fri, 11 Dec 2026, Markus Armbruster wrote:
>> I finally found time to think and write.  Hope it's still useful.
>> 
>> Peter Maydell <peter.maydell@linaro.org> writes:
>> 
>>> We give QOM objects a reference count. This means that if you are
>>> going to try to use one, you can take a ref to it, and then you're
>>> guaranteed that it won't disappear while you're working with it.
>>> 
>>> For QDEV devices, we add the "realize" and "unrealize" steps to
>>> the lifecycle. There is no "reference count for having a realized
>>> device". So what do we intend here?
>> 
>> Qdev predates QOM.  Reference counts were added in commit 85ed303bfe1
>> (dated 2011-12-12) to prepare for QOM integration starting at commit
>> 32fea4025bf (2011-12-16).
>> 
>> Pre-QOM qdev has a rudimentary life cycle, tracked in DeviceState member
>> @state:
>> 
>> 1. qdev_create()
>>
>>   Cannot fail.  Unwritten contract: must not have guest-visible side
>>   effects.  @state is initialized to DEV_STATE_CREATED.
>> 
>> 2. Configure
>>
>>   Set properties one after the other.  Each set may fail.  Constraints
>>   involving multiple properties often need to be checked in the next
>>   step.
>> 
>> 3. qdev_init()
>>
>>   Runs callback init(), may fail.  Unwritten contract: device becomes
>>   guest-visible.  @state becomes DEV_STATE_INITIALIZED.
>> 
>> 4. qdev_free()
>>
>>   Runs callback exit() in state DEV_STATE_INITIALIZED, and callback
>>   free() always.  Cannot fail.  Unwritten contract: must cleanly undo
>>   qdev_create() and, in DEV_STATE_INITIALIZED, qdev_init().
>> 
>> I'm glossing over reset and hot unplug here.
>> 
>> The intent is clear enough, I think.
>> 
>> If I remember correctly, we mostly didn't bother with qdev_free(),
>> except when 2. Configure failed.  I'm again glossing over unplug.  The
>> code undoing qdev_init() was mostly unused / missing.
>> 
>> During QOM integration, @state became property "realized", init became
>> realize, create became init and acquired callback instance_init(), and
>> free got split into unrealize and automatic destruction on reference
>> count dropping to zero.  Intent became less than clear, as you pointed
>> out.
>> 
>> We never spelled out how initialization work should be split between the
>> instance_init() and the realize callback.  Much confusion.
>> 
>> Splitting qdev_free() also splits its unwritten contract.  On the
>> reasonable basis of "unrealize undoes realize", we get "device ceases to
>> be guest-visible".
>> 
>> QOM introspection added the constraint that init followed by destruction
>> must be a no-op.  Fertile source of bugs.
>> 
>> In theory, a device can be unrealized and then re-realized.  I believe
>> this is never done in practice, thus unlikely to work.
>> 
>> I'm not 100% sure what exactly the split into unrealize and destruction
>> was supposed to accomplish.  My best guess is the ability to unrealize
>> immediately.  More on that below.
>> 
>>> (1) We could say that if you have a reference to the device then you
>>> can assume it's not going to be unrealized under your feet, and have
>>> very careful rules about who can unrealize a device and when.
>>> 
>>> (2) We could say that if you have a reference to the device then it
>>> might be unrealized, but it won't be deinitialized, and you can assume
>>> that all the API calls you might make on it will in some sense still
>>> work, and at any rate at least won't try to access memory that's been
>>> freed or crash.
>>> 
>>> In fact we don't say either of those. What we have instead is:
>>> (a) Some devices will free memory in unrealize, so aren't safe to
>>> make calls on after unrealize
>> 
>> As long as they only free memory allocated in realize, "after unrealize"
>> is the same as "before realize".  The actual difference: "don't do this"
>> is easy before realize simply because we don't do much then.
>> 
>>> (b) Some code will call qdev_unrealize() on a device even if it has
>>> a ton of references on it and is likely still in use by unrelated code.
>> 
>> We need a way to make the device invisible to the guest.  This is
>> unrealize.  I don't think we can delay that until everything else
>> dropped their references.
>
> This suggests we either need to split the unrealized state into another state 
> such as unrealizing in which the device becomes invisible and no new uses 
> should be started but current ones can finish before the unrelize method is 
> called to reach unrealized state but this cannot be represented by a single 
> Boolean realized value.
>
>> Certain operations on a device are only valid in certain device states.
>> This is not specific to the "after unrealize" state.  I acknowledge that
>> devices changing "is realized" state behind your back while you work
>> with them can be a problem.  A synchronization problem we pretty much
>> ignore, to be specific.

Actually, if we say that we'll also destroy the object after it's 
unrealized we can repurpose the realized property into unrealizing so 
setting it to false hides the object from new uses but does not call 
unrealize until the object is about to be freed and delays it to when the 
ref count went 0. I think that's what I first thought what we should do so 
maybe that's still valid just the rationale needs to be clarified so 
realized=false means either not realized yet or unrealizing and not really 
that the object is unrealized.

>> Holding a reference keeps the referenced object alive.  It does not
>> freeze the referenced object's state.  This includes "device is
>> realized".  If you need to prevent certain state changes within some
>> critical section, you have to synchronize somehow.
>
> Or instead of an unrealizing state, every use should check the realized 
> property and fail if it's false, then it's OK to unrealize the device any 
> time and only need to wait for the current uses to fail and drop their 
> references. This seems simpler then trying to track the state but I don't 
> know if there's an easy way to add a check somewhere centrally in QDev or 
> every device access would need to do this. For DMA these go through functions 
> so a check could be added there, I don't know about other uses. And another 
> question is how much overhead this would introduce.
>
> Regards,
> BALATON Zoltan
>
>

