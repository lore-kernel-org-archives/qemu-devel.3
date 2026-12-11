Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83621606A688
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:31:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbv5q-0000xm-MM; Fri, 11 Dec 2026 02:31:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xbv5Z-0000wh-Gq; Fri, 11 Dec 2026 02:30:45 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xbv5R-0007n8-GA; Fri, 11 Dec 2026 02:30:45 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwCnr5+Rphtr7pP5Bw--.55246S2; 
 Fri, 11 Dec 2026 15:30:25 +0800 (CST)
Received: from [10.31.91.158] (unknown [218.76.62.144])
 by mail (Coremail) with SMTP id AQAAf8DwwXOQphtrBpQHAQ--.53596S2;
 Fri, 11 Dec 2026 15:30:24 +0800 (CST)
Message-ID: <2b96a16c-8747-4474-a8a4-24f67aff5882@phytium.com.cn>
Date: Fri, 11 Dec 2026 15:30:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 13/35] hw/arm/smmuv3: Pass sec_sid into cmdq consume
 path
To: Mostafa Saleh <smostafa@google.com>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-4-tangtao1634@phytium.com.cn>
 <axGQAgs37K1ktzda@google.com>
From: Tao Tang <tangtao1634@phytium.com.cn>
In-Reply-To: <axGQAgs37K1ktzda@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwwXOQphtrBpQHAQ--.53596S2
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAFBWsZrE4HBwAVsE
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoWxXFyxXFW8urWxXF1ftFW7CFg_yoW7Jr48pr
 W8G3ZxWw4rtF93CFyagw48uFySqwsFkrn8JrWjg3Wruw1vyrnxXrWqkr1ru34Dury0qw4x
 Zay8uan8u3WYy3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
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

