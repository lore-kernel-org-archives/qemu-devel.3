Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC84606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f8YViVyD;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Am373LQn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhRm-00082E-OE; Wed, 02 Dec 2026 05:20:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hreitz@redhat.com>) id 1xYhRi-00081p-GC
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:20:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hreitz@redhat.com>) id 1xYhRg-0008MA-CR
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:20:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796206816;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LsaMmhwY4ZRmuim12jkPq6o1HZCCB2hf8ICQjnzNgvo=;
 b=f8YViVyDIvX/XSYKzwCgoH3okyq0I6UBJ7u6K/1H+Fl2/VT9yV/Si6Lir5uYrJBNN8trIy
 sXzxbqjrDPc/oCr+qV1TRu4NunkRAixe8/9ovGS5mHuE3eau2uN4lFI7jGdVdQeX9Bfa/f
 Ux9OYq95ks+6IPsVmDDQ2ZCub215yPM=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-639-rAlrqjbWNpaUnJtcU9TjJg-1; Wed, 2 Dec 2026 10:20:12 +0000
X-MC-Unique: rAlrqjbWNpaUnJtcU9TjJg-1
X-Mimecast-MFC-AGG-ID: rAlrqjbWNpaUnJtcU9TjJg_1796206811
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-48fcb657f32so7679009f8f.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 02:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796206811; x=1796811611; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LsaMmhwY4ZRmuim12jkPq6o1HZCCB2hf8ICQjnzNgvo=;
 b=Am373LQnnI0wBqZy2k3YTA6HdisDpWFMNZsVqaE6nUzI2GHMMF6nTJMU9D8v/j7Evc
 yX3yb6h1LZhNlw03WPWVVG/t2Ox2OPg+3qyWyL+2fkspg6owUpDN4pDl4JsIORS9EOcq
 iY2rZC+BI2T8CYNEO737R7q0foNNpqcylI5MuXtZ/7DilbXOIrvGrVLRm2fsVy9pPyHW
 EDdr+JcB82VuRCRsJPeQLK+Mw7DGOZSkzm1RbTaBEmigCn1Xk6BAfppv8LP12OHpHOWA
 YaPMqxtUT6RlbuT0Y9XwEcwn/iA69WMYJa2no13U05SLwaKwL/L9PeXPIdMxkQS1zU0k
 8k+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796206811; x=1796811611;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LsaMmhwY4ZRmuim12jkPq6o1HZCCB2hf8ICQjnzNgvo=;
 b=zVZPmYrVxvGBonZqsVgFvba3vkDZlubLXUaJ8Pmlz2siaz/V/8ItqqA55UVIdG8arq
 zwYdARcdsy9BI/CW5oay0sytY1STg5Sy3Utfo7c4fNlr99l+DbKE9SIyyyjazA3l7bb/
 3CDMa72hQiKbR91S2eNurTMnRbw/odD3lTM0iEz+5z27bq7/YKisA6SJagN1sBwtPrAC
 2B8TFCPYyGSOOFzE1vSHbYP8xfYPdQX4/YArehUpn2O255VZraxJvmec5Or9ubLrfUMc
 MzVqMKgptt1M27GhfR/JcY2QZibbwumY0sPk4WfVtDLFIRc8mBhyvQK3UUuCmb/FkBwX
 HQSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEQ6VS+axomfOVveM8r45nuqhr6OB49yHdMlW3pR2LYKleZ+pbErRf01s9fc1ko/nDjvQI3QfSKZqML@nongnu.org
X-Gm-Message-State: APuU4Z/7WZHlQCCZbEKVBT3L+YpntDo0RCKH4p9f0rXrjFvDGLQOzDfH
 4cH/NQDhF9y7V+fyp2KFpn3p7An1DlARMnj3xxoRfQOTBlGxzqjsk/YQR2bxYV0lP7FPXa2kHxv
 qmzwEhe264MRtTunN5ifwF1VaqvHykfSWv7qX1h/Vw52vf7tkKnZHMTmF
X-Gm-Gg: AZFdTZep7oNVD23CG17IBK/3dNYzWi+ei6P9dIK1b8yFrcRFncQKdA/VJ7+vclxTEHa
 cnKYGrrn0M13UIzUCVLs16QEzWYlfe5Lq8OLI4oX7xZQxTL2WFfuFalqt1sWKIIeIBpCEpwVPX8
 sgeFXbymkt/2oBehXwYu4vBYRSEOcdBlcD99BbSFGFPwpiqciRbvf5wMs4rI1yiGQZ7XJuU+3Py
 KLuJ3ONd47tGk+i81L2xZV0S0SNhtCXUaEL0UA2aQJ0+KUeKVZHbbYOYgcmP8uqBCV9DkWKf4H/
 SmGSWTLR9S6dea+NEssd5K5KuXiqgPYz21z5bSLH0qaT8wUL9F7QVUy9NL6ekFOorGnm5Qrs7E8
 LquGVQRCvCKbqmD2ANnhl6ApFzfEWJvHWmHbtrnWzCia08DOttUD0aDOsgKn2uHAolk1JdEi5wp
 edeT0/
