Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D649606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HMvPwAM0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZRaG-0000Ez-Fr; Fri, 04 Dec 2026 06:36:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZRa9-0000Dm-By
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:36:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZRa7-0002d4-Da
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:36:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796384163;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=gBWLgyplx+4TjmmKq97ZWpgjFMORbkEchE3WOVpSV1Q=;
 b=HMvPwAM01tjHUEF9kgKOT9IoOimU7wuOS6AKk3JlA1qzN9zRwMbY6ujMZDfcUzh1GdA/R7
 plUqbt7Y3xhA5OKOyua+6mPyhU7uqgEuhY3sFu1gAZbX6eU47mERa3F2Cyw0fBQYGXj3Pc
 DHD+4nv91TnCKN8FUB+wTTdyUBxq8yE=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-183-vh43LFfoPsiZVqsIWc9EMg-1; Fri,
 4 Dec 2026 11:35:56 +0000
X-MC-Unique: vh43LFfoPsiZVqsIWc9EMg-1
X-Mimecast-MFC-AGG-ID: vh43LFfoPsiZVqsIWc9EMg_1796384155
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3F96B18D9025; Fri,  4 Dec 2026 11:35:54 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3DF093003E94; Fri,  4 Dec 2026 11:35:51 +0000 (UTC)
Date: Fri, 4 Dec 2026 11:35:48 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Oscar Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Francisco Iglesias <francisco.iglesias@amd.com>,
 Alistair Francis <alistair@alistair23.me>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Tao Tang <tangtao1634@phytium.com.cn>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH 0/6] hw/misc: Convert Xilinx and PCI/generic devices to
 Resettable interface
Message-ID: <axKllCZsUBNNq7Sm@redhat.com>
References: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 3
X-Spam_score: 0.3
X-Spam_bar: /
X-Spam_report: (0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I now count on the order of 460 patches sent in the space of a week,
which of course matches the number of deviecs not using Resettable
yet. None the less this is a huge volume to drop on the QEMU in such
a timeframe.

Please be aware that the most limited resource we have in the QEMU
project is maintainer review time, and this cleanup is going to
have a notable impact on that.

If you're going to do such *giant* cleanups in a project, please
communicate the intent before sending patches, to understand if
the benefits of a cleanup are going to outweigh the review costs
from the POV of maintainers.

Finally, can you confirm *how* you have created these patches ?

Did you do the conversions manually yourself, or use an automated
tool like coccocinelle to do an automated deterministic conversion,
or use an LLM agent to do a automated non-deterministic conversion ?
Knowing the approach taken influences the level of attention that
reviewers will need to put into the patches.

On Fri, Dec 04, 2026 at 05:43:23AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> Convert Xilinx Versal/Zynq, PCI test/shared-memory, and LED devices in
> hw/misc/ from the deprecated device_class_set_legacy_reset() API to the
> three-phase Resettable interface by implementing the hold phase.
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
> Oscar Alejandro Sánchez Lucero (6):
>       hw/misc/xlnx-versal-cfu: Convert to Resettable interface
>       hw/misc/xlnx-zynq-ddrc: Convert to Resettable interface
>       hw/misc/iommu-testdev: Convert to Resettable interface
>       hw/misc/ivshmem-pci: Convert to Resettable interface
>       hw/misc/led: Convert to Resettable interface
>       hw/misc/pci-testdev: Convert to Resettable interface
> 
>  hw/misc/iommu-testdev.c   | 7 ++++---
>  hw/misc/ivshmem-pci.c     | 7 ++++---
>  hw/misc/led.c             | 7 ++++---
>  hw/misc/pci-testdev.c     | 7 ++++---
>  hw/misc/xlnx-versal-cfu.c | 7 ++++---
>  hw/misc/xlnx-zynq-ddrc.c  | 7 ++++---
>  6 files changed, 24 insertions(+), 18 deletions(-)
> ---
> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> change-id: 20261204-misc-resettable-xilinx-pci-8544f5b18208
> 
> Best regards,
> --  
> Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> 
> 
> 

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


