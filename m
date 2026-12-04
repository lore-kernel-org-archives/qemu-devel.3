Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC6E606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g5Fr5JL8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GJNeMtBF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZUvh-0004qK-TH; Fri, 04 Dec 2026 10:10:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZUvf-0004po-Qk
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:10:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZUve-0003wV-7T
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:10:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796397029;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=hsmViJTYDLLHSFznLu1kfn17RtVUwk+CCbQeJRrv9z8=;
 b=g5Fr5JL8hCxWfMwoYlAs7APT1lzRjn4T6bze/OwRsj4a8faF6uerSO5zs320shY457S6u1
 u8iwS9V9vjqRIGy14wxStB1TcVxy8L5bNfQFzNbhEIipH71chE9isDIwld5U6MTnDlRWlA
 fDgQqTW8NAH1L+L8HNPrLKSZAk0iYcg=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-271-0W3dud8gOrin2yZ437F1cA-1; Fri, 4 Dec 2026 15:10:27 +0000
X-MC-Unique: 0W3dud8gOrin2yZ437F1cA-1
X-Mimecast-MFC-AGG-ID: 0W3dud8gOrin2yZ437F1cA_1796397026
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4a204f135ffso6403345e9.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796397026; x=1797001826; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hsmViJTYDLLHSFznLu1kfn17RtVUwk+CCbQeJRrv9z8=;
 b=GJNeMtBF5sDK7fRzywvroTjEYf884CtuXjdtzXA7jaQbbUck+Ebu2jdB0fIziRrdSR
 ae0v5C9zvta3XEMNUnDrcWAL7TQpOdX638t4ie2VzGzkJQeeeZNNeAuVficWHuAMX1Cn
 FV0DC6HFjuFAQ+fbpyo7w8nOGR+88QNzkCFQnrtaaMmi2vytoSbJuDZEih3bceP/QFlG
 pahiF9vxj5zUVLJlG7LL8gt8bJ5EYQiKkx/Aaks8RaXwCwD7w11vHu/q3k30iQ0rHtwU
 +T+MQuUG5BhccDsQy2g+L+2sSvCSy4up6MufSFux6+GVhXKaF8Uj9qolEPt5roLeWyRg
 /IlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796397026; x=1797001826;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hsmViJTYDLLHSFznLu1kfn17RtVUwk+CCbQeJRrv9z8=;
 b=Mng1fGh/ZBgclNbkXi2tM//IpGBBqCeCZ/2v2pHlZAcxMdJ5S58ff+f+R3iPr1YQFU
 Y3Rmpd5o7dnLvmy/pWvpxVDkvWUIL8Ur5kN0eaPYW8hUR1Oo56tk20lSyqs3/fxGrSpH
 skcKRkqfQ8rgvFUSdhfY69aFVgeie2XOYWLoK2O6yLRjo2Rggo9+4B3vao3HRXMqoWDo
 D86sLdpK9kxzHFitTjtLvSJdifqirUnN7B1xA2hUJRBTwxRoY8TK4ATqUEDrwCHMiqFI
 uSTUyhKAi2m7KrpGX97z9TWwq/uASzQLB9/Fk2jJ7vCsNIuwigik8NI6dyFgPPf4fR1g
 Xn4w==
X-Gm-Message-State: APuU4Z8mfTvbr1w1hA37Kq7RzItkgBQtKgj5kgCDPXKyM8e+LwzvELGk
 3ucEPb2AzzTg/2yFPCfR4Ock3XpAtShHuyQK3MOx1OHN6ieDDFYsqK3Cf6hPf71FoJKrCFSHksx
 dZrDly/IY19Aon6sGxUQyAWTXsgUHxH6tOD2oPQoWxjwjM5DS5jSEOW8Z
X-Gm-Gg: AZFdTZepKRYFrMuzEHf+kXeLdoA7PuDdllpPD8fIxTERrEc+OvCFZ4hVUU9mfZv3i3V
 rowQDBBQhHRJT16Yb9JoT8mtWSGWCVD+XRcs/16WnGF6BDlxeCWdryVJl+7HldBjKVAWDocHwS/
 bl3f+MAlVg1D1WoLdSABWGVUosSpBo67o5kCf8Cxi/1aIPOm/WMOPsfD6T/glO3m68827hOwrm8
 zGpoXbTubJcyhkFQ1Ar8keKvTsWveATu9lUtWVn70aBF/rZykAjc7zjwgBBpwTIGoRVCugBEtXh
 muJh6Fjmn4FBqiM6sD6io1twI56ahG69j9KCeoh+p9c0oFtx4OaabksNnbWbEXvtGfABXIPPvG3
 VCL9MUpF7Nhtk5pB6LdDQle16vZRp0Vp3stsagI+lnlA=
X-Received: by 2002:a05:600c:3ac5:b0:4a1:9078:911 with SMTP id
 5b1f17b1804b1-4bbeb8f765amr41634065e9.31.1796397026061; 
 Fri, 04 Dec 2026 07:10:26 -0800 (PST)
X-Received: by 2002:a05:600c:3ac5:b0:4a1:9078:911 with SMTP id
 5b1f17b1804b1-4bbeb8f765amr41633495e9.31.1796397025687; 
 Fri, 04 Dec 2026 07:10:25 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00df154sm175479435e9.14.2026.12.04.07.10.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 07:10:25 -0800 (PST)
Message-ID: <1a840877-0021-4104-997b-ea030236d72b@redhat.com>
Date: Fri, 4 Dec 2026 16:10:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] util/qemu-timer: Add optional reentrancy guard to the
 timer API
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Jason Wang <jasowangio@gmail.com>,
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-3-peter.maydell@linaro.org>
 <41a54b6c-495d-4778-8490-751809f19bf4@redhat.com>
 <CAFEAcA-xLe0Wd+ub94Y5LhiytTSvY1yvwKFpWJ9D=i7OfNoEpA@mail.gmail.com>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <CAFEAcA-xLe0Wd+ub94Y5LhiytTSvY1yvwKFpWJ9D=i7OfNoEpA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 04.12.26 um 16:05 schrieb Peter Maydell:
> On Fri, 4 Dec 2026 at 15:00, Thomas Huth <thuth@redhat.com> wrote:
>>
>> Am 04.12.26 um 14:19 schrieb Peter Maydell:
>>>
>>> +static void timer_run_callback(QEMUTimerCB *cb, void *opaque,
>>> +                               MemReentrancyGuard *reentrancy_guard)
>>
>> Would it make sense to pass one single "QEMUTimer *" as parameter to this
>> function instead of the three parameters? I think all callers should have
>> the "QEMUTimer *", so IMHO this would be nicer.
> 
> We can't do that, for the same reason that timerlist_run_timers()
> has to copy various fields out of the QEMUTimer* ts that it has
> into local variables rather than using them in-place -- this
> function runs with the timer list mutex unlocked, and both other
> code and the callback itself can modify the timer list and
> potentially delete the timer.
Ah, all right, thanks for the explanation, then the patch is indeed fine as 
it is!

  Thomas


