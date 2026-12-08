Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15281606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 20:43:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb20v-0002Un-99; Tue, 08 Dec 2026 15:42:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mhej@vps-ovh.mhejs.net>)
 id 1xb20r-0002UJ-OZ
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 15:42:14 -0500
Received: from vps-ovh.mhejs.net ([145.239.82.108])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mhej@vps-ovh.mhejs.net>)
 id 1xb20o-0006Qw-NU
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 15:42:12 -0500
Received: from MUA
 by vps-ovh.mhejs.net with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (Exim 4.100.1) (envelope-from <mhej@vps-ovh.mhejs.net>)
 id 1xb20j-00000001ouU-3JJ2; Tue, 08 Dec 2026 21:42:05 +0100
Message-ID: <af7c99c1-18d3-465e-b5bc-88a6ecfac302@maciej.szmigiero.name>
Date: Tue, 8 Dec 2026 21:42:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 05/13] vfio/migration: Parallelize device state
 transitions
To: Peter Xu <peterx@redhat.com>
Cc: Alex Williamson <alex@shazbot.org>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?=
 <clg@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Paolo Bonzini <pbonzini@redhat.com>, Avihai Horon <avihaih@nvidia.com>,
 qemu-devel@nongnu.org
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <192e01ee9a2d89825c8455e48cdfa7ee893173cb.1792758435.git.maciej.szmigiero@oracle.com>
 <axcqtO_3AR4LrBYf@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <41104280-00ac-490d-a1a1-a40718c37951@maciej.szmigiero.name>
 <axhZwZ_sxFawlBUf@zhexu-thinkpadt14gen5.rmtcaon.csb>
From: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Content-Language: en-US, pl-PL
Autocrypt: addr=mail@maciej.szmigiero.name; keydata=
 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
In-Reply-To: <axhZwZ_sxFawlBUf@zhexu-thinkpadt14gen5.rmtcaon.csb>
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
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8.12.2026 20:25, Peter Xu wrote:
> On Tue, Dec 08, 2026 at 07:33:50PM +0100, Maciej S. Szmigiero wrote:
>>>> +    unsigned int p2p_done_count;
>>>> +    QemuEvent p2p_all_done;
>>>
>>> Nit: you can optionally merge these two variables into one QemuSemaphore
>>> that does both work: post it from each thread, and loop sem_wait() for
>>> num-device / num-threads in vfio_vmstate_change_sync_handler().
>>
>> Will do - the code used atomics + QemuEvent because that's what was
>> suggested during the review of v1:
>> https://lore.kernel.org/qemu-devel/ah86Z0r5sMnxwgo-@x1.local/
> 
> Ah, OK!  This is optional, feel free to choose your preference.  I don't
> think there's any major difference.
> 
> [...]

Ack.

>>>> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
>>>> index 31699422f238..e9794a5964aa 100644
>>>> --- a/hw/vfio/pci.c
>>>> +++ b/hw/vfio/pci.c
>>>> @@ -3839,9 +3839,13 @@ static void vfio_pci_init(Object *obj)
>>>>    static void vfio_pci_device_class_init(ObjectClass *klass, const void *data)
>>>>    {
>>>> +    VFIOPCIDeviceClass *vpc = VFIO_PCI_DEVICE_CLASS(klass);
>>>>        DeviceClass *dc = DEVICE_CLASS(klass);
>>>>        PCIDeviceClass *pdc = PCI_DEVICE_CLASS(klass);
>>>> +    /* Derived classes inherit this field as a copy */
>>>> +    vpc->vm_state_change_sync = g_new0(VFIOVMStateChangeSync *, 1);
>>>
>>> Unless I overlooked something, this double-pointer seems useless to me.
>>>
>>> Could we make it part of class object, then vfio_vmstate_change_sync_ptr()
>>> fetch the real object pointer directly, rather than a double pointer?
>>
>> The issue is that we instantiate TYPE_VFIO_PCI, TYPE_VFIO_USER_PCI,
>> or (rarely) TYPE_VFIO_PCI_NOHOTPLUG while the pointer is part of
>> TYPE_VFIO_PCI_DEVICE - their common base class, since it supposed to
>> be a singleton common for all these sub-types.
>>
>> Assume that we indeed converted it to a single pointer.
>>
>> This pointer starts inside VFIOPCIDeviceClass as NULL, then when
>> TYPE_VFIO_PCI, TYPE_VFIO_USER_PCI, TYPE_VFIO_PCI_NOHOTPLUG types
>> are initialized this NULL is *copied* into their class structures
>> (which happen to be of the same type as TYPE_VFIO_PCI_DEVICE but
>> AFAIK this does not matter).
>>
>> So we have essentially 4 separate pointers inside 4 copies of
>> VFIOPCIDeviceClass: one for each of TYPE_VFIO_PCI, TYPE_VFIO_USER_PCI
>> TYPE_VFIO_PCI_NOHOTPLUG and TYPE_VFIO_PCI_DEVICE.
>> These pointers aren't synchronized with respect to each other in any way.
>> This is problematic since VFIOVMStateChangeSync is supposed to be
>> a common singleton.
>>
>> To be clear, I know TYPE_VFIO_USER_PCI does not support live migration
>> yet but once it does it will have the same problem.
> 
> OK, I see the point now.

Yeah, unfortunately QOM seems to be missing an equivalent of C++ static class
members...

> One option (a) that might still avoid the double pointer: keep each
> subclass copying the parent class object's VFIOVMStateChangeSync and make
> SYNC notifier run for each. IOW, we can have maximum of three SYNC
> notifiers, in the SYNC notifier instead of (1) wait all thread finish P2P,
> then (2) kickoff all threads continue, instead we can do (1) only, but do
> the step (2) kickoff to be in the final NORMAL handler before we join the
> threads.

I think this will possibly miss some parallelism between other possible NORMAL
handlers if we only release the second device state transition of VFIO threads
in a NORMAL priority rather than in a SYNC/MEDIUM priority handler.
And also between these three VFIO sub-types.

> That should likely work similarly like what the double pointer do.
> 
> Or, maybe say option (b) we can still make this sync process to be a static
> object inside the vfio source file, then whatever subclass will always
> reference that (and then we drop the prior patch to add the custom class
> object).
> 
> IMHO both (a)/(b) is better than the double pointer approach.  Maybe (a) is
> slightly better?  What do you think?

TBH, if I were to choose, I would actually choose the static object, or
the (b) option.

> Thanks,
> 

Thanks,
Maciej


