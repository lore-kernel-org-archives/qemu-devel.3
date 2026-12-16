Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB7F606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IcGd8DA9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XK8e9a+0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlon-00031Q-Pw; Wed, 16 Dec 2026 05:01:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdlol-00031D-OX
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:01:03 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdloj-0001iQ-7m
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:01:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797415259;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=HUtQLQsAGYJFsY1YkXJugKH54TNtlF79CNbXvwtZms8=;
 b=IcGd8DA9e0ThpA/wbSQpPkOWq4N1ONJxdDysxvp5jK6/xz52r7jTNG8waA882nhVb3eR2B
 v2mOAMdmVw+418O+/Ih2r0x7sSsjgcW3luY51Kpg8askt93ZqduFLKY8T6U1R8oJneetKg
 Di/d99TMDfi5gNPW8+v2buVvC2gKKr4=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-536-GOOX73XzN3yW_AREdpPX4g-1; Wed, 16 Dec 2026 10:00:57 +0000
X-MC-Unique: GOOX73XzN3yW_AREdpPX4g-1
X-Mimecast-MFC-AGG-ID: GOOX73XzN3yW_AREdpPX4g_1797415256
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-48e0461e040so1264199f8f.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 02:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797415256; x=1798020056; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HUtQLQsAGYJFsY1YkXJugKH54TNtlF79CNbXvwtZms8=;
 b=XK8e9a+0uiHCqhOz5e+HRnpLa4kYmPJ8rdHx7C/9GtzGkAHCjgXHye1BAPuST3sksd
 SVrGGnSTpeZs/AQbE6FURUxe9rA0aeypYjj0Y8af6ZpdaZKPXvKQFfrDUbQJrFTlZuSE
 jth8nlHprFTWMWlv+0uSCcndmZ8aKlSvQu40SRmybUYP1aPZcJCAqkHXiN0bK8ItT03D
 thiiOIzMFSbSSsVKbYZ72kR3b1uteHp7O2eIXFYxkkm5xJBRFIRvElC9CrkoUVg3WdBe
 +tIwRK42lo/44XsEY2CsY7brPlBJH7cZD4D+P3WUpTonrDBOc4rGji9u90wNGnPEPHP7
 sjwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415256; x=1798020056;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HUtQLQsAGYJFsY1YkXJugKH54TNtlF79CNbXvwtZms8=;
 b=npiDNizZdIXJZr7/AXavwFEyygM4l85tH7vclPoPhn3wgRuFiG5jP+xYgRdQZCWAxn
 KfPImss0jZ3n+kEskHV2X7NdGJxQw8DaqEri3rhCqbvXU8r70EJNfi5LyxMEZrbz1Z/Z
 nlR3vVDmLoisXPF6ECRn0cO0V4NqB+I5BJX+AiIDQcb/vhJXOuA37yMMYfTKSusbjXWa
 9HtYYT+R3kYgZvGNJ4WY2f4rrUScwBk7W4RzhD9/neNyV1tAnONsTZkVOKP95tnZ1sLS
 lmARiIl/cV0O904end8fAFuDx/t9rzEdnoD3jmVr+Gqe6OwUftGURP2nfrsR7iD2tThN
 ABpg==
X-Forwarded-Encrypted: i=1;
 AL+hErGzpVPIt2HdSzKUe7DpxCwKYIu7irSXybCJN7CC+JrPVoRLKADoEjnCuYLktXS4RCWk11AkQ7C7DOg8@nongnu.org
X-Gm-Message-State: AB4q+uEaeJEtZ7CUsIsQjVmLn246t2QuWLCw4NiPLEzWfS8C22uOI/PX
 WcvQYqHDr0f8J/S/gnLBOeSMdrBYmZ2RY388zALyYOFfIjrBlUyeqJSxtHMlfUW+0eodrvP49N5
 YfV6u64oiJSFU6uA0Mxs//GBP4qVo2GAb17MrlhxCN+eTKSsV2l2tX4wl
X-Gm-Gg: AZFdTZdwL5P0zIp8td6Q06yHRbGOUIU4wmMq9oegZvuv6e8Ex8FaCBJTIyo3BsPxck2
 mIPQmPLf0MSULohkEPK/w7NjiKBWrZJ+XRn7YD9b9np1CY9MJYyS92qizL14++2e/jbcLe/m1Kf
 W/DQYTwTeo/JGTYJfcTCqHDRLGyD0HKwsGuj7ywsB1Eu+9i1o8JGB9TdiH/pfdwhBMIpQio36bC
 r2+uAQnVeXUrD8m4yQDTDhpTB6LEeKaRnmjD+7S3oouhSLakMBg/JfQRNEc1UXlo9d/wJjuSpfw
 cGW0CAzBOKA9JpirbLAMw5aj77yNzAeFrt2oiEWtvWEM4afz8D61cSXxWC6UhTact3WeLXHdAKu
 yD81WFw0R9CHuItl/BV0ynG2N/gPBGC4RjuvIU3G7eZfYwUCkrf8Hg6s=
X-Received: by 2002:a05:6000:2203:b0:48f:bb92:c5a7 with SMTP id
 ffacd0b85a97d-4ea7ecd2d98mr3530489f8f.9.1797415255337; 
 Wed, 16 Dec 2026 02:00:55 -0800 (PST)
X-Received: by 2002:a05:6000:2203:b0:48f:bb92:c5a7 with SMTP id
 ffacd0b85a97d-4ea7ecd2d98mr3530419f8f.9.1797415254838; 
 Wed, 16 Dec 2026 02:00:54 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c7f25a5sm4818519f8f.45.2026.12.16.02.00.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 02:00:53 -0800 (PST)
Message-ID: <5093da31-eb52-4caa-94b0-23032125dc8b@redhat.com>
Date: Wed, 16 Dec 2026 11:00:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/15] hw/usb/hcd-xhci: Link MemReentrancyGuards
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
 <20261215190627.3850482-16-peter.maydell@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261215190627.3850482-16-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 15.12.26 um 20:06 schrieb Peter Maydell:
> Our XHCI USB controller implementation comes in two parts: an
> XHCIState object which is the actual controller, and a wrapper
> XHCIPciState or XHCISysBusState object which is the PCI or sysbus
> device.
> 
> For the memory reentrancy guards to work correctly, we need to link
> the guard on the inner and outer objects, because the inner object
> owns some of the MemoryRegions but guards on operations like writing
> back into PCIe root port control registers will look at the guard on
> the outer object.
> 
> Since the XHCIState in both cases is directly embedded into the
> outer object's struct, there's no need to unlink the guards on
> unrealize -- the lifetime of the memory containing them must be
> identical.
> 
> This fixes bugs of the "get the device to DMA to its own eject
> or reset register" variety for the hcd-xhci-pci device.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: CVE-2026-132203
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4888
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5108
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
>   hw/usb/hcd-xhci-pci.c    | 11 +++++++++++
>   hw/usb/hcd-xhci-sysbus.c | 11 +++++++++++
>   2 files changed, 22 insertions(+)
Reviewed-by: Thomas Huth <thuth@redhat.com>

