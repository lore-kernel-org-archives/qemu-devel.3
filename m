Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30C3606A696
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:16:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbtvZ-0001Wm-2B; Fri, 11 Dec 2026 01:16:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xbtvO-0001Vh-UN; Fri, 11 Dec 2026 01:16:12 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xbtvM-0006Lh-Mj; Fri, 11 Dec 2026 01:16:10 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-6 (Coremail) with UTF8SMTP id AQAAfwCnr1selRtrKr5bAg--.21522S2; 
 Fri, 11 Dec 2026 14:15:58 +0800 (CST)
Received: from [10.31.91.158] (unknown [218.76.62.144])
 by mail (Coremail) with SMTP id AQAAf8Dwv3UblRtryI8HAQ--.60759S2;
 Fri, 11 Dec 2026 14:15:56 +0800 (CST)
Message-ID: <73312002-890b-4a7a-8ac5-8429ca497b3d@phytium.com.cn>
Date: Fri, 11 Dec 2026 14:15:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 00/35] hw/arm/smmuv3: Support Secure state for SMMUv3
To: Eric Auger <eauger@redhat.com>, Peter Maydell <peter.maydell@linaro.org>, 
 Leif Lindholm <leif.lindholm@oss.qualcomm.com>,
 Eric Auger <eric.auger@redhat.com>, "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <079ac72f-8a2e-4174-9ffe-47b8bdde12ad@redhat.com>
From: Tao Tang <tangtao1634@phytium.com.cn>
In-Reply-To: <079ac72f-8a2e-4174-9ffe-47b8bdde12ad@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: AQAAf8Dwv3UblRtryI8HAQ--.60759S2
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAFBWsZrE4HBwATsC
Authentication-Results: hzbj-icmmx-6; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoW7KFWkGF4xCw43KF47trW3Awb_yoW8Zw1xpF
 WfKa4fKws5Gr1I9w10va1UAay0grZ3Jw4UXF18WryxWr98Cr93ZrWxKryUuF9ruFy8Aa1a
 qayjqFykZw1Y9aDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 DUYxn0WfASr-VFAU7a7-sFnT9fnUUIcSsGvfJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUU
 UUUUU
Received-SPF: pass client-ip=162.243.164.118;
 envelope-from=tangtao1634@phytium.com.cn;
 helo=zg8tmtyylji0my4xnjqumte4.icoremail.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 2026/12/10 01:21, Eric Auger wrote:
> Hi Tao,
>
> On 11/14/26 4:46 PM, Tao Tang wrote:
>> Hi all,
>>
>> This is v6 of the Secure SMMUv3 series.
>>
>> Many thanks to everyone who reviewed the earlier versions. This version contains
>> 35 commits in total. Most of them are confined to the Arm SMMU model. But a few
>> commits also touch the PCI device model, and the virt machine model.
>>
>> Secure Stage 2 is not implemented. Secure STEs which enable Stage 2 are
>> rejected with C_BAD_STE. Realm and Root programming interfaces are outside the
>> scope of this series.
>>
>>
>> Commits layout:
>> ---------------
>> The commits are roughly grouped as follows:
>>
>> 1. (#30, hw/pci only) Add a PCIDevice "sec-sid" property so boards can mark a
>>     device's SEC_SID (system integration knob).
>> 2. (#1-2, #31-35) Core data-structure and plumbing refactors.
>> 3. (#3-8) Introduce SEC_SID through caches, notifiers, and helpers.
>> 4. (#9-12) Page table walk related updates (e.g. NSCFG/PTE helpers).
>> 5. (#13-20) EVTQ/CMDQ handling and invalidation paths.
>> 6. (#21-29) MMIO/register access checks and architectural corner cases.
> For the follow-up, Mostafa and I strongly suggest you to send a separate series for fixes of existing code:
> I think this matches those 21 - 29. Or if you prefer put those at the beginning of the series so that can be pulled first by Peter.
>
> Most of the comments are non controversial I think and this looks already in a pretty good shape. Though I have some questions/comments on "[PATCH v6 31/35] hw/arm/smmuv3: Select sec-sid from PCI property and validate SECURE_IMPL" and you need to get approval from Michael on "[PATCH v6 30/35] hw/pci: Add sec-sid property to PCIDevice"
>
> Please try to respin quickly so that we keep the momentum and we don't forget everything about the series between 2 respins ;-)

Thanks for reviewing the series. Sorry for the delay. I was away from 
the office for a few days.

I'll go through the review comments and follow up shortly.

Thanks,
Tao

>
> Thanks
>
> Eric
>
>
>


