Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E799C606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dCYah/TK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XfSAu3al
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXwJf-0002DR-4Q; Mon, 30 Nov 2026 03:00:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xXwJd-0002D4-3M
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:00:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xXwJZ-0001P9-LV
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:00:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796025644;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=WlwZm+71XJFCGbnJea6sso7o/FC8DEFVPl27Eitx9Fo=;
 b=dCYah/TKVHdHY+q+4IB0MyVicIhHeNz960egi6nqEd/aCF/AVkA1OdVw4QRdHgz3OHaMJY
 iY8d+DRW7k/ObT/aXRCorv/CSjLUgzQQKFHRfqnOuBWOEfYOVScAltbAUze2KmamqiA6JN
 uZMYeQlRM5kVbfjA/xmg7myS0pNV6P8=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-691-fMB4e6PGOXCYBKkcemgvqw-1; Mon, 30 Nov 2026 08:00:42 +0000
X-MC-Unique: fMB4e6PGOXCYBKkcemgvqw-1
X-Mimecast-MFC-AGG-ID: fMB4e6PGOXCYBKkcemgvqw_1796025640
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-5c34cc38174so524363e87.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 00:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796025640; x=1796630440; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WlwZm+71XJFCGbnJea6sso7o/FC8DEFVPl27Eitx9Fo=;
 b=XfSAu3alQfDxUrH6EUitkK388XA+gRorX5C5V1rk33E1Up5NAGRNa+6HZBJUO/tsjj
 NAlgucJIeGN8vn5kWnaTpiBz2XaelXSg2nK9AmyQ0jGfT9B5CzNUDqC0h3WGey+jg7wp
 u4KqHYzqjqo+PSi6yiTUM2pB1g/19qecGR00OleH73Cgev4PCMb8eiSSr16XQ5i1pnh6
 zfddfvaBjxZrfmmdHPxKbcwZooh+d9NTXlFu49hlRChF0Nuvi+cURIUHgJAxfB2wBvp8
 WhjogyI0Ut0nC0OnvmgMEMndV0/ERlza6A6pLCWqDadDzHUCHgwdHjF9QC3Pgzj3jQWR
 XVUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796025640; x=1796630440;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WlwZm+71XJFCGbnJea6sso7o/FC8DEFVPl27Eitx9Fo=;
 b=iPnFFaFiedzMxSyeDt38mIip8Vnco2VI5zW/OdlrEQ/Jumdt1zsoKwDJGLSiV8uko/
 vbEzXUZyV/C5LIyAHL8QdU0UV8AnWsF2IMYvq4jYHLY9z5l2ud7j36Ei7STdHEPXxzb4
 kRKu8imFA/rAepA8MaHwQaOVN4pHvGUSOVJbAj6+W/srwoYYY/BQ8aaT6RSfchW19MqD
 VVnwVI3MRtULIoC4Lxut/5Tj3Ij7ijE/fYagfZqaPiq1PKaQR4jXvoMZcyMR30VSZROv
 h2FuT3r3BISRnvYVi29MTh3VApBv8g3zRAUtHF/awgRD4Q1sO1UiUKSvtYQfKi/TBaDw
 9g5g==
X-Forwarded-Encrypted: i=1;
 AL+hErEXS6l7MYBenL1JcPPixYG0yvezKbv9p/ZjBH/QD0WtdT8vJoytOb/pTuRa/6rGbGeiLIPh9CX1s1LG@nongnu.org
X-Gm-Message-State: APuU4Z8yAzVTncUBviTg3JPkF1avIg62JFx3frBn+HqSoc56XHh6U725
 pQRUoK1Lo4Jy71PKLk506BnAN45I86E+J0qmq0Up504Qx+kOunDEOVxvuEz+MNJ0F2xbdpiGPgj
 XIa/DcNWr8OtB/OGQ+aFA+3Gi7qXCrGo7l9fZYe2XP0vWI6HAdLEpIfb6
