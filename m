Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289CE606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C+LTE497;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=K9EoE8ti
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdl58-00036S-Ui; Wed, 16 Dec 2026 04:13:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdl57-00036A-5t
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:13:53 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdl54-0001dD-Va
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:13:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797412427;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=EJpOJgUgdgKCjBTLDZhupVEGMevGKj3KycCqRZrDBpQ=;
 b=C+LTE497JW8LdzJmfCm0FRHa890Hxr+RxB2XU0wvPYvyCgApS+omT+r+6scWU3rXPWx+FA
 cD5QmsKScbu6kuy8tnWI06vCJZWMeUWP0dJssVbGbjwzk+NZoINdrHzddEUTHTXhmxktqs
 9yH5X4ru4erSvM7zA/A0hcbtIsgTgCo=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-563-e183ot33PNmfSB5PyaiHmw-1; Wed, 16 Dec 2026 09:13:45 +0000
X-MC-Unique: e183ot33PNmfSB5PyaiHmw-1
X-Mimecast-MFC-AGG-ID: e183ot33PNmfSB5PyaiHmw_1797412425
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4a7c864000eso1041952f8f.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 01:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797412424; x=1798017224; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EJpOJgUgdgKCjBTLDZhupVEGMevGKj3KycCqRZrDBpQ=;
 b=K9EoE8tiVqEmCOc3V12cqcdLWv8dy+K+GXngjYMngFBcYjJESuyjIB0xC1O5P3hMWL
 Q0++uOuBr9syLr80xwIKecyoYiLD7HjPqfJuTGKCNqkni1+CVhzav7ykPf2uc8n9DD4m
 KP+ZnEQSVnN3GEhPMFWAKWUKxSLnaF3H5gH41xOk42PM2tGdNFzad0fZ/1tfcIMsI4/x
 OqkbGPtqVfIj3mfLKysX9TtRzAfehtd2TuPp0Gceu4MY9Zh8QG1pHN/cH0UHACv7/AbW
 uZeIHfx+n9pTXncwQ/D77AWIfWQwIEeDFmrOPBkTdxBO9Oe9n4W2utHSD9YbaTWv+Y6n
 xefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797412424; x=1798017224;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=EJpOJgUgdgKCjBTLDZhupVEGMevGKj3KycCqRZrDBpQ=;
 b=oLOsRWidrixnLO8EzVkAXv6Oqv3UBZ9/J33rpniS1cUEe0lrVl+HtI3kBjMDg9xgAo
 R34poMupFjUVrGeQWR4nipYq8prlrIrWmNTqjW7W8GChOXeaN6bSkrok4f32l3byBgdI
 Y+B5B+1Wk2zZVbfov/ENMrEb3KyJ1Ut+Yk+WJrDIo2k0NlIf8do0fkuf0FXq9Fae05qU
 AqAHXaGdnb/yA9hRcroyl5jM6lZljADezCPRvhtFBH2SZ02sYF0f/66dzc1mUu74W0ZQ
 ZqQ6q8HplSHZrjrO9BM0yU3jAaC3qojenQTJDtRKcSkY62LGM9nZTPfNz9OPt1cQyTIv
 RIXg==
X-Gm-Message-State: AB4q+uFjXjwnyL/s9McbZbFwllcN37dJEtHLnkcD9BeoaItHXJJT6QOr
 K5Ctknuk6LKThm5sVHSFubRIv6BSDMgSVBFNiudz8iz3fewTPXpcBH2IGQNzPhMSRfOeiy7QUTI
 4ToL+HOQPa7Ye+xcitF6HyErP+ZgPhOA3guz3d+nahNUl2RYwgV0pMEtzZruOTRkh6RK4Z2bSgV
 8QeVYr9Nx5J+28oqCTLbSqvZH9L4qHvASq2A==
