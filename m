Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB85606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b1zOTy41;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Cps7NUoC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZWtk-0003DK-AT; Fri, 04 Dec 2026 12:16:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZWsd-00037T-4n
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 12:15:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZWsa-00014A-QZ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 12:15:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796404527;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bjVTsD8p1KhtxYfZ/NE8Y5dLAxn3LoMTG5d0CbzK8HE=;
 b=b1zOTy41R48PYzMGqgTYJcwn9RtM8AOKn6WAQ55KXN5GLJmmszPnnt/9T6PEVEAHTMJxw+
 lM//Mc9LB11sIy/Y7oDwtBgsxRZngAN7N9IGZx+uiMLdicBm1AISLFy1FS26m4QaxqQ+xo
 sODChNr3BBLllym4qyPaC/uwHM3OcOQ=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-488-QISLwvY4M7KfdhHzt2k7ew-1; Fri, 4 Dec 2026 17:15:25 +0000
X-MC-Unique: QISLwvY4M7KfdhHzt2k7ew-1
X-Mimecast-MFC-AGG-ID: QISLwvY4M7KfdhHzt2k7ew_1796404524
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4915ba023d4so928065f8f.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 09:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796404524; x=1797009324; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bjVTsD8p1KhtxYfZ/NE8Y5dLAxn3LoMTG5d0CbzK8HE=;
 b=Cps7NUoCHln2IFlZ0YUgEveDjxtWlJz5iluVetNOfGhTAzi1dLjPbzaCFtJ/WXU3Ex
 38Gor+RsJcviGoLtOH0HRjolA8UqnDMxct/zaXTftuGUVGvtOJiieATerFFrDImwAXmY
 tMPKkU6aPuQ6j3J7ZNCaHOO8NKA6w3MHd2DIS+SSAzAtcp1dXWz+BhAZv12XlVzNnF4K
 MoAlNcN341rLMbllwZZIhMICzRH52nj0vj4zigvYUii1lOi9lk5/DiUhHEXBPanhSZb0
 vbpNowdwOMhIk9Z2jhteBR1VuUGCwCN2x6WMF4Oc8Cs7CkhVzOupqMGHn3ZWXII4quaN
 XKhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796404524; x=1797009324;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bjVTsD8p1KhtxYfZ/NE8Y5dLAxn3LoMTG5d0CbzK8HE=;
 b=dNAGMku2GNbWtn48RTEMRE5wD0FqCZa348wQTNCPbnRJQ9q6azPArqIU11h2vkNpc2
 VlLUwK9937S63RTYUDr/1/Oqirh0mcq2ad+ZJrqLBjEBcsHGJW1+5yEw4291rjdUgXNN
 f1lx1DSokSc083O7k3tftV6ge89yHIouN+P5pdp+7PpmzDyIpsaSkF2xlfRVERFxT30H
 1qIVLJ3aQnbVXhQi8TsUbjeyK9DWrSEO5HAMyFRK9mEC4G+Z/EKKe2bJpzjuPw8u3rx6
 1VGym6wXL3ZBSV7pEPz9AquBdMzjHXEG8wGIJwR01mEVs6XceOoB4TkNpGo2zgBHLP9k
 rn7A==
X-Forwarded-Encrypted: i=1;
 AL+hErEHCRlSwjjXTOI1zNDDcdxZaXfJYBeai+8jzyVs/AgM0N68mjBH8sVKVCO95JXspd6ZZXw1UD513l8e@nongnu.org
X-Gm-Message-State: AB4q+uGpaPZ9TBE7SJq1edIJYusBJMY3GvVRes1jE5CRASbS67h62L+l
 Ep9Qxgs3Wf3ptyJiFlUIDFPBD2gCINkku6oRW1jfWT8jHfeqWEchqSBBmpgNGMrjrez3ybJboRI
 ETq+xDuQY61mL8FvM6mb9X1XZH/8wG/c7Pjzf/xwCgKWjAFxcqU3Bv0kW