X-Gm-Gg: AZFdTZdQX8zCAtcYXvw46jTlf9JnJLeET6ktX+AcM+N1iKyZAg9wmbNRGNcEyBU7MND
 Cnb4iugshi9FdgjITZzG4FWXwpq5QesoCNRYf5qW1Bu+Fm5tBx3FPBn6ySK0L0+iePqSYL+JQKs
 Ek0S3K7DWGHAJgZz7ewjIUHiCFT6B59RXRxTZhw2ghFmLxQOxSUlK32imgYEolPB9XRFYSp1kEV
 Oplqjqmxw7IArp7ogoi1cisGynkCWvURq9aryBbMBa7KasmKCKUYKYEmaiaShc20cyrYidHFJWE
 7e8NjfVEteGkETP3wmB0NEJT9NzyPi1BSA4dlnt7i9v6+7+rPjZXArKc1oSPIkJo1CxLuKp22hu
 RmLEZTJPoMvi1cBrpGKdTY8qT1Z/EyHPN0tNodcScQY7mkhRM3EVAH/DDGx44bU/FL/foMpj+Is
 4Ap5e0yBDZ1pI3ZQ==
X-Received: by 2002:a05:6512:1081:b0:5c1:44ea:cfa6 with SMTP id
 2adb3069b0e04-5c1bc7bcc56mr9686367e87.18.1796025640329; 
 Mon, 30 Nov 2026 00:00:40 -0800 (PST)
X-Received: by 2002:a05:6512:1081:b0:5c1:44ea:cfa6 with SMTP id
 2adb3069b0e04-5c1bc7bcc56mr9686340e87.18.1796025638513; 
 Mon, 30 Nov 2026 00:00:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff6e32sm8063535e87.17.2026.11.30.00.00.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:00:37 -0800 (PST)
Message-ID: <5ed31725-6792-4335-8ef7-4961a03e547b@redhat.com>
Date: Mon, 30 Nov 2026 09:00:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vfio-user: block migration
To: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>,
 John Levon <john.levon@nutanix.com>,
 Thanos Makatos <thanos.makatos@nutanix.com>
Cc: Alex Williamson <alex@shazbot.org>,
 Hugo Komatsu <hugo.komatsu@nutanix.com>, qemu-devel@nongnu.org,
 qemu-stable@nongnu.org
References: <20261127165922.66105-1-kaynak.oguzhan0@gmail.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261127165922.66105-1-kaynak.oguzhan0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 17:59, Oguzhan KAYNAK wrote:
> vfio-user devices lack a migration blocker, so migration can complete
> successfully without transferring device state. The destination VM is
> left with an unconfigured device, for example with its BARs unassigned,
> and -only-migratable does not reject such a device.
> 
> Block migration until vfio-user migration support is implemented. Block
> all migration modes because vfio-user does not support CPR either.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5002
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
> ---
> Discussed in:
> https://lore.kernel.org/qemu-devel/awjCxgCwvDR0vViz@lent/
> 
>   hw/vfio-user/pci.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
> 
> diff --git a/hw/vfio-user/pci.c b/hw/vfio-user/pci.c
> index e3749cdd39..d3ae2c150a 100644
> --- a/hw/vfio-user/pci.c
> +++ b/hw/vfio-user/pci.c
> @@ -11,6 +11,7 @@
>   #include "qapi/qapi-type-infos-sockets.h"
>   #include "qapi-visit-sockets.h"
>   #include "qemu/error-report.h"
> +#include "migration/blocker.h"
>   
>   #include "hw/core/qdev-properties.h"
>   #include "hw/vfio/pci.h"
> @@ -284,6 +285,13 @@ static void vfio_user_pci_realize(PCIDevice *pdev, Error **errp)
>           return;
>       }
>       vbasedev->proxy = proxy;
> +
> +    error_setg(&vbasedev->migration_blocker,
> +               "%s: migration is not supported", vbasedev->name);
> +    if (migrate_add_blocker(&vbasedev->migration_blocker, errp) < 0) {
> +        goto error;
> +    }
> +
>       vfio_user_set_handler(vbasedev, vfio_user_pci_process_req, vdev);
>   
>       if (udev->send_queued) {
> @@ -358,6 +366,7 @@ out_teardown:
>       vfio_pci_teardown_msi(vdev);
>       vfio_pci_bars_exit(vdev);
>   error:
> +    migrate_del_blocker(&vbasedev->migration_blocker);
>       error_prepend(errp, VFIO_MSG_PREFIX, vdev->vbasedev.name);
>       vfio_pci_put_device(vdev);
>   }

Reviewed-by: Cédric Le Goater <clg@redhat.com>

Thanks,

C.


