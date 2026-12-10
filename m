Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BF6606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 01:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=MWzcChm3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbSmy-0004Cv-Kg; Wed, 09 Dec 2026 20:17:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xbSml-0004C1-Ci; Wed, 09 Dec 2026 20:17:28 -0500
Received: from canpmsgout12.his.huawei.com ([113.46.200.227])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xbSmh-0004jV-Sw; Wed, 09 Dec 2026 20:17:27 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=NXsqxnjvjwqCG4re1EX8Osh9AJy3Q41iYmgHyKWWSbU=;
 b=MWzcChm3DNftnAHynIHA3NkB+at/vI/62BYJPjRLVSIcK0cN8gGLNhFgCaNKXfg0Ad7xOC89g
 z3Ynx0/fol6dvF5QioPLtaPB9S+0xM62gHSgz6yNwnCIhEQhmFLAwGbwRe4Jeyr4x/ZU2vPUKZz
 typnD5+jYZFYX8zMn5N36LA=
Received: from mail.maildlp.com (unknown [172.19.163.163])
 by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jlFCk3PbdznTVm;
 Thu, 10 Dec 2026 09:16:34 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id F378B40563;
 Thu, 10 Dec 2026 09:17:14 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 09:17:14 +0800
Message-ID: <2dac0c59-842f-4647-a8f3-db896e2b86a0@huawei.com>
Date: Thu, 10 Dec 2026 09:17:13 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 22/29] hw/acpi: Add the MPAM ACPI table
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
CC: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-23-ruanjinjie@huawei.com>
 <20261209101030.00000921@oss.qualcomm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261209101030.00000921@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.227;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout12.his.huawei.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/10 2:10, Jonathan Cameron 写道:
> On Tue, 8 Dec 2026 11:58:06 +0800
> Jinjie Ruan <ruanjinjie@huawei.com> wrote:
> 
>> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>>
>> Add the DEN0065 MSC node builders and assemble the table when
>> vms->mpam is set.
>>
>> Each node has a fixed 72-byte header plus one 24-byte resource node
>> per RIS, with MAX_NRDY_USEC 100.  Interrupt entries use flags 0
>> (wired, level; GSIV 0 means not present).  Memory-controller nodes
>> locate their MSC by proximity domain, cache-controller nodes by PPTT
>> cache id.
>>
>> Walk the QOM tree for the board-created MSCs and emit each as a
>> memory-controller or cache-controller node with its MMIO base, wired
>> interrupt GSIVs and per-RIS locators.  Per-node instances scope their
>> locator to their own NUMA node, single-MSC instances span every memory
>> node, and cache nodes carry the PPTT-referencing cache id.
>>
>> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> I'd like to see a bios-table-test.c entry + example tables for this.
> 
> Those tests are a bit annoying sometimes but they do catch accidental
> regressions so I think we need it.

OK, fine to do so.

> 
>> ---
>> v2:
>> - Set the author to Jonathan Cameron, as the patch is split and
>>   reworked from his RFC; drop his Reviewed-by accordingly.
> 
> Thanks! Hopefully they'll never find me and any follow up pain
> is all yours ;)

It is a great honor to continue improving and optimizing based on your
version ;)

> 
> J