X-Gm-Gg: AZFdTZcp4WZqD4DBpOTbm/BC1l8DHgCA7/HIVxmodYhf+NA0SRE9apm/iNaTpS8rwDn
 L+7tfKtnY8TvbRAvxTEtDSjZL/6sBPu0xoT3nPe9hYneXG+gcPvFKKwpQDwOxQsTVkQQZqQJCyw
 Ufd36sI0RNjnvBuzDNPGf0G42Xx+46zv5uUhl+Bc4gmG4IxN40BtTsv7ODQs8qIxwxiCJATW8hc
 5HBcHZYJ896L9u+bFsxTo6rvDh2heKiK+bEfF1qXTXCRWfOSDDjq/Ze+MQxdKtuvnpXP1uumqWw
 PBcX6pqDQsssZsVWthtF3LpcjxV6xyC7+ECGRBOXI/x5wLf/qbFYsO2ktMbjf/VokCbeAvN9+D+
 vH7/X64YRD+/YDt+alSgydnpT593eo7fzcKJnnRKyBddDKci00cMphNl+S1mr5je7aVtSGFD29v
 7xUHZ3vLw+w2CN9Hc=
X-Received: by 2002:a05:6000:27c1:b0:48e:88e2:fe6a with SMTP id
 ffacd0b85a97d-4d1eb1251a8mr3552709f8f.49.1796404523928; 
 Fri, 04 Dec 2026 09:15:23 -0800 (PST)
X-Received: by 2002:a05:6000:27c1:b0:48e:88e2:fe6a with SMTP id
 ffacd0b85a97d-4d1eb1251a8mr3552668f8f.49.1796404523438; 
 Fri, 04 Dec 2026 09:15:23 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41d6asm6255032f8f.25.2026.12.04.09.15.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 09:15:22 -0800 (PST)
