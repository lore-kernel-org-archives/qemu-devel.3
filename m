Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78E2606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MjDKOHDb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dDNnwofH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxwp-0000WX-Bj; Tue, 08 Dec 2026 11:21:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xaxwg-0000Ub-OX
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:21:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xaxwe-0002kb-9l
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:21:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796746894;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ZNh5SPC/Nlr6Ork5fZbLYyz+sJXhgGDEr9T9nl0HwxE=;
 b=MjDKOHDbKYv+6xLuNOQ/99G9FbEfF+QwVmUGDTGWtn1JQrRyM0QBKZ/1S0sXk19w4vVkQ9
 6NRetLMx3aRTUzeIGgzY5vqzEDxTeeWd6HF6hMw+pyBbCYNe54OFjhqC1PKdyjbEMbBG0z
 N11s9y6jwgF/iJgyzWSSJyqGbErbAFY=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-610-1id0EikrOAmvZpXnyCeCiw-1; Tue, 8 Dec 2026 16:21:30 +0000
X-MC-Unique: 1id0EikrOAmvZpXnyCeCiw-1
X-Mimecast-MFC-AGG-ID: 1id0EikrOAmvZpXnyCeCiw_1796746890
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bb67b2c00cso7886745e9.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796746889; x=1797351689; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZNh5SPC/Nlr6Ork5fZbLYyz+sJXhgGDEr9T9nl0HwxE=;
 b=dDNnwofH02T9fepggYhXT0WHSVmJ3xcVg/3Mzjx5wOQcH9Cv0RZxqBRv4Kh7pv4I2I
 qHI0WvK8EcoYDNTq0j5dNjf7DOmk+Rw852XAFBWuQgdeeVbVTInAF+zcnB3JDr1ejM75
 sjKKCtOk9w5TsyhhgdHzOCg2McPu6M6xEN3hnE22RumwbEMscdK5RuX9O2S5eBsmzeJE
 MitF2lzWKAkO2+OrxNmLoh2I0KOR/c6hF1AVKdcLcpCaj+A3iVKtqQ2TkbVQWvkeR8kl
 eUxoaq8/puTe6kFwzkqP3xRqwhKdLaqc3wGZ9I29jBk07vK9iNNBY6ml5hEE34GobDAb
 AKIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796746889; x=1797351689;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZNh5SPC/Nlr6Ork5fZbLYyz+sJXhgGDEr9T9nl0HwxE=;
 b=j4YHsyJNa9zJZ+Svi8Md9kMhJu+n2meOvsAU3McNbDyK4hcr5MVIKsnHVKQcNiMzJL
 ZqAI6OaJX6oyRXlvr6lrZWFz+aLAlVQb/tlMQ1vZybu4RimA9407j1SIZXzJNpUkeE+B
 o6oWAncZbSkgkcbTBJA1Na4RaKVMusaptYap0p/QfT5Wt+CG0VZYMzDxiATAr8uanYtz
 9m4ZySEL20da9F3RrQOPalFlhZKNJk0PJkoXqAIhMuQ7K+WfCL5gMqHB2NCEH0URP8MS
 WCd5n2O65l5jJAbhn7duRLpOKqGRUjkllJEV1gkO/e6YJ5zrvMCVFMAVN9jZx3Mgf87g
 TlIg==
X-Forwarded-Encrypted: i=1;
 AL+hErFd5F4ka8ZUrT2wcfv1Gotm+O+9Jvuw45NGpJJuf8cFN9txEMWuXxJ3EOQ1/4vSDncJ3cZFu0qlA3S4@nongnu.org
X-Gm-Message-State: APuU4Z9hxz1jns8qWtBbt4GmW4CZYuRMYaSULyVVQxYWRnJGgKd8I3R9
 +Hl/J7O+H3AiuSzizTrWpSIe5WVNroE7CTKCWYuf/cayYG8S4rlC1H5EPLuz4ARZEILuxuWQHUD
 R5WhsnyrkjSTzctGFsBNCJXX+hMEjD5QmOjgoOGL1VU4bNkiLCS13M95u
X-Gm-Gg: AZFdTZd5Cuhcd7v3RcQCbsgKWVdgvAHVdOcg3RAq1OEowsErdGUVHwqOVTVoOXnmNsR
 yB2bh27IFYI7YfrPZQicUwf+1QVg1ghTDZLeNIW7s4qeibhM3ECBZ05dlKDukojfcOGdNB/itJf
 eyaIzratncKknzG8hZF5dBHRtA+Reb9mkwUXnuruFlghWNHh2KtENkBvuJXdwDhFjZgYTTV7GqM
 miYuyDvJDaNvgiIRsll8qlhCcBV7WtK78c7y8ZmcZjtU1Ksu06SbRcCN2P5gXzYyc2FLD30Qlp1
 /bbXFgKuwxlDk223ymJvB6hFV+Z71izRfLGlj5RsGULMa8BFYHzmRGxbsTPWChRVn87q0n0YlsV
 Cx8fx34jbH+97wpmSMZ00SqZlOAY2NgMexfgy+HCttBBcCDE2Lyg08VM0bg6JaLEvbGYuW1FcEY
 ael7fJOk4ahnvVgVs=
X-Received: by 2002:a05:600c:5253:b0:4bb:5e8a:7c9c with SMTP id
 5b1f17b1804b1-4bc06c688d3mr74992465e9.7.1796746889447; 
 Tue, 08 Dec 2026 08:21:29 -0800 (PST)
