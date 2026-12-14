Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55AE606D190
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a2bEtgoG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HpiIoDRj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd2CK-0002aa-CZ; Mon, 14 Dec 2026 04:18:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xd2CD-0002OA-CX
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 04:18:14 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mst@redhat.com>) id 1xd2CB-0001qx-Pz
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 04:18:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797239891;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=wAStkbgYq4qZwVBPd7b7tJvLjiBHRoBWlgvzwa3HxL4=;
 b=a2bEtgoGj8HZbbX5BcgUPov34oIHlMetvk60Ie4TQk9q+rmz8524IEm8DBn+6u0Ro0pXeW
 79NxiSZ/VPnTZCyzSdwO9VXmbEsk2qVb+c9jl+77Xdaxe9k1+lcvhmwPsm4nC/IMAkECwn
 rHmpxsBYCeC1NBy+1VtfhEbAkWXsoeU=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-500-Vopx5qYoMg6L15Pr_fM2YA-1; Mon, 14 Dec 2026 09:18:08 +0000
X-MC-Unique: Vopx5qYoMg6L15Pr_fM2YA-1
X-Mimecast-MFC-AGG-ID: Vopx5qYoMg6L15Pr_fM2YA_1797239887
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4bd82aa052aso5931755e9.3
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 01:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797239887; x=1797844687; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wAStkbgYq4qZwVBPd7b7tJvLjiBHRoBWlgvzwa3HxL4=;
 b=HpiIoDRjwPSjuYGs8Veij5g1Ddu0ZKKQWXa7SVRDHsWFHdkhGYbZaKySkZnrokleAO
 Lh65anMceRS7ksMLBA0Wp+R9N/dGWGpta59xap36RDRhgQhwQpspVFG7FOS4EzJgyuSK
 YDRIfSXqA5mW700+nm9LhWA6998OBUkI2m9JX/mkE5A437eZ3udGfxDTxw25H4f+AMUN
 EbLirEJB8489HGrFfNZkw5YZR1ghmu24veZu8Am7PGsuKOQmgtaW5U50l9JxwGVbMtwK
 DdUDRlQzHfSCpDHZ/Spfq9SC6mtJy28zgZnGCgg08yEAtOdyjDOheJ/0V2axEEck6X/I
 T05Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797239887; x=1797844687;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wAStkbgYq4qZwVBPd7b7tJvLjiBHRoBWlgvzwa3HxL4=;
 b=EG/eMZ28JOUriMDQjxzFRxsWq4RvMUCn633L57bTYTWRypELMbaKnMvTqTjUxg4F6N
 L7GEaYIJp1odh8pnz9v3/oseIzq+Rr5gSfijyBafm54QeH5PZIc6wvDWitGi9lUXVUAd
 jTDgFsPKfHJathhmHhcge2zcvy7jrhsdQhfvr+bGRJEpW61AiKGI+JaQzY/iWggpVsKa
 JLm8ekHcdMJslXYoqnasfPzGtLACBmNOHquWpPEAl5c+0bxo1lsZ7cffL2uJiwO/GttJ
 cMB8CN40tfI4jpORJO+Y3nIifxcv2JRAm1UCvWsnBm/wFiPtReb2N79czugAKmZTn5YE
 Sp2w==
X-Gm-Message-State: APuU4Z9Cn/rgrKD4h9zm9AKY3RZF5pv68NRglfNdTD6WA+3V0VEvthFB
 OV3xC3naWp6JfYXXQYCYfEPrONQ5rCohqL98QKDMfXqKGYWc7muRv1tSnhdrW99CfbQ9G/hIA4Z
 cVY+cmTBhjNvSA6xnSExnVoRXgq9lKWtfeDwTjM0tTrOx9173sn9DcbTq
X-Gm-Gg: AZFdTZd3e+8BxJAECnHvS9UYGrjBQXnIN21uP6LpftjdTef0xBZJ6UJAkS5TajbX1wu
 wSMm0dcINY9kFMHFem7w2ZLW2EhjEcWPAXYsveESJZ1b02tzY72jEQz8GHsbq6KS0XyyyJGyu6r
 UwSB+S4gZ9jfIIFCcB53IlNAz0uMll2kklzbikoIaiWbLK3rH2zIFULdGP9XaiZpG5h0NUMQsnP
 sH2jOPOYMhD543e38Axng/19sjcSYXYyckiy+/zlX/RL33Gu3PUmTKWasTK/lTxe6KZpbZy1lmZ
 Hqa6V3ZLRLwibVIr9xyUAfUXbRoRi+ztgcTE0t1UWCJaNLxRpCIZ7w5/JxNqLPFIwMtB6YCU1l2
 2beSSeowqlihe8nC0ng4ursMt3Dxk3nDDorTyBnkWzg==
X-Received: by 2002:a05:600c:310f:b0:4bb:5de1:e90f with SMTP id
 5b1f17b1804b1-4bc368b27afmr88886405e9.31.1797239887043; 
 Mon, 14 Dec 2026 01:18:07 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bb:5de1:e90f with SMTP id
 5b1f17b1804b1-4bc368b27afmr88885735e9.31.1797239886375; 
 Mon, 14 Dec 2026 01:18:06 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc29f65e3bsm237780135e9.0.2026.12.14.01.18.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 01:18:05 -0800 (PST)
