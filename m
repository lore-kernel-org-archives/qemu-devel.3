Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13056606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ugf0s8aS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SgF1SMlg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlBE-0006nU-0p; Wed, 16 Dec 2026 04:20:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdlBC-0006li-Ga
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:20:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdlBA-0004PO-AC
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:20:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797412807;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=kLgAXdD+MWawFASbLQrBTRuoFg3u/pI0nl5ISvO15qs=;
 b=Ugf0s8aShziN5Y/HK2DBgw3VTz3O8nsRCkgj6GLCQcSx1zgKSaG+yuaKkWhkUQVo9RqJWi
 +BlpCfMUp2QdKt/JnXLuA2QgTh8hdjUG8o+62MjyDj9jwvPK1Erx277tjgGHBVYL/sQz0o
 4wpuf+JC0tc9SynQoiyQX8mnQGC9o5c=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-251-x3BE6-WuMvmxUGhJevocaQ-1; Wed, 16 Dec 2026 09:20:05 +0000
X-MC-Unique: x3BE6-WuMvmxUGhJevocaQ-1
X-Mimecast-MFC-AGG-ID: x3BE6-WuMvmxUGhJevocaQ_1797412804
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-48fbcf023dcso999767f8f.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 01:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797412804; x=1798017604; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kLgAXdD+MWawFASbLQrBTRuoFg3u/pI0nl5ISvO15qs=;
 b=SgF1SMlg4kEF+dunQ0sQU07BItIviQlwPrOonbNIP7fIwJvKSURTygfzWaYogBx4VZ
 wRjUvSatWkIZdOj2OtGKTGWNO8dzb98XHAewB+TrSFNeacPIusIUzR7+nTfwSjsTVfh7
 hkKpbyH3tSYSV7NjcbCDfY+URNbVzhxU5nO5ouAIE8RCtjusrexObWzMVN00OcTrAh4A
 xoiFY3W223d8+cU9risLJYKwxch1R0a/oKaa6YCOcJfu9fWbg1kGUp3nKley2qcYGzH9
 9BMzBjlnQzDi+FaBRYz5p6s+e97aWgqD1xwoVbkykaFP4Wu5OybSdaf1yO9KqitZiS6c
 C2hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797412804; x=1798017604;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kLgAXdD+MWawFASbLQrBTRuoFg3u/pI0nl5ISvO15qs=;
 b=SHdlbZxce7I/juyhlTJy4v571M8vD4BI5BwTT1mLDhN12QoLC6b6h1C/9GwhGJbm1j
 u6C9dgOVU1dOwDO/6QcIzJB4cD3B9x8/ieKBl0dBhzvSTkonF5HH2xZD/ioPj3Uen85V
 yqqqf4GcoOR7kvgw8DPbaMbn2As08ASZ6jZOE2Mx6hiyDrqpK8AR6/19BRSWsjSrd97z
 z84z0GF/494Rh17rVv9wnXfQpo3gS10Luf9bZwPJeamc4BNoFOE8JhTrxF3EnAOyllQd
 Zqv3qoKigfXkHEELEJWQQ88q+guZEgEOn24Ot8gBG8uZlzskcciGV+CMlFYvc5b5AbRL
 +pcw==
X-Forwarded-Encrypted: i=1;
 AL+hErG59CNnhP6+Ax5QNceJT0J6JOcqKYXL5bsK2AD2TyNS20Z/N+2NWEwDk0Aj8ylHpQ4euM0tPlEF228D@nongnu.org
X-Gm-Message-State: AB4q+uEf6SDwKK56IDTazSCXrPZe7UEe/xAlh1k71Cpg4Z6K2WY0w7U0
 xWA4lmFxtJKn8Zsk1Sh/3f6b9DHuqWmJ7n6sq5lS6Cb5eGkJ3hgRfJO3AuHkSr+bpl3QMD5PjdG
 U01Fvfh5GnaOXO5yRlpzNpH/fxb1ttKhyx+UcfggpWTgPfn7QvSUJGGKG
X-Gm-Gg: AZFdTZfkRoyupcA64uGuxUtZ33EDFkwgxnh4C9QXjRDaSk7ibpJBeuoETbax808tmm2
 ctHPkoJqvQF+RCjWHDxeMFj1ydiitqDK0vWDx1Pj24nDyiiQmzgzaeFBMr4i0V+IaptjpGPD8KQ
 h9gMidKHK3z/W4kMRPqk/sPGqmejq5C0yzMxQQVbJJWCdykbTbJc9lf/E1lpwyGFOQZHFxKGhio
 0h0a1AQrCxoWUre8r7j8CXQE3OMy1fhRFsSCYI5Zp4MWGHdlJy/gjrpzZ3UrUS7hDKFnHYW6jCW
 3KSmimk1EoykFXKBoX/i+wviJiP8dwzf3wpInQGAAeS5M8q/0F6s/VLUoICX/DsoKVXTxAMxz/9
 rmpZa3pHLqlYb3V/9IeHSqPEcwtSnnPszGNXANhjZRL3+Q8V+5EbGbaKSF9wx0qGxC2jiuRONv2
 r06WMHNSUxgSryYQU2AcmcuzKS