X-Received: by 2002:a05:600c:5253:b0:4bb:5e8a:7c9c with SMTP id
 5b1f17b1804b1-4bc06c688d3mr74991805e9.7.1796746888977; 
 Tue, 08 Dec 2026 08:21:28 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be58f7sm46892f8f.12.2026.12.08.08.21.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:21:28 -0800 (PST)
Message-ID: <772d7b23-862c-4b3c-ac95-af1152a8d90e@redhat.com>
Date: Tue, 8 Dec 2026 17:21:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 19/35] hw/arm/smmuv3: Keep accelerated invalidation
 Non-secure-only
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161753.3645568-10-tangtao1634@phytium.com.cn>
 <axGRWbjBIhjYm50k@google.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axGRWbjBIhjYm50k@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/3/26 4:57 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:17:53AM +0800, Tao Tang wrote:
>> The accelerated backend supports only the Non-secure programming
>> interface. Filter configuration and TLB invalidations by their target
>> SEC_SID in the command handlers before calling the backend. Keep the
>> backend APIs unchanged.
>>
>> A legal ATC invalidation still targets Non-secure streams when issued
>> from a Secure command queue. Continue forwarding Non-secure stage-1
>> CMD_TLBI_NH_ALL to the host.
>>
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> ---
>>  hw/arm/smmuv3.c | 21 ++++++++++++++-------
>>  1 file changed, 14 insertions(+), 7 deletions(-)
>>
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index 93d5b900806..98e45e33082 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -1493,7 +1493,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>              }
>>  
>>              trace_smmuv3_cmdq_cfgi_ste(sec_sid, ssec, sid);
>> -            if (!smmuv3_accel_install_ste(s, sdev, sid, errp)) {
>> +            if (ssec == SMMU_SEC_SID_NS &&
>> +                !smmuv3_accel_install_ste(s, sdev, sid, errp)) {
> 
> IIUC, the accel mode (smmuv3_accel_install_ste()) only runs with KVM
> and the secure stuff(SMMUv3, memory) would only be used with TCG so
> that condition should never happen and this patch can be dropped.

agreed. accel requires iommufd

Eric> 
> Thanks,
> Mostafa
> 
>>                  cmd_error = SMMU_CERROR_ILL;
>>                  break;
>>              }
>> @@ -1513,7 +1514,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>  
>>              trace_smmuv3_cmdq_cfgi_ste_range(sec_sid, ssec,
>>                                               sid_range.start, sid_range.end);
>> -            if (!smmuv3_accel_install_ste_range(s, &sid_range, errp)) {
>> +            if (ssec == SMMU_SEC_SID_NS &&
>> +                !smmuv3_accel_install_ste_range(s, &sid_range, errp)) {
>>                  cmd_error = SMMU_CERROR_ILL;
>>                  break;
>>              }
>> @@ -1541,7 +1543,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>  
>>              trace_smmuv3_cmdq_cfgi_cd(sec_sid, ssec, sid);
>>              smmuv3_flush_config_by_sec_sid(sdev, ssec);
>> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, sdev, errp)) {
>> +            if (ssec == SMMU_SEC_SID_NS &&
>> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, sdev, errp)) {
>>                  cmd_error = SMMU_CERROR_ILL;
>>                  break;
>>              }
>> @@ -1568,7 +1571,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>              trace_smmuv3_cmdq_tlbi_nh_asid(sec_sid, asid);
>>              smmuv3_inv_notifiers_all(bs, sec_sid);
>>              smmu_iotlb_inv_asid_vmid(bs, asid, vmid, sec_sid);
>> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>> +            if (sec_sid == SMMU_SEC_SID_NS &&
>> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>>                  cmd_error = SMMU_CERROR_ILL;
>>                  break;
>>              }
>> @@ -1596,7 +1600,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>              trace_smmuv3_cmdq_tlbi_nh(sec_sid, vmid);
>>              smmuv3_inv_notifiers_all(bs, sec_sid);
>>              smmu_iotlb_inv_by_sec_sid(bs, sec_sid);
>> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>> +            if (sec_sid == SMMU_SEC_SID_NS &&
>> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>>                  cmd_error = SMMU_CERROR_ILL;
>>                  break;
>>              }
>> @@ -1616,7 +1621,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>              trace_smmuv3_cmdq_tlbi_nsnh(sec_sid, target_sec_sid);
>>              smmuv3_inv_notifiers_all(bs, target_sec_sid);
>>              smmu_iotlb_inv_by_sec_sid(bs, target_sec_sid);
>> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>> +            if (target_sec_sid == SMMU_SEC_SID_NS &&
>> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>>                  cmd_error = SMMU_CERROR_ILL;
>>                  break;
>>              }
>> @@ -1630,7 +1636,8 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>              }
>>              smmuv3_range_inval(bs, &cmd, SMMU_STAGE_1, sec_sid,
>>                                 queue_stage2_supported);
>> -            if (!smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>> +            if (sec_sid == SMMU_SEC_SID_NS &&
>> +                !smmuv3_accel_issue_inv_cmd(s, &cmd, NULL, errp)) {
>>                  cmd_error = SMMU_CERROR_ILL;
>>                  break;
>>              }
>> -- 
>> 2.34.1
>>
> 


