Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1522606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eYs/zyRr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfmtR-0000KO-MA; Mon, 21 Dec 2026 18:34:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfmtM-0000Jh-JE
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:34:08 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfmtK-00063q-ND
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:34:08 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so503346eec.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 15:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797896045; x=1798500845; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rMFPVw57Ll+HQCFgyLrofONAbuP/Mipmq4gfyurIIUw=;
 b=eYs/zyRrUffxI5he8Gp4Td147z5fclb7QhD+VdzZp8y3+rkIVrbVGat8peANNMkK9t
 +S5hSqB48auusw50/P8HAAgKLfm2A+0JJhJEDCTefOovIKVn1EBPXFtXGxclZdNDYLzQ
 8J1YC313vTHvluYiEUYkpvq/7M/x1NmsKuirJ+vlF7cCCvVUSkQosLizPzBaOn9mYgsW
 Ov/xd66m1jxtOSVFzzBhTFQlzjwlRqvQZerpidlSG3Hk8vTXNcMY5S9q/0Gx+3a/ebr+
 1Uh1kR4ZYMM0ROzjDCfzH1GJ6FoRSAlS7o2XGB7B9v7vogHZMeq1eM3UuF0hfqxQc5/k
 2R0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797896045; x=1798500845;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rMFPVw57Ll+HQCFgyLrofONAbuP/Mipmq4gfyurIIUw=;
 b=Un3Mte1OXsrl4wDOzbmsRfY4PGDHe5VSCbdp0//uw5QSruYs9t0Ck6RNVg4cbQe3j6
 R6LCQZVde7JjPpd6GE16jQrWJl/yZn3ixoV+g+OZs31MX5k9EtiDasYXV53pdhJskQGL
 vbOAPoDsPQq2hGfm/2U0uvoZcutwKmI26F7KfbbyJ/HRihIcQuboDppxbLPPeE4Mz1yb
 ohCEbWxN/yCmAJJvoE2Y2l3ktWxlDs5jxfC8r4ViMJzTpOk5cnDH4fLIfQgUj1Pzt2c7
 /acLPd3u0mU/wSxYJ4ro+wDvnQ+PHeZEyQOffqP2QAa8Ej9QqguhhPjpJKR7/rgJm0kw
 4EVw==
X-Forwarded-Encrypted: i=1;
 AL+hErH/DkP+OYwtwWZwcfRXT70gGTvrCzrFuXn4P7jr8YGmX1E2vhjf1VMh0nxUhs7TJHF4rC98pY0UstON@nongnu.org
X-Gm-Message-State: AB4q+uETsOhhig8sWm1jlxIX2F0bbR39lpSUAjXt6GHq5FuAqFmLbdGJ
 oO3tHUNhhYNzuvwj5hBcJRw/51ykClIL3VFESL8vtd0aRKwFC1b7IzyZBIB9AmRlI7E=
X-Gm-Gg: AZFdTZd1dhfRo7iEhdsZhBibXRXcF7LRDb+/G6qadjpfEurU1uErw1qDRpTL10Pw8bA
 UvYQ8cuXk/xAYSQvxIKYu0w0lK59N02e76cr6f+HPCA/dqPxX20QDIdtQFMTZz8hEX57B+FJa15
 ikuWEsxwS4kLsp/HeaK39kd/jCDdVZz0SpLyQZDXFlU4Z3pRguI4Gj4MFEO/Hwj5Gl9/2DZ/Mdx
 auXvU3CMbOBkOR0Tf1CtXANTb7mdJHOyVhmVnWNnb20sYb+A74W3ZM1f/TyHNyY/WlhdroGLgTo
 dnoGlCcM9HE0RlvqQWTn46MhEeBU7B2DW8o/3SfE9OGvbyP0myzrhxRc9kpv+OOAIefla9p5XBr
 bZ1j9LrS6CrE+OmzYcMo92R3t7tbkiBA5iRsSaB+Kq9Dn3K9YYBUPiGcEO/e9OdNoIVEQ4u9cLb
 CVM05fDkqPjinvU5npL7pBHRp6pls5mYboqoKF5qhyoTE+okxy6n8Yc3yJAKnrup+DvL00oHHSv
 /fkerg0pIfSpL5ryzmMq7zAWt8j0bWvw0toE1rDGHw6uu08gL7mXm4t/4PwYtguUWh3erF0A+qA
 wypiFYX6TSYo3IvOnjr6UpsgRUem0KGa4WP8sxzh9m3zaR0E4Ef408r+C3KJH3dje1/aDA==
X-Received: by 2002:a05:7300:8c2c:b0:386:ab5a:d3f6 with SMTP id
 5a478bee46e88-38b278e3623mr142289eec.19.1797896044661; 
 Mon, 21 Dec 2026 15:34:04 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a366873sm28150572eec.18.2026.12.21.15.34.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 15:34:04 -0800 (PST)
Message-ID: <43bbbfba-314a-433a-bbed-16754951e84f@linaro.org>
Date: Tue, 22 Dec 2026 10:33:57 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: memory_region_init_ram_ptr() handling of sizes that are less than
 a page
