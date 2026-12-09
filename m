Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C12D606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eEVRnrvv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=r5tkdSkU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbEuG-0007Q0-Se; Wed, 09 Dec 2026 05:28:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbEuF-0007Pf-6M
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:28:15 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbEuD-0008He-FZ
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 05:28:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796812092;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=VisKrVFqgCx+GoMwPynUkCsUGKuUEswFMnBW6Xi7Yis=;
 b=eEVRnrvvJxH4VvBNwWSIZWZuf2lbFy9yaneEP+SLWc4j7kqkNsdqunun4d2QdOvP7FiBvM
 /WV8PFmvRoOEP38KQEqUy1nBaZLyZbdzhI+yv8/W0nXGAUhARQ6xvnWYhdiEZUC1g8oPIs
 tGnFqx7qelDGXPVDwWLGtZadwMlxHu4=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-597-3NVz1ONeOZypm1fcpIEB6g-1; Wed, 9 Dec 2026 10:28:10 +0000
X-MC-Unique: 3NVz1ONeOZypm1fcpIEB6g-1
X-Mimecast-MFC-AGG-ID: 3NVz1ONeOZypm1fcpIEB6g_1796812090
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bb6bbc025aso5634735e9.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 02:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796812089; x=1797416889; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VisKrVFqgCx+GoMwPynUkCsUGKuUEswFMnBW6Xi7Yis=;
 b=r5tkdSkUcYuupJ8VbsWzTmK76XZbM34ggirejjEK8aUj6JDkoBBd1XaYHIL5COS6ni
 thjuX2drhHZB7giT0rdd2WRcfJlTtAkelXbKl4JmBSMshgjsi40heBBkqKOPcC5ccooP
 LKAccV34jYBP0pHT0C77m60csnlmwp3vDSIC2VEF2rCNflGCtlb18lAYgKFrnvsHHoye
 j0ie+w8IZBvR9mfh7HW8rYu8rKvuHGh5IbUU0pfEOAeA2outYoCcZMOALmD6PNwT8KPb
 ryD8MvPcHjdHaaI/brX00oZ0fBEhAnZ2l8utaUkt9g9IlBv9bj5l6XqTLMOLBSLavAAV
 a+lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796812089; x=1797416889;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VisKrVFqgCx+GoMwPynUkCsUGKuUEswFMnBW6Xi7Yis=;
 b=zR9Bwu0NzyfdYxcz3Qn+Sj3yQ1tEYYcNu+PBufqPMNnJfwb5uTll0zfpEAA0vMP5YX
 EIZ/DTmYHR5XfjGqwWASC3ElbWRqMtHqP7Wb6WGMVB2Cn0rw0IwbWXTx4tGN6p1yoTaN
 WecfIztVNhTPWa7SSuqCWJm/jSM4VNcz/zb1SUkoIDUJrJS9md1G6AIekIy+REI4HLAu
 p5U+xKVyJppMBiZcM1vQ2dlowb0uUY3Vtcipz0P/h2xLOleZXwFyKsZgWEUg4W7ZylsG
 tgfdFMAzfDnNO8UX9ehHhagVZlddgW7AjSYf/ao/a+5hTumaYqOr42iSxVzhfegrkQGa
 SVZw==
X-Forwarded-Encrypted: i=1;
 AL+hErG7pjPPGRX27o222UgXeEASB6yk726jkgv3ttH0c3Wy7CcnXQVuVJpfY5yt6UTyZS8uc//u95y1T+XK@nongnu.org
X-Gm-Message-State: APuU4Z/olixMM3LjhAXNRqPnAjnfYOLJk6HGToEAjMp9W+S1aXmvg2qp
 7T0SxmsqcIZWuvcxu+n/v2TgEmV2XE1lQoxITkfSzwruba63LAxwgcHZ0A7Y3DdYlHJPG2DgC0b
 Dho20sfUlQnNzoWCJRvZ78M+SI6Xz7nTcOu8ww7Vc7qXCx8kFdMFU+TA0
X-Gm-Gg: AZFdTZd+0HGmcSBUEabPX1JwQgtb3HlQTu5mvU/HZWR3VePXW/6FCeh0SwLFEeuoWjL
 f6ThLyTFX63V2DhpuYDPe1caPkQDUEjsLVEe5O35ydlfPwH/Lr6gt2kSp+TP3QMjikf9UfWzXtO
 gkJEQhhy2FtAt9SorErSQ8duD/np9rOR7BqSzvqfsJ99n71qpEU+B8De2SvYNdG9cXvwhWKuhso
 hd8MY7KyuMtYlU3Fri/h8ab/hNRrm68Ldp6ZgAmkd9RX2xsNt+RorS4VnzALZlfhUkq7fS7i0Bv
 7/K+oJiQ5ttRianW03vIZr/XpCAhb+rkRpHdBvNOY9R9yAv0V3x0T+IOmkEIFuKuBOcnX0PkEsd
 D2XqEJojB2ZPjzheLtaSHv09RSupX0FQ/zzYi1gdxql4ZlqhSlPdUsReC9hlPbfo6TeCD1nhXWU
 ioaWWCW1tBEoYQ2f4=
X-Received: by 2002:a05:600c:871a:b0:4a2:190f:cf6a with SMTP id
 5b1f17b1804b1-4bc0ed3c4e0mr42823805e9.35.1796812089606; 
 Wed, 09 Dec 2026 02:28:09 -0800 (PST)
