Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCFF606A329
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O/4+DzZd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dLhGpwYc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOjV-0004BC-T0; Tue, 01 Dec 2026 09:21:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hreitz@redhat.com>) id 1xYOjO-0004An-Mc
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:21:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hreitz@redhat.com>) id 1xYOjM-0005B5-Ou
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:21:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796134876;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=dVOvM34NgejQ1ofEloC4n5uwBcS44ND1ZgOqdulUfAM=;
 b=O/4+DzZdRbFuvPycNnv6hSyxrLwjFMEBTyaMo/0iwqLvO3Len9TOXulezBMbDujINCePnN
 XlZI4nv/ZTnBNzkvqOqIHvi96TTEYHe7oc36mvE1cK1ICASXc1iXy1q1rikQm8pSEvocoO
 8JKITWbGoY17CBdTWh+OWg92k1xGpVg=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-612-VEzmmln9Orq5oTip2tGTmA-1; Tue, 1 Dec 2026 14:19:49 +0000
X-MC-Unique: VEzmmln9Orq5oTip2tGTmA-1
X-Mimecast-MFC-AGG-ID: VEzmmln9Orq5oTip2tGTmA_1796134788
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4aae099f5baso5985832f8f.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796134788; x=1796739588; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dVOvM34NgejQ1ofEloC4n5uwBcS44ND1ZgOqdulUfAM=;
 b=dLhGpwYcFRWv1ZL0vzQlaOqY+UGCZQ0NQRZ7hLuo7MrOM+YKsdZf9/8d/OTTdWpYzR
 fl1QAb+av0sk5+zGwfBeknKOWYy8BP5verDbC7M8IerVsyLW+kWqhFPmoGJkEwFukSWe
 BUMuWcNsLuf0Yxm5JS1rvkUoAob0Ut+hnRl0eSh5jIRSOLXacuh3475JV2QK0wg7R4+4
 Yj7mPafdWHHmxUQMgukX0EljGrqbt3A07wR5ySi53DnoOm5IGOSUh8u72iZL+Mwz53p+
 kwXcdFqgbKmAq5XSZ6atpL+ik9i65LSt8TBquWHmwMHibrTJxgo2CFTxzO0M3rwcaezK
 Je6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134788; x=1796739588;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dVOvM34NgejQ1ofEloC4n5uwBcS44ND1ZgOqdulUfAM=;
 b=gaoPezGy5vHeKTUgG3vLZs6RHTcpLricZWNreoJlY1cmX+ErG5CgakaWup6zqois8T
 3ijfK0D1jMT587/8YHjq2B3Ip1aYUfW/zWiFSJklPmIHgLnQgl/0qGtHYzmcW0lzRJ4w
 0gM0CRb/UqKJ7oUoR2QHscLarlvaYrJ30CMPfc4GlWGZg7IXOcUYFdoRznheAfrEpm4U
 akN5Js11kVjk4HivBN2es2QwjxcRLpc+cKnI6hNYbEAM7AZnOoQInoP9Ccaju3YT/Z6U
 zvZJFedKnnReliJ3ZcU8xNsAC4nFe3pORt+95DNQla/M2YCMmminmn6cUVQ+kSDj7caa
 3gpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE7Mj7MPr73RsQeRyiiq6kzgzLn+kLpEWlCnHh1CbMA52096/WDJvXZ3yfajofkMekC/uK5ziGzrYNH@nongnu.org
X-Gm-Message-State: APuU4Z/wGFeDpsDEQ7GrB+44kvIeiVK+V4vHQ4ywfeqfYXS3/WnTey8p
 NLPZLnWdpfWZedL9Eg+7cPSwJLtVIc/jp+CrlhIwkk3VF8pxN0/u0daoLjf5iKtM1KtGt91Y4VY
 9eayDpafUbz44usO5dRNWKJtY26/pvJxfKZriWnn7LbhETamSKwI2qPAU