X-Received: by 2002:a5d:64ef:0:b0:4b3:e605:1654 with SMTP id
 ffacd0b85a97d-4b3e60517c0mr56671242f8f.52.1796206811295; 
 Wed, 02 Dec 2026 02:20:11 -0800 (PST)
X-Received: by 2002:a5d:64ef:0:b0:4b3:e605:1654 with SMTP id
 ffacd0b85a97d-4b3e60517c0mr56671165f8f.52.1796206810661; 
 Wed, 02 Dec 2026 02:20:10 -0800 (PST)
Received: from [192.168.192.6] (p4fdebdb9.dip0.t-ipconnect.de.
 [79.222.189.185]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b1ed8b6a05sm50419620f8f.43.2026.12.02.02.20.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 02:20:10 -0800 (PST)
Message-ID: <9a2828d8-ff1a-4a0b-9185-741263d3954b@redhat.com>
Date: Wed, 2 Dec 2026 11:20:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/12] qapi/block: Add BLOCK_IO_DONE event
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-block@nongnu.org, qemu-devel@nongnu.org,
 Kevin Wolf <kwolf@redhat.com>, John Snow <jsnow@redhat.com>,
 "Denis V . Lunev" <den@openvz.org>, Eric Blake <eblake@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
References: <20261019182028.45305-1-hreitz@redhat.com>
 <20261019182028.45305-8-hreitz@redhat.com> <871p9ksvx5.fsf@pond.sub.org>
 <e89f7bfb-8da2-495d-b9a4-0adf3fe58f80@redhat.com>
 <87ld7pgcsy.fsf@pond.sub.org>
 <e930ae0d-cf1e-4441-85ab-109db4a57fcf@redhat.com>
 <87ecdd6k38.fsf@pond.sub.org>
 <5464dd6a-d7fe-4b1e-a284-9f18c263ba3a@redhat.com>
 <87ik1cdohj.fsf@pond.sub.org>
Content-Language: en-US
From: Hanna Czenczek <hreitz@redhat.com>
In-Reply-To: <87ik1cdohj.fsf@pond.sub.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=hreitz@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.26 10:24, Markus Armbruster wrote:
> Hanna Czenczek <hreitz@redhat.com> writes:
>
>> On 26.10.26 07:40, Markus Armbruster wrote:
>>> Hanna Czenczek <hreitz@redhat.com> writes:
>>>
>>>> On 23.10.26 08:18, Markus Armbruster wrote:
>>>>> Hanna Czenczek <hreitz@redhat.com> writes:
>>>>>
>>>>>> On 20.10.26 08:55, Markus Armbruster wrote:
>>>>>>> Hanna Czenczek <hreitz@redhat.com> writes:
>>>>>>>
>>>>>>>> This event is emitted when an operation completes, for which a
>>>>>>>> BLOCK_IO_DELAY event has previously been emitted.
>>>>>>>>
>>>>>>>> Signed-off-by: Hanna Czenczek <hreitz@redhat.com>
>>>>>>>> ---
>>>>>>>>      qapi/block.json | 33 +++++++++++++++++++++++++++++++++
>>>>>>>>      1 file changed, 33 insertions(+)
>>>>>>>>
>>>>>>>> diff --git a/qapi/block.json b/qapi/block.json
>>>>>>>> index 5f9f5c28050..38f293dd32d 100644
>>>>>>>> --- a/qapi/block.json
>>>>>>>> +++ b/qapi/block.json
>>> [...]
>>>
>>>>>>>> @@ -686,3 +689,33 @@
>>>>>>>>          'action': 'BlockErrorAction',
>>>>>>>>          '*offset': 'uint64',
>>>>>>>>          'bytes': 'uint64' } }
>>>>>>>> +
>>>>>>>> +##
>>>>>>>> +# @BLOCK_IO_DONE:
>>>>>>>> +#
>>>>>>>> +# Emitted on completion for disk operations that previously emitted a
>>>>>>>> +# `BLOCK_IO_DELAY` event.
>>>>>>> Can we have multiple operations in flight that previously emitted
>>>>>>> BLOCK_IO_DELAY?
>>>>>>>
>>>>>>> If yes, might a management application need to connect the BLOCK_IO_DONE
>>>>>>> back to the BLOCK_IO_DELAY?
>>>>>>>
>>>>>>> If yes, how could it do that?
>>>>>> Well, the combination of device, operation, offset, bytes.
>>>>>>
>>>>>> Do you think there should be an ID like a u64 counter per
>>>>>> BlockBackend?
>>>>> I'm not overly particular on how exactly the connection can be made.  If
>>>>> the quadruple you suggested always suffices, that's good enough for me.
>>>>> Documentation should point it out, though.
>>>>>
>>>>> Can multiple operations with the same (device, operation, offset, bytes)
>>>>> be in flight?
>>>> Technically, sure.
>>>>
>>>> Adding an ID is quite ugly, I feel like, which is why I would need your input in how it would be least intrusive in QAPI.
>>> First step is to get a clearer idea on what exactly management
>>> applications need here.
>> I see two use cases:
>> 1. To find when it is OK to resume the VM after auto-stop. That, I assumed, would require correlating DELAY action=stop events with their DONE events.
> Let's see whether I understand.
>
> Certain guests handle very slow I/O in undesirable ways.  We want to let
> management applications hide such I/O from them, as follows.
>
> The management application uses block device model property
> "delay-stop-ns" [PATCH 11] to stop the VM when an I/O operation takes
> too long for this guest.
>
> When this happens, event BLOCK_IO_DELAY is emitted, and the VM stops if
> it isn't stopped already.
>
> The I/O operation eventually completes, and event BLOCK_IO_DONE is
> emitted.
>
> The management application wants to resume the VM only when all
> outstanding slow I/O operations completed, i.e. when it received a
> BLOCK_IO_DONE for each prior BLOCK_IO_DELAY.
>
> Correct?

