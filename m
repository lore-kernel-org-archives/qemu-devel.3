Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E70B606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hXxZoofC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bayfxuEL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xac2q-0003ZC-MT; Mon, 07 Dec 2026 11:58:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xac2d-0003Tf-6r
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:58:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xac2a-0003XL-Mz
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:58:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796662696;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=HEZCBa4ZubP2Q2qmUu0hly46XBY36BdwiuX0fs4zJSc=;
 b=hXxZoofC4xaKoc/Qc63/Kph1KEPE8hkiMu5ISjRRABQRrWmsvbw4E3ztUdZ5dwsIwGFjd4
 /PNrfbmRIqCHKhNEdrJdoanOp2aWwIzE4pyVd/X2f5TCTQyARwuEuudcKF8ttWYLU3y1/c
 t/DqikuQcrkXXPswHNtejvPwc6gT300=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-187-bPeHN4esN7mu1NKQvH8j9A-1; Mon, 7 Dec 2026 16:58:14 +0000
X-MC-Unique: bPeHN4esN7mu1NKQvH8j9A-1
X-Mimecast-MFC-AGG-ID: bPeHN4esN7mu1NKQvH8j9A_1796662693
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bb6bbc025aso34225035e9.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 08:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796662693; x=1797267493; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HEZCBa4ZubP2Q2qmUu0hly46XBY36BdwiuX0fs4zJSc=;
 b=bayfxuELfZbWk/F5unOFZgYAmwlcJBxBOueE5z6IahFfg5YQqeYmYi3xvvnMw8a1lf
 WIdGpNRGbmsvrDHhdSyq2FAFjzerXa5cF4oAyXRgpuNKIWA9Lq9boIh51Ozk9HeNags3
 cW8wM2d44bjv7Qet8DHk2lcH52ntUSk3FCi5w8uxVI0R8/tdOUbNgdZLjD8ZcY4LxBXW
 Clci4+3hrMYt7Uoy5l0vBhCcjZ6lRbjzqnw7sDUO4eFE2qVzEoJcR7bKGnPmGKJgjjrI
 P2fy8zZs2iJzwd6mPQf0owsDRpczODqqrQHg4iHoFjwphgm3iV5FsxAPoqo0aQCkL8pG
 +1vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662693; x=1797267493;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HEZCBa4ZubP2Q2qmUu0hly46XBY36BdwiuX0fs4zJSc=;
 b=TIUbdiR6q8B4YzREPNazZGTCdo21JQ2mWJbEnzLY2xQG6ohL79wZOcE9Cfq/OWdJuX
 VfDrLVbP6c5m27MRBsZ6lvIPSq0y2gM3nqlKzzefHjzG6K3w4ZREaQAwayKu6bKuNC0T
 0bfSnCNBRwmepHwIuhDaKLqoZy3ou3wrBmfTruzczuAcKIJOpqbkHU3w7gQ+VckZIHOF
 KPx65MZ5zYjPq0JIuOW97e1+t95wUUjYJZuEQDN9kwFgTxl97a8u5Ewc93bm3/5ShbM8
 7KB4Oj3DWkjZwWAOY7UM5S8mFAIB/VdNsHMbM0/UYER6ltfY1VNZzoUNPqtqNh6qfh6V
 PRdA==
X-Forwarded-Encrypted: i=1;
 AL+hErGsRVJrlY70Cm/KFxrKXHoZInJoqDF75dAewQa+ZBthhHXRqxH/BxEvUJVKKq0L9gjgmgbvnC37Zd/G@nongnu.org
X-Gm-Message-State: APuU4Z8bSb4ZzovGkUhu1PsWFIweJ4GGa3lNKVi/HB6i/4JEqMGYHmHA
 xR3tgPpX4aqCOcoPlWaYx+f8xEFKQ1/hmUZdQOry5fZOaDJsWHSMug8/mqLAo6W+Dt+kc1WJZO7
 ghUmBKZLkwsJRL3lIPA/p0XEDMu9uM9KVNZAfqQcpmERUTi75HBB7yDx4
