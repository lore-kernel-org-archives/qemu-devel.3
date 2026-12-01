Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2952D606A332
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bCeX7ExR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Sels9jhC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYJrk-0000Vd-W9; Tue, 01 Dec 2026 04:09:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYJrh-0000VA-O8
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 04:09:33 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYJrf-0005KH-V6
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 04:09:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796116170;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=ZjfjAK8nN44GzZVCJf73KHEhyXHZBN7woggwUu744Ik=;
 b=bCeX7ExRkOXcMSk1fCTW9nO4tBfFiEuDoTa7TXl3hs3BR6XmeqEUptJHMAUQcbWJmFAHx/
 qS+ssUEmYm6Y5HaMwjpxlao7j7+pBklYVnE4hy/PbXt7QY8y8XRi0FgAb0t4X/Bdx5A7TH
 tFGW4WYCSQ+HtY2hN8ZGp8OE8RFxyH0=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-98-ulC8uD9OOR6uw9xnpou6Lw-1; Tue, 1 Dec 2026 09:09:28 +0000
X-MC-Unique: ulC8uD9OOR6uw9xnpou6Lw-1
X-Mimecast-MFC-AGG-ID: ulC8uD9OOR6uw9xnpou6Lw_1796116167
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-49953abe51fso82764765e9.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 01:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796116167; x=1796720967; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZjfjAK8nN44GzZVCJf73KHEhyXHZBN7woggwUu744Ik=;
 b=Sels9jhCrC6t0e0epw0dihka5+lVgJRDrusHntkwLLS3EyJwat8yipWxqumR2neYVS
 1ZTwPWUH2dqkSWFuxCcNHuxMLz3NVNjAlT/AMfllzJBOyicyzRKL8/NEhiptYiZcBHlJ
 ZtKfAX1aG6SVRgCmre3u0SpenF3dcQYsLmFg24HsR+1nKdC8tyWQoDbX+DgjjgaFAmIL
 mazuavvP2DiuzhSqm7pfbwGxMatBZs8g+Q0q8El5SZbQtsDr19wvebHXWAqiXBfRaSFx
 d+gQJ5Eo6q46WcWnmQtI+WF4kS/o8aMWUTuu3VYEu3/U2PrT5lvJGmmbx+a8o2cSijLI
 M8aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796116167; x=1796720967;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZjfjAK8nN44GzZVCJf73KHEhyXHZBN7woggwUu744Ik=;
 b=pNd7gGNqpuiEzWUl4hDIUAyLjFUQ/VnyQLsIvQUaP8Fxvdj5yNtO1fTjAhN2RZxuxP
 5vNkXih22uat1lDG9vSLeIwuv2ibpdbqJKreEwlToSeHOn6QOQSroP5qQJESu1g3NUl5
 qumjMhRxkPlgF1sso2EzllaKR7fVVpbAAqJx93a4j60prQ5+l4QSE15Hv4TsO3LI9T9d
 rtfGbHlGMh86SPJBSxU/f/xLXlwPVOiMbVA3fWJe/E3N2XUzegIYjqSbL4tMPLZQAVrs
 /RWnR8bPOQFW+uqE1KJEuKuilCr9oWI1XsO36UT5PE848uzx4tRM3n8ptyWe8ZSXBiJ7
 ufqg==
X-Gm-Message-State: APuU4Z/BaZbeGXj797KfecRSKq1SVnRunJY8RWF0wyQoaqas1Afo/cWp
 jTNAwMBiGyg1YRfL+8WyyMM+Z53jfUVLT4CgwfEWcuEb/lbPE3PYXfk4dzbYum7oJTlA8xmg3fA
 WSBGluyfTwDWwrM8gqT+fkZx4IMSJbGNARtLaR0UQEDIIhQykbYaPaMVm
