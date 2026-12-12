Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF88606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:21:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcJHq-0007RX-NG; Sat, 12 Dec 2026 04:21:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xcJHm-0007R4-Gi; Sat, 12 Dec 2026 04:20:58 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xcJHj-0008K0-SF; Sat, 12 Dec 2026 04:20:58 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwDn7dHsER1rFR4ICA--.16995S2; 
 Sat, 12 Dec 2026 17:20:44 +0800 (CST)
Received: from [10.31.91.158] (unknown [218.76.62.144])
 by mail (Coremail) with SMTP id AQAAf8DwSHXqER1rqRkIAQ--.59755S2;
 Sat, 12 Dec 2026 17:20:42 +0800 (CST)
Message-ID: <f64a41c4-dd75-4c95-b2a3-0a4387220fd1@phytium.com.cn>
Date: Sat, 12 Dec 2026 17:20:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 27/35] hw/arm/smmuv3: Route IRQ and GERROR handling by
 SEC_SID
To: Mostafa Saleh <smostafa@google.com>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Leif Lindholm <leif.lindholm@oss.qualcomm.com>,
 Eric Auger <eric.auger@redhat.com>, "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114160501.3626474-1-tangtao1634@phytium.com.cn>
 <axHZ0BBNJIKhBSdB@google.com>
From: Tao Tang <tangtao1634@phytium.com.cn>
In-Reply-To: <axHZ0BBNJIKhBSdB@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwSHXqER1rqRkIAQ--.59755S2
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAGBWsa-c4HhwAIsI
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoW3WF13Wry7Zr1UuF15CFy8Xwb_yoW7Gw1rpw
 s3A3ZIkrW8GF1fWr1Igw47ZasxGw1vyw1rCr4UGa1rCw1Ykrn0vr1UWF1I9ryDurZ5Xw4j
 q3W8XF17uw15ArJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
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

Hi Mostafa,

