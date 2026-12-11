Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1CD606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:51:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbyDh-0003Sg-GU; Fri, 11 Dec 2026 05:51:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xbyDS-0003NZ-Cv; Fri, 11 Dec 2026 05:51:06 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xbyDQ-0005aA-10; Fri, 11 Dec 2026 05:51:06 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwA3PKSR1RtrDAL9Bw--.2781S2;
 Fri, 11 Dec 2026 18:50:57 +0800 (CST)
Received: from [10.31.91.158] (unknown [218.76.62.144])
 by mail (Coremail) with SMTP id AQAAf8DwFnSP1RtrC78HAQ--.58820S2;
 Fri, 11 Dec 2026 18:50:56 +0800 (CST)
Message-ID: <76619f0d-8f86-4b98-a243-a5d20eb1da95@phytium.com.cn>
Date: Fri, 11 Dec 2026 18:50:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 17/35] hw/arm/smmuv3: Scope IOTLB invalidation by
 SEC_SID
To: Eric Auger <eauger@redhat.com>, Mostafa Saleh <smostafa@google.com>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-8-tangtao1634@phytium.com.cn>
 <axGRCCBW8IGlWca1@google.com>
 <5da8638a-1521-4193-9340-34fee1969ee8@redhat.com>
 <c8286dd8-9ff6-4b33-bc20-9ce2bebfc218@redhat.com>
From: Tao Tang <tangtao1634@phytium.com.cn>
In-Reply-To: <c8286dd8-9ff6-4b33-bc20-9ce2bebfc218@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwFnSP1RtrC78HAQ--.58820S2
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAFBWsZrE4HBwBWsH
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoWxXryftFy5Ww13uF4rGr1rWFg_yoWrGFy8pr
 ZxGF1ayrWkGF17Zw1Iqw40qFZIqw48tr1kXrn3G3s5AwnYyrnrJr1Utw18Cr97JryUJF1U
 Xw1UKFsrGFy5ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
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

Hi Eric and Mostafa,

On 2026/12/5 01:43, Eric Auger wrote:
>
> On 12/4/26 6:15 PM, Eric Auger wrote:
>>
>> On 12/3/26 4:55 PM, Mostafa Saleh wrote:
>>> On Sun, Nov 15, 2026 at 12:17:51AM +0800, Tao Tang wrote:
>>>> IOTLB invalidation must select the security state represented in the
>>>> cache key. Add SEC_SID matching to the invalidation helpers and propagate
>>>> the command queue or command-selected state through TLBI handling.
>>>>
>>>> Select stage-2 capability from the issuing command queue when deciding
>>>> whether to match VMID, including SEL2 for the Secure command queue.
>>>> Preserve full-cache invalidation for operations that require it and
>>>> include SEC_SID in the affected invalidation traces.
>>>>
>>>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>>>> ---
>>>>   include/hw/arm/smmu-common.h |  1 +
>>>>   hw/arm/smmu-common.c         | 18 +++++++++++
>>>>   hw/arm/smmuv3.c              | 62 +++++++++++++++++++++++++++++-------
>>>>   hw/arm/trace-events          |  3 +-
>>>>   4 files changed, 71 insertions(+), 13 deletions(-)
>>>>
>>>> ------------------------------<snip>------------------------------
>>>>
>>>>
>>>>
>>>> ------------------------------<snip>------------------------------
>>>> +static inline bool
>>>> +smmu_cmdq_stage2_supported(SMMUv3State *s, SMMUSecSID sec_sid)
>>>> +{
>>>> +    /* IDR0.S2P: Stage 2 translation supported */
>>>> +    bool s2p = STAGE2_SUPPORTED(s);
>>>> +    if (!s2p) {
>>>> +        return false;
>>>> +    }
>>>> +
>>>> +    /*
>>>> +     * For Secure Command queue, Secure stage 2 is additionally gated by SEL2
>>>> +     * (SEL2 is 0 if S2P is 0).
>>>> +     */
>>>> +    if (sec_sid == SMMU_SEC_SID_S) {
>>>> +        return FIELD_EX32(s->bank[SMMU_SEC_SID_S].idr[1], S_IDR1, SEL2);
>>>> +    }
>>> This is never true, I'd suggest to drop it for now and make this helper
>>> simpler, but no strong opinion.
>> +1
>>
>> We said that SEL2 is not something in the scope of this series so let's stick to that. Pls Revert smmu_cmdq_stage2_supported() changes and just keep STAGE2_SUPPORTED() for now. >
> Sorry after reading the spec again, I think you need to update the STAGE2_SUPPORTED(s) macro and pass the sec_id there
> Currently it is
> #define STAGE2_SUPPORTED(s) \
>      FIELD_EX32((s)->bank[SMMU_SEC_SID_NS].idr[0], IDR0, S2P)
> so it should be adapted for SEC_SID_S to read idr1 SEL2 instead

I’ll make STAGE2_SUPPORTED() take a SEC_SID and read S_IDR1.SEL2 for 
Secure. I’ll use it for both VMID tagging and matching, folding patch 
#18 into patch #17. When Secure Stage 2 is implemented, we’ll only 
advertise SEL2 if both IDR0.S1P and IDR0.S2P are set.

>
> This can be done in a separate patch if sensible.
>
> Eric
>>>> ------------------------------<snip>------------------------------
>>>>
>>>>
>>>>
>>>> ------------------------------<snip>------------------------------
>>>>           case SMMU_CMD_TLBI_NSNH_ALL:
>>>> -            trace_smmuv3_cmdq_tlbi_nsnh();
>>>> -            smmuv3_inv_notifiers_all(bs, SMMU_SEC_SID_NS);
>>>> -            smmu_iotlb_inv_all(bs);
>>>> +        {
>>>> +            /*
>>>> +             * CMD_TLBI_NSNH_ALL targets Non-secure entries when issued from the
>>>> +             * Non-secure or Secure Command queue, but Realm entries when issued
>>>> +             * from the Realm Command queue.
>>>> +             * (IHI 0070G.b) 4.4.4.1 CMD_TLBI_NSNH_ALL, Page 194
>>>> +             */
>>>> +            SMMUSecSID target_sec_sid = sec_sid > SMMU_SEC_SID_S ?
>>>> +                                        sec_sid : SMMU_SEC_SID_NS;
>>> I think the realm comments are confusing, and target_sec_sid is always
>>> NS now, so I'd suggest just to remove this for now until realms are
>>> supported and keep the switch case as it was.
>> +1 Same for Realm. It is sufficiently complex like that ;-)
I’ll drop the Realm handling and keep CMD_TLBI_NSNH_ALL scoped to 
Non-secure entries. Thanks!
>>
>> Eric>
>>> Thanks,
>>> Mostafa

Best regards,

Tao


