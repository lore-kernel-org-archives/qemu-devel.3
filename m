Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C012606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bx2A/XSA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc9Df-0007sf-RB; Fri, 11 Dec 2026 17:36:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc9DV-0007sJ-SA
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 17:35:54 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc9DU-0003eO-72
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 17:35:53 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so831112a91.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 14:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797028549; x=1797633349; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=uu8nWWjx/JWaCzLBJZibObFuSKoXvqZ9sDJNJTvjMGw=;
 b=bx2A/XSApMqhqE6mLz7fVeeD8jSLj1YnMtX0tanlAgtnem2+X/sUILzD2Cqunl3lpH
 Xma6sK3AoJaP6zscMmGSGqJWuW6/RyrHNL272lAx6ccVFMRfGL9nspt2L5rXorISZR1r
 aUEJUizQeKopAfpgAKOuN59e+LIzq5FDGOPI6OlkGVhrRVyJPfBcUFcRvE1nMnKgjDHL
 Hmh8PV+woRxPG84ZTW4iXY/I450jbd9uAayomhjMCwDhj9ocx4xATk+3IrcP206A300Z
 nlJHIl+WUO37ep5E9UfsYy2gPiv2tyx4FQ63qnShy8z2QvcjDOJUT4VqeNKqCo2HBcv8
 3HWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797028549; x=1797633349;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uu8nWWjx/JWaCzLBJZibObFuSKoXvqZ9sDJNJTvjMGw=;
 b=RmoIYFpdylDQDouT6I07zDHoT8SbnHInWvVnk6Ny1JtoH+2ucpHT4zKQEKCrqeutMY
 RojCjKDS3A4ozccJ+8t1ZG4ffhiRT8V+zpyDABTwjBNiHyOMpaqzZGECUQcRLAuGIs6t
 vdIS9VxKXNfZ6PA5/vA+zUhI2wtJMbctpNt35vx2Pbod049z20gGj08QlPv+OzmcqEsu
 giIFuFnGIYYIKLbItlANS/n2rhqo2maMvv+ouKRyS2qpTwhWunrSBZ0B/Xug+IcdQrWJ
 R9r2hYRrK8P+rXfsWJUkS9BGm4E7r0PHt5Y7zwhpo7ZA4YZ4bEd1d5AS+wHYtbvBviCb
 nWuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF6gmGAadsklVlN3cL33x1eXsyM789OO2h3lgPKzCjartLREKy4S0rPzskvlEoPlkvW0BF1lI10h3xn@nongnu.org
X-Gm-Message-State: AB4q+uEZB40dffnOsbBe7erdSAwdYSKwoCdZGZk1eXwG5cym6gHNyw9U
 jp7z39umYNzQO9VwtTkslEFhM4COUi/0Ui5evvXYzgvEGTWr+uWae7bKbxge2wgggbM=
X-Gm-Gg: AZFdTZcghDwh+VDL86K53WJQiReDYRYKSeYTdz9QZsCBkdOBAzP0H2jmdCiRr5zCazE
 D+GfS39qL8BiaJwMhDIw7DHr5TfH6XlO2MUKWwCwDyMic5lrqfBUM6HVebqC+tC8tOxyHDUU8xE
 UrPiY8AXM1ubWbo63ysPEBKsGpoi6ITSVSxkmzOuikMPso7UMK1PqO7HPvQpNxsGHB94+/9Kupo
 kugRL7GQZgxc4D4UGyTRagCAw7iftOJV8sUszROGfrNZ/z3CZlcXd5e430QvytTsJT/X1isg47B
 AOxSY9MQybwimC8gH2rbr7RqAbxfQRzeHfsLRud1yt5GtQQxMjuwDeJSUltRCq2NUtbexVAfLQ4
 Jp7Gc2sAbNAc4FSY5rwWIViTNpINU9pKIVwOffZJB6QOxiMDvXAPZ4SwHBLAwNNp5YqcHPvBOcC
 378gCj0KwuojH7Cp7paeJgM4yNhBPkc2/mNoXryZh3P5bdpl7HtIdddQQfX+5S9H8UmKzOaxlPP
 0szcelaUGoNsHEHaHN7SzkZiBS/P/MqSVSvZRRwuP+IHF69bAUuwMOclSFgjb43fjpKXVZAE8sk
 ApYVBh5gtENQ+5XQNxdj94klyS9CYZGnTJ7NnPQcTXCvmSn0UukJJgOl+7GGcAiXdLtBYZWDkSR
 Z1YwDvlp6
X-Received: by 2002:a17:90b:53c3:b0:3b5:29e:11a8 with SMTP id
 98e67ed59e1d1-3b8ba1c5df7mr3350819a91.8.1797028549167; 
 Fri, 11 Dec 2026 14:35:49 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf003da1sm5630086a91.6.2026.12.11.14.35.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 14:35:48 -0800 (PST)
Message-ID: <feef22ce-c7a0-446b-ad3f-622845bd69ac@linaro.org>
Date: Sat, 12 Dec 2026 09:35:42 +1100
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
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <awcFy1y-_KEvnMgn@zhexu-thinkpadt14gen5.rmtcaon.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1029.google.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 02:59, Peter Xu wrote:
> Hi, Richard, please see the other email I sent almost the same time of
> yours:
> 
> https://lore.kernel.org/all/awYEDAgvEbeVtrAW@zhexu-thinkpadt14gen5.rmtcaon.csb/
> 
> IIUC at least in current master, ram_device is not IO anymore.
> 
> Functional-wise, I don't yet see how the current code will change function
> if we switch to using memory_region_init_ram() for the region "sram-as-io"
> in for atmega_realize(), when mc->io_size < TARGET_PAGE_SIZE.
> 
> It should, afaiu, only set ram_device=true, but at least now it doesn't
> really mean it's IO.  I also didn't see TCG has special handling of
> ram_device=true.

IIRC it's the physmem subsystem and how it expects to handle stuff 
smaller than a page.  RAM is supposed to be in page quantities; devices 
can get packed into subpages.  So to have RAM on the same page as other 
I/O, you have to have ram pretend to be a device.

Feel free to experiment with this and correct me if stuff has changed.


r~