X-Gm-Gg: AZFdTZcXXIvM5pvCPrW45kWRoonwZWdNGYeGU2/Jj9RLXY11l/gtQACzICbg8xEpg9u
 4PAi/q9XMbOCuvECQDlAszA+QJyEHwH9EUG/uI5vGp24MCyOHR9yrL+mkslTd0LSX5yvbQ28Mmk
 sd8Npv9wxNRuDLemuVXj35hFP53k+LlKu/JBpQj579D3xNig05//kVEgvlDHsCNv8fjoTtwlrAO
 3PvxUJUHlEv2tnUzDgJgt0uqiET3bn6psfaunoIsmTihlnJyJaUYhkV/CZbvvadOfRXrOuBp26P
 Wl9mLZM/m7DIKSksGg56jl84U8OzGhlTAVbSrK0uK32MFyDm/JmGx3xTXASClq5JnR57+9w1DlB
 0utTxc6LtLmXzftaXZoEDBBfLgHRxVV/kkocJhfLqvCcLk46NCNmI727HendZ4i2wnJ41x/eJxa
 NqAkQUZfNpO0Ty5qoqkW9J087F
X-Received: by 2002:a05:6000:2dc5:b0:4ea:8875:f632 with SMTP id
 ffacd0b85a97d-4ea8875f675mr2922333f8f.51.1797412424550; 
 Wed, 16 Dec 2026 01:13:44 -0800 (PST)
X-Received: by 2002:a05:6000:2dc5:b0:4ea:8875:f632 with SMTP id
 ffacd0b85a97d-4ea8875f675mr2922276f8f.51.1797412424039; 
 Wed, 16 Dec 2026 01:13:44 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d?
 ([2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3283e2sm4423449f8f.40.2026.12.16.01.13.43
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 01:13:43 -0800 (PST)
Message-ID: <8415f22f-1091-4937-b67f-30b49f36ff98@redhat.com>
Date: Wed, 16 Dec 2026 10:13:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 0/8] vfio/pci: Split pci.c
To: qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <20261214072545.3299178-1-clg@redhat.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261214072545.3299178-1-clg@redhat.com>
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

On 12/14/26 08:25, Cédric Le Goater wrote:
> Hello,
> 
> hw/vfio/pci.c has grown into a large monolithic file. This series
> extract interrupt handling, PCI capability setup and ROM management
> into dedicated files and normalizes function names for consistency.
> Other aspects, config space, BAR setup, VGA, could be addressed later.
> 
> A g_memdup deprecation fix is included as a standalone cleanup.
> 
> No functional changes.
> 
> Thanks,
> 
> C.
> 
> Changes in v2:
> 
>   - Dropped "vfio/pci: Move vfio_mmap_set_enabled() to region.c"
>   - Kept vfio_pci_teardown_msi() name
>   - Made vfio_mmap_set_enabled() static
> 
> 
> Cédric Le Goater (8):
>    vfio/pci: Extract interrupt handling into pci-irq.c
>    vfio/pci: Rename IRQ functions
>    vfio/pci: Replace deprecated g_memdup() with g_memdup2()
>    vfio/pci: Extract PCI capability setup into pci-caps.c
>    vfio/pci: Rename capability functions
>    vfio/pci: Rename vfio_sub_page_bar_update_mappings() function
>    vfio/pci: Extract ROM handling into pci-rom.c
>    vfio/pci: Rename vfio_opt_rom_in_denylist() to
>      vfio_quirk_rom_in_denylist()
> 
>   hw/vfio/pci.h        |   46 +-
>   hw/vfio-user/pci.c   |    2 +-
>   hw/vfio/cpr.c        |    4 +-
>   hw/vfio/pci-caps.c   |  730 ++++++++++
>   hw/vfio/pci-irq.c    | 1640 ++++++++++++++++++++++
>   hw/vfio/pci-quirks.c |    2 +-
>   hw/vfio/pci-rom.c    |  239 ++++
>   hw/vfio/pci.c        | 3124 ++++--------------------------------------
>   hw/vfio/meson.build  |    3 +
>   9 files changed, 2942 insertions(+), 2848 deletions(-)
>   create mode 100644 hw/vfio/pci-caps.c
>   create mode 100644 hw/vfio/pci-irq.c
>   create mode 100644 hw/vfio/pci-rom.c
> 

Applied to vfio-next.

Thanks,

C.