X-Gm-Gg: AZFdTZere0yfQ+N27hgigMptDCcYd/pM77Li5luoY25CnvGkIT/ofw+fIt1SqNrepip
 PN47HeSH4DKay1WRsCJ3WMBsFgIgBW9xhESofKsLB2qaGi0nabOjhWPPJg3JWfgCWnDdpwfGGh6
 rq7vtYHi0+48Osqh/KBg2K3/1Eyp2rh++3fQi/lTI2+l5fhDiUpezectWZBZJBecVmG5kskHfM4
 4/1lg4BQRaUUYFTMmXwhENyY/WFFaRqtxc7nGOjQjFelBQgi5kSvVhxXX1aXs5N9cWRPhntBXzr
 TpBwkCrw0HTydTwWD1N8WEAk1fQX71+SSVB++T7GkSKFsgJ8bpoEdxUUdl2IW8qRr1ZRhwjoQto
 /PSMf8bItwJP0XG1HGAXnrKgV6uYGkwIi3DWV0z44W+iBJ34Lkz/f0W62GnOV7Z1RE5oP9tTLmt
 VSav+x
X-Received: by 2002:a05:6000:3102:b0:4a8:9836:90c3 with SMTP id
 ffacd0b85a97d-4abaf7401f2mr70842066f8f.16.1796134787588; 
 Tue, 01 Dec 2026 06:19:47 -0800 (PST)
X-Received: by 2002:a05:6000:3102:b0:4a8:9836:90c3 with SMTP id
 ffacd0b85a97d-4abaf7401f2mr70842015f8f.16.1796134787179; 
 Tue, 01 Dec 2026 06:19:47 -0800 (PST)
Received: from [192.168.192.4] (p4fdebdb9.dip0.t-ipconnect.de.
 [79.222.189.185]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b8b7888sm71370464f8f.42.2026.12.01.06.19.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:19:46 -0800 (PST)
Message-ID: <5464dd6a-d7fe-4b1e-a284-9f18c263ba3a@redhat.com>
Date: Tue, 1 Dec 2026 15:19:45 +0100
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
Content-Language: en-US
From: Hanna Czenczek <hreitz@redhat.com>
In-Reply-To: <87ecdd6k38.fsf@pond.sub.org>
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

On 26.10.26 07:40, Markus Armbruster wrote:
> Hanna Czenczek <hreitz@redhat.com> writes:
>
>> On 23.10.26 08:18, Markus Armbruster wrote:
>>> Hanna Czenczek <hreitz@redhat.com> writes:
>>>
>>>> On 20.10.26 08:55, Markus Armbruster wrote:
>>>>> Hanna Czenczek <hreitz@redhat.com> writes:
>>>>>
>>>>>> This event is emitted when an operation completes, for which a
>>>>>> BLOCK_IO_DELAY event has previously been emitted.
>>>>>>
>>>>>> Signed-off-by: Hanna Czenczek <hreitz@redhat.com>
>>>>>> ---
>>>>>>     qapi/block.json | 33 +++++++++++++++++++++++++++++++++
>>>>>>     1 file changed, 33 insertions(+)
>>>>>>
>>>>>> diff --git a/qapi/block.json b/qapi/block.json
>>>>>> index 5f9f5c28050..38f293dd32d 100644
>>>>>> --- a/qapi/block.json
>>>>>> +++ b/qapi/block.json
> [...]
>
>>>>>> @@ -686,3 +689,33 @@
>>>>>>         'action': 'BlockErrorAction',
>>>>>>         '*offset': 'uint64',
>>>>>>         'bytes': 'uint64' } }
>>>>>> +
>>>>>> +##
>>>>>> +# @BLOCK_IO_DONE:
>>>>>> +#
>>>>>> +# Emitted on completion for disk operations that previously emitted a
>>>>>> +# `BLOCK_IO_DELAY` event.
>>>>> Can we have multiple operations in flight that previously emitted
>>>>> BLOCK_IO_DELAY?
>>>>>
>>>>> If yes, might a management application need to connect the BLOCK_IO_DONE
>>>>> back to the BLOCK_IO_DELAY?
>>>>>
>>>>> If yes, how could it do that?
>>>> Well, the combination of device, operation, offset, bytes.
>>>>
>>>> Do you think there should be an ID like a u64 counter per
>>>> BlockBackend?
>>> I'm not overly particular on how exactly the connection can be made.  If
>>> the quadruple you suggested always suffices, that's good enough for me.
>>> Documentation should point it out, though.
>>>
>>> Can multiple operations with the same (device, operation, offset, bytes)
>>> be in flight?
>> Technically, sure.
>>
>> Adding an ID is quite ugly, I feel like, which is why I would need your input in how it would be least intrusive in QAPI.
> First step is to get a clearer idea on what exactly management
> applications need here.