To: Peter Xu <peterx@redhat.com>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 QEMU Developers <qemu-devel@nongnu.org>, Paolo Bonzini
 <pbonzini@redhat.com>, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>, Michael Rolnik <mrolnik@gmail.com>,
 Stefan Berger <stefanb@linux.vnet.ibm.com>
References: <CAFEAcA_77DxGK-26Z6=qx0a88Zd0KQgFjKgJc2CgTmm-iOzbsg@mail.gmail.com>
 <CAFEAcA-o9DoPL1D0-S3hpB1bT6iSNgy4zm1VZRSjcjxHkmUfiQ@mail.gmail.com>
 <awW88uEaJ2IKp-nY@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <CAFEAcA-PB-tPvdXc6ZMMhanN0fPi9uvGQ=XtM0h2+uxt-JnrSg@mail.gmail.com>
 <awXafWB2p8VuG_Qh@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <CAFEAcA8-UQPdJ4na2EXfFff+Nw547nYVDfQcK-pjLr6ykW=ThQ@mail.gmail.com>
 <0e0f553c-6741-4808-a138-bda1d327cba1@linaro.org>
 <awcFy1y-_KEvnMgn@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <feef22ce-c7a0-446b-ad3f-622845bd69ac@linaro.org>
 <aymvhPhc1yZW6u1g@zhexu-thinkpadt14gen5.rmtcaon.csb>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <aymvhPhc1yZW6u1g@zhexu-thinkpadt14gen5.rmtcaon.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 10:00, Peter Xu wrote:
> On Sat, Dec 12, 2026 at 09:35:42AM +1100, Richard Henderson wrote:
>> On 11/26/26 02:59, Peter Xu wrote:
>>> Hi, Richard, please see the other email I sent almost the same time of
>>> yours:
>>>
>>> https://lore.kernel.org/all/awYEDAgvEbeVtrAW@zhexu-thinkpadt14gen5.rmtcaon.csb/
>>>
>>> IIUC at least in current master, ram_device is not IO anymore.
>>>
>>> Functional-wise, I don't yet see how the current code will change function
>>> if we switch to using memory_region_init_ram() for the region "sram-as-io"
>>> in for atmega_realize(), when mc->io_size < TARGET_PAGE_SIZE.
>>>
>>> It should, afaiu, only set ram_device=true, but at least now it doesn't
>>> really mean it's IO.  I also didn't see TCG has special handling of
>>> ram_device=true.
>>
>> IIRC it's the physmem subsystem and how it expects to handle stuff smaller
>> than a page.  RAM is supposed to be in page quantities; devices can get
>> packed into subpages.  So to have RAM on the same page as other I/O, you
>> have to have ram pretend to be a device.
>>
>> Feel free to experiment with this and correct me if stuff has changed.
> 
> I applied this patch:
> 
> ====8<====
> diff --git a/hw/avr/atmega.c b/hw/avr/atmega.c
> index 280f613af3..45620a16a4 100644
> --- a/hw/avr/atmega.c
> +++ b/hw/avr/atmega.c
> @@ -258,13 +258,11 @@ static void atmega_realize(DeviceState *dev, Error **errp)
>                                       OFFSET_DATA + mc->io_size, &s->sram);
>       } else {
>           int sram_io_size = TARGET_PAGE_SIZE - mc->io_size;
> -        void *sram_io_mem = g_malloc0(sram_io_size);
> 
> -        memory_region_init_ram_device_ptr(&s->sram_io, OBJECT(dev), "sram-as-io",
> -                                          sram_io_size, sram_io_mem);
> +        memory_region_init_ram(&s->sram_io, OBJECT(dev), "sram-as-io",
> +                               sram_io_size, &error_abort);
>           memory_region_add_subregion(get_system_memory(),
>                                       OFFSET_DATA + mc->io_size, &s->sram_io);
> -        vmstate_register_ram(&s->sram_io, dev);
> 
>           memory_region_init_ram(&s->sram, OBJECT(dev), "sram",
>                                  mc->sram_size - sram_io_size, &error_abort);
> ====8<====
> 
> Then I kicked off a uno machine with:
> 
> $ ./qemu-system-avr -M uno -bios ~/images/avr-uno.elf -serial stdio
> VNC server running on ::1:5900
> Program started!
> LED Blink
> LED Blink
> LED Blink
> LED Blink
> LED Blink
> LED Blink
> 
> So I didn't hit any issue.  The image used here is fetched the same from
> test_uno.py in our functional test:
> 
> https://github.com/RahulRNandan/LED_Blink_AVR/raw/c6d602cbb974a193/build/main.elf
> 
> However I do not know how to reproduce the issue you were working with on
> commit 9f99, because I tried reverting 9f99 and it at least also runs..
Thanks for investigating.

It's possible that the thing I was trying to work around is older than 
that.  I've an idea that patch set sat around for a while before it 
managed to land.

I'd be delighted if every reference to "ram device" disappeared, since 
it no longer seems to be a thing.


r~

