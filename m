Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F71606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E1RMfwAZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RSDHUlLu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZVDb-0000W8-IQ; Fri, 04 Dec 2026 10:29:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZVDa-0000Vg-5h
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:29:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZVDY-0005VK-LS
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:29:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796398140;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=wEfLvFway90HqwDE96CLMne4iP4uxP2j7mOUYdwH5Lg=;
 b=E1RMfwAZKAvtElnu22ZbWEv09KDYJJ1ynfA53BSDtjUTKzQIE/D9fY0o7ItAIrS4RwQYEm
 TleMW+daXx9AHWXdSIcx7W34B+yiWdhQTSSItQ22df5Zs8xbKoVb3ETtkrryUdLY2rpxIq
 d27dCxdANr0Ns5Qvz3ragiXhaBs1I/Q=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-441-EO734ZbRMOG_WRwV_onGDQ-1; Fri, 4 Dec 2026 15:28:57 +0000
X-MC-Unique: EO734ZbRMOG_WRwV_onGDQ-1
X-Mimecast-MFC-AGG-ID: EO734ZbRMOG_WRwV_onGDQ_1796398136
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-48fcb657f32so793020f8f.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796398136; x=1797002936; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wEfLvFway90HqwDE96CLMne4iP4uxP2j7mOUYdwH5Lg=;
 b=RSDHUlLue2XK0AgUYEEldf7SDN5eLbePjVDgx9yBLubWIeJp/fkHZyj+IQutjjabKn
 GEG/YBGHhHt2gVVlkx5JKcTbur0/f59TVJhCwZ+oLzneHY4xHrSZKtEVD0WzLVOwMriV
 bQbICi2iD454nTVHLrVovrA6lb/QuU+Mfjr3xiEtkUknVVaakdLE9dGb1EyOKcCj7niq
 Lddo4UPMJ1es4FQkk6sriuVMDaz++/7bGSu27Zcdum+D+XpwH56zw+KpQJfx7zyGSeq+
 7OdVGi/a2ELInQ7u+xEhjsIPvT6T74b1Vs5u9jVDOkWefbZe3BhBeNkjxheO1vQCUJxU
 hVSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796398136; x=1797002936;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wEfLvFway90HqwDE96CLMne4iP4uxP2j7mOUYdwH5Lg=;
 b=1KiIKJEPg08Ad8INpLQIqW/AesMrEreSDhAqHOD5vQWm/FPb5h85OkNPg87CE/oJ0V
 Da3mzAkCOpjAfmnuwhLlAVIRzM8j6GMFTphrCVh/hLMrTD4o3YWc/rf9IP/Wex4Nq+GW
 SXlAf2n6aWB8IB1Rp3YHvyCAFoPN4WuDNhd+90LsvtHZftyJBC6j4uM64Qgq4gUvaLkv
 CDEyg9Pj3IdBcYy4SgVrIPvTml/q6H7hbat81VUZLMCHGAaRviJ0wxMe4imAYJMycdCF
 dejHimgS92z9VRmxvr/gYVbv0jGv7qkUiqTje2E4V9q1nixYcolKnDmBKMD1Li5eiMsH
 KizQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFeijRKxy8UJRO+PNR5KCx9xKdi1b7au1CWTQG1/4bxhrJeBLcdvRV0xlM6k5H1UiXaW5SB456yKkIj@nongnu.org
X-Gm-Message-State: AB4q+uEt+ZqhhGDiyknlAKM1WnCO4S5AUldVIa95KZG7WEsSqmi8kbBV
 tWi1I57AX7V/oHX3mDuzi9EsYLgYJWo73/VN3NUSecqK6Einw13QaBvwRQZGwwNYh+qqT3vGiM7
 sv7MrAwrpB/9r2KX2RzGCthSnnktgNL8aSrq/CnUafIjfnAF7aDhcqFSp
X-Gm-Gg: AZFdTZe4Vp8lCDQH/2FffVFQMaPPpiLIOXjyR4e6Hlav8AMm6VmshWmYY5HLTJF7SfJ
 cXKZ9g4ZuIl/ELaRy8546/unR7JhWtKsQx9rLDOG+XyNa2JWT9rCjT+48PtO/+Y9peMCgY+Wlry
 JH62a3WvyUVe337XESJnV2ZPDKOBAYwHiaqZRGOF7qhznVkwnlQbfh2aMBn2aCWhaPxJgr4V7a0
 hdSic4ob0JCNstvod7yCaglp6UcMAI1uzHeHLu5XpBd2yX9wukNtP0OW+BGeDABxLZo8boo4/qJ
 ypXmtHzbg/dwo4CtEQlaV/hoIC0rXNRUgldqtyYt6kR6G0tpzUB/Yh8VAEyJuOaPpXplktHUfio
 Ole5m9RbbzwOPbLHj2ykVeCP3JpZsK79XkeDcFhMAM1A=
X-Received: by 2002:a05:6000:1889:b0:48c:7386:af18 with SMTP id
 ffacd0b85a97d-4d1e291e2c4mr5575110f8f.8.1796398135093; 
 Fri, 04 Dec 2026 07:28:55 -0800 (PST)
X-Received: by 2002:a05:6000:1889:b0:48c:7386:af18 with SMTP id
 ffacd0b85a97d-4d1e291e2c4mr5575072f8f.8.1796398134707; 
 Fri, 04 Dec 2026 07:28:54 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8a92sm5772633f8f.19.2026.12.04.07.28.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 07:28:54 -0800 (PST)
Message-ID: <f32b1c62-0e82-47d3-add0-75ebea54edc0@redhat.com>
Date: Fri, 4 Dec 2026 16:28:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/6] hw/net/pcnet: Use timer_new_ns_guarded()
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-7-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261204131946.2175006-7-peter.maydell@linaro.org>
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
X-Spam-Status: No, score=-22.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 04.12.26 um 14:19 schrieb Peter Maydell:
> The pcnet device performs DMA from a QEMU timer callback.  To avoid
> the possibility of re-entrancy to the device if the guest arranges
> for this DMA to hit the device's own memory-mapped registers, use
> timer_new_ns_guarded() to enable the reentrancy guard while the timer
> callback is executing.
> 
> Cc: qemu-stable@nongnu.org
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4748
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   hw/net/pcnet.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/net/pcnet.c b/hw/net/pcnet.c
> index 0bd7d4314e7..cdbd5372d87 100644
> --- a/hw/net/pcnet.c
> +++ b/hw/net/pcnet.c
> @@ -1706,7 +1706,9 @@ void pcnet_common_init(DeviceState *dev, PCNetState *s, NetClientInfo *info)
>       int i;
>       uint16_t checksum;
>   
> -    s->poll_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL, pcnet_poll_timer, s);
> +    s->poll_timer = timer_new_ns_guarded(QEMU_CLOCK_VIRTUAL,
> +                                         pcnet_poll_timer, s,
> +                                         &dev->mem_reentrancy_guard);
>   
>       qemu_macaddr_default_if_unset(&s->conf.macaddr);
>       s->nic = qemu_new_nic(info, &s->conf, object_get_typename(OBJECT(dev)),

Reviewed-by: Thomas Huth <thuth@redhat.com>