Yes, exactly.

> If yes, counting the events might suffice here.
>
>> 2. Accounting, in general. One hard case: See what delayed requests are in flight, mark them off.
> But counting is useless here.
>
>> The first we could instead just solve by adding an `action` field to DONE events that shows `report` when the request was only reported at `action=report` level; and `stop` when, at any point, it was reported at `action=stop` level (i.e. causing the VM to stop if not already stopped). Then the client can count how many `action=stop` DELAY events happened, against the resolving `action=stop` DONE events, and resume the VM when the counts are equal.
> Yes, you need a way to tell whether a BLOCK_IO_DONE matches a
> BLOCK_IO_DELAY with action "stop" to make the counting work.
>
>> (This would go well with requiring that `delay-stop-ns > delay-report-ns`, so that this will also always be the same `action` value as in the last DELAY event.)
> If property "delay-report-ns" is set in addition to "delay-stop-ns":
>
> 1. Neither threshold is passed: no events.
>
> 2. Only delay-stop-ns is passed: BLOCK_IO_DELAY with action "report",
>     BLOCK_IO_DONE.
>
> 3. delay-report-ns is passed, and then delay-stop-ns, too:
>     BLOCK_IO_DELAY with action "report", BLOCK_IO_DELAY with action
>     "stop", BLOCK_IO_DONE.
>
> 4. Two BLOCK_IO_DELAY events in the other order is not supposed to
>     happen.

Yes, though I would also make it an error altogether to set 
delay-stop-ns <= delay-report-ns.

>> The second, just reporting delays (which is the use case requested), we don’t need correlation. But if we want to allow a list of what delayed requests are actually in flight, including their start time (can be derived from the DELAY event time minus the reported duration), then that would require an ID so between two requests that look the same (e.g. two flushes), you can still scratch off the right one. But, first of all, if someone ever does need that, we could add this ID then in a compatible manner, and, second, we probably just should not require clients to keep this state, because:
>>
>> I am not sure whether such “stateful” events are even a good idea, on their own, or whether we need a query command that can list all delayed and not-yet-done requests. For example, when you reconnect a client, the counting up of events laid out above will not work, as it is unclear how many in-flight requests there are that hit `action=stop` DELAY. And this could also supersede the ID requirement for “see what delayed requests are in flight”, and also give an alternative to counting up the DELAY vs. DONE events to consider resuming.
> Management applications can miss events, say because the QMP connection
> temporarily drops.  They commonly want a way to recover from missing
> events.  That's why events commonly come with a matching query command.

Great!

>> (Small problem: If a request finishes simultaneously to querying, it could be missing from the list, but the DONE event only comes later. That would lead to undercounting for the “count DELAY - DONE” strategy. So that strategy really can only be used for counting up *events*, not the result from that list.)
>>
>> So I would lean towards (for now):
>> 1. Adding `action` field to DONE (and document that counting up `action=stop` DELAY vs. DONE *events* may be used to ensure there are no more requests in flight that have been delayed to the `action=stop` point),
>> 2. Requiring `delay-stop-ns > delay-report-ns` (If both are given. Either would remain optional.),
>> 3. Probably also makes sense to document that DELAY and DONE are not rate-limited, to ensure they will not be,
>> 4. Adding a query command to list all in-flight requests that reported delay.
> Feels reasonable.
>
> I think we want some guidance for management applications on how to use
> this feature.  Not necessarily in QAPI schema doc comments.

I take that to mean a `docs/` file at least. I’ll write something, and 
then we can see where it goes best.

Thanks!

Hanna

