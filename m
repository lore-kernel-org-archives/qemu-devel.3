Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409C1606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NMGeluDy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Pp2DYQCM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5sA-0004aw-6s; Mon, 30 Nov 2026 13:13:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY5s6-0004aL-W9
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:13:03 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY5s5-0004FH-5r
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:13:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796062380;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=DOswI6klxjaFt44stpUxKQJu5G92oZID+TTcW+iXzMA=;
 b=NMGeluDy4hauxQ92ubYZi9qitJ9LkPwxCgGjSAxe6bdnTTTrseKIs8Hi8Nw8XxvKLx8XH8
 aAGqd7rgF7f0mMTS9DTdC80fac0+qqZuPzlbgSig0lDIL9XJEziewvksLL87zDrymWCESs
 oZ+o5k+IXyTIRikCWcfsKUue1zTaMz4=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-341-4tO1L43HOD2DHOJaoHvekA-1; Mon, 30 Nov 2026 18:12:56 +0000
X-MC-Unique: 4tO1L43HOD2DHOJaoHvekA-1
X-Mimecast-MFC-AGG-ID: 4tO1L43HOD2DHOJaoHvekA_1796062375
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-48c6a1d4034so6382453f8f.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796062375; x=1796667175; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DOswI6klxjaFt44stpUxKQJu5G92oZID+TTcW+iXzMA=;
 b=Pp2DYQCMX8xSNNQK2vymIsUsUFVcvwMuY0JeLyEOOj09n9DSKXrsNhyaD1F477nhmg
 oE+zhxJ5dQsZUsK28my3JbD0NgXgs9LJzQYcuAz0s+GNzlbdg1o6NY53H6DgMopQszVh
 ARkuuICYl76O3zASZqPMrkcbO6bTvEC3vbtX29/SZQ+RcgXOrGA53EgNvg0mY8cuTxVv
 f0LUBsNb8Op01gKR4OghvMoVoG7QUI/fF4Z/xXh2Qp7c0b2V9jlkRaj96pf/0aowb343
 o93dJEZgEmh+fNmOherFEyJYATBzm4oV9ZG06dJtBNHwIfLJn/5/k/XKOrTJNtRGs876
 +7uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796062375; x=1796667175;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DOswI6klxjaFt44stpUxKQJu5G92oZID+TTcW+iXzMA=;
 b=AWlnx+gfG/wnFnBNgt+zyHoSAvqZ4Aee08uxUjwchi4tWpoIdO9w067WbN01dZCGiF
 dUqzyGUxEK1AGQcEKCOWWsrEYlVSCt+GBcl7n3/tfWN/TlL5M5wFvPB8NF6YRrjKevVk
 ORf9+ZyB+8Qz9wfTkB4ZU5ckt080GCe1muznAFNsydlmUpAUCSwKsdih60wuzVB+GXsA
 0fjgEGm73+ed9wjey2vH2hX8wtT2knBpOpAOMLIxSAYnlnuAA+mwAVtbhlXsIrsOtG9v
 PO/sAVdqiFdBPq7W2zXXeIX9RXSTy1HNKWoo7MtPZhNLil16Wm/xY1gvxk/JarThaNeb
 BDQw==
X-Forwarded-Encrypted: i=1;
 AL+hErEQlYpOqSYxWqt1x4I59JvMpKzBAS8NSVsq7cEH9GCLlltNYlPJJw+AhaGjMcbK88Niv8HHTwoXlmXV@nongnu.org
X-Gm-Message-State: APuU4Z+BHfntGMr4o0apR7uTHAsChHfl4CY/HhK8wRwv38dXiNsQjceV
 Ev1dm+Thc7s3beyWZjoasWb5WFrXCAtG8CpocqFlVXfBOllRwVuKXhyaiXhK6yPUyPFZyzGmNUq
 rCOPOMxt2Povu5oQ65OBvlddjupQ0/TERGmlmdDedRwNzVhrS3UMXNe/d
