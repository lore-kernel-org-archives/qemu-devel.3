Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566D9606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CQh6HbMz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Jj/bz6s8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlXG-00027X-Ms; Wed, 16 Dec 2026 04:42:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdlXE-00024Z-5O
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:42:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdlXC-0002U3-M5
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:42:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797414173;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=cXwaTgW9qFMLlg02n6hT9EjMrr7//aBhxg39m7kzWvA=;
 b=CQh6HbMz6wefqvOC7fppPLnwl8Z93JvWbfeIHMfFTRmuaNN5qh1gX9N2U6sPt30t0RvzOU
 2Ha8i2YxQvHgsUpDEOJOqZDbwAd5GAp/hseKiP7eKGWmTl7s9rSkaTT6UIr8inAfvEwJSM
 GzsfwgDYYUitCe2UP4Mu3oZk6BJDZ1U=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-627-xARBf_kxOxiAsN4dM54DLg-1; Wed, 16 Dec 2026 09:42:52 +0000
X-MC-Unique: xARBf_kxOxiAsN4dM54DLg-1
X-Mimecast-MFC-AGG-ID: xARBf_kxOxiAsN4dM54DLg_1797414171
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4bc1e510632so14696175e9.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 01:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797414171; x=1798018971; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cXwaTgW9qFMLlg02n6hT9EjMrr7//aBhxg39m7kzWvA=;
 b=Jj/bz6s8tnfJlvBmW3Wq+3eQy3tHTJKJEi+65bor5TO6N5Af17KgHptY9GzZN0PVIb
 Bsi1Ex6s9F9SoZ3vl+uWQX5vLVKNIHnbmXKIfUT+fseZRZmXNIvC1mDyx4O11CkC94Ub
 ndWRNrCAWdhYvyl0jJfqoyRvsC4cSuuOa1kU4YgFhKHq6cgCq5/BPlZbRKv9TvoQ483h
 Nl39KJbypKpPrwRFBUoV/wCJOPOhjkuJVAL5h8BAaKauPEnGGF6x7b9M328kOSkixpsI
 CaaJYJokTnjBbSIYLnNuR3iptUivluj4hRvkOjfqK5iUCmwuvB/Ba0+SosHmur1OhEEo
 mB0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414171; x=1798018971;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cXwaTgW9qFMLlg02n6hT9EjMrr7//aBhxg39m7kzWvA=;
 b=dS+5ds/nk2HsZQBz11mdy2zFb45KKZqCmrzUiuESQuKvyFckeaL/zGA7O32XLWhCbV
 kA+ldBC0faDbMC4Db9DfYgLvwOVMX332FO3fLJiWn5xJBfQDbALcw80qwk5O6LSALrgT
 nD9OPJzazHw2D1d8Twum7Wk2MHuAVeJEg0L9Bpbf0kvA1ZvkZtXdoxM1L1adJvgqyceZ
 LmPEIdxRjirQEbLBvrnecIP334uiuinncSuorhkoODm285PWDp/8u2T843U840RN2VVW
 WpgjqlQBXW5IOEzh5Y4dPgUCbjYROwuWU3r/jByFobXofmymjJcmGQ76kgYRRjq1tIkK
 Plcg==
X-Gm-Message-State: AB4q+uHm0qbg1fDWw4G9Eimh0gFtzVUFF5WceYwo1I9kqGkUmc2UIEv4
 p4E69yPVLSjmk0r0GJatpo0S4NpHdafHSFqRMKIJSgEBxXgYQVzTrHsngBP2V3FimmjVJCg/kW8
 KQ5ffcKLy3R52zNYU/fE9Lox/AeS+5MOKGFyrN/eFYJIOTjxicVb9XFAgVt+g+cJwsQhmnMqTnx
 /aUilLk/ZKXmGwBhUNItP2Ys6hbMGBSErI9A==
X-Gm-Gg: AZFdTZeyN0t+sk8ZOS1X2rHYK8itcTxVcc5J9WxH0jvNxM18gVGN6jy8RUlkB6yUfck
 pzujbVLL+eg7DbE5nViSLvXJuzoYify+GJF8F4Pj7U1E2EuFJJlwsF2LJP8hPCDBI9QJdUIFdj3
 YrSEkUn2dBifX9PJox5aqTRSPjzRJbYaZqQVgMgs9Xq8TrVqBqQtZ2uAik1qVr7n9F7PY6++kSr
 cUgkiLsu7fWCR8WYuNAmMXfMPwXHPv1mAaWpCGe6PY4Iynk6HnxKdZi/pprMVuMaiixxWlUMwIV
 /SNrnUgx6L27X8/3N99rjrkssNZQUZ1cEYHHc2G68ujDgaNp44KSXjnk2JhVDnfx/IyFit7tjHW
 NzS0g54X/6UpGq3sq9Y55YyOz9Cb//eIZ4nyE6KyafoEsGG86EeHO3wm01fP2nT7XBQihY8lnvF
 PTRdrErkNRERhRTGqkkh1T5SgG
X-Received: by 2002:a05:600c:1988:b0:4bd:8f32:ac1a with SMTP id
 5b1f17b1804b1-4bd92d18f38mr36829185e9.13.1797414170964; 
 Wed, 16 Dec 2026 01:42:50 -0800 (PST)
X-Received: by 2002:a05:600c:1988:b0:4bd:8f32:ac1a with SMTP id
 5b1f17b1804b1-4bd92d18f38mr36828515e9.13.1797414170383; 
 Wed, 16 Dec 2026 01:42:50 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d?
 ([2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7ec72sm152316755e9.2.2026.12.16.01.42.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 01:42:49 -0800 (PST)
Message-ID: <58de8357-fa5e-4b87-a2a3-648c49e84eed@redhat.com>
Date: Wed, 16 Dec 2026 10:42:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] vfio/pci: fix leaks on realize failure
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214073316.3307800-1-clg@redhat.com>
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
In-Reply-To: <20261214073316.3307800-1-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 08:33, Cédric Le Goater wrote:
> Hello,
> 
> Unparent the BAR/region MemoryRegions in the finalize helpers so they
> are released when realize fails (Mark's patch 2), and make
> vfio_pci_put_device() safe to call twice, which the vfio-user realize
> error path does (patch 1).
> 
> Thanks,
> 
> C.
> 
> Cédric Le Goater (1):
>    vfio/pci: Do cleanup in vfio_pci_put_device()
> 
> Mark Cave-Ayland (1):
>    vfio: fix memory leaks during realize failures
> 
>   hw/vfio/pci.c        | 8 ++++++++
>   hw/vfio/region.c     | 2 ++
>   hw/vfio/trace-events | 1 +
>   3 files changed, 11 insertions(+)
> 

Applied to vfio-next.

Thanks,

C.