Message-ID: <5da8638a-1521-4193-9340-34fee1969ee8@redhat.com>
Date: Fri, 4 Dec 2026 18:15:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 17/35] hw/arm/smmuv3: Scope IOTLB invalidation by
 SEC_SID
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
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
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axGRCCBW8IGlWca1@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 4:55 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:17:51AM +0800, Tao Tang wrote:
>> IOTLB invalidation must select the security state represented in the
>> cache key. Add SEC_SID matching to the invalidation helpers and propagate
>> the command queue or command-selected state through TLBI handling.
>>
>> Select stage-2 capability from the issuing command queue when deciding
>> whether to match VMID, including SEL2 for the Secure command queue.
>> Preserve full-cache invalidation for operations that require it and
>> include SEC_SID in the affected invalidation traces.
>>
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> ---
>>  include/hw/arm/smmu-common.h |  1 +
>>  hw/arm/smmu-common.c         | 18 +++++++++++
>>  hw/arm/smmuv3.c              | 62 +++++++++++++++++++++++++++++-------
>>  hw/arm/trace-events          |  3 +-
>>  4 files changed, 71 insertions(+), 13 deletions(-)
>>
>> diff --git a/include/hw/arm/smmu-common.h b/include/hw/arm/smmu-common.h
>> index 49b86cede47..a21c6061808 100644
>> --- a/include/hw/arm/smmu-common.h
>> +++ b/include/hw/arm/smmu-common.h
>> @@ -269,6 +269,7 @@ SMMUIOTLBKey smmu_get_iotlb_key(int asid, int vmid, uint64_t iova,
>>                                  uint8_t tg, uint8_t level, SMMUSecSID sec_sid);
>>  SMMUConfigKey smmu_get_config_key(SMMUDevice *sdev, SMMUSecSID sec_sid);
>>  void smmu_iotlb_inv_all(SMMUState *s);
>> +void smmu_iotlb_inv_by_sec_sid(SMMUState *s, SMMUSecSID sec_sid);
>>  void smmu_iotlb_inv_asid_vmid(SMMUState *s, int asid, int vmid,
>>                                SMMUSecSID sec_sid);
>>  void smmu_iotlb_inv_vmid(SMMUState *s, int vmid, SMMUSecSID sec_sid);
>> diff --git a/hw/arm/smmu-common.c b/hw/arm/smmu-common.c
>> index f6ad89208ac..0408fd25b3a 100644
>> --- a/hw/arm/smmu-common.c
>> +++ b/hw/arm/smmu-common.c
>> @@ -222,12 +222,30 @@ void smmu_iotlb_insert(SMMUState *bs, SMMUTransCfg *cfg, SMMUTLBEntry *new,
>>      g_hash_table_insert(bs->iotlb, key, new);
>>  }
>>  
>> +static gboolean smmu_hash_remove_by_sec_sid(gpointer key, gpointer value,
>> +                                            gpointer user_data)
>> +{
>> +    SMMUIOTLBKey *iotlb_key = (SMMUIOTLBKey *)key;
>> +    SMMUSecSID *sec_sid = (SMMUSecSID *)user_data;
>> +
>> +    return SMMU_IOTLB_SEC_SID(*iotlb_key) == *sec_sid;
>> +}
>> +
>>  void smmu_iotlb_inv_all(SMMUState *s)
>>  {
>>      trace_smmu_iotlb_inv_all();
>>      g_hash_table_remove_all(s->iotlb);
>>  }
>>  
>> +void smmu_iotlb_inv_by_sec_sid(SMMUState *s, SMMUSecSID sec_sid)
>> +{
>> +    g_assert(sec_sid < SMMU_SEC_SID_NUM);
>> +
>> +    trace_smmu_iotlb_inv_by_sec_sid(sec_sid);
>> +    g_hash_table_foreach_remove(s->iotlb, smmu_hash_remove_by_sec_sid,
>> +                                &sec_sid);
>> +}
>> +
>>  static gboolean smmu_hash_remove_by_asid_vmid(gpointer key, gpointer value,
>>                                                gpointer user_data)
>>  {
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index 41fa7271d8d..fc5cd46d1a8 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -1340,7 +1340,7 @@ static void smmuv3_inv_notifiers_all(SMMUState *s, SMMUSecSID sec_sid)
>>  }
>>  
>>  static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
>> -                               SMMUSecSID sec_sid)
>> +                               SMMUSecSID sec_sid, bool use_vmid)
>>  {
>>      dma_addr_t end, addr = CMD_ADDR(cmd);
>>      uint8_t type = CMD_TYPE(cmd);
>> @@ -1353,10 +1353,8 @@ static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
>>      uint64_t num_pages;
>>      uint8_t granule;
>>      int asid = -1;
>> -    SMMUv3State *smmuv3 = ARM_SMMUV3(s);
>>  
>> -    /* Only consider VMID if stage-2 is supported. */
>> -    if (STAGE2_SUPPORTED(smmuv3)) {
>> +    if (use_vmid) {
>>          vmid = CMD_VMID(cmd);
>>      }
>>  
>> @@ -1403,6 +1401,26 @@ static void smmuv3_range_inval(SMMUState *s, Cmd *cmd, SMMUStage stage,
>>      }
>>  }
>>  
>> +static inline bool
>> +smmu_cmdq_stage2_supported(SMMUv3State *s, SMMUSecSID sec_sid)
>> +{
>> +    /* IDR0.S2P: Stage 2 translation supported */
>> +    bool s2p = STAGE2_SUPPORTED(s);
>> +    if (!s2p) {
>> +        return false;
>> +    }
>> +
>> +    /*
>> +     * For Secure Command queue, Secure stage 2 is additionally gated by SEL2
>> +     * (SEL2 is 0 if S2P is 0).
>> +     */
>> +    if (sec_sid == SMMU_SEC_SID_S) {
>> +        return FIELD_EX32(s->bank[SMMU_SEC_SID_S].idr[1], S_IDR1, SEL2);
>> +    }
> 
> This is never true, I'd suggest to drop it for now and make this helper
> simpler, but no strong opinion.

+1

We said that SEL2 is not something in the scope of this series so let's stick to that. Pls Revert smmu_cmdq_stage2_supported() changes and just keep STAGE2_SUPPORTED() for now. > 
>> +
>> +    return true;
>> +}
>> +
>>  static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>  {
>>      SMMUState *bs = ARM_SMMU(s);
>> @@ -1412,6 +1430,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>      SMMUCommandType type = 0;
>>      MemTxAttrs attrs = smmu_get_txattrs(sec_sid);
>>      AddressSpace *as = smmu_get_address_space(bs, sec_sid);
>> +    bool queue_stage2_supported = smmu_cmdq_stage2_supported(s, sec_sid);
>>  
>>      if (!smmuv3_cmdq_enabled(s, sec_sid)) {
>>          return 0;
>> @@ -1542,7 +1561,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>               * VMID is only matched when stage 2 is supported, otherwise set it
>>               * to -1 as the value used for stage-1 only VMIDs.
>>               */
>> -            if (STAGE2_SUPPORTED(s)) {
>> +            if (queue_stage2_supported) {
>>                  vmid = CMD_VMID(&cmd);
>>              }
>>  
>> @@ -1568,30 +1587,49 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>               * If stage-2 is supported, invalidate for this VMID only, otherwise
>>               * invalidate the whole thing.
>>               */
>> -            if (STAGE2_SUPPORTED(s)) {
>> +            if (queue_stage2_supported) {
>>                  vmid = CMD_VMID(&cmd);
>>                  trace_smmuv3_cmdq_tlbi_nh(sec_sid, vmid);
>>                  smmu_iotlb_inv_vmid_s1(bs, vmid, sec_sid);
>>                  break;
>>              }
>> -            QEMU_FALLTHROUGH;
>> +            trace_smmuv3_cmdq_tlbi_nh(sec_sid, vmid);
>> +            smmuv3_inv_notifiers_all(bs, sec_sid);
>> +            smmu_iotlb_inv_by_sec_sid(bs, sec_sid);
>> +            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>> +                cmd_error = SMMU_CERROR_ILL;
>> +                break;
>> +            }
>> +            break;
>>          }
>>          case SMMU_CMD_TLBI_NSNH_ALL:
>> -            trace_smmuv3_cmdq_tlbi_nsnh();
>> -            smmuv3_inv_notifiers_all(bs, SMMU_SEC_SID_NS);
>> -            smmu_iotlb_inv_all(bs);
>> +        {
>> +            /*
>> +             * CMD_TLBI_NSNH_ALL targets Non-secure entries when issued from the
>> +             * Non-secure or Secure Command queue, but Realm entries when issued
>> +             * from the Realm Command queue.
>> +             * (IHI 0070G.b) 4.4.4.1 CMD_TLBI_NSNH_ALL, Page 194
>> +             */
>> +            SMMUSecSID target_sec_sid = sec_sid > SMMU_SEC_SID_S ?
>> +                                        sec_sid : SMMU_SEC_SID_NS;
> 
> I think the realm comments are confusing, and target_sec_sid is always
> NS now, so I'd suggest just to remove this for now until realms are
> supported and keep the switch case as it was.

+1 Same for Realm. It is sufficiently complex like that ;-)

Eric> 
> Thanks,
> Mostafa
> 
>> +
>> +            trace_smmuv3_cmdq_tlbi_nsnh(sec_sid, target_sec_sid);
>> +            smmuv3_inv_notifiers_all(bs, target_sec_sid);
>> +            smmu_iotlb_inv_by_sec_sid(bs, target_sec_sid);
>>              if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>>                  cmd_error = SMMU_CERROR_ILL;
>>                  break;
>>              }
>>              break;
>> +        }
>>          case SMMU_CMD_TLBI_NH_VAA:
>>          case SMMU_CMD_TLBI_NH_VA:
>>              if (!STAGE1_SUPPORTED(s)) {
>>                  cmd_error = SMMU_CERROR_ILL;
>>                  break;
>>              }
>> -            smmuv3_range_inval(bs, &cmd, SMMU_STAGE_1, SMMU_SEC_SID_NS);
>> +            smmuv3_range_inval(bs, &cmd, SMMU_STAGE_1, sec_sid,
>> +                               queue_stage2_supported);
>>              if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>>                  cmd_error = SMMU_CERROR_ILL;
>>                  break;
>> @@ -1620,7 +1658,7 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>               * As currently only either s1 or s2 are supported
>>               * we can reuse same function for s2.
>>               */
>> -            smmuv3_range_inval(bs, &cmd, SMMU_STAGE_2, SMMU_SEC_SID_NS);
>> +            smmuv3_range_inval(bs, &cmd, SMMU_STAGE_2, SMMU_SEC_SID_NS, true);
>>              break;
>>          case SMMU_CMD_ATC_INV:
>>          {
>> diff --git a/hw/arm/trace-events b/hw/arm/trace-events
>> index ea525a81b3f..4130d16fad5 100644
>> --- a/hw/arm/trace-events
>> +++ b/hw/arm/trace-events
>> @@ -19,6 +19,7 @@ smmu_ptw_page_pte(int stage, int level,  uint64_t iova, uint64_t baseaddr, uint6
>>  smmu_ptw_block_pte(int stage, int level, uint64_t baseaddr, uint64_t pteaddr, uint64_t pte, uint64_t iova, uint64_t gpa, int bsize_mb) "stage=%d level=%d base@=0x%"PRIx64" pte@=0x%"PRIx64" pte=0x%"PRIx64" iova=0x%"PRIx64" block address = 0x%"PRIx64" block size = %d MiB"
>>  smmu_get_pte(uint64_t baseaddr, int index, uint64_t pteaddr, uint64_t pte) "baseaddr=0x%"PRIx64" index=0x%x, pteaddr=0x%"PRIx64", pte=0x%"PRIx64
>>  smmu_iotlb_inv_all(void) "IOTLB invalidate all"
>> +smmu_iotlb_inv_by_sec_sid(int sec_sid) "IOTLB invalidate sec_sid=%d"
>>  smmu_iotlb_inv_asid_vmid(int sec_sid, int asid, int vmid) "IOTLB invalidate sec_sid=%d asid=%d vmid=%d"
>>  smmu_iotlb_inv_vmid(int sec_sid, int vmid) "IOTLB invalidate sec_sid=%d vmid=%d"
>>  smmu_iotlb_inv_vmid_s1(int sec_sid, int vmid) "IOTLB invalidate S1 sec_sid=%d vmid=%d"
>> @@ -60,7 +61,7 @@ smmuv3_config_cache_hit(uint32_t sid, uint32_t hits, uint32_t misses, uint32_t p
>>  smmuv3_config_cache_miss(uint32_t sid, uint32_t hits, uint32_t misses, uint32_t perc) "Config cache MISS for sid=0x%x (hits=%d, misses=%d, hit rate=%d)"
>>  smmuv3_range_inval(int sec_sid, int vmid, int asid, uint64_t addr, uint8_t tg, uint64_t num_pages, uint8_t ttl, bool leaf, int stage) "sec_sid=%d vmid=%d asid=%d addr=0x%"PRIx64" tg=%d num_pages=0x%"PRIx64" ttl=%d leaf=%d stage=%d"
>>  smmuv3_cmdq_tlbi_nh(int sec_sid, int vmid) "sec_sid=%d vmid=%d"
>> -smmuv3_cmdq_tlbi_nsnh(void) ""
>> +smmuv3_cmdq_tlbi_nsnh(int sec_sid, int target_sec_sid) "cmdq_sec_sid=%d target_sec_sid=%d"
>>  smmuv3_cmdq_tlbi_nh_asid(int sec_sid, int asid) "sec_sid=%d asid=%d"
>>  smmuv3_cmdq_tlbi_s12_vmid(int vmid) "vmid=%d"
>>  smmuv3_notify_flag_add(const char *iommu) "ADD SMMUNotifier node for iommu mr=%s"
>> -- 
>> 2.34.1
>>
> 