X-Gm-Gg: AZFdTZeN9hFK8ZrIdy+ulk38m3bO9EThfA8ad8LmMyyjCUW5+pnYcDgD0nedLMqQp+r
 Ib/Mf1TLt5TpxHcRAsalV2hJ7yQPdK3AlFW3ztk2kK3+TgeQrq7b/EcosxKCKMvNnqWlIOcuR/x
 xB63nX8KSgtjCh5739ZkPwr9NGE5MzXdeoBcfpsMi8r/sSjIXM4e1TIh7xGhdCXWl4ImJGhFfo/
 USN34r3jnDLsifJLt+FGFaaJoA3vUj3MabNyxrBPbo7h0+p92ermOW7rWscYO8+I7qU39SkphC5
 MtYipnaCmqCV0irNyr7HYz74RkkrqvbbsWhgj4kGEJoH0gu90lUl0HPx3FzuOPAe8+KRxWsKMvX
 MTfXsLDXBrAb6EhQaJG354PWYnQtK8l1tatc2dsddkPeexz3UmKnkbbLIYiALvqCOe+cN8/w82H
 AwQZ+PGhPo5SfT6Q==
X-Received: by 2002:a05:600c:154c:b0:4a2:729:f7ce with SMTP id
 5b1f17b1804b1-4bb8881c378mr696902185e9.8.1796062374772; 
 Mon, 30 Nov 2026 10:12:54 -0800 (PST)
X-Received: by 2002:a05:600c:154c:b0:4a2:729:f7ce with SMTP id
 5b1f17b1804b1-4bb8881c378mr696901715e9.8.1796062374328; 
 Mon, 30 Nov 2026 10:12:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c340df4sm75430623f8f.55.2026.11.30.10.12.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 10:12:53 -0800 (PST)
Message-ID: <39ff6279-eb85-416d-affe-ef2680107aea@redhat.com>
Date: Mon, 30 Nov 2026 19:12:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vfio: fix memory leaks during realize failures
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>, alex@shazbot.org,
 qemu-devel@nongnu.org
References: <20261112094802.2904005-1-mark.caveayland@nutanix.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261112094802.2904005-1-mark.caveayland@nutanix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/26 10:46, Mark Cave-Ayland wrote:
> Both VFIOBAR and VFIORegion allocate a new MemoryRegion for use with the owner
> being the vfio-pci device itself. In the normal case where the vfio-pci device
> is finalized, the refcount on these MemoryRegions is decremented as normal
> causing them to be removed.
> 
> Unfortunately this doesn't work if the vfio-pci device realize() function
> itself fails: in this case the vfio-pci device is never finalized leaving
> these MemoryRegions still allocated when the QEMU process terminates.
> 
> Ensure that these MemoryRegions are always removed by manually unparenting
> them in the corresponding vfio_bars_finalize() and vfio_region_finalize()
> functions.
> 
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> ---
>   hw/vfio/pci.c    | 1 +
>   hw/vfio/region.c | 1 +
>   2 files changed, 2 insertions(+)
> 
> [MCA: I found this whilst making changes to vfio-user that tested failure
>   paths in vfio_user_pci_realize(). In this case there were a number of
>   leaked MemoryRegions appearing in the output of a '--cc=clang
>   --cxx=clang++ --enable-ubsan --enable-asan' build.]
> 
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index 0da2e143b8..05cce1e252 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -2062,6 +2062,7 @@ static void vfio_bars_finalize(VFIOPCIDevice *vdev)
>           vfio_region_finalize(&bar->region);
>           if (bar->mr) {
>               assert(bar->size);
> +            object_unparent(OBJECT(bar->mr));
>               g_free(bar->mr);
>               bar->mr = NULL;
>           }
> diff --git a/hw/vfio/region.c b/hw/vfio/region.c
> index 8de26f3d9b..15c8850072 100644
> --- a/hw/vfio/region.c
> +++ b/hw/vfio/region.c
> @@ -523,6 +523,7 @@ void vfio_region_finalize(VFIORegion *region)
>           }
>       }

What about the &region->mmaps[i].mem ? Shouldn't it be unparented too ?

>   
> +    object_unparent(OBJECT(region->mem));
>       g_free(region->mem);

>       g_free(region->mmaps);
>   


I see that vfio_user_pci_realize() and vfio_user_pci_finalize() both
call vfio_pci_put_device(). Can't it be called twice ?

we should harden vfio_pci_put_device() to avoid double frees.

Thanks,

C.