On 2026/12/4 05:06, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:05:01AM +0800, Tao Tang wrote:
>> Interrupt and global error handling currently always selects the
>> Non-secure register bank, even when the event or command originates
>> from the Secure programming interface. This splits CMDQ_CONS.ERR from
>> GERROR.CMDQ_ERR and prevents Secure software from acknowledging the
>> error through S_GERRORN.
>>
>> Pass SEC_SID through the IRQ and GERROR helpers and all queue call
>> sites so interrupt enable checks, global error reporting, and
>> acknowledgement use the originating programming-interface bank.
>>
>> Add separate wired interrupt outputs for Secure EventQ, CMD_SYNC
>> and GERROR. Select the output by SEC_SID, register the new outputs
>> and wire them to the GIC on virt and sbsa-ref. Adjust the CMDQV ACPI
>> interrupt index to account for the additional SMMU outputs.
>>
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> Reviewed-by: Eric Auger <eric.auger@redhat.com>
>> ---
>>   include/hw/arm/smmuv3.h  | 11 ++++++++++-
>>   include/hw/arm/virt.h    |  1 +
>>   hw/arm/sbsa-ref.c        |  8 ++++++++
>>   hw/arm/smmuv3.c          | 41 ++++++++++++++++++++++++++++------------
>>   hw/arm/virt-acpi-build.c |  3 ++-
>>   hw/arm/virt.c            |  7 +++++++
>>   6 files changed, 57 insertions(+), 14 deletions(-)
>>
>> diff --git a/include/hw/arm/smmuv3.h b/include/hw/arm/smmuv3.h
>> index 8cd2edc3412..cb05cb19e32 100644
>> --- a/include/hw/arm/smmuv3.h
>> +++ b/include/hw/arm/smmuv3.h
>> @@ -57,6 +57,14 @@ typedef struct SMMUv3RegBank {
>>       SMMUQueue eventq, cmdq;
>>   } SMMUv3RegBank;
>>   
>> +enum {
>> +    SMMU_IRQ_NUM_NS = 4,
>> +    SMMU_IRQ_S_EVTQ = SMMU_IRQ_NUM_NS,
>> +    SMMU_IRQ_S_CMD_SYNC,
>> +    SMMU_IRQ_S_GERROR,
>> +    SMMU_IRQ_NUM,
>> +};
> Why not extend enum SMMUIrq instead of adding a new one?
......
>
> Thanks,
> Mostafa
>
>> ------------------------------<snip>------------------------------
>>
>>
>>
>> ------------------------------<snip>------------------------------
>>
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index 54647964c21..97a8663349e 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -49,23 +49,30 @@
>>    *
>>    * @irq: irq type
>>    * @gerror_mask: mask of gerrors to toggle (relevant if @irq is GERROR)
>> + * @sec_sid: security state of the programming interface
>>    */
>>   static void smmuv3_trigger_irq(SMMUv3State *s, SMMUIrq irq,
>> -                               uint32_t gerror_mask)
>> +                               uint32_t gerror_mask, SMMUSecSID sec_sid)
>>   {
>> -    SMMUSecSID sec_sid = SMMU_SEC_SID_NS;
>>       SMMUv3RegBank *bank = smmuv3_bank(s, sec_sid);
>> +    int irq_index = irq;
>>   
>>       bool pulse = false;
>>   
>>       switch (irq) {
>>       case SMMU_IRQ_EVTQ:
>> +        if (sec_sid == SMMU_SEC_SID_S) {
>> +            irq_index = SMMU_IRQ_S_EVTQ;
>> +        }
>
> Instead of these repeated checks, I wonder if we can do better, as
> having one bit in index for the secure interrupt that can be or-ed
> with the NS one or add an S_IRQ offset.


Makes sense. I'll extend SMMUIrq and use an offset for Secure IRQs to 
avoid repeating the SEC_SID checks. Here's what I have in mind:


```

typedef enum {
     SMMU_IRQ_EVTQ,
     SMMU_IRQ_PRIQ,
     SMMU_IRQ_CMD_SYNC,
     SMMU_IRQ_GERROR,
     SMMU_IRQ_NUM_NS,

     SMMU_IRQ_S_EVTQ = SMMU_IRQ_NUM_NS,
     SMMU_IRQ_S_CMD_SYNC,
     SMMU_IRQ_S_GERROR,
     SMMU_IRQ_NUM,
} SMMUIrq;


static void smmuv3_trigger_irq(SMMUv3State *s, SMMUIrq irq,
                                uint32_t gerror_mask, SMMUSecSID sec_sid)
{
     SMMUv3RegBank *bank = smmuv3_bank(s, sec_sid);
     int irq_index = irq;
     bool pulse = false;

     switch (irq) {
     case SMMU_IRQ_EVTQ:
         pulse = smmuv3_eventq_irq_enabled(s, sec_sid);
         break;
     case SMMU_IRQ_PRIQ:


........


     }

     if (pulse) {
         if (smmu_sec_sid_is_secure(sec_sid)) {
             irq_index += SMMU_IRQ_NUM_NS;
             /* Secure IRQs omit PRIQ, so shift later indices down by 
one. */
             if (irq > SMMU_IRQ_PRIQ) {
                 irq_index--;
             }
         }
         trace_smmuv3_trigger_irq(irq_index);
         qemu_irq_pulse(s->irq[irq_index]);
     }
}


```

This should also make it easier to add Realm support in the future.

Thanks,
Tao
>
>>           pulse = smmuv3_eventq_irq_enabled(s, sec_sid);
>>           break;
>>       case SMMU_IRQ_PRIQ:
>>           qemu_log_mask(LOG_UNIMP, "PRI not yet supported\n");
>>           break;
>>       case SMMU_IRQ_CMD_SYNC:
>> +        if (sec_sid == SMMU_SEC_SID_S) {
>> +            irq_index = SMMU_IRQ_S_CMD_SYNC;
>> +        }
>>           pulse = true;
>>           break;
>>       case SMMU_IRQ_GERROR:
>> @@ -73,6 +80,9 @@ static void smmuv3_trigger_irq(SMMUv3State *s, SMMUIrq irq,
>>           uint32_t pending = bank->gerror ^ bank->gerrorn;
>>           uint32_t new_gerrors = ~pending & gerror_mask;
>>   
>> +        if (sec_sid == SMMU_SEC_SID_S) {
>> +            irq_index = SMMU_IRQ_S_GERROR;
>> +        }
>>           if (!new_gerrors) {
>>               /* only toggle non pending errors */
>>               return;
>>