I see two use cases:
1. To find when it is OK to resume the VM after auto-stop. That, I 
assumed, would require correlating DELAY action=stop events with their 
DONE events.
2. Accounting, in general. One hard case: See what delayed requests are 
in flight, mark them off.

The first we could instead just solve by adding an `action` field to 
DONE events that shows `report` when the request was only reported at 
`action=report` level; and `stop` when, at any point, it was reported at 
`action=stop` level (i.e. causing the VM to stop if not already 
stopped). Then the client can count how many `action=stop` DELAY events 
happened, against the resolving `action=stop` DONE events, and resume 
the VM when the counts are equal.

(This would go well with requiring that `delay-stop-ns > 
delay-report-ns`, so that this will also always be the same `action` 
value as in the last DELAY event.)

The second, just reporting delays (which is the use case requested), we 
don’t need correlation. But if we want to allow a list of what delayed 
requests are actually in flight, including their start time (can be 
derived from the DELAY event time minus the reported duration), then 
that would require an ID so between two requests that look the same 
(e.g. two flushes), you can still scratch off the right one. But, first 
of all, if someone ever does need that, we could add this ID then in a 
compatible manner, and, second, we probably just should not require 
clients to keep this state, because:

I am not sure whether such “stateful” events are even a good idea, on 
their own, or whether we need a query command that can list all delayed 
and not-yet-done requests. For example, when you reconnect a client, the 
counting up of events laid out above will not work, as it is unclear how 
many in-flight requests there are that hit `action=stop` DELAY. And this 
could also supersede the ID requirement for “see what delayed requests 
are in flight”, and also give an alternative to counting up the DELAY 
vs. DONE events to consider resuming.

(Small problem: If a request finishes simultaneously to querying, it 
could be missing from the list, but the DONE event only comes later. 
That would lead to undercounting for the “count DELAY - DONE” strategy. 
So that strategy really can only be used for counting up *events*, not 
the result from that list.)

So I would lean towards (for now):
1. Adding `action` field to DONE (and document that counting up 
`action=stop` DELAY vs. DONE *events* may be used to ensure there are no 
more requests in flight that have been delayed to the `action=stop` point),
2. Requiring `delay-stop-ns > delay-report-ns` (If both are given. 
Either would remain optional.),
3. Probably also makes sense to document that DELAY and DONE are not 
rate-limited, to ensure they will not be,
4. Adding a query command to list all in-flight requests that reported 
delay.

>> (Caveat, at this point: I’m afraid I’ll be quite far from my notebook for around four weeks… Thank you for your help so far :))
> No problem!
>
> [...]
>
>>>>>> +#
>>>>>> +# @qom-path: path to the block device object in the QOM tree
>>>>>> +#
>>>>>> +# @operation: I/O operation
>>>>>> +#
>>>>>> +# @latency-ns: Full duration of the operation (in nanoseconds)
>>>>>> +#
>>>>>> +# @offset: Request offset in the guest disk (in bytes), if available
>>>>> Out of curiosity: when could @offset be unavailable?
>>>> For flushes.
>>> Uh, what's @bytes then?
>> 0. I found that natural. Any offset value is a valid offset, but a value of 0 for bytes sounded good to me.
>>
>> I now anticipate discomfort with this, so I can make @bytes optional, too, yes.
> How much a flush writes and where is not known here.  We can use 0 for
> "unknown" as long as we document it.  "Absent" feels like the more
> obvious choice to me, though.  Advice, not a demand.
>
> Same logic arguagbly applies to @offset, too.
>
> Regardless, the special case "flush" needs to be documented.

Sounds good. I’ll make it absent for flush, and add documentation.

Hanna


