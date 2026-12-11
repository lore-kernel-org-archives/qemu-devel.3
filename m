Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F09606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:59:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc25O-0006SS-R0; Fri, 11 Dec 2026 09:59:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xc25L-0006S2-RA; Fri, 11 Dec 2026 09:58:59 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xc25J-00062c-20; Fri, 11 Dec 2026 09:58:59 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-6 (Coremail) with UTF8SMTP id AQAAfwDHzlqmDxxrK6RdAg--.23819S2; 
 Fri, 11 Dec 2026 22:58:46 +0800 (CST)
Received: from [192.168.31.147] (unknown [113.246.119.1])
 by mail (Coremail) with SMTP id AQAAf8DwsHOkDxxrRv8HAQ--.59627S2;
 Fri, 11 Dec 2026 22:58:44 +0800 (CST)
Message-ID: <bf0e65d4-d94f-4699-8c0b-89d329448dcc@phytium.com.cn>
Date: Fri, 11 Dec 2026 22:58:42 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 16/35] hw/arm/smmuv3: Scope configuration invalidation
 by SEC_SID
To: Eric Auger <eauger@redhat.com>, Peter Maydell <peter.maydell@linaro.org>, 
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-7-tangtao1634@phytium.com.cn>
 <a2bf4047-b389-4c4e-9ccc-4bf5232359ef@redhat.com>
From: Tao Tang <tangtao1634@phytium.com.cn>
In-Reply-To: <a2bf4047-b389-4c4e-9ccc-4bf5232359ef@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwsHOkDxxrRv8HAQ--.59627S2
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAGBWsa-c4HhwAEsE
Authentication-Results: hzbj-icmmx-6; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoW7Ww1UWFyDXr18uF1kGF1UAwb_yoW8Aw13pF
 s3JFy3JrW8GF4xC3W3Jr4UWFyrXwn2kr18Jry7trykJr1vyr98Jr1UKw18W34kJry7Xr47
 ZryjqFnrCryUA3DanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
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

Hi Eric,

On 2026/12/4 23:09, Eric Auger wrote:
>
> On 11/14/26 5:17 PM, Tao Tang wrote:
>> Configuration cache entries are keyed by device and SEC_SID, but command
>> invalidation must also select the matching security state.
>>
>> Add SEC_SID-aware configuration cache invalidation helpers and use the
>> command queue state and command SSec field when processing CFGI commands.
>> Keep full-cache invalidation available for operations that require it.
>> Include the issuing and target SEC_SID values in the affected traces.
>>
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> ---
>>   include/hw/arm/smmu-common.h |  5 +++
>>   hw/arm/smmu-common.c         | 82 +++++++++++++++++++++++++++++++++++-
>>   hw/arm/smmuv3.c              | 18 ++++----
>>   hw/arm/trace-events          |  9 ++--
>>   4 files changed, 100 insertions(+), 14 deletions(-)
>>
>> ------------------------------<snip>------------------------------
>>
>>
>>
>> ------------------------------<snip>------------------------------
>>   
>> @@ -343,6 +407,20 @@ void smmu_configs_inv_sdev(SMMUState *s, SMMUDevice *sdev)
>>       g_hash_table_foreach_remove(s->configs, smmu_hash_remove_by_sdev, sdev);
>>   }
>>   
>> +void smmu_configs_inv_sdev_by_sec_sid(SMMUState *s, SMMUDevice *sdev,
>> +                                      SMMUSecSID sec_sid)
>> +{
>> +    SMMUConfigInvSdevInfo info = {
>> +        .sdev = sdev,
>> +        .sec_sid = sec_sid,
>> +    };
>> +
>> +    g_assert(sec_sid < SMMU_SEC_SID_NUM);
> is that needed? Anyway this is shared by all cmdqv commands and not specific to the config cache invalidation, right?

Right, the decoded SEC_SID can only be Non-secure or Secure, so I’ll 
drop the assertion in v7.

>
> Eric> +


Thanks,

Tao

>> +    g_hash_table_foreach_remove(s->configs, smmu_hash_remove_by_sdev_sec,
>> +                                &info);
>> +}
>> +
>>   


