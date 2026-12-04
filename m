Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6621C606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CtrI1oab;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fKFkGNNP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZUdY-0008IE-Cw; Fri, 04 Dec 2026 09:51:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZUdU-0008ER-76
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 09:51:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZUdO-00079o-CQ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 09:51:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796395894;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=iTLOmQ5Byxj0qN3cqltkw8rTWuJY3TqWZA2HycYUmo0=;
 b=CtrI1oab+vpaqnNQTA/VT501VPSiZUw2rNYyL5SZMW+iXeIXe82VBLN+A49HyqEVhX78Yx
 v0cSbRlQtBRLcQXHKsNC1AO0JL3QG//MmdGUXzttQMOkdMEoA5rcX1TyQ8nm7r607rfuw9
 zLdpaNvW2ePR8TKln03DbpESABq80C4=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-74-ZglukE6WMeirucdxyhDGTw-1; Fri, 4 Dec 2026 14:51:33 +0000
X-MC-Unique: ZglukE6WMeirucdxyhDGTw-1
X-Mimecast-MFC-AGG-ID: ZglukE6WMeirucdxyhDGTw_1796395892
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4bcda4c853aso843102f8f.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 06:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796395892; x=1797000692; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iTLOmQ5Byxj0qN3cqltkw8rTWuJY3TqWZA2HycYUmo0=;
 b=fKFkGNNP8NuwSE6rvA+S5NzKWI0TUbG4AZPvbp3PRRTOWg1JQq2EUJe+AxqvpZnXGY
 uAZRawUGLKtweuFQYt5VypDahcVXTrcC9kohSDU48M+4a0c77to6aYuUlXq3buHCHN1+
 /Rd0N1wyYHPV4y9OhsvBSKwvYn8Q3uRfffHqj+cPTM3qyx/iStZ9k4aMfdNpTk2olZUC
 DQ9Yx2nGXMEutmat56yFoSxcqcajKD3u+2r6SUGZavzvpGa4pXVgT8g6No1hPigLVl40
 RXY9U+qFowYHvEh+SdZdj2BrTt6HN8vk3iFSesTPPthG2oHjjK1pwo5GN1NQVSE4MReK
 tXBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796395892; x=1797000692;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iTLOmQ5Byxj0qN3cqltkw8rTWuJY3TqWZA2HycYUmo0=;
 b=wSl4pC1hp8X97TQ7LvLueDMSz9fvFBvPiteLipPRYLU0Tsd0Uo9P5F9FRKHvh9zXx7
 kXMZbG5cVpcJB5zfTqQi/B4u3iyjZPfMhy9Z0sFKSdrBAIX82vVJL9HUnExqsOaKOddw
 0c4ZIet+E2bcEUaeqcYhE39UKt3oIuudelTGPfB7lmE1Asdiu04QCBZfZvWNmuaZfy5Z
 6SptFY502SCuLY9ssFtdTqXsbNbxINrGQqzmrKWfPUP5o7mWz3yArF1aP7LVJfVlmuuX
 CWLior4tu/CqJmi5sY4e2nsrsceUP22WLJyxZb8zVhYrwhOPHRCeMmqqb2prxyGdQ5WD
 ZHbw==
X-Forwarded-Encrypted: i=1;
 AL+hErGSmcOZiRithzyBr1WqWvE8cyrHuOGMVIvn3JjDyCqS0zH+z8qChQozF8lLabUJgkIfc45zdd1+GQnX@nongnu.org
X-Gm-Message-State: AB4q+uHcB2OdaMbo0Qyv5I8iZRELM7JLJsOgUFU7Aui2N4blo+MvYcUb
 hjmjtxgoj02SzIifGbIzW2teKtD4hpwQ5jLjWJ+lXUPY3TpbknbIyRujSE6BrwedN2HAcUws/LF
 wNRImUnzEZd3ZTFut2vQ/9oeg/GtwI1nSdhwKQ/kBannFG2ioxCtxIcrS
