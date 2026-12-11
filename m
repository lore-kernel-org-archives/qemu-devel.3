Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB296606A325
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:40:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbwAu-0007WT-4G; Fri, 11 Dec 2026 03:40:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xbwAp-0007W5-B3; Fri, 11 Dec 2026 03:40:15 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xbwAn-0001W8-6z; Fri, 11 Dec 2026 03:40:15 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwDX3qbgthtrV976Bw--.292S2;
 Fri, 11 Dec 2026 16:40:00 +0800 (CST)
Received: from [10.31.91.158] (unknown [218.76.62.144])
 by mail (Coremail) with SMTP id AQAAf8DwjXTdthtrlJcHAQ--.63198S2;
 Fri, 11 Dec 2026 16:39:57 +0800 (CST)
Message-ID: <fb50bfd1-2ed3-4d3e-a05a-7ee2ce17fe5c@phytium.com.cn>
Date: Fri, 11 Dec 2026 16:39:56 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 16/35] hw/arm/smmuv3: Scope configuration invalidation
 by SEC_SID
To: Eric Auger <eauger@redhat.com>, Mostafa Saleh <smostafa@google.com>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-7-tangtao1634@phytium.com.cn>
 <axGQivyVIj4YxvX2@google.com>
 <4314a040-1f85-425b-9e16-fb6f0e439d30@redhat.com>
From: Tao Tang <tangtao1634@phytium.com.cn>
In-Reply-To: <4314a040-1f85-425b-9e16-fb6f0e439d30@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: AQAAf8DwjXTdthtrlJcHAQ--.63198S2
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAFBWsZrE4HBwAWsH
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoW7ZF4xAFWfJr17Wr1DZryUtrb_yoW8ZFWxpa
 97JFnxW3y8GF17uF13Xa1I9a4rJ393uF18Jry3WrykZryqyr93Ar4DK34UG34kZr1UXrsF
 vFyxWFs8Cr17AaDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 2026/12/4 23:02, Eric Auger wrote:
>
> On 12/3/26 4:53 PM, Mostafa Saleh wrote:
>> On Sun, Nov 15, 2026 at 12:17:50AM +0800, Tao Tang wrote:
>>> Configuration cache entries are keyed by device and SEC_SID, but command
>>> invalidation must also select the matching security state.
>>>
>>> Add SEC_SID-aware configuration cache invalidation helpers and use the
>>> command queue state and command SSec field when processing CFGI commands.
>>> Keep full-cache invalidation available for operations that require it.
>>> Include the issuing and target SEC_SID values in the affected traces.
>>>
>>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>>> ---
>>>   include/hw/arm/smmu-common.h |  5 +++
>>>   hw/arm/smmu-common.c         | 82 +++++++++++++++++++++++++++++++++++-
>>>   hw/arm/smmuv3.c              | 18 ++++----
>>>   hw/arm/trace-events          |  9 ++--
>>>   4 files changed, 100 insertions(+), 14 deletions(-)
>>>
>>> diff --git a/include/hw/arm/smmu-common.h b/include/hw/arm/smmu-common.h
>>> index 8e971c28093..49b86cede47 100644
>>> --- a/include/hw/arm/smmu-common.h
>>> +++ b/include/hw/arm/smmu-common.h
>>> @@ -280,7 +280,12 @@ void smmu_iotlb_inv_ipa(SMMUState *s, int vmid, dma_addr_t ipa, uint8_t tg,
>>>                           uint64_t num_pages, uint8_t ttl,
>>>                           SMMUSecSID sec_sid);
>>>   void smmu_configs_inv_sid_range(SMMUState *s, SMMUSIDRange sid_range);
>>> +void smmu_configs_inv_sid_range_by_sec_sid(SMMUState *s,
>>> +                                           SMMUSIDRange sid_range,
>>> +                                           SMMUSecSID sec_sid);
>>>   void smmu_configs_inv_sdev(SMMUState *s, SMMUDevice *sdev);
>>> +void smmu_configs_inv_sdev_by_sec_sid(SMMUState *s, SMMUDevice *sdev,
>>> +                                      SMMUSecSID sec_sid);
>> Now smmu_configs_inv_sdev() and smmu_configs_inv_sid_range() are
>> dead code.
>>
>> Would it make sense to keep those and pass sec_id as an argument
>> instead of adding new functions? (also keeping trace points as is)
> +1


Sure. I'll do it in next revision.


Best regards,

Tao

>
> Eric
>> Thanks,
>> Mostafa
>>
>>>   