X-Gm-Gg: AZFdTZceOI/Aa8sDtKWMlMmB/Y9ADo8JXCD4TDofAMd9UOAeqV0qhhB6jl6EEOEeRlJ
 xxo4yQLXBqcvdo3kvddLLFJOiiZa5QOfuAHUsZV9Hmi7vu0ttVSrIWs+evLyMW8/Q6P6NxF4UxG
 dE8QADG9dMf60UO6A8JqnLg+1B9EpQhJAvO4iW8o3H9BAQzsge36UX0qQxZeLvK3Z7sYij928sd
 OLFrhn4hWl357WUXjyMsdDLpCyDwCQwdLP2BDsPRYkr+OK9a3PZk9OcE+UGjEzgF+owcf4lSRxt
 wk1oCHiedVuHLacsq48CIRzj0IbxinKU3wezX29v17/iSv08ziDR1CFY1fw7lwqpdqi2Mw6tmz+
 uF4hayk+02wFVllzBD+zBkkqlMWqmOVXZi7XYF02QHuY=
X-Received: by 2002:a05:600c:828e:b0:4a1:cd83:b23e with SMTP id
 5b1f17b1804b1-4bb88786ddemr661716105e9.0.1796116166814; 
 Tue, 01 Dec 2026 01:09:26 -0800 (PST)
X-Received: by 2002:a05:600c:828e:b0:4a1:cd83:b23e with SMTP id
 5b1f17b1804b1-4bb88786ddemr661715865e9.0.1796116166439; 
 Tue, 01 Dec 2026 01:09:26 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a12acsm1014547565e9.8.2026.12.01.01.09.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 01:09:25 -0800 (PST)
Message-ID: <9b4aaf96-958a-486d-b9f6-c4c5531c8e4b@redhat.com>
Date: Tue, 1 Dec 2026 10:09:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Can xenfv-4.2 be removed nowadays?
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: QEMU Developers <qemu-devel@nongnu.org>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Anthony PERARD <anthony@xenproject.org>,
 "Daniel P. Berrange" <berrange@redhat.com>, xen-devel@lists.xenproject.org,
 Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>
References: <7b691889-f9a9-48bd-b671-af3f44cb97a7@redhat.com>
 <9649c8f9-0eec-a812-85d6-f858f5ac11b8@kernel.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <9649c8f9-0eec-a812-85d6-f858f5ac11b8@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 01.12.26 um 01:28 schrieb Stefano Stabellini:
> +xen-devel
> 
> On Fri, 27 Nov 2026, Thomas Huth wrote:
>>   Hi!
>>
>> As you might know, since a couple of releases, QEMU has the policy to treat
>> all versioned machine types older than 6 years as obsolete and disables them
>> automatically. The code then can be removed.
>>
>> This week, I started looking into removing the code of the old pc-q35-4.2 and
>> pc-i440fx-4.2 machine types - but I got stuck with the "xenfv-4.2" machine
>> since this is still calling the pc_i440fx_machine_4_2_options() function.
>>
>> Being a Xen ignorant, this was quite confusing for me: Why is there this old
>> "xenfv-4.2" machine, but not a newer one? Is it still used, or could it be
>> removed nowadays, too? Or if it could not get removed completely, could it get
>> replaced by a newer variant or non-versioned machine type instead?
> 
> Upstream Xen (libxl) does not use versioned machine types: it always
> passes "-machine xenfv". From that point of view, xenfv-4.2 as such
> could be removed.
> 
> However, since the removal of xenfv-3.1, "xenfv" is an alias of
> xenfv-4.2 (see 6ccf1e73fc). If we remove xenfv-4.2, "xenfv" goes away
> with it and HVM guests started by libxl fail with:
> 
>    qemu-system-i386: unsupported machine type: "xenfv"
> 
> So xenfv-4.2 cannot simply be dropped, but we could turn it into a
> non-versioned machine type. It would need to keep the current 4.2
> properties so that live migration and save/restore of existing guests
> keep working.

Uh, that's not how machine types are supposed to work in QEMU. We don't have 
any migration guarantees for non-versioned machine type. Actually, migration 
compatibility is exactly the reason for having versioned machine types. So 
we cannot simply drop the "-4.2" suffix here and guarantee that the machine 
type will stay stable!

So I think you should introduce a newer xenfv-12.0 machine type in the next 
release cycle, and make sure that Xen is using that one for the next couple 
of years (instead of relying on the non-versioned alias). Then, after some 
grace period, we should finally remove the xenfv-4.2 machine type and the 
old compat stuff from QEMU. WDYT?

  Thomas


