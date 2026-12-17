Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82131606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ep7aC8F5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tOQ+8ab7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeIdw-0007Os-12; Thu, 17 Dec 2026 16:04:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xeE4o-0002vG-S3
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:11:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xeE4c-0002rs-Qu
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:11:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797523867;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=einnbraQ8qZXWbdIuDpNIoBgA/Hb5PmM0Ien4G8yrbY=;
 b=ep7aC8F5wfkpyyd/HxHqJFbiFGfrRtiKfNTdP3GpB3T897eL+E83HIHBCEX9lmP9FRZx+6
 zCHqbnvhU+qFXSFwpctPFA5KyGNRnB2rOBZQik/zj8MldsYTmrXzRK3itc5xPgknZ0fj+Z
 xu34aoLBpayyUq96u2/PhBiL+j0e5Lc=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-484-lJO5PkMROquoxIimQnQg_w-1; Thu, 17 Dec 2026 15:39:30 +0000
X-MC-Unique: lJO5PkMROquoxIimQnQg_w-1
X-Mimecast-MFC-AGG-ID: lJO5PkMROquoxIimQnQg_w_1797521970
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4ec1c92a67dso645637f8f.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 07:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797521969; x=1798126769; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=einnbraQ8qZXWbdIuDpNIoBgA/Hb5PmM0Ien4G8yrbY=;
 b=tOQ+8ab7+78NRY+3rdM+0fMDxv3UFa2l7I5OL1XcnAxVJc8X4gvJqz9SCs+4ADm4+3
 8MxJ0pjP3Pzll0FIwxAWmpaWYc9Ce2vxkFt5iC9Bc8vcaYxIuzpNsSV2c+vyjFsHQYaI
 hQ33uamsLuIISkNNeHw2LXotdkwvOirFuwBiGS7SnCkAJaUYU3KiwTv/BaclqHMLNWxR
 ouhjSB1Nhs12mRs5AKKCCScXkCjzCD1AjGByq6D7iqAFjFmtIZ7CYblBUSyqCBrspP9s
 jj5UPYrcXvLHOzz7guD5vkrJf2FK8kHk7XXlxVEsJM3HWU9AG5w9/2z1MeBtwMrc1odx
 UTFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797521969; x=1798126769;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=einnbraQ8qZXWbdIuDpNIoBgA/Hb5PmM0Ien4G8yrbY=;
 b=DnRBJRgux4UNfm3npgXqjJG9iitoMMWRbXiCnKemx4T4OSW+MJ/+man503pJIuUYyO
 jQMFCN7ZvCHahebBArdLfo3MTj/bpPDZgUCFTUsT50ttq1pwz7VUENNnLB/9mT24iolo
 //vIfulhOkhQ1shyFd9QgSCPoUE5ov0s3eAOUmIL6UJHiWm5n5uqOVg0Jth4dFQHdzNC
 9tPv7W8j3YxpjnD8k/yrcylhEbmtyBzWZaNg2GRzEW3WQ2q5s+XjVusfoHEbh5cR4sel
 IfGabtB+Pov65JEVir2HNQ02RokwMFTwQ79QpFeJcQZMPYiW1O6rPUBoPuAg4CCgb9VC
 ECjA==
X-Forwarded-Encrypted: i=1;
 AL+hErGOIagzqO15bW1ZN0twR16wkTeshXfd5nviNEelFemDeQp0Hpju6jQ/bVjOjF+6PoF3NLJiOI7gZyuu@nongnu.org
X-Gm-Message-State: AB4q+uHH8x1yXUOH4GNcy5LGt7Ruguf01ys51OxBLNJCe5/Ruv0n6J5L
 uDs2CtLe8RDxIb3VxaHnpKh1jgxEvVSpvFGSV48EmFTM4l25ppJTN2n9MX9DTsd2OjZVeVUWa67
 Iyetr+8rq8ijETW/+x4FhpgOlWC9RG2tfByYXSEPq796bdNmwIy6hzuth
