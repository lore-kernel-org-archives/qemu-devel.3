Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD42606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Wt1NKl4N
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYeEO-0007mR-3y; Wed, 02 Dec 2026 01:54:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xYeEK-0007lh-VE; Wed, 02 Dec 2026 01:54:16 -0500
Received: from canpmsgout08.his.huawei.com ([113.46.200.223])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xYeEH-0002LM-Mm; Wed, 02 Dec 2026 01:54:16 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=BtKSLjCAmPJnsojWecx4CMsccbGViiT2IIU4UfG3JeI=;
 b=Wt1NKl4N5PclIRwSQ+y8jnuFwP/qgHiCu2c3OQjjU1eABFV1G1E6ij0HR5QrWFgZ0p/IAs3Xm
 syU0sUvxU+YMlg8SyIEKuyzuW2QgPIgN/Suhfy/aCs7AevmTHCy6ZXK0XuO8l180jTQ9wjLnafQ
 hi61PJoY3kPWTs9G83sr8Vw=
Received: from mail.maildlp.com (unknown [172.19.163.15])
 by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jfT4J5s7HzmV64;
 Wed,  2 Dec 2026 14:53:36 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id D594040578;
 Wed,  2 Dec 2026 14:54:04 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 14:54:04 +0800
Message-ID: <49e5f612-0656-4ab5-ad00-21f6c4e65b38@huawei.com>
Date: Wed, 2 Dec 2026 14:54:03 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/37] hw/arm/mpam: Add MPAM MSC base device
To: Jonathan Cameron <jic23@kernel.org>
CC: Jinjie Ruan <2118537295@qq.com>, <anisinha@redhat.com>,
 <armbru@redhat.com>, <eblake@redhat.com>, <imammedo@redhat.com>,
 <michael.roth@amd.com>, <mst@redhat.com>, <pbonzini@redhat.com>,
 <peter.maydell@linaro.org>, <qemu-devel@nongnu.org>, <qemu-arm@nongnu.org>
References: <20261016094733.1898485-1-2118537295@qq.com>
 <tencent_8C2C6D66A20C91FD7641EA7206ED18672505@qq.com>
 <20261103005218.7d0a4a06@jic23-hlaptop>
 <a2538a8c-dce4-40d4-9659-99192556838d@huawei.com>
 <20261202005705.17c87304@jic23-hlaptop>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261202005705.17c87304@jic23-hlaptop>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.223;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout08.his.huawei.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/2 8:57, Jonathan Cameron 写道:
> On Sat, 28 Nov 2026 11:24:23 +0800
> Jinjie Ruan <ruanjinjie@huawei.com> wrote:
> 
>> 在 2026/11/3 8:52, Jonathan Cameron 写道:
>>> On Fri, 16 Oct 2026 17:47:00 +0800
>>> Jinjie Ruan <2118537295@qq.com> wrote:
>>>   
>>>> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>  
>>
>> Hi Jonathan,
>>
>>>>
>>>> Add the mpam-msc sysbus device core:
>>>> - Per-RIS register storage(Mpamf)
>>>> - The device state (selector state, num-ris/num-partid/
>>>>   num-int-partid properties), realize with the per-RIS allocation
>>>>   and the MMIO region (MPAM_SIZE window).
>>>> - The MMIO handlers covering the identification registers (MPAMF_IDR
>>>>   with its 64-bit EXT view IIDR, AIDR, IMPL_IDR, PARTID_NRW_IDR
>>>>   and the MSMON IDRs that read as zero until monitoring is implemented).
>>>>
>>>> The base type registers no features; the mpam-msc-mem and
>>>> mpam-msc-cache subtypes assemble their feature IDR fields.
>>>>
>>>> Based on an RFC series by Jonathan Cameron.
>>>>
>>>> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>>>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>  
>>>
>>> A few trivial things inline.  
>>
>> Should we consider migration now?
> To me it's a nice to have in emulation like this, not a requirement
> for it to be useful.  But if it isn't too hard, maybe someone finds
> it useful?

I will place this feature separately at the end, so everyone can choose
whether or not to use it.