Date: Mon, 14 Dec 2026 04:18:03 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH] hw/qdev: Fix stack overflow in qdev_get_fw_dev_path()
Message-ID: <20261214041750-mutt-send-email-mst@kernel.org>
References: <20261214091606.48941-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214091606.48941-1-philmd@oss.qualcomm.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mst@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:16:06AM +0100, Philippe Mathieu-Daudé wrote:
> qdev_get_fw_dev_path() formats into a char[128] and sums snprintf()
> return values. Once truncated, the sum exceeds the buffer size, the
> remaining size wraps and the next snprintf() writes past the end.
> Use a GString instead. Paths which fit are unchanged.
> 
> Reproducer, with 9 nested PCI bridges:
> 
>   $ qemu-system-x86_64 -M pc \
>     -nodefaults -display none -S -monitor none \
>     -device pci-bridge,id=br1,chassis_nr=1,addr=3 \
>     -device pci-bridge,id=br2,chassis_nr=2,bus=br1,addr=3 \
>     -device pci-bridge,id=br3,chassis_nr=3,bus=br2,addr=3 \
>     -device pci-bridge,id=br4,chassis_nr=4,bus=br3,addr=3 \
>     -device pci-bridge,id=br5,chassis_nr=5,bus=br4,addr=3 \
>     -device pci-bridge,id=br6,chassis_nr=6,bus=br5,addr=3 \
>     -device pci-bridge,id=br7,chassis_nr=7,bus=br6,addr=3 \
>     -device pci-bridge,id=br8,chassis_nr=8,bus=br7,addr=3 \
>     -device pci-bridge,id=br9,chassis_nr=9,bus=br8,addr=3 \
>     -device e1000,bus=br9,addr=3,bootindex=1
> 
>   ==36994==ERROR: AddressSanitizer: stack-buffer-overflow on address 0x16fdfc2aa
>   WRITE of size 1 at 0x16fdfc2aa thread T0
>       #0 0x108fa9c9c in memcpy+0x29c (libclang_rt.asan_osx_dynamic.dylib:arm64e+0x85c9c)
>       #1 0x198cd0ac8 in __sfvwrite+0x14c (libsystem_c.dylib:arm64e+0x4ac8)
>       #2 0x198cd06ec in __vfprintf+0x2c84 (libsystem_c.dylib:arm64e+0x46ec)
>       #3 0x198cf8c1c in _vsnprintf+0xd0 (libsystem_c.dylib:arm64e+0x2cc1c)
>       #4 0x108f3fc00 in vsnprintf+0x7c (libclang_rt.asan_osx_dynamic.dylib:arm64e+0x1bc00)
>       #5 0x108f40768 in snprintf+0x44 (libclang_rt.asan_osx_dynamic.dylib:arm64e+0x1c768)
>       #6 0x100936630 in qdev_get_fw_dev_path_helper qdev-fw.c:81
>       #7 0x100935fb4 in qdev_get_fw_dev_path qdev-fw.c:91
>       #8 0x101674738 in get_boot_device_path bootdevice.c:215
>       #9 0x101673f8c in get_boot_devices_list bootdevice.c:261
>       #10 0x101045ac0 in fw_cfg_machine_reset fw_cfg.c:975
> 
> Cc: qemu-stable@nongnu.org
> Fixes: 1ca4d09ae0bc ("Add bootindex parameter to net/block/fd device")
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Acked-by: Michael S. Tsirkin <mst@redhat.com>

> ---
>  hw/core/qdev-fw.c | 44 ++++++++++++++++++++------------------------
>  1 file changed, 20 insertions(+), 24 deletions(-)
> 
> diff --git a/hw/core/qdev-fw.c b/hw/core/qdev-fw.c
> index f1489c02dfc8..e6189b1802c0 100644
> --- a/hw/core/qdev-fw.c
> +++ b/hw/core/qdev-fw.c
> @@ -60,37 +60,33 @@ char *qdev_get_own_fw_dev_path_from_handler(BusState *bus, DeviceState *dev)
>      return fw_path_provider_try_get_dev_path(obj, bus, dev);
>  }
>  
> -static int qdev_get_fw_dev_path_helper(DeviceState *dev, char *p, int size)
> +static void qdev_get_fw_dev_path_helper(DeviceState *dev, GString *p)
>  {
> -    int l = 0;
> +    char *d;
>  
> -    if (dev && dev->parent_bus) {
> -        char *d;
> -        l = qdev_get_fw_dev_path_helper(dev->parent_bus->parent, p, size);
> -        d = qdev_get_fw_dev_path_from_handler(dev->parent_bus, dev);
> -        if (!d) {
> -            d = bus_get_fw_dev_path(dev->parent_bus, dev);
> -        }
> -        if (d) {
> -            l += snprintf(p + l, size - l, "%s", d);
> -            g_free(d);
> -        } else {
> -            return l;
> -        }
> +    if (!dev || !dev->parent_bus) {
> +        g_string_append_c(p, '/');
> +        return;
>      }
> -    l += snprintf(p + l , size - l, "/");
> -
> -    return l;
> +    qdev_get_fw_dev_path_helper(dev->parent_bus->parent, p);
> +    d = qdev_get_fw_dev_path_from_handler(dev->parent_bus, dev);
> +    if (!d) {
> +        d = bus_get_fw_dev_path(dev->parent_bus, dev);
> +    }
> +    if (!d) {
> +        return;
> +    }
> +    g_string_append(p, d);
> +    g_free(d);
> +    g_string_append_c(p, '/');
>  }
>  
>  char *qdev_get_fw_dev_path(DeviceState *dev)
>  {
> -    char path[128];
> -    int l;
> +    GString *p = g_string_new(NULL);
>  
> -    l = qdev_get_fw_dev_path_helper(dev, path, 128);
> +    qdev_get_fw_dev_path_helper(dev, p);
> +    g_string_truncate(p, p->len - 1);
>  
> -    path[l - 1] = '\0';
> -
> -    return g_strdup(path);
> +    return g_string_free(p, FALSE);
>  }
> -- 
> 2.55.0

