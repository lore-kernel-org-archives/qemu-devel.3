Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2317606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SAUybIMC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ChBz7hDN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xac2V-0003FG-EX; Mon, 07 Dec 2026 11:58:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xac2P-0003D1-N4
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:58:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xac2N-0003Wv-8s
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:58:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796662683;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=RouGw8+9UT8tJTjSKNcklVE1KXmQf16ZjqOWJilGDSw=;
 b=SAUybIMCiDJNbTJOH3Utvp81sBC7MOm2bO7CxMgrmZhcHMkq1mrM36uwOBIP/jYw3flSmj
 V+ry3iOaJ2JU2kjf/FqQExpI77BlCFZF40EjVEZRxyIEU1HPr6glR7pBvlR15bAxdKbbzY
 rURrJAl8riieXZqn29BOvTA0fDHFxxw=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-651-N0CADDYvMuKyeDlUrTcMaQ-1; Mon, 7 Dec 2026 16:57:59 +0000
X-MC-Unique: N0CADDYvMuKyeDlUrTcMaQ-1
X-Mimecast-MFC-AGG-ID: N0CADDYvMuKyeDlUrTcMaQ_1796662678
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4a35db2d6b3so26586225e9.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 08:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796662678; x=1797267478; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RouGw8+9UT8tJTjSKNcklVE1KXmQf16ZjqOWJilGDSw=;
 b=ChBz7hDN7MUBNBg/9erxDXpZK9qsEorrcOutT/TzwR3K1d0DI4Ajxy0j6e8rlbfj9R
 /biynKRQjuHy+j0jQLuL3FrysZTvqgm61wz5mVDOf7zTqqcHPBTvEPBmjcZX7RvfiF4p
 yZSw7/sAMcpvUWhyS3b1LQK1VsalwN3xX6vny9ECEQoPzZOagYxxh+xkp89uu/379hd6
 UFhtHvyNq+1E9c1iWSlZp97qLl3hbCM0jRCkvwMPyW0W2aoX2GwsPAIYhCv/hDGUUicw
 XvezfHCLRqoY+4tRpYjiWeLtxjj3e0Jk8XCFnF4iibNzOWDwLPg5oXXwVUYQyqDw3+tx
 4M3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662678; x=1797267478;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=RouGw8+9UT8tJTjSKNcklVE1KXmQf16ZjqOWJilGDSw=;
 b=qRzrVW+AwPRzTBVcQVKhvGgu7q33IgtP19TQbaleD0hEqZErgVVNvKiqJjkzAotO92
 8uHA8y36T8qOwe8aKomDslNauTY/QDkasHcba/ChEriDubUE+iOnQohX9T5VmeHCyxBI
 3EWMPlLEUl5bL6Qop4yIjz4bt5PAEAlIVS5mlVgGpRd8Cuw27F/pbZanQij7MvmQGRw1
 7vRu/qqaSbk3qLftFtmwjDdxHebBTdveKL9Eg13WaMPcEJ0xbrCeZSpWNQ3fIasP1R2Y
 wRqXclNFvXz8ijp+3jtD6DcC6XUGxN2DcKPHWVcjLmCp9Pj6q2Qn5f70D71C6F7KzW7h
 8yaw==
X-Forwarded-Encrypted: i=1;
 AL+hErE1eBx5gY4KxJg6ijv4UYoq5ayLq7c36B0KGqw7JE0a7/yC5FruPCJicGXLWeSlGTZBIFjGMTAJpet4@nongnu.org
X-Gm-Message-State: APuU4Z+Anew291EFea6I1dDPL0vXigJpI9M30rWzHwqIY21mjlFA32JD
 0LWVanalPad9PQeVspxPSndbogFjsefWDQ6GxvzKpLYnVKEx59sjPoWJB23VUeDmQa+9HmA+eZV
 SdgSTxnH8KIOd/+ytZUAZqTEL5XHFMjjCv66pY/vomvV+9sRtalhYF59C
