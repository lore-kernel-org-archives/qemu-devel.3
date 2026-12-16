Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E952606A32E
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ikIWQvbE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=okbe0dfy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdl5g-0003BY-9Z; Wed, 16 Dec 2026 04:14:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdl5d-0003BC-Qe
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:14:25 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xdl5c-00075J-0N
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:14:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797412463;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=RhwnAIyps//vF1q7ViKwl5F9UG2X22A8Repz9d81hJ8=;
 b=ikIWQvbE+L0GVeAY4dR85QB+CfscA0bjbSrrUIOtEmSbj65zg9fUvWZoDh3t7dbGt4TOWF
 yQdgbVwmCA8PEjVpNSXJEcU+vmxyvLAcOjDp2OsMZ9LUS5ihfUTRwaBeDXHliiXqI0Sbbq
 1glhcS+omLZcVufBo9iCjysZlbAxrbY=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-91-0_NnctY0P3SfV6shxIac1Q-1; Wed, 16 Dec 2026 09:14:22 +0000
X-MC-Unique: 0_NnctY0P3SfV6shxIac1Q-1
X-Mimecast-MFC-AGG-ID: 0_NnctY0P3SfV6shxIac1Q_1797412460
Received: by mail-ej1-f72.google.com with SMTP id
 a640c23a62f3a-c565de31d0aso125530966b.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 01:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797412460; x=1798017260; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RhwnAIyps//vF1q7ViKwl5F9UG2X22A8Repz9d81hJ8=;
 b=okbe0dfyP8yn8rwxXFvHhOOjOovqEjDGAxGdj/+yrzSkL2m7xbOR19zTsj/KnGvP8U
 Rik4CNSNgrKap9uo2X1fvkGekk9vMmIRt2hV20CJtZ7sMRae1rzMbyxnlDrDlGD6NPwK
 C1ADrPHMpWbQqaWtU86eu4jrK/fYV2FjAs6vTm99oAmo+nJF1yJaqX5ey38tk/nquaY7
 EbpHxWwIj8tStpF55b6Ce0PVQUDr7LXt2N8cncsmSL7GEFmucd6K3D5wc/dC7229G2Du
 bQmTboHk8/c/qSj8B77BFdTMNKFKTBj+h9UUgbbRTjAu4r5TAO4DVs7ciL1BOcMpOhY0
 fb4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797412460; x=1798017260;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=RhwnAIyps//vF1q7ViKwl5F9UG2X22A8Repz9d81hJ8=;
 b=EdljZ/n8Q4Y9MJS+9JX8MziEvCxnnxIIKDuoy6IsFQlwljeqsGLWrfDS/FSQsnncpW
 OyIpVZcQeVIz9Lcp35J1QuNWWuWrbAKzJ3aOBSjaVqUWVMHzDz9g41E8+dAHxr+bfbXi
 iqzvCawDOy+fGhya95KW5ocdD9iLpBMhcomh2TAOvQ0Kc5O5FtjuELcftGxic73MGIxj
 s+oE6yk77nLqgzUxqzZg+a/7SmZCdh4At4y7TpiJuhosljtivUftzbcqzqOGk0AtZW0E
 ZjJ86n8qCLlwBPa5dN9P/ZZ2+SI7cIPKrfiROQncrC/Eg8U86xWAKnAG32c7MBa3rl0i
 N5Zw==
X-Forwarded-Encrypted: i=1;
 AL+hErFxiBLX9TdlK8AgqjmNRAbZgTkkZj6Ihhfjbj67WeBhRNieOjDum6vFsAfT7AMuyHsjq0GDCBJTN/GK@nongnu.org
X-Gm-Message-State: AB4q+uERxRhgBFeJoagSRFUBNmU0NNS3fTbydkMABhq2Gs8zMftmS768
 x1UZ0TiI99Dr/kHEavLhgd7DGis1My2Byn1PtNmENvlB/Pe0ZKIy7pZWJZYhi16FVAxApGcbp5H
 9HUUYgjlk2D0iuXh96Omvp+JdBAHXuqiKuUXun7DsWTGdtNnHMUtpHfUYRB9k9UZQ
X-Gm-Gg: AZFdTZd8Iqo8981CuTcYQOdLJ2RPBKtlIfxuv9QRCKe1A7cVd9Psu6HBl6TEBJDNXYP
 IHoUCGnzkCvu9YUAU49ntl9a37He1VdkbjIJFdNtVw6Za7oKDA961NeeDQ7c4H4QVKG7C9uwTp8
 WtvIkZEB2uGupTudY5uKuKYewEEvxiuH3igl3JVZrl7Eygwlm2xt1gLKCuew4Q5j4EftBQPPLd8
 dSkcL+UjdcFjOPvMhLYXIKtHe06bHWZIr0liKu7RuipcMfF2veUKQJk62Oeqpn9HmrFfUkuSrRr
 VefS3Rchhfxmx32AU4aeJ+ncfk73k3GwEd3rkpv9Zqcc2aj5BLRg7LGXVVpgo6A8lKhqit+YTbV
 rYLNFekYL7d1JWJg73K8tdwdy7ixWQaThBJ/TDbWvwj+i60jOKe2vaw7VMHLvm6Oq/I9jfoP7LO
 imCQBP/tqRFSoNGHMUfwm5EWnh
X-Received: by 2002:a17:907:a30c:b0:c55:e789:18b5 with SMTP id
 a640c23a62f3a-c5675015c0amr95353966b.29.1797412459884; 
 Wed, 16 Dec 2026 01:14:19 -0800 (PST)
X-Received: by 2002:a17:907:a30c:b0:c55:e789:18b5 with SMTP id
 a640c23a62f3a-c5675015c0amr95351866b.29.1797412459344; 
 Wed, 16 Dec 2026 01:14:19 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d?
 ([2a01:e0a:11c3:86f0:970c:89f0:ad32:f84d])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c8e75a6sm4082503f8f.52.2026.12.16.01.14.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 01:14:18 -0800 (PST)
Message-ID: <437f51eb-faa9-4608-b65f-ebd1e15598ad@redhat.com>
Date: Wed, 16 Dec 2026 10:14:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/3] vfio/pci: Wait for NVIDIA GB202 FSP readiness
 after reset
To: "Gustavo A." <gustavogyn@gmail.com>, qemu-devel@nongnu.org
Cc: Alex Williamson <alex@shazbot.org>
References: <179668815252.363858.34927632608875240@gmail.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <179668815252.363858.34927632608875240@gmail.com>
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

On 12/8/26 01:02, Gustavo A. wrote:
> Changes since v4: I've added Cédric's Reviewed-by: on patches 1-2,
> rewrote patch 3's commit message per review, no code changes, and
> dropped RFC.
> 
> Thanks,
> Gustavo
> 
> Gustavo A. (3):
>    vfio/pci: Convert to Resettable interface
>    vfio/pci: Export raw config-space accessors
>    vfio/pci: Wait for NVIDIA GB202 FSP readiness after reset
> 
>   hw/vfio/pci-quirks.c | 118 +++++++++++++++++++++++++++++++++++++++++++
>   hw/vfio/pci.c        |  32 +++++++++---
>   hw/vfio/pci.h        |   6 +++
>   hw/vfio/trace-events |   1 +
>   4 files changed, 150 insertions(+), 7 deletions(-)
> 

Applied patch 1,3 to vfio-next.

Thanks,

C.


