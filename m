Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA11606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZGfXc0ab;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jjmc+mZH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZVBU-0008Qo-3j; Fri, 04 Dec 2026 10:26:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZVBS-0008QL-GN
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:26:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZVBP-0008CN-9w
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:26:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796398004;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=vgc6mi6LQ4k8BOX0uhri1+98k6Lago2M8lIXqqWkidk=;
 b=ZGfXc0abvUCtFEDHoGJWubvYyyaGkjSPmeNFWADjuEpiTmzW92Geb6grCJrINR9vTfBzr5
 Ye0LD7cQWRrmWzMDLG8/FrODMDd527pS0h9H1jKm4PCSMZJjSifZe2sXlCrZ/qyiC4wQDu
 4zm/gip1SRIK1g4DQxXm8aCaXefP9vE=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-288-xwa5ahwiPxiQJFWSfsoO7g-1; Fri, 4 Dec 2026 15:26:41 +0000
X-MC-Unique: xwa5ahwiPxiQJFWSfsoO7g-1
X-Mimecast-MFC-AGG-ID: xwa5ahwiPxiQJFWSfsoO7g_1796398001
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a20e41008cso7444575e9.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796398000; x=1797002800; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vgc6mi6LQ4k8BOX0uhri1+98k6Lago2M8lIXqqWkidk=;
 b=jjmc+mZHHB3vPIYlpToATM4hCEx3Ql1jp/y84bXhN02SzfRIQD/+MyedXdz52czXCZ
 fOG50pjqrZesqsjJy+UQyTp75g5DH3ePIGGvcuex7xw198S5o27Vf3CS/hIfdxu9ZUX6
 WEXmYRDNUbowQVTO0Awn01ftBM7v3W9sjRyM6DgqKI9XeOgV8p3D9bR2yJFrVLT+CKwk
 bE8V+1zVeWf6yldAwk2WH8/gPY+NweopyP4WYtQIf6iQa+LUsVDSdBYbYVk3ayrZLJur
 syxSuH7VTKnDA+hedvpqcQ1Wdmhj6pO9E9+bGmkF0rO/vGkXey+od8Y4nSj0rRdI0eFl
 5jzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796398000; x=1797002800;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vgc6mi6LQ4k8BOX0uhri1+98k6Lago2M8lIXqqWkidk=;
 b=lEn3NUUzXYo0S8r96czNgTzxhfa03l1bdEdTBWv/BZk53oyfJehwK5LYqYfVDz2o2R
 gDQCHWCUOEN3eEQ73DY/H2kVxSnGgxs7cSkoQJpS08d6MQ7lMvsy1pnnzW1FnkthhEgH
 d/M7LXncKVWN77Vi4DJ5a4fmgNd5OxRoEuQA18IJeDEJjw+dQdzFOdUzxn4NYFw5wRZw
 ODJVno5aG/jWGdXfvoGXFD7kGQ66U6VMjAWn3J6wsMkPTXtWFI7cUbD/wrucoPPA/GQj
 4MY/9rBfHLFGzlkiVAzHNncHpMfTG5/hiJnUdeqtW4z9yxlWlxFO40EvD6fJ2fcTIUWA
 fyTg==
X-Forwarded-Encrypted: i=1;
 AL+hErFAfCv7ChPh1yKdQCvEO3Z7zqVtZysLaC+zxtPh6rU3Ah6FLHT9f2u0eJdt93rcsQZ8qr/HxFslU/pK@nongnu.org
X-Gm-Message-State: APuU4Z/Qm1H1u8jZU63maAxK2S/9qWkd3QB28HUxTv59VrGA1pLuzPtN
 yz6P7Q9F0NSrsVifThNUVnLvxNibuQT8GPqFbpi0kokq4Vn6smJ5ydroRFIYISpGzWrqZxSs27v
 RPpAx2z+uGvkgVB9M1Qbn3/DMNxP5Jrmjq8/zVT1CpP0ODdFliRWn6oPL