X-Gm-Gg: AZFdTZdUmEiL8lnS9QtMEc6X+JeD/Vwwz/gr04ofP2etJxp4cpgpF3p3bw03/vrzZFK
 t/QNMoIHmoCTdgOK9T1dHM19HUYz15qMu3Eo+YWdo+eLTxlGkuqb9WRsUGptI2y6vXNw0SyhQzm
 5lppHRTZ2sJ/aAdPPr7Xl61m+qTqeGR/Bx+N9BFOIJZd+wytUeu8JSOFO+YuMj7UKA3YtAVAj69
 jga4pLHm1ZG1DMErogQPK6iQS4l7hpKIdq4uHLRvw+jDBxCnGnxnUIcZ+XQs+0nhJUd5NaMFv1E
 bXPgkoRjD/yn+G7MR6p7zNzgOgkqPQgaMgcKs+d/ZVDQ+iaNGxdXeoJMDV1PDHV3EP3TOja7qww
 x3ejXdXRiSllZiIaBEsLmjOIisM+rQvYKHck8hezUtI4yi2WBIJgoDhwKyaIh1mcAeFkGot9Ol/
 VAcpXD+qadiGKM
X-Received: by 2002:a05:600c:4712:b0:4a2:1a:a120 with SMTP id
 5b1f17b1804b1-4bbeb8bd512mr222826805e9.6.1796662678469; 
 Mon, 07 Dec 2026 08:57:58 -0800 (PST)
X-Received: by 2002:a05:600c:4712:b0:4a2:1a:a120 with SMTP id
 5b1f17b1804b1-4bbeb8bd512mr222826445e9.6.1796662678046; 
 Mon, 07 Dec 2026 08:57:58 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bec7cesm1661315e9.10.2026.12.07.08.57.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 08:57:57 -0800 (PST)
