Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DC1606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 07:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=icJ/eUKB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TX0hO3WB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXwEm-0008Op-Pi; Mon, 30 Nov 2026 02:55:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xXwEe-0008NK-9e
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 02:55:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xXwEb-0000jC-91
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 02:55:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796025335;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=RhQ8jieczZYzKiVWHDbAuF0dbT9OMS1t6vcfPE+fkzc=;
 b=icJ/eUKBq8gs1I0Mukwou2DyUt4PIwRP9EvrS3xpjRmWlKZdmyWdq48ypvP7gI9rCrMcsF
 g72OTDyCZP0Y1pH/WUjZKVASWtzcgl/D6O3qDDjzydzxX4hP/9IFYeWB3k93WSqhb/54Wo
 l0wLuloTlaMrxEcGGtE+MOii7SzIRqM=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-679-jw3bS_OwMFOsXmNQsVuLlw-1; Mon, 30 Nov 2026 07:55:33 +0000
X-MC-Unique: jw3bS_OwMFOsXmNQsVuLlw-1
X-Mimecast-MFC-AGG-ID: jw3bS_OwMFOsXmNQsVuLlw_1796025332
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4a7c864000eso5976709f8f.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 23:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796025332; x=1796630132; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RhQ8jieczZYzKiVWHDbAuF0dbT9OMS1t6vcfPE+fkzc=;
 b=TX0hO3WBp3b4aS5kdBnI8XMp4mB5VgIPYaAZx9MO2PeMtoFyiW5ZthLheBbz3aWVYE
 BjJa0zV/2Pam/2vgnQGO6b6FpBRzIltb8NwPuDQPxC3zZjpOTOT+ZL5F4qoUeF1U5HGr
 rvNm8q18Nh5Y01s4su+0P6JQDaapOn4yF2/ci1Uk2vjDX5OmFm5JlydUNhJOYhU6fnkL
 V4p2T//+QGPRDvO6D2caAB0jGNnG0iHhb3D64ArIqKavu92HvwWjW/k3NsolLvUMYSyg
 jieDW8eaalmo0FBFWjpflRftUO+yf2BFDpluXqBaSIKQws1uwGwttYPnAn/0Kf+XYlVC
 xRdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796025332; x=1796630132;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=RhQ8jieczZYzKiVWHDbAuF0dbT9OMS1t6vcfPE+fkzc=;
 b=afEMN3j30DYvHEfZ1M7XEgTMb6sSfP6Qa2RGb395AUFMVb9L8KQ8+4mQOYeVOznIus
 XMicRoGde6F0AvRKsxfwlIBPUMUnS7ZyhNMKXN5C8MuucUuzIoBce1TkOeaFHBkbCjrm
 KZppyG7EMjlTIaj57LUR58U5ReTQ51KWqxjAaSEDXRJafyGIsAyGKgXhRAU/pMZrpqcU
 26HHagU2Rpqzef6L2w4iQOfKvAX4XX9FDhjA6HefZee1n/xKOkLlBBEJZ0awdFYjic4J
 f/7KdXLsCLnSJySJBKGDWgcoXgso2EHCvwhIoKomE100dpUZqM/6B+TxnY7jFs6BS0Kh
 bXGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH6M/mobRa/zdZqB4IPyb0Mnbqax5MlwHA6awCReDUl4dZlVVtC+rmExKe9e6lk7zQiRr4byzLdCEvf@nongnu.org
X-Gm-Message-State: APuU4Z8UU8/R7oifWKXHJgEfI70TDEbujOwx64FI0FyOFR9/q9KE1ss1
 Jwe6Rb5lhezFeoMi1K37SIN7uKb/Q7EHPzmoPVuhIqKVOCJIh9DGucYzQsThmLLapo0YOKQEOF+
 lwqLOdLM2j93cmTRY+nEV1zk/MCU/6aaLyuyot/4B5ab+I3qpFY0MFhO3
X-Gm-Gg: AZFdTZf10Xur9c/pECqxXznT8cdsLaoT0qWlK4Mi6AfeIzf/4YZC5jX/aT3+vVcOZHG
 A2QjWE2zWda81t5xa0TlrTtxsRnH6VWyh94oz+teQRf3R+aTL3CHvi4pE7JG258GKnSOvLrOP5T
 i0pQl4k1R1uMNNwZZVRa/M4ZrFcLJ5TPpBjJ1odDXvNUIYWVyCX6X9Yyku7hCp4NUIVu5kgWKud
 /kXdqf5q+dm0w9SkqsLpZNa2d47EB4BLpW/DaqTMnX1tcQJaV2QeLXKeuItfvKi0/cPO4oWgt3n
 vuyCLmzlHdoRu7NwD8379bgz9XsVhhHkwHN7rUDNNZrWNSsnGFnWsINRJaxP8jXmBo9QBBYXSij
 zL+mMKQDKJ0j4NQbeVe2fiLA3/k9R68NBuRDiWcPDOjktUo87AGfJ3i4l8UkCfUh6j05BvFVS4s
 Tf88qhIDfC+TeJIQ==
X-Received: by 2002:a05:6000:1865:b0:4b8:75e5:301d with SMTP id
 ffacd0b85a97d-4b875e5306amr40267676f8f.0.1796025332048; 
 Sun, 29 Nov 2026 23:55:32 -0800 (PST)
X-Received: by 2002:a05:6000:1865:b0:4b8:75e5:301d with SMTP id
 ffacd0b85a97d-4b875e5306amr40267635f8f.0.1796025331591; 
 Sun, 29 Nov 2026 23:55:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6ae2dd55sm61457387f8f.30.2026.11.29.23.55.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 29 Nov 2026 23:55:31 -0800 (PST)
Message-ID: <1e1d22a4-2c14-4437-8ea5-5a7318b7c787@redhat.com>
Date: Mon, 30 Nov 2026 08:55:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] hw/vfio: Convert remaining VFIO devices to Resettable
 interface.
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>, Tony Krowiak
 <akrowiak@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>,
 Jason Herne <jjherne@linux.ibm.com>, Cornelia Huck <cohuck@redhat.com>,
 Eric Farman <farman@linux.ibm.com>, Matthew Rosato <mjrosato@linux.ibm.com>,
 qemu-s390x@nongnu.org
References: <20261130-vfio-resettable-v1-0-e98306f1a06a@gmail.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261130-vfio-resettable-v1-0-e98306f1a06a@gmail.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 03:39, Oscar Alejandro Sánchez Lucero wrote:
> This series converts the remaining VFIO device models in hw/vfio/
> (ap, ccw, and pci) from the deprecated device_class_set_legacy_reset()
> to the three-phase ResettableClass interface.
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
> Oscar Alejandro Sánchez Lucero (3):
>        hw/vfio/ap: Convert to Resettable interface
>        hw/vfio/ccw: Convert to Resettable interface
>        hw/vfio/pci: Convert to Resettable interface
> 
>   hw/vfio/ap.c  | 8 +++++---
>   hw/vfio/ccw.c | 8 +++++---
>   hw/vfio/pci.c | 8 +++++---
>   3 files changed, 15 insertions(+), 9 deletions(-)
> ---
> base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
> change-id: 20261130-vfio-resettable-f0d7177a6131
> 
> Best regards,
> --
> Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

This is QEMU 12.0 material.

Reviewed-by: Cédric Le Goater <clg@redhat.com>

Thanks,

C.


