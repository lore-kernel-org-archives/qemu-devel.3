Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F1F606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 07:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WY8caPwW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RB/MSlX7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXvsE-0007K1-0M; Mon, 30 Nov 2026 02:32:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xXvs8-0007Jd-Qn
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 02:32:25 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xXvs7-000871-2t
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 02:32:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796023943;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=4/yk98SXNPaw/kDsrhMY13qRn0nDKHVH8fzL6EXnVyI=;
 b=WY8caPwWTFf4jmnelkMmDnWpHmzE4051yNjrZ9T8BXeT8MJdtfhfWhIdnlErFx5ZKH17CZ
 vueWoqrF8eNmNOnd68smAKfYlkzcJpda6IlxrC6ofA1Fp6lceXA5Cs7+XQEorhSQwvTz2r
 V7JcnFLULPt3+fRc8d27HW2dYBFwh8E=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-118-2NTnN7n_Ou2Qv8fDA1w2mw-1; Mon, 30 Nov 2026 07:32:18 +0000
X-MC-Unique: 2NTnN7n_Ou2Qv8fDA1w2mw-1
X-Mimecast-MFC-AGG-ID: 2NTnN7n_Ou2Qv8fDA1w2mw_1796023937
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-48e0461e040so8340804f8f.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 23:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796023937; x=1796628737; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4/yk98SXNPaw/kDsrhMY13qRn0nDKHVH8fzL6EXnVyI=;
 b=RB/MSlX7EV0/QC4faTY2qvKi7/nkm+1psmbAgowuZqo8mrjEYwpkgcY5zGk7ihwaY9
 QISxnZUPl7VfxnSs/CSQQlYOO5Pd4uYnahSYx6mOkhet0foXHcNYxeHC5GnVRG+HaWyj
 /ikUV2o/uvCv7HKiSwE9fd1YOKiBfP7YyJW6XimkNkRpR8x2r/D3mTKDg/JQmvzsy4jE
 K7tnDzlwvnXoyiMYESegkqn+cy+OPLH9YuhdWkVcawynsKab/Dxk2hSTi6qJ1ouSw4wF
 uEOeK/GNXTdxyr+WrnPgs0gcQVdkPPlsoLWny3n0qV72J+GfqO5LPijUkraaM/sDK7Sr
 qTUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796023937; x=1796628737;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4/yk98SXNPaw/kDsrhMY13qRn0nDKHVH8fzL6EXnVyI=;
 b=nVCM/E6ka+vw2k3r/RkHWtonNaUj9ghJjr9Y7vScZIssSp/ovPtC1l8nQXPI+neHRI
 NStNtGUDnfiYYrGIGNR//CYNnaMDVHoiDq2kT6q8TtAVqzyGmTlsw7yp9qDXMmPxwHMw
 Wxkbdt1fxOsctiZT3H7vaFm7gqHU9UU4RRfjp/3EaaWm3WIlFqDaFQDz++cTZ4jde/N1
 d5YmXBRvp+1EhibaB9/XQTCrAouVcwGoRdMoBHATirrWfhgvDG4c4nl3+EQSYgeEmuse
 mRVclxz6v2dvYdexSqemDRUQA+Iog1XTTuAEqqAvYqvd9ZVOJ4eSCoBmKdrU78nD0LfA
 erZw==
X-Gm-Message-State: APuU4Z+2s+2Hh/WmnXZfUCagtCTIgQpuWln+SJ4pFdQuaM7qjL7Q6DDx
 I+sPGs0U5XlD1dVQJYLvncLVQhl9dZke5vNM8skIkIOltDC8+cIIQ7y6p9KLSChpiPN0+A6Oq6F
 2+YzQCnMGjIFZ86uGp9C2JM9RGHH9yRVuoHEi+nKPPC6/RUHYT4ItVLEnXZXf1FwvcZxxwcf+ug
 0DN5m8t37Ks8czgQoGaU5AQLNvpbj+wbHZyg==
X-Gm-Gg: AZFdTZdNKyNp1OIPguECa4aN0nmMIaVCfbX/7VphRCwVNqQ7h60TzZ2R0c30TSSc6UH
 ItSMJBOv1Wa+YIeSFxSjm5nf4+LP2kiKhNCgOnq3bQEYNNSkstXOs15EN60/oLxiAmo8MNg59r3
 CEgAFmK4urWjDFBPg1g3PUlL5/Y+CfkQusqLDJowEszxlywGeunLJ8pBUUVNXtn77XYZ2AEHYwq
 q3XTnz3TN3wmp9G80kfXa6cE2iq6ZyG2NU5zFmBQNLA7kNEhl76VA66MeBogBkDOMeY2d7kq7Kb
 8M+UaiD/b6qeVvUj8spuFRrMIytepHR4+OLehXtJ8sbJpMg43F/YyMb5xZa645inzKjHku5/FD6
 yZXjtLPDlVKPFIz5g+o/A7pCppvdlO8p7fgqhqQtsK417RwRwQZ4prXgeHNIa96xsdd4voPFHHO
 /jieMOK4xWo0e5QA==
X-Received: by 2002:a05:6000:2082:b0:4aa:ba0f:c24 with SMTP id
 ffacd0b85a97d-4abb3956754mr63556554f8f.40.1796023937188; 
 Sun, 29 Nov 2026 23:32:17 -0800 (PST)
X-Received: by 2002:a05:6000:2082:b0:4aa:ba0f:c24 with SMTP id
 ffacd0b85a97d-4abb3956754mr63556520f8f.40.1796023936713; 
 Sun, 29 Nov 2026 23:32:16 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d1bsm64935715f8f.8.2026.11.29.23.32.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 29 Nov 2026 23:32:16 -0800 (PST)
Message-ID: <35061368-a34a-4d40-9ff0-33e01ccf80de@redhat.com>
Date: Mon, 30 Nov 2026 08:32:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vfio/pci: Fix crash when BAR has zero size
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261109121401.973836-1-clg@redhat.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261109121401.973836-1-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/9/26 13:14, Cédric Le Goater wrote:
> When the host kernel fails to assign a BAR (broken BIOS "Above 4G
> Decoding" or ReBAR configuration), the VFIO kernel interface reports
> a zero size. In that case, vfio_region_setup() skips allocating
> region->mem, leaving it NULL.
> 
> Then, vfio_bar_quirk_setup() calls the BAR quirk probes and passes
> a NULL region->mem pointer to memory_region_add_subregion_overlap(),
> causing a segfault in memory_region_update_container_subregions().
> 
> Skip quirk setup in vfio_realize() for zero size regions.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/2732
> Signed-off-by: Cédric Le Goater <clg@redhat.com>
> ---
>   hw/vfio/pci.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> index aa03927bb783..765326b755f4 100644
> --- a/hw/vfio/pci.c
> +++ b/hw/vfio/pci.c
> @@ -1852,7 +1852,9 @@ static void vfio_pci_realize(PCIDevice *pdev, Error **errp)
>       }
>   
>       for (i = 0; i < PCI_ROM_SLOT; i++) {
> -        vfio_bar_quirk_setup(vdev, i);
> +        if (vdev->bars[i].size) {
> +            vfio_bar_quirk_setup(vdev, i);
> +        }
>       }
>   
>       if (!vfio_pci_irq_setup(vdev, errp)) {

Applied to vfio-next.

Thanks,

C.


