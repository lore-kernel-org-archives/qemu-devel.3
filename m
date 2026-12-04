Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D16606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iGInydja;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mMD8n24S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZOX1-00088u-Vo; Fri, 04 Dec 2026 03:20:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZOWz-00086T-8e
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 03:20:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZOWx-0002T1-FN
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 03:20:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796372433;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/yxQry6T9TolfPOoqWKTeHglbnEg8MsPZN479rIoE4Q=;
 b=iGInydjaMYP0E31sFP0IBMIGUmcVEBineIleANv124EFgljd33BWmvKgT7TUG11SHnMuxF
 H7wZ/1WmuyrCEy5Opvw08q8Y6VwmnIHxEJgFa67Vl7kuGIL5jFgdgsk+NbauhKz85XvWqL
 CgGVjLf+SGsiLEK1OyvPixALbwCPwKY=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-652-wr0h4fhaMFyeqVhNQoTNkw-1; Fri, 4 Dec 2026 08:20:31 +0000
X-MC-Unique: wr0h4fhaMFyeqVhNQoTNkw-1
X-Mimecast-MFC-AGG-ID: wr0h4fhaMFyeqVhNQoTNkw_1796372430
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4903fc8537aso422070f8f.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 00:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796372430; x=1796977230; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/yxQry6T9TolfPOoqWKTeHglbnEg8MsPZN479rIoE4Q=;
 b=mMD8n24SstNyvnrPLlSSVssjAxeusROkAupVhMDu8k6WpIqJp1AmULtHCJl5RVG3PF
 PUEAUKl60h0tVmn6y0PaaC9LfGT+choOqe6NVwYyyfanMrCgTPQktd+3oKUHQmJYi5wA
 hCwQ4rBWivg63bz6aqO7FEDv0O0wQLYdgxpy/95pdveo/G4Ips2bfbbaZ2DHshe9nbcG
 zqTnXP003AorddEAYim0jbh5X7L5oOivGk+NorVuRzmkt0UmbfI0TDUy0WULLdUNlChb
 TKcgCh9EKOr6/eglD/OP5KUCVQM44fKxuI3v5y5iBohRKY7PWhWvrZ97n6WD24YchK67
 qN/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796372430; x=1796977230;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/yxQry6T9TolfPOoqWKTeHglbnEg8MsPZN479rIoE4Q=;
 b=zWsWEE7gZ+fR0kvkMz7UtukiicUxq1CabZAhA7Nse4TWHwR/c69hyTieBtOatljANO
 xbRlNE1vRQf55taylnMqqE78zNgMOJdDby1FWgUNT63gb138kFB/YYiP7gsDzaOrN2P9
 q8nHT5T3tg5f4XA2YHzL+ZUtXVDHPLid96BnJ655HWimZEJd00Gcvh+wjx63QNa48BhE
 duv9fHiFFty1GqAKAyCFElooeGX2zrN8B2abgIpLIOpWCLf6fbo+JlmCjCsTzteEuKTa
 3YxJAjQMCD/DWvptXU65utu4vNL1C9kukUi7vKL/Uu2eCbjjz+8qYROEMSF2QwLBkUrb
 I/vA==
X-Forwarded-Encrypted: i=1;
 AL+hErFSNIwGZtKVoYpHItgmXaySEBMOVxwlWgBOBCz+MZ6VQkst/4Cb76VtEoK0a8+0O1E5FD3OziE11ljI@nongnu.org
X-Gm-Message-State: APuU4Z+MK/XNbA9NZMqzpzLTZH9PnA0TSWypMencPBZaB62r/sy3GMK5
 QQIRmSpJc7wLMGrDfQ1cpAHSfj0tLbTuW8fnZCVuyeDoauZAdc7SsDuYvllehpJzg2BdwFFR+AL
 rEgZ42SxMufPOI8Iwprr6bEqJKl4COy+rS7Fr/IDjV4oAC5HV8YLTYZpT
X-Gm-Gg: AZFdTZcNwKaPQsyGhoxI82gkXjvNcVretHJCFGoNnhpnQVtvLyK2PFE/pjhjfH6OxKo
 ipbCxxWjwb0n4KA8fl36W4paYTsEBbc+rcHbHkuthkBRNVkdS9m1wK8Qp6A25C2AT/CAqiRwzoS
 dBsAA13VpnedHkRLFl85U8JVxztYtb/wsterjpBpGL4iy0iy+Il9emJmlI6XPz/8tPwR7RO+BQ6
 X34LdzN5rsz8Z7sT1YkhKWcUnw9cQvMDZNnZe6p0Vk88kJ1JJdjHyKhsbu0hirIQgBTKjV2449l
 cNXq4v52dmShwj542ZuE/wEnrRjCL3OBf/w85KowT/yKjVmdhDOor68Xmc6jZifAb13gcM3f/fG
 +B8KEesscp8IRhcU6wSHSdpGjs9nF3VBvGx+EtKyu65wpvVm/M02bnXt6bUbOYzPZACYFSbDwQu
 9KAzEpIMdziUKN/TQ=