X-Received: by 2002:a5d:584b:0:b0:4a5:a777:b5df with SMTP id
 ffacd0b85a97d-4ea77f3313bmr2680499f8f.0.1797412804149; 
 Wed, 16 Dec 2026 01:20:04 -0800 (PST)
X-Received: by 2002:a5d:584b:0:b0:4a5:a777:b5df with SMTP id
 ffacd0b85a97d-4ea77f3313bmr2680446f8f.0.1797412803710; 
 Wed, 16 Dec 2026 01:20:03 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d?
 ([2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e616sm5229803f8f.14.2026.12.16.01.20.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 01:20:03 -0800 (PST)
Message-ID: <23e14eb4-91e1-453f-a8ed-c8dc9a6dc9fe@redhat.com>
Date: Wed, 16 Dec 2026 10:20:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] vfio/pci: Do cleanup in vfio_pci_put_device()
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214073316.3307800-1-clg@redhat.com>
 <20261214073316.3307800-2-clg@redhat.com>
 <a5ed5145-3a62-4766-95a1-065e9e53d26c@nutanix.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <a5ed5145-3a62-4766-95a1-065e9e53d26c@nutanix.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 18:29, Mark Cave-Ayland wrote:
> On 14/12/2026 07:33, Cédric Le Goater wrote:
> 
>> vfio-user calls vfio_pci_put_device() twice. Let's make it safe to
>> avoid double frees. Add a trace too.
> 
> Thanks for doing this! I'm slowly catching up with my vfio bits and pieces...
> 
>> Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>
>> Signed-off-by: Cédric Le Goater <clg@redhat.com>
>> ---
>>   hw/vfio/pci.c        | 7 +++++++
>>   hw/vfio/trace-events | 1 +
>>   2 files changed, 8 insertions(+)
>>
>> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
>> index e23085c09cc9..182d875baa71 100644
>> --- a/hw/vfio/pci.c
>> +++ b/hw/vfio/pci.c
>> @@ -427,6 +427,7 @@ static void vfio_bars_finalize(VFIOPCIDevice *vdev)
>>       if (vdev->vga) {
>>           vfio_vga_quirk_finalize(vdev);
>>           g_free(vdev->vga);
>> +        vdev->vga = NULL;
>>       }
>>   }
>> @@ -876,11 +877,16 @@ bool vfio_pci_populate_device(VFIOPCIDevice *vdev, Error **errp)
>>   void vfio_pci_put_device(VFIOPCIDevice *vdev)
>>   {
>> +    VFIODevice *vbasedev = &vdev->vbasedev;
>> +
>> +    trace_vfio_pci_put_device(vbasedev->name);
>>       vfio_display_finalize(vdev);
>>       vfio_bars_finalize(vdev);
>>       vfio_cpr_pci_unregister_device(vdev);
>>       g_free(vdev->emulated_config_bits);
>> +    vdev->emulated_config_bits = NULL;
>>       g_free(vdev->rom);
>> +    vdev->rom = NULL;
>>       /*
>>        * XXX Leaking igd_opregion is not an oversight, we can't remove the
>>        * fw_cfg entry therefore leaking this allocation seems like the safest
>> @@ -893,6 +899,7 @@ void vfio_pci_put_device(VFIOPCIDevice *vdev)
>>       vfio_device_free_name(&vdev->vbasedev);
>>       g_free(vdev->msix);
>> +    vdev->msix = NULL;
>>   }
> 
> Looking at the code it seems as if setting vdev->vga to NULL and vdev->msix to NULL are the main double-free fixes here, and the other NULL changes help ensure we don't re-use stale data?

yes. This is to protect a potential double-call path, which can
happen in a vfio-user realize failure path IIRC. Anyhow, it seems
a safe practice.

Thanks,

C.

> 
>>   void vfio_pci_config_register_vga(VFIOPCIDevice *vdev)
>> diff --git a/hw/vfio/trace-events b/hw/vfio/trace-events
>> index 7c6437399ba5..e014aa9b253b 100644
>> --- a/hw/vfio/trace-events
>> +++ b/hw/vfio/trace-events
>> @@ -50,6 +50,7 @@ vfio_pci_emulated_device_id(const char *name, uint16_t val) "%s 0x%04x"
>>   vfio_pci_emulated_sub_vendor_id(const char *name, uint16_t val) "%s 0x%04x"
>>   vfio_pci_emulated_sub_device_id(const char *name, uint16_t val) "%s 0x%04x"
>>   vfio_pci_emulated_class_code(const char *name, uint32_t val) "%s 0x%06x"
>> +vfio_pci_put_device(const char *name) "(%s)"
>>   # pci-quirks.c
>>   vfio_quirk_rom_in_denylist(const char *name, uint16_t vid, uint16_t did) "%s %04x:%04x"
> 
> 
> ATB,
> 
> Mark.


