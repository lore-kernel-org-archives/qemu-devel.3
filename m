Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB64606A335
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=vXZBuxua
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbZxq-0007iP-3g; Thu, 10 Dec 2026 03:57:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xbZxn-0007eP-Ho; Thu, 10 Dec 2026 03:57:19 -0500
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xbZxj-0003KN-Ti; Thu, 10 Dec 2026 03:57:19 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=BPgMERU4gw2cGFrrnjS0swydlJ/fjkicVX21oqchgfw=;
 b=vXZBuxuazXiR6SqIxbBrCLvrso+Vcz8qtXvgScrT3ydVY2NFItzhDT2b6xxop5c/53GFz4phk
 gu4FeURM80C8rZs5WHG0RB6E+dYaarOYnTXgzY4+hF5lnIZS2p8wdjsXb6m6gKG3oiUk4mfr9+P
 DYZsmXtC8yOivu1hgQ9+kY0=
Received: from mail.maildlp.com (unknown [172.19.163.127])
 by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jlRPH0qP4zKm7Q;
 Thu, 10 Dec 2026 16:55:31 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 1E3B740561;
 Thu, 10 Dec 2026 16:57:01 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 16:57:00 +0800
Message-ID: <bb557aff-e9ed-4c3d-bd77-765fd0bc8931@huawei.com>
Date: Thu, 10 Dec 2026 16:56:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/29] hw/arm/mpam: Add Arm MPAM emulation
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
CC: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261209114647.00000b78@oss.qualcomm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261209114647.00000b78@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.226;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout11.his.huawei.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/10 3:46, Jonathan Cameron 写道:
> On Tue, 8 Dec 2026 11:57:44 +0800
> Jinjie Ruan <ruanjinjie@huawei.com> wrote:
> 
>> Arm MPAM (Memory System Resource Partitioning and Monitoring) allows
>> partitioning and monitoring of memory-system resources.
>>
>> This series adds the model for the TCG virt machine, which models
>> MPAM v1.1 without the MPAM virtualization option.
> 
> Other than the few tiny things I've called out on individual patches
> this is looking very nice. 
> 
> Whilst it has mostly been an LLM doing the poking for me the test suite
> is passing nicely.  + when I add full parameter configuration on top
> (that's a fair bit of LLM code, so not suitable for upstream)
> other than the couple of tiny things I called out it looks good.
> 
> Hence for whole series (I ran the tables test as well for completeness)
> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> This is very useful to us and I've privately heard of one other company
> who find it useful who for 'reasons' aren't going to say so on the
> mailing list.

Hi Jonathan,

Thanks for the review and test.

I agree with your point of view.

I have already identified more than 10+ bugs related to resctrl and mpam
in the Linux mainline through this MPAM model, some are even commented
by mpam maintainers as "the most serious bug in the MPAM driver know
about". Many issues that can be reproduced on the model can also be
reproduced on hardware.

Best regards,
Jinjie

> 
> Thanks!
> 
> Jonathan