X-Received: by 2002:a05:600c:871a:b0:4a2:190f:cf6a with SMTP id
 5b1f17b1804b1-4bc0ed3c4e0mr42823435e9.35.1796812089200; 
 Wed, 09 Dec 2026 02:28:09 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d903f1sm25988455e9.4.2026.12.09.02.28.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 02:28:08 -0800 (PST)
Message-ID: <2d4b7703-c444-4739-a905-dce00ede3ce4@redhat.com>
Date: Wed, 9 Dec 2026 11:28:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 33/35] hw/arm/smmuv3: Initialize the Secure register
 bank
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114162006.3648858-1-tangtao1634@phytium.com.cn>
 <axHatQzKVke9a3RF@google.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axHatQzKVke9a3RF@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 10:10 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:20:06AM +0800, Tao Tang wrote:
>> Initialize the Secure register bank (SMMU_SEC_SID_S) with sane default
>> values during the SMMU's reset sequence.
>>
>> This change ensures that key fields, such as the Secure ID registers,
>> GBPA reset value, and queue entry sizes, are set to a known-good state.
>> The SECURE_IMPL attribute of the S_IDR1 register will be introduced
>> later via device properties.
>>
>> This is a necessary step to prevent undefined behavior when Secure SMMU
>> features are subsequently enabled and used by software.
>>
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
>> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
>> ---
>>  hw/arm/smmuv3.c | 29 +++++++++++++++++++++++++++++
>>  1 file changed, 29 insertions(+)
>>
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index 9ca52a10a37..b37b388c75e 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -297,6 +297,7 @@ void smmuv3_record_event(SMMUv3State *s, SMMUEventInfo *info)
>>  static void smmuv3_init_id_regs(SMMUv3State *s)
>>  {
>>      SMMUv3RegBank *bank = smmuv3_bank(s, SMMU_SEC_SID_NS);
>> +    SMMUv3RegBank *sbank = smmuv3_bank(s, SMMU_SEC_SID_S);
>>  
>>      /* Based on sys property, the stages supported in smmu will be advertised.*/
>>      if (s->stage && !strcmp("2", s->stage)) {
>> @@ -343,7 +344,16 @@ static void smmuv3_init_id_regs(SMMUv3State *s)
>>      bank->idr[5] = FIELD_DP32(bank->idr[5], IDR5, GRAN4K, 1);
>>      bank->idr[5] = FIELD_DP32(bank->idr[5], IDR5, GRAN16K, 1);
>>      bank->idr[5] = FIELD_DP32(bank->idr[5], IDR5, GRAN64K, 1);
>> +
>>      s->aidr = 0x1;
>> +
>> +    /* Initialize Secure bank */
>> +    memset(sbank->idr, 0, sizeof(sbank->idr));
> 
> Do we need this, I don't see an equivalent for NS bank?

to me the whole SMMUv3Ste including the back[] idr is zeored on instance init, memset(obj, 0, type->instance_size) in qom/objects.c
so no need.

> 
>> +    /* No stall */
>> +    sbank->idr[0] = FIELD_DP32(sbank->idr[0], S_IDR0, STALL_MODEL, 1);
>> +
>> +    sbank->idr[1] = FIELD_DP32(sbank->idr[1], S_IDR1, S_SIDSIZE,
>> +                               SMMU_IDR1_SIDSIZE);
>>      smmuv3_accel_idr_override(s);
>>  }
>>  
>> @@ -356,6 +366,7 @@ bool smmuv3_ats_enabled(SMMUv3State *s)
>>  static void smmuv3_reset(SMMUv3State *s)
>>  {
>>      SMMUv3RegBank *bank = smmuv3_bank(s, SMMU_SEC_SID_NS);
>> +    SMMUv3RegBank *sbank = smmuv3_bank(s, SMMU_SEC_SID_S);
>>  
>>      bank->cmdq.base = deposit64(bank->cmdq.base, 0, 5, SMMU_CMDQS);
>>      bank->cmdq.prod = 0;
>> @@ -375,6 +386,24 @@ static void smmuv3_reset(SMMUv3State *s)
>>      bank->gerrorn = 0;
>>      bank->gbpa = SMMU_GBPA_RESET_VAL;
>>  
>> +    sbank->cmdq.base = deposit64(sbank->cmdq.base, 0, 5, SMMU_CMDQS);
>> +    sbank->cmdq.prod = 0;
>> +    sbank->cmdq.cons = 0;
>> +    sbank->cmdq.entry_size = sizeof(struct Cmd);
>> +    sbank->eventq.base = deposit64(sbank->eventq.base, 0, 5, SMMU_EVENTQS);
>> +    sbank->eventq.prod = 0;
>> +    sbank->eventq.cons = 0;
>> +    sbank->eventq.entry_size = sizeof(struct Evt);
>> +
>> +    sbank->features = 0;
>> +    sbank->sid_split = 0;
>> +    sbank->cr[0] = 0;
>> +    sbank->cr0ack = 0;
>> +    sbank->irq_ctrl = 0;
>> +    sbank->gerror = 0;
>> +    sbank->gerrorn = 0;
>> +    sbank->gbpa = SMMU_GBPA_RESET_VAL;
> 
> That seems like a copy/past from the NS back. Can that be moved into a
> helper that is called twice per-bank?

loop on the 2 indexes?

Besides
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric> 
> Otherwise,
> Reviewed-by: Mostafa Saleh <smostafa@google.com>
> 
> Thanks,
> Mostafa
> 
>> +
>>      s->statusr = 0;
>>  }
>>  
>> -- 
>> 2.34.1
>>
> 