X-Gm-Gg: AZFdTZcQZF/Pjd2Q+ws+OeDIIpsKQvWUvKJUwNpMIFla7RGCj0X+esxxlp5SULkvXf5
 NcUPaxYYCCjcnZEgi1dPKPThS/AYSDyFg+ieNNjt42VSEEYRmp22aUzBLWiJsGSWL7XCiyxbC3G
 uJBOvt5qoytE9MfTkPSh0cYFKtQFlvCUibtCGDHU1G3E+Fd2qUOjuUyT+saa4oLGaoveLRwxgVc
 Z1ZU9PJIvntnsKfNP8+xeZ5sP1Ca/kh2pq25w5qGV4Rudwe3NuXgRXTJEeiwYSGuKLi59vcLQqx
 LSFIpLK63oYeDvpiv01QK/et0zNJ+vpf6VF7FqW3QxdUV7ypMwzf9vLKO9u2D4MSt6G3XL8R2tg
 sy4UfCs5q0To56EetPChV/wr9JmqEJ8r870RXfJCyioAlXh84X/3XWzqFJmrJlpTseRikPzUl9L
 UcMbiGAVoQkvMp
X-Received: by 2002:a05:600c:3544:b0:4bb:5c5c:8130 with SMTP id
 5b1f17b1804b1-4bbeb8bf416mr226854785e9.5.1796662692834; 
 Mon, 07 Dec 2026 08:58:12 -0800 (PST)
X-Received: by 2002:a05:600c:3544:b0:4bb:5c5c:8130 with SMTP id
 5b1f17b1804b1-4bbeb8bf416mr226854245e9.5.1796662692309; 
 Mon, 07 Dec 2026 08:58:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06b687aesm2361585e9.3.2026.12.07.08.58.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 08:58:11 -0800 (PST)
Message-ID: <dd223f97-77bf-47f7-918b-663ca1f4fa94@redhat.com>
Date: Mon, 7 Dec 2026 17:58:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v4 2/3] vfio/pci: Export raw config-space accessors
To: "Gustavo A." <gustavogyn@gmail.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <179660504317.2273589.15106838060069064594@gmail.com>
 <179660504317.2273589.14858104366397668159@gmail.com>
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
In-Reply-To: <179660504317.2273589.14858104366397668159@gmail.com>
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
> Export vfio_pci_config_space_read() and vfio_pci_config_space_write()
> so hw/vfio/pci-quirks.c can do raw config-space accesses without
> going through guest config emulation.
> 
> Signed-off-by: Gustavo A. <gustavogyn@gmail.com>
> ---
>   hw/vfio/pci.c | 8 ++++----
>   hw/vfio/pci.h | 4 ++++
>   2 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index a4c0b77..2aa6615 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -1142,8 +1142,8 @@ static bool vfio_pci_load_rom(VFIOPCIDevice *vdev, Error **errp)
>   }
>   
>   /* "Raw" read of underlying config space. */
> -static int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
> -                                      uint32_t size, void *data)
> +int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
> +                               uint32_t size, void *data)
>   {
>       return vdev->vbasedev.io_ops->region_read(&vdev->vbasedev,
>                                                 VFIO_PCI_CONFIG_REGION_INDEX,
> @@ -1151,8 +1151,8 @@ static int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
>   }
>   
>   /* "Raw" write of underlying config space. */
> -static int vfio_pci_config_space_write(VFIOPCIDevice *vdev, off_t offset,
> -                                       uint32_t size, void *data)
> +int vfio_pci_config_space_write(VFIOPCIDevice *vdev, off_t offset,
> +                                uint32_t size, void *data)
>   {
>       return vdev->vbasedev.io_ops->region_write(&vdev->vbasedev,
>                                                  VFIO_PCI_CONFIG_REGION_INDEX,
> diff --git a/hw/vfio/pci.h b/hw/vfio/pci.h
> index 7ff52e9..a863696 100644
> --- a/hw/vfio/pci.h
> +++ b/hw/vfio/pci.h
> @@ -230,6 +230,10 @@ uint32_t vfio_pci_read_config(PCIDevice *pdev, uint32_t addr, int len);
>   void vfio_pci_write_config(PCIDevice *pdev,
>                              uint32_t addr, uint32_t val, int len);
>   bool vfio_pci_config_setup(VFIOPCIDevice *vdev, Error **errp);
> +int vfio_pci_config_space_read(VFIOPCIDevice *vdev, off_t offset,
> +                               uint32_t size, void *data);
> +int vfio_pci_config_space_write(VFIOPCIDevice *vdev, off_t offset,
> +                                uint32_t size, void *data);
>   void vfio_pci_config_register_vga(VFIOPCIDevice *vdev);
>   
>   /* ROM */

Reviewed-by: Cédric Le Goater <clg@redhat.com>

Thanks,

C.