X-Gm-Gg: AZFdTZcA2lOP1Z8glGhiK0Sj1KxPgueZ+XN94Hx3nvoORdzImOOrxTQqSvp5zMfRtxG
 YedXokoMrvvFlsozUU1wkDxcf9pLjNUn9ata8/2CkBN1jUk320z4s4WqtwyOZNOWW3PoSf/nphH
 FuVo18sBHm77ES6LdPtgecqXkGlQPMjit792nfjlgVpt+b14fbsPMCdGRFneghgIHKI9IfrKURo
 MvN1UKq8nkykZw2CeKsfMax6I+w85J/TbganCWz9hTVwQMMzkJ9aaDM/XPe/71JenZlTNLOpgT5
 zeTBv1Hhrt9pimjHdMnNQAhZzqosyn+vBvtlHUOFuHLLK9D6kEQFQvjDY/Ddgsuh/INHsex360n
 XXmFGuQLeXU46ktfCIM0AvHGXGPhKjk7KVw8uvEKZFT3oiuUTTtfsMILA
X-Received: by 2002:a05:600c:474a:b0:4bd:8c55:bca6 with SMTP id
 5b1f17b1804b1-4bd9df4b05fmr41138445e9.3.1797521969590; 
 Thu, 17 Dec 2026 07:39:29 -0800 (PST)
X-Received: by 2002:a05:600c:474a:b0:4bd:8c55:bca6 with SMTP id
 5b1f17b1804b1-4bd9df4b05fmr41138045e9.3.1797521969236; 
 Thu, 17 Dec 2026 07:39:29 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd999d621csm53808665e9.2.2026.12.17.07.39.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 07:39:28 -0800 (PST)
Message-ID: <d8f750cf-0f27-4438-a281-d7a1ea84a228@redhat.com>
Date: Thu, 17 Dec 2026 16:39:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/4] hw/i386: let -usb create qemu-xhci on new pc and
 q35 machine types
To: Junjie Cao <junjie.cao@linux.dev>, qemu-devel@nongnu.org
Cc: mst@redhat.com, pbonzini@redhat.com, philmd@oss.qualcomm.com,
 zhao1.liu@intel.com, richard.henderson@linaro.org, farosas@suse.de,
 lvivier@redhat.com, pierrick.bouvier@oss.qualcomm.com,
 peter.maydell@linaro.org, kraxel@redhat.com, berrange@redhat.com,
 marcandre.lureau@redhat.com, deller@gmx.de, clg@redhat.com,
 jamin_lin@aspeedtech.com, Tommaso Califano <tcalifano@redhat.com>
References: <20261104131810.2063834-1-junjie.cao@linux.dev>
 <20261104131810.2063834-3-junjie.cao@linux.dev>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20261104131810.2063834-3-junjie.cao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 04.11.26 um 14:18 schrieb Junjie Cao:
> -usb gives the PIIX3 UHCI on pc and the ICH9 EHCI with three UHCI
> companions on q35, so the one-switch way to get USB still picks a
> USB 1.1 or 2.0 controller. libvirt disables machine-created USB
> controllers with usb=off and adds controllers explicitly.
> 
>  From pc-i440fx-12.0 and pc-q35-12.0 on, create qemu-xhci at 1d.0
> instead. On q35 that is where the first UHCI sat, so every other
> device keeps its PCI address. On pc the PIIX3's own USB function is
> out: the i440fx DSDT routes slot 1 INTA to the SCI link and qemu-xhci
> interrupts on INTA, so a guest that does not use MSI gets "PCI INT A:
> no GSI" and never enumerates its devices; the UHCI there uses INTD.
> Slot 1d is free on pc and keeps the two machines alike.
> 
> The device stays optional in Kconfig. A build without it fails -usb
> with a message instead of a fatal "unknown type" error.
> 
> Guests without an xHCI driver (Windows 7 and earlier) need an older
> machine type or an explicit -device piix3-usb-uhci.
> 
> Suggested-by: Peter Maydell <peter.maydell@linaro.org>
> Link: https://lore.kernel.org/qemu-devel/CAFEAcA9b2oeZaZtGkn5YPMKOXWDdZQEvdoBj5mGVh51aKi-BYw@mail.gmail.com/
> Link: https://lore.kernel.org/qemu-devel/agrz1zBDwGc9Bvlo@sirius.home.kraxel.org/
> Signed-off-by: Junjie Cao <junjie.cao@linux.dev>
> ---
>   hw/i386/Kconfig      |  2 ++
>   hw/i386/pc.c         | 18 ++++++++++++++++++
>   hw/i386/pc_piix.c    | 11 ++++++++++-
>   hw/i386/pc_q35.c     | 12 ++++++++++--
>   include/hw/i386/pc.h |  4 ++++
>   5 files changed, 44 insertions(+), 3 deletions(-)
Reviewed-by: Thomas Huth <thuth@redhat.com>