Message-ID: <dc135db9-d9b1-43f5-bf4f-629762b3a15a@redhat.com>
Date: Mon, 7 Dec 2026 17:57:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v4 1/3] vfio/pci: Convert to Resettable interface
To: "Gustavo A." <gustavogyn@gmail.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <179660504317.2273589.15106838060069064594@gmail.com>
 <179660504317.2273589.32242299346586391@gmail.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 xsFNBFu8o3UBEADP+oJVJaWm5vzZa/iLgpBAuzxSmNYhURZH+guITvSySk30YWfLYGBWQgeo
 8NzNXBY3cH7JX3/a0jzmhDc0U61qFxVgrPqs1PQOjp7yRSFuDAnjtRqNvWkvlnRWLFq4+U5t
 yzYe4SFMjFb6Oc0xkQmaK2flmiJNnnxPttYwKBPd98WfXMmjwAv7QfwW+OL3VlTPADgzkcqj
 53bfZ4VblAQrq6Ctbtu7JuUGAxSIL3XqeQlAwwLTfFGrmpY7MroE7n9Rl+hy/kuIrb/TO8n0
 ZxYXvvhT7OmRKvbYuc5Jze6o7op/bJHlufY+AquYQ4dPxjPPVUT/DLiUYJ3oVBWFYNbzfOrV
 RxEwNuRbycttMiZWxgflsQoHF06q/2l4ttS3zsV4TDZudMq0TbCH/uJFPFsbHUN91qwwaN/+
 gy1j7o6aWMz+Ib3O9dK2M/j/O/Ube95mdCqN4N/uSnDlca3YDEWrV9jO1mUS/ndOkjxa34ia
 70FjwiSQAsyIwqbRO3CGmiOJqDa9qNvd2TJgAaS2WCw/TlBALjVQ7AyoPEoBPj31K74Wc4GS
 Rm+FSch32ei61yFu6ACdZ12i5Edt+To+hkElzjt6db/UgRUeKfzlMB7PodK7o8NBD8outJGS
 tsL2GRX24QvvBuusJdMiLGpNz3uqyqwzC5w0Fd34E6G94806fwARAQABzSJDw6lkcmljIExl
 IEdvYXRlciA8Y2xnQHJlZGhhdC5jb20+wsGRBBMBCAA7FiEEoPZlSPBIlev+awtgUaNDx8/7
 7KEFAmTLlVECGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQUaNDx8/77KG0eg//
 S0zIzTcxkrwJ/9XgdcvVTnXLVF9V4/tZPfB7sCp8rpDCEseU6O0TkOVFoGWM39sEMiQBSvyY
 lHrP7p7E/JYQNNLh441MfaX8RJ5Ul3btluLapm8oHp/vbHKV2IhLcpNCfAqaQKdfk8yazYhh
 EdxTBlzxPcu+78uE5fF4wusmtutK0JG0sAgq0mHFZX7qKG6LIbdLdaQalZ8CCFMKUhLptW71
 xe+aNrn7hScBoOj2kTDRgf9CE7svmjGToJzUxgeh9mIkxAxTu7XU+8lmL28j2L5uNuDOq9vl
 hM30OT+pfHmyPLtLK8+GXfFDxjea5hZLF+2yolE/ATQFt9AmOmXC+YayrcO2ZvdnKExZS1o8
 VUKpZgRnkwMUUReaF/mTauRQGLuS4lDcI4DrARPyLGNbvYlpmJWnGRWCDguQ/LBPpbG7djoy
 k3NlvoeA757c4DgCzggViqLm0Bae320qEc6z9o0X0ePqSU2f7vcuWN49Uhox5kM5L86DzjEQ
 RHXndoJkeL8LmHx8DM+kx4aZt0zVfCHwmKTkSTQoAQakLpLte7tWXIio9ZKhUGPv/eHxXEoS
 0rOOAZ6np1U/xNR82QbF9qr9TrTVI3GtVe7Vxmff+qoSAxJiZQCo5kt0YlWwti2fFI4xvkOi
 V7lyhOA3+/3oRKpZYQ86Frlo61HU3r6d9wzOwU0EW7yjdQEQALyDNNMw/08/fsyWEWjfqVhW
 pOOrX2h+z4q0lOHkjxi/FRIRLfXeZjFfNQNLSoL8j1y2rQOs1j1g+NV3K5hrZYYcMs0xhmrZ
 KXAHjjDx7FW3sG3jcGjFW5Xk4olTrZwFsZVUcP8XZlArLmkAX3UyrrXEWPSBJCXxDIW1hzwp
 bV/nVbo/K9XBptT/wPd+RPiOTIIRptjypGY+S23HYBDND3mtfTz/uY0Jytaio9GETj+fFis6
 TxFjjbZNUxKpwftu/4RimZ7qL+uM1rG1lLWc9SPtFxRQ8uLvLOUFB1AqHixBcx7LIXSKZEFU
 CSLB2AE4wXQkJbApye48qnZ09zc929df5gU6hjgqV9Gk1rIfHxvTsYltA1jWalySEScmr0iS
 YBZjw8Nbd7SxeomAxzBv2l1Fk8fPzR7M616dtb3Z3HLjyvwAwxtfGD7VnvINPbzyibbe9c6g
 LxYCr23c2Ry0UfFXh6UKD83d5ybqnXrEJ5n/t1+TLGCYGzF2erVYGkQrReJe8Mld3iGVldB7
 JhuAU1+d88NS3aBpNF6TbGXqlXGF6Yua6n1cOY2Yb4lO/mDKgjXd3aviqlwVlodC8AwI0Sdu
 jWryzL5/AGEU2sIDQCHuv1QgzmKwhE58d475KdVX/3Vt5I9kTXpvEpfW18TjlFkdHGESM/Jx
 IqVsqvhAJkalABEBAAHCwV8EGAECAAkFAlu8o3UCGwwACgkQUaNDx8/77KEhwg//WqVopd5k
 8hQb9VVdk6RQOCTfo6wHhEqgjbXQGlaxKHoXywEQBi8eULbeMQf5l4+tHJWBxswQ93IHBQjK
 yKyNr4FXseUI5O20XVNYDJZUrhA4yn0e/Af0IX25d94HXQ5sMTWr1qlSK6Zu79lbH3R57w9j
 hQm9emQEp785ui3A5U2Lqp6nWYWXz0eUZ0Tad2zC71Gg9VazU9MXyWn749s0nXbVLcLS0yop
 s302Gf3ZmtgfXTX/W+M25hiVRRKCH88yr6it+OMJBUndQVAA/fE9hYom6t/zqA248j0QAV/p
 LHH3hSirE1mv+7jpQnhMvatrwUpeXrOiEw1nHzWCqOJUZ4SY+HmGFW0YirWV2mYKoaGO2YBU
 wYF7O9TI3GEEgRMBIRT98fHa0NPwtlTktVISl73LpgVscdW8yg9Gc82oe8FzU1uHjU8b10lU
 XOMHpqDDEV9//r4ZhkKZ9C4O+YZcTFu+mvAY3GlqivBNkmYsHYSlFsbxc37E1HpTEaSWsGfA
 HQoPn9qrDJgsgcbBVc1gkUT6hnxShKPp4PlsZVMNjvPAnr5TEBgHkk54HQRhhwcYv1T2QumQ
 izDiU6iOrUzBThaMhZO3i927SG2DwWDVzZltKrCMD1aMPvb3NU8FOYRhNmIFR3fcalYr+9gD
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <179660504317.2273589.32242299346586391@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 01:57, Gustavo A. wrote:
> From: "Gustavo A." <gustavogyn@gmail.com>
> 
> Replaced the deprecated device_class_set_legacy_reset() on vfio-pci
> with ResettableClass's phases.hold.
> 
> TYPE_VFIO_PCI_DEVICE and TYPE_PCI_DEVICE don't have parent reset
> handlers to chain to, and switching to ResettableClass lets a
> following patch add a phases.exit hook.
> 
> Signed-off-by: Gustavo A. <gustavogyn@gmail.com>
> ---
>   hw/vfio/pci.c | 8 +++++---
>   1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index cb7cc01..a4c0b77 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -29,6 +29,7 @@
>   #include "hw/pci/pci_bridge.h"
>   #include "hw/core/qdev-properties.h"
>   #include "hw/core/qdev-properties-system.h"
> +#include "hw/core/resettable.h"
>   #include "hw/vfio/vfio-cpr.h"
>   #include "migration/vmstate.h"
>   #include "migration/cpr.h"
> @@ -3769,9 +3770,9 @@ static void vfio_exitfn(PCIDevice *pdev)
>       }
>   }
>   
> -static void vfio_pci_reset(DeviceState *dev)
> +static void vfio_pci_reset_hold(Object *obj, ResetType type)
>   {
> -    VFIOPCIDevice *vdev = VFIO_PCI_DEVICE(dev);
> +    VFIOPCIDevice *vdev = VFIO_PCI_DEVICE(obj);
>   
>       /* Do not reset the device during qemu_system_reset prior to cpr load */
>       if (cpr_is_incoming()) {
> @@ -3954,8 +3955,9 @@ static void vfio_pci_class_init(ObjectClass *klass, const void *data)
>   {
>       DeviceClass *dc = DEVICE_CLASS(klass);
>       PCIDeviceClass *pdc = PCI_DEVICE_CLASS(klass);
> +    ResettableClass *rc = RESETTABLE_CLASS(klass);
>   
> -    device_class_set_legacy_reset(dc, vfio_pci_reset);
> +    rc->phases.hold = vfio_pci_reset_hold;
>       device_class_set_props(dc, vfio_pci_properties);
>       object_class_property_add_str(klass, "fd", NULL, vfio_pci_set_fd);
>       dc->vmsd = &vfio_cpr_pci_vmstate;

Reviewed-by: Cédric Le Goater <clg@redhat.com>

Thanks,

C.