X-Received: by 2002:a05:6000:490b:b0:48c:7143:610c with SMTP id
 ffacd0b85a97d-4d1ea1d6087mr2372180f8f.36.1796372430318; 
 Fri, 04 Dec 2026 00:20:30 -0800 (PST)
X-Received: by 2002:a05:6000:490b:b0:48c:7143:610c with SMTP id
 ffacd0b85a97d-4d1ea1d6087mr2372142f8f.36.1796372429930; 
 Fri, 04 Dec 2026 00:20:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm3067768f8f.31.2026.12.04.00.20.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 00:20:29 -0800 (PST)
Message-ID: <8c3904df-de35-4208-8711-92e01e67b8ca@redhat.com>
Date: Fri, 4 Dec 2026 09:20:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 06/35] hw/arm/smmuv3: Plumb transaction attributes into
 config helpers
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161610.3642721-1-tangtao1634@phytium.com.cn>
 <axGO-KM3HkTsYh1_@google.com>
Content-Language: en-US
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axGO-KM3HkTsYh1_@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Hi Tao,

On 12/3/26 4:47 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:16:10AM +0800, Tao Tang wrote:
>> Introduce helpers that derive MemTxAttrs and select an AddressSpace from
>> SEC_SID, then pass SEC_SID through the Stream Table and Context Descriptor
>> fetch paths. This makes reads of SMMU configuration structures use the
>> corresponding Non-secure or Secure memory context.
>>
>> To support these helpers, include hw/arm/arm-security.h from smmu-common.h,
>> making the Arm security-space definitions available to the common SMMU code.
>>
>> The accelerated path remains Non-secure-only and therefore passes
>> SMMU_SEC_SID_NS explicitly.
>>
>> For now, the configuration cache lookup key remains based solely on the
>> SMMUDevice pointer. It is extended with SEC_SID in a later commit. Other
>> SEC_SID-sensitive memory accesses that still use the Non-secure address
>> space are converted in follow-up commits.
>>
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> ---
>>  hw/arm/smmuv3-internal.h     |  3 ++-
>>  include/hw/arm/smmu-common.h | 10 +++++++++
>>  hw/arm/smmu-common.c         | 27 ++++++++++++++++++++++
>>  hw/arm/smmuv3-accel.c        |  2 +-
>>  hw/arm/smmuv3.c              | 43 ++++++++++++++++++++++--------------
>>  5 files changed, 66 insertions(+), 19 deletions(-)
>>
>> diff --git a/hw/arm/smmuv3-internal.h b/hw/arm/smmuv3-internal.h
>> index 202cd533636..1f2f426da01 100644
>> --- a/hw/arm/smmuv3-internal.h
>> +++ b/hw/arm/smmuv3-internal.h
>> @@ -367,7 +367,8 @@ typedef struct SMMUEventInfo {
>>  
>>  void smmuv3_record_event(SMMUv3State *s, SMMUEventInfo *event);
>>  void smmuv3_propagate_event(SMMUv3State *s, Evt *evt, SMMUSecSID sec_sid);
>> -int smmu_find_ste(SMMUv3State *s, uint32_t sid, STE *ste, SMMUEventInfo *event);
>> +int smmu_find_ste(SMMUv3State *s, uint32_t sid, STE *ste, SMMUEventInfo *event,
>> +                  SMMUSecSID sec_sid);
>>  
>>  #define STE_SIZE 6
>>  #define L1STD_SIZE 3
>> diff --git a/include/hw/arm/smmu-common.h b/include/hw/arm/smmu-common.h
>> index 9d6e2d3038f..a31ffcf6e71 100644
>> --- a/include/hw/arm/smmu-common.h
>> +++ b/include/hw/arm/smmu-common.h
>> @@ -22,6 +22,7 @@
>>  #include "hw/core/sysbus.h"
>>  #include "hw/pci/pci.h"
>>  #include "qom/object.h"
>> +#include "hw/arm/arm-security.h"
>>  
>>  #define SMMU_PCI_BUS_MAX                    256
>>  #define SMMU_PCI_DEVFN_MAX                  256
>> @@ -47,6 +48,9 @@ typedef enum SMMUSecSID {
>>      SMMU_SEC_SID_NUM,
>>  } SMMUSecSID;
>>  
>> +MemTxAttrs smmu_get_txattrs(SMMUSecSID sec_sid);
>> +ARMSecuritySpace smmu_get_security_space(SMMUSecSID sec_sid);
> 
> This is only used by this file, it should be made static and the
> header declaration removed.
With this comment addressed,
Reviewed-by: Eric Auger <eric.auger@redhat.com>
Eric> 
>> +
>>  /*
>>   * Page table walk error types
>>   */
>> @@ -200,6 +204,12 @@ SMMUPciBus *smmu_get_sbus(SMMUState *s, PCIBus *bus);
>>  /* Initialize SMMUDevice handle associated to a SMMUPciBus */
>>  void smmu_init_sdev(SMMUState *s, SMMUDevice *sdev, PCIBus *bus, int devfn);
>>  
>> +
> 
> No need for double blank line.
> 
> Otherwise,
> Reviewed-by: Mostafa Saleh <smostafa@google.com>
> 
> Thanks,
> Mostafa


