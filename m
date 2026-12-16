Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12253606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=yuo7numa;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=yuo7numa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xde3v-0002H8-Rz; Tue, 15 Dec 2026 20:44:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xde3q-0002GK-M8; Tue, 15 Dec 2026 20:44:06 -0500
Received: from szxga04-in.huawei.com ([45.249.212.190])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xde3m-0000g1-87; Tue, 15 Dec 2026 20:44:06 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=uq8V96/ICGFCifm8JeXZdjAVoQ/TLM4PkVNbAtBcJWM=;
 b=yuo7numal/hRLpJc/rNYwKzMYj5TmQPqvpGSHuxHvJPkRMiqSG7YUx0A3VROIBwRbRGpYstmR
 Y6EKwElZseeCMVveJphyZfIUEGIKP/ltIww8m/IdIZtAnfAJSBymruXYcBli7qdavziKBrc8JDQ
 WODXW4U0woQcozYlLY1w7pA=
Received: from canpmsgout12.his.huawei.com (unknown [172.19.92.144])
 by szxga04-in.huawei.com (SkyGuard) with ESMTPS id 4jpxWT5Vzxz126M0D;
 Wed, 16 Dec 2026 09:43:01 +0800 (CST)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=uq8V96/ICGFCifm8JeXZdjAVoQ/TLM4PkVNbAtBcJWM=;
 b=yuo7numal/hRLpJc/rNYwKzMYj5TmQPqvpGSHuxHvJPkRMiqSG7YUx0A3VROIBwRbRGpYstmR
 Y6EKwElZseeCMVveJphyZfIUEGIKP/ltIww8m/IdIZtAnfAJSBymruXYcBli7qdavziKBrc8JDQ
 WODXW4U0woQcozYlLY1w7pA=
Received: from mail.maildlp.com (unknown [172.19.163.214])
 by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jpxVB6y4HznTVs;
 Wed, 16 Dec 2026 09:41:54 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id DDB364056C;
 Wed, 16 Dec 2026 09:43:34 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 09:43:34 +0800
Message-ID: <e02b9ffd-629c-4050-9155-047ff4311489@huawei.com>
Date: Wed, 16 Dec 2026 09:43:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 05/29] hw/acpi: Build PPTT rev 3 with cache IDs for
 MPAM cross-references
To: Drew Fustini <fustini@kernel.org>
CC: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
 <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <jic23@kernel.org>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-6-ruanjinjie@huawei.com> <ax-qZpLZIm62GUNL@thelio>
 <c1895697-1985-4ca6-b9a9-65023b14514a@huawei.com>
 <20261214115252.00003e2d@oss.qualcomm.com>
 <12edbdf6-efe4-488e-beaf-3d51b0baa8b2@huawei.com> <ayGs0S91Mb6kjlsI@thelio>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <ayGs0S91Mb6kjlsI@thelio>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=45.249.212.190;
 envelope-from=ruanjinjie@huawei.com; helo=szxga04-in.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Drew,

在 2026/12/16 5:10, Drew Fustini 写道:
> On Tue, Dec 15, 2026 at 10:12:48AM +0800, Jinjie Ruan wrote:
>>
>>
>> 在 2026/12/15 3:52, Jonathan Cameron 写道:
>>> On Mon, 14 Dec 2026 21:01:08 +0800
>>> Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>>>
>>>> Hi Drew,
>>>>
>>>> 在 2026/12/14 16:35, Drew Fustini 写道:
>>>>> On Tue, Dec 08, 2026 at 11:57:49AM +0800, Jinjie Ruan wrote:  
>>>>>> The MPAM ACPI table points at cache MSCs via a cache_reference that
>>>>>> is resolved against a PPTT cache node carrying a Cache ID (only
>>>>>> present in PPTT revision 3, with the Cache ID valid flag).  Without
>>>>>> it, cache MSCs cannot be associated with caches and are rejected.
>>>>>>
>>>>>> Bump the PPTT to revision 3 and give every cache node an ID. The
>>>>>> encoding is implementation defined, build a 32-bit ID as below:
>>>>>>
>>>>>>   bits 31:24  cache type
>>>>>>   bits 23:16  cache level
>>>>>>   bits 15:0   index of the first CPU in the cache's topology container  
>>>>>
>>>>> I noticed while working on the RISC-V RQSC series [1] these cache IDs
>>>>> result in odd looking resctrl schemata. Linux uses the cache ID as the
>>>>> resctrl domain ID so a machine with two L2 caches and one L3 shows:
>>>>>     
>>>>>   L2:33685504=fff;33685508=fff
>>>>>   L3:33751040=ffff
>>>>>
>>>>> This is not a big problem, but I am wondering if we could do something
>>>>> more user friendly. Maybe it would be better to 
>>>>>   
>>>>>   bits 31:4  index of the first CPU in the cache's topology container
>>>>>   bits 3:1   cache level
>>>>>   bit 0      set for an instruction cache
>>>>>
>>>>> The macro would then be:
>>>>>
>>>>> #define PPTT_CACHE_ID(type, level, cpu)                          \
>>>>>     (((uint32_t)(cpu) << 4) | ((uint32_t)(level) << 1) |         \
>>>>>      ((type) == INSTRUCTION_CACHE))
>>>>>
>>>>> The schemata for my example would become:
>>>>>
>>>>>   L2:4=fff;68=fff
>>>>>   L3:6=ffff  
>>>>
>>>> I'm fine with both of the two encodings. What suggestions does everyone
>>>> have?
>>>
>>>
>>> Don't care.  Drew's version only smells better with relatively small
>>> numbers of CPUs.  It'll get hideous again with a few hundred / thousands.
>>
>> OK，I will adopt Drew's suggestion in v3.
> 
> Thanks. I know it is not a perfect solution. My RISC-V systems are quite
> modest in comparison.
> 
> BTW, what do the cache IDs look like on big ARM servers?

On my 384 core ARM64 server is is like below:

L3:1=1ffff;26=1ffff;51=1ffff;76=1ffff;101=1ffff;126=1ffff;151=1ffff;176=1ffff;201=1ffff;
226=1ffff;251=1ffff;276=1ffff;301=1ffff;326=1ffff;351=1ffff;376=1ffff;401=1ffff;426=1ffff;
451=1ffff;476=1ffff;501=1ffff;526=1ffff;551=1ffff;576=1ffff

> 
>>> Hex would be nice for the resctl print but ah well.  Let us not over engineer
>>> for that interface.   However I don't mind which secheme.
>>
>> This is indeed the root cause of the trouble.
> 
> Yeah, good point. resctrl is going through an overhaul with the generic
> schema v3 proposal [1], so it may be possible to tweak this. I'll take a
> look.
> 
> Thanks,
> Drew
> 
> [1] https://lore.kernel.org/lkml/b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com/