X-Gm-Gg: AZFdTZc1WsF2kHSLCdNRxZmD+ZPLvCPC1EY1FR6jjsmx2/3xYxV7PfHwCQ3k16amCwl
 S0i636tQQePlEwftHOHKIJ2UpfYxySvvKbqP7PCzdqWnAFJCQecHZFKqRdrxBvZaC1HxWD1l6Rk
 E7YPeukC/FDCmnHvxysLjzBY5iEQq+hOJEa7JIfYvovxSQDhLKW+MFFO2O+ej97yH1yupSeVa//
 825pLkV/KLeqAWidpTdrwI6H6soXyYxV7rNAaG8sh/ETZZQH6y5PeD++px7hPc9mn2Au2qr+rPS
 OMsqnPzg+7/efBN1GcmCtQEwRpI+Aa9jMyrI1mfnhhkJ4AAZSVrXd9+Tfqk0MJGSdqg3gCA66x4
 Ix5cp10U0yUD03HRy6JWqF0/R/hdDwg82C+ItIELyevml
X-Received: by 2002:a05:600c:c4a2:b0:4a1:e672:5721 with SMTP id
 5b1f17b1804b1-4bbeb894516mr46824095e9.13.1796398000671; 
 Fri, 04 Dec 2026 07:26:40 -0800 (PST)
X-Received: by 2002:a05:600c:c4a2:b0:4a1:e672:5721 with SMTP id
 5b1f17b1804b1-4bbeb894516mr46823815e9.13.1796398000338; 
 Fri, 04 Dec 2026 07:26:40 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2886f6sm67020155e9.8.2026.12.04.07.26.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 07:26:39 -0800 (PST)
Message-ID: <caf4505f-e9fd-426e-bc2d-112b0bc4807b@redhat.com>
Date: Fri, 4 Dec 2026 16:26:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/6] util/qemu_timer: Add timer_new_ns_guarded()
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-5-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261204131946.2175006-5-peter.maydell@linaro.org>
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 04.12.26 um 14:19 schrieb Peter Maydell:
> Add a timer_new_ns_guarded() function which is the same as
> timer_new_ns() but takes a MemReentrancyGuard.
> 
> There are a lot of different sub-flavours of timer_new() and
> timer_init() wrappers which could have _guarded() versions added;
> rather than adding half a dozen functions which have no callers,
> start with just the one we want for the two devices we plan to make
> use it.

"... to make use *of* it" ? (I'm not a native speaker, though, so I might be 
wrong)

> Cc: qemu-stable@nongnu.org
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   include/qemu/timer.h | 27 +++++++++++++++++++++++++++
>   1 file changed, 27 insertions(+)
> 
> diff --git a/include/qemu/timer.h b/include/qemu/timer.h
> index 1287682de61..85504e2bc53 100644
> --- a/include/qemu/timer.h
> +++ b/include/qemu/timer.h
> @@ -562,6 +562,33 @@ static inline QEMUTimer *timer_new_ns(QEMUClockType type, QEMUTimerCB *cb,
>       return timer_new(type, SCALE_NS, cb, opaque);
>   }
>   
> +/**
> + * timer_new_ns_guarded:
> + * @type: the clock type to associate with the timer
> + * @cb: the callback to call when the timer expires
> + * @opaque: the opaque pointer to pass to the callback
> + * @reentrancy_guard: A guard set when entering @cb to prevent

Should be only "guard" instead of "reentrancy_guard" to match the parameter 
list below.

> + *    device-rentrancy issues

Missing "e" again in "rentrancy".

> + * Create a new timer with nanosecond scale on the default timer list
> + * associated with the clock, and a reentrancy guard.
> + * See timer_new_full for details.
> + *
> + * The timer returned must be freed using timer_free().
> + *
> + * The guard is optional, but if you aren't specifying it then
> + * you can just use timer_new_ns() instead.
> + *
> + * Returns: a pointer to the newly created timer
> + */
> +static inline QEMUTimer *timer_new_ns_guarded(QEMUClockType type,
> +                                              QEMUTimerCB *cb,
> +                                              void *opaque,
> +                                              MemReentrancyGuard *guard)
> +{
> +    return timer_new_full(NULL, type, SCALE_NS, 0, cb, opaque, guard);
> +}
With the doc comment fixed:

Reviewed-by: Thomas Huth <thuth@redhat.com>


