Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85456606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dt2mekR/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HULQ8Kwc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlao-0003uV-3O; Wed, 16 Dec 2026 04:46:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdlal-0003u4-Ih
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:46:35 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdlaj-0006zg-N1
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:46:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797414392;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=qEFOT/jKM/m2qg6SRjgPxZe83m2mpC3j86X5yd1p8Qg=;
 b=Dt2mekR/hmJIEkJa4t3adqhf8Phs43e0PGf78xZdSmGDzcBF3tR3xhS4TBO3zbRPLEvaTR
 7df8egnHdTG9MGTwd3nb/V1Dj6E+DNtlwA2B4pbsDFYp6tx8zvg4LYZVl8QzKSLO+n6dUL
 Qfsf15WzLzhlD9qghdbQN3TI9kSvlIs=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-581-Xlj-d2yjOd26JCtOFAayjg-1; Wed, 16 Dec 2026 09:46:30 +0000
X-MC-Unique: Xlj-d2yjOd26JCtOFAayjg-1
X-Mimecast-MFC-AGG-ID: Xlj-d2yjOd26JCtOFAayjg_1797414390
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4e4c519bb9cso1379168f8f.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 01:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797414390; x=1798019190; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qEFOT/jKM/m2qg6SRjgPxZe83m2mpC3j86X5yd1p8Qg=;
 b=HULQ8Kwc6xZzYcMCBQpz6TR7MSFKT0+NV85C/u6uApm5ENUvUWhvm36MTRmwemEgPm
 M7OwVsQTZSweb4+6uxdNtecsyir7qFxbZQCMENAmQ1kJ1iYLJ0k37rWW0V/MX2hkUzNz
 E5OKXinqBEN0PMmqTtRsIQo3TxT7cLHl60MlDDBbJet1aWNoWfeYYr72PF05hDAyeCo5
 SxlV/NvVPi7tT5MscOq6qyFvayCbqDfOpW+F6giveZJ/ZVFEWJFQV9dHVEH+zmNRWv9Q
 llcCDKaW6M8yjmE4zMgbZpN0ldfWghJ5TsvhyBmo33O7zqQ0mb8Z9f8AC2e9GUj9oWRO
 BzrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414390; x=1798019190;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qEFOT/jKM/m2qg6SRjgPxZe83m2mpC3j86X5yd1p8Qg=;
 b=ZmXSStGN6+eHwsPzOfd4bIXHWs+61P9WB4I8qIpPGuDLegKqjrw45uNg6NJyMg8rZ4
 YYeSptLa3g+AXLGpc0G/c266fhJgPwgYlz8XvHog3KegDHd+lIHxeUihG98ScvKdZ6xL
 1Yb0SYIja9j3DFLNgFngc8SWkV65EC6Ik3gRthaJwIy70m1aEzgs0Rgd7UrRYdrL7/11
 QTX5FNkgH7Bf6xGt2vSn9YAN3KNrGRTpjufMZ6OcL2TTkc0KC9b75cJb9YJHZPae88At
 j20TdXClWJBDL+q+uo6hQKN2qgbqilinLuEn+ngFzrclU17cOmpmWWFsHUvaAE0oEXmD
 Smjw==
X-Forwarded-Encrypted: i=1;
 AL+hErGiQbusjTJvK5fPp9n7CQ6P6TNWCS1hQlJ/aYbdvTLemPw6N0rmlKBsBqNEBWbwMJLcfc8lulKKo/2D@nongnu.org
X-Gm-Message-State: AB4q+uEwKRaiTxrKUZAJZQNSWwV4iF7cn5uLQ17x2q83VpAQ8CksGHSB
 AKWbzfhRFwNTGuxe2cJJdy/BRfDsfzOU+58lbvHejhkFKIQhbyRfBs9TsMz+sxo4KVf760NewWB
 iLrfOyeaIY9ytxI2x8wtSIOqzy5ZN3a2XLIkskVzhSXzymYlzGK8Gt+aQ
X-Gm-Gg: AZFdTZe2gqlPAurHDDzqk5PhNBH3i7ZOoatW7LTmXhvLtU7YonW1DyPzzeYzAoZM/2t
 mjnIBbjK7YBcU9NePO+BvW1xYNZUFYS1uZ62l2BD4eAKi6A39ydfOMsiHbKEyq5ZYChT2wQb2nu
 HQLpIONe7qTLJVnfgjG2y9+5/5t712+KG2cqHl9/McgSfrI6IpdXnru1wMfA2lbu+Jym3I6sk5+
 7WZdWZh49iztoWPqRNUk/HzewwQRmW8GlDzkt3vGRSesmNwskH886oKiprMKm28OU65tk8ptYUu
 9EqOab8PwKPiYRP3IyLR1vkYpVt4LjX8nv15XHE2khAdS+JOiGOKavVY2EsYzWDetE8mrbJIkIl
 7lu/K8Ib6ogxA/Bp/rHo4038UOBvKhPQBLOS3xOH7uN7/Ru7GgXogg4o=
X-Received: by 2002:a05:6000:1786:b0:490:88e5:92d6 with SMTP id
 ffacd0b85a97d-4ea5cea8be3mr4187635f8f.49.1797414389647; 
 Wed, 16 Dec 2026 01:46:29 -0800 (PST)
X-Received: by 2002:a05:6000:1786:b0:490:88e5:92d6 with SMTP id
 ffacd0b85a97d-4ea5cea8be3mr4187596f8f.49.1797414389326; 
 Wed, 16 Dec 2026 01:46:29 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5ccbf3b0sm4396085f8f.58.2026.12.16.01.46.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 01:46:28 -0800 (PST)
Message-ID: <77f45513-2615-4ed0-8ae7-1b27464d6f25@redhat.com>
Date: Wed, 16 Dec 2026 10:46:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/15] hw/core/bus: Implement qbus_engaged_in_io()
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-13-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261215190627.3850482-13-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 15.12.26 um 20:06 schrieb Peter Maydell:
> Implement a new function qbus_engaged_in_io() which returns true if
> any device downstream of this bus currently has its
> MemReentrancyGuard engaged.
> 
> This can be used in e.g.  the PCIe root port controller to forbid
> attempted accesses by devices to their own control registers to
> trigger a hot-unplug or a reset while the device is doing DMA.
> 
> Cc to stable as new function will be required for a bugfix.
> 
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   include/hw/core/qdev.h        | 12 ++++++++++++
>   include/qemu/mem-reentrancy.h | 12 ++++++++++++
>   hw/core/bus.c                 | 15 +++++++++++++++
>   3 files changed, 39 insertions(+)
Reviewed-by: Thomas Huth <thuth@redhat.com>