X-Gm-Gg: AZFdTZeLIV8uwRN3htxHb227IIGNdl8oIQMtsq1kBkVo38u4I0njPoL6Cym8VTLikWq
 +i53WBphUSHP5sJSvpFrALl4nAPWwax43Rton/bR2CkKZVpGwB47EbVVpd+8O2dt8E+rtUZZ7yY
 PTBknDOH3papxwKy1pQIPN6q2z15inHFMInWhxgy7CAPUnGB3tDGgVmOCBRw3qnfb9A6VKaoz3M
 bqMwTYrIZ7UdApznBdT4c5IbDT7imVvYI1urYc5iBV10Kjec1gRVxfz6jPGRV6aaOJqJ0FaHMMy
 wzfmW5hiWFlE6aQg3IA31fkOELEJX6VifjlIn0aSV5tVvzBJzS2BePgoB6+8bPaXnd6HPq+1lgd
 GIb93KiY0FwubyGkIrUnI3PqjX9SeS+3bIAOIsrzcKk8e
X-Received: by 2002:a05:6000:22c4:b0:49b:b93d:9631 with SMTP id
 ffacd0b85a97d-4d1ec81deecmr5381358f8f.48.1796395891936; 
 Fri, 04 Dec 2026 06:51:31 -0800 (PST)
X-Received: by 2002:a05:6000:22c4:b0:49b:b93d:9631 with SMTP id
 ffacd0b85a97d-4d1ec81deecmr5381324f8f.48.1796395891511; 
 Fri, 04 Dec 2026 06:51:31 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad349sm5415240f8f.16.2026.12.04.06.51.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 06:51:30 -0800 (PST)
Message-ID: <14288448-7a4f-4369-8a1b-1612c100e6d6@redhat.com>
Date: Fri, 4 Dec 2026 15:51:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/6] util/qemu-timer: Make timerlist_run_timers() file
 local
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-2-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261204131946.2175006-2-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 04.12.26 um 14:19 schrieb Peter Maydell:
> The timerlist_run_timers() function is called only from other
> functions in qemu-timer.c, so it doesn't need to be global.  Make it
> file-local instead.
> 
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   include/qemu/timer.h | 10 ----------
>   util/qemu-timer.c    | 10 +++++++++-
>   2 files changed, 9 insertions(+), 11 deletions(-)
> 
> diff --git a/include/qemu/timer.h b/include/qemu/timer.h
> index 9a62ac8cded..8e7c217306b 100644
> --- a/include/qemu/timer.h
> +++ b/include/qemu/timer.h
> @@ -317,16 +317,6 @@ bool timerlist_expired(QEMUTimerList *timer_list);
>    */
>   int64_t timerlist_deadline_ns(QEMUTimerList *timer_list);
>   
> -/**
> - * timerlist_run_timers:
> - * @timer_list: the timer list to use
> - *
> - * Call all expired timers associated with the timer list.
> - *
> - * Returns: true if any timer expired
> - */
> -bool timerlist_run_timers(QEMUTimerList *timer_list);
> -
>   /**
>    * timerlist_notify:
>    * @timer_list: the timer list to use
> diff --git a/util/qemu-timer.c b/util/qemu-timer.c
> index d93a020064f..f7920130854 100644
> --- a/util/qemu-timer.c
> +++ b/util/qemu-timer.c
> @@ -515,7 +515,15 @@ bool timer_expired(const QEMUTimer *timer_head, int64_t current_time)
>       return timer_expired_ns(timer_head, current_time * timer_head->scale);
>   }
>   
> -bool timerlist_run_timers(QEMUTimerList *timer_list)
> +/**
> + * timerlist_run_timers:
> + * @timer_list: the timer list to use
> + *
> + * Call all expired timers associated with the timer list.
> + *
> + * Returns: true if any timer expired
> + */
> +static bool timerlist_run_timers(QEMUTimerList *timer_list)
>   {
>       QEMUTimer *ts;
>       int64_t current_time;

Reviewed-by: Thomas Huth <thuth@redhat.com>