On 2026/12/3 23:51, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:17:47AM +0800, Tao Tang wrote:
>> Make smmuv3_cmdq_consume() security-state aware by passing sec_sid
>> from smmu_writel() call sites (CR0/GERRORN/CMDQ_PROD paths), instead
>> of hardcoding Non-secure state. The related AddressSpace and MemTxAttrs
>> are also obtained based on sec_sid.
>>
>> Also move CMD_SSEC legality checking to a single early check before
>> command dispatch: Secure commands are rejected on Non-secure queues
>> (including future Realm queue) with CERROR_ILL. This removes duplicated
>> per-command checks in CFGI handlers.
>>
>> Finally, extend cmdq trace output with sec_sid so command processing
>> can be correlated with the correct security bank.
>>
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> Reviewed-by: Eric Auger <eric.auger@redhat.com>
>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
>> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
>> Reviewed-by: Mostafa Saleh <smostafa@google.com>
>> ---
>>   hw/arm/smmuv3.c     | 47 +++++++++++++++++++++------------------------
>>   hw/arm/trace-events |  2 +-
>>   2 files changed, 23 insertions(+), 26 deletions(-)
>>
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index 63a77368035..55b3970bbf2 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -112,14 +112,14 @@ static void smmuv3_write_gerrorn(SMMUv3State *s, uint32_t new_gerrorn)
>>       trace_smmuv3_write_gerrorn(toggled & pending, bank->gerrorn);
>>   }
>>   
>> -static inline MemTxResult queue_read(SMMUQueue *q, Cmd *cmd)
>> +static inline MemTxResult queue_read(SMMUQueue *q, Cmd *cmd,
>> +                                     AddressSpace *as, MemTxAttrs attrs)
>>   {
>>       dma_addr_t addr = Q_CONS_ENTRY(q);
>>       MemTxResult ret;
>>       int i;
>>   
>> -    ret = dma_memory_read(&address_space_memory, addr, cmd, sizeof(Cmd),
>> -                          MEMTXATTRS_UNSPECIFIED);
>> +    ret = dma_memory_read(as, addr, cmd, sizeof(Cmd), attrs);
>>       if (ret != MEMTX_OK) {
>>           return ret;
>>       }
>> @@ -1384,14 +1384,15 @@ static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
>>       }
>>   }
>>   
>> -static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp)
>> +static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>   {
>>       SMMUState *bs = ARM_SMMU(s);
>>       SMMUCmdError cmd_error = SMMU_CERROR_NONE;
>> -    SMMUSecSID sec_sid = SMMU_SEC_SID_NS;
>>       SMMUv3RegBank *bank = smmuv3_bank(s, sec_sid);
>>       SMMUQueue *q = &bank->cmdq;
>>       SMMUCommandType type = 0;
>> +    MemTxAttrs attrs = smmu_get_txattrs(sec_sid);
>> +    AddressSpace *as = smmu_get_address_space(bs, sec_sid);
>>   
>>       if (!smmuv3_cmdq_enabled(s, sec_sid)) {
>>           return 0;
>> @@ -1406,19 +1407,30 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp)
>>       while (!smmuv3_q_empty(q)) {
>>           uint32_t pending = bank->gerror ^ bank->gerrorn;
>>           Cmd cmd;
>> +        SMMUSecSID ssec = SMMU_SEC_SID_NS;
> ssec is overridden below, so no need to init it here.
>
>>   
>> -        trace_smmuv3_cmdq_consume(Q_PROD(q), Q_CONS(q),
>> +        trace_smmuv3_cmdq_consume(sec_sid, Q_PROD(q), Q_CONS(q),
>>                                     Q_PROD_WRAP(q), Q_CONS_WRAP(q));
>>   
>>           if (FIELD_EX32(pending, GERROR, CMDQ_ERR)) {
>>               break;
>>           }
>>   
>> -        if (queue_read(q, &cmd) != MEMTX_OK) {
>> +        if (queue_read(q, &cmd, as, attrs) != MEMTX_OK) {
>>               cmd_error = SMMU_CERROR_ABT;
>>               break;
>>           }
>>   
>> +        ssec = CMD_SSEC(&cmd) ? SMMU_SEC_SID_S : SMMU_SEC_SID_NS;
>> +        /*
>> +         * A command with SSec == 1 is illegal on Non-secure and Realm Command
>> +         * queues and raises CERROR_ILL, as specified by (IHI 0070G.b) 4.1.6.
>> +         */
>> +        if (ssec && sec_sid != SMMU_SEC_SID_S) {
>> +            cmd_error = SMMU_CERROR_ILL;
>> +            break;
>> +        }
> Not all commands have this bit, AFAICT, the other possible value is
> RES0, so that check won't hurt but it can be more consistent.


Thanks for the advice. I’ll drop the redundant initialization and decode 
SSec only for opcodes that define it. Here’s what the code would look like:

```C

SMMUSecSID ssec;
....


type = CMD_TYPE(&cmd);
switch (type) {
case SMMU_CMD_PREFETCH_CONFIG:
case SMMU_CMD_PREFETCH_ADDR:
case SMMU_CMD_CFGI_STE:
case SMMU_CMD_CFGI_STE_RANGE:
case SMMU_CMD_CFGI_CD:
case SMMU_CMD_CFGI_CD_ALL:
case SMMU_CMD_RESUME:
case SMMU_CMD_STALL_TERM:
     ssec = CMD_SSEC(&cmd) ? SMMU_SEC_SID_S : SMMU_SEC_SID_NS;
     break;
default:
     ssec = SMMU_SEC_SID_NS;
     break;
}

if (smmu_sec_sid_is_secure(ssec) &&
     !smmu_sec_sid_is_secure(sec_sid)) {
     cmd_error = SMMU_CERROR_ILL;
     break;
}

```


Best regard,

Tao

>
> Thanks,
> Mostafa
>
>> +
>>           type = CMD_TYPE(&cmd);
>>   
>>           trace_smmuv3_cmdq_opcode(smmu_cmd_string(type));
>> @@ -1438,11 +1450,6 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp)
>>


