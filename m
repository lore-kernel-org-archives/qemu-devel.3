Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A62606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9fgfg34;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NxSLaoZP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdtgy-0000MH-3p; Wed, 16 Dec 2026 13:25:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdtgu-0000IG-3I
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:25:28 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdtgs-0002dk-6r
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:25:27 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFoweD667564
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:25:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 57FO1jUdAHuiDcaBdIbOIdAyuDROafzqQT8oB8NV3nU=; b=R9fgfg34DDbwwc0j
 UZTabDknbaiS18nk0z+odZWD4u6rNkaq33RyouM97QRlem9LpcTqLmBwPn0mJMx/
 5CCzi9Hx685ZVXZMsz+Sorw6Q9XmTJRGyJ+UuGjhXA4sI33fMH6WsE1Hv/Xhm1e9
 TBq9/Ysl2aOoo5ALdBR0g4YuRlUEXKj4qSRrmBn/eNf5g0wCOYkJ9y+RBllPdA87
 6kcbG+RF7C7UV17KBosuxlWLIzYpKXZn1oSAZY44ztd1MFDrdu01jyYay4eoXiG/
 EH6quUTk4KBzM4uC6PwrEQqNPAVx/iDwZ3MdACRSQsBrwtTavd9h8eqJcC37nEtj
 PVG1bA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscssva7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:25:23 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5d5f0e191so1740974c88.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 10:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797445523; x=1798050323; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=57FO1jUdAHuiDcaBdIbOIdAyuDROafzqQT8oB8NV3nU=;
 b=NxSLaoZPc7jH0DiNiqGFEtFQA0InW7cKLjLeW6A8SNcTCJdAzW5m5xfteGdfn5dMvP
 Ap7BAsHV0ghSp8jSWw3kciQfiA8DY+VOPQ/7NXtd4ienFb8pyA/nDbeu+o3jyXlB0NUn
 jCISiKVnYnsr7H0GOwWYlu71/4KsIjcD87f7tITSTWfKIbPg1GHH06LuP0zp36rVrP1J
 3jrej8oNlwAeA/CxkE+5D217aH0cd8KdOvTHACPywUxUt1aGPxT+MfFXbHAIimttqWZ3
 iH90W2aZslSadQ1Nd+AW3SuLKSLTbushBFIPLBTsAdbRt/MOZaV7olifKM2bc8yQR1CW
 1QRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445523; x=1798050323;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=57FO1jUdAHuiDcaBdIbOIdAyuDROafzqQT8oB8NV3nU=;
 b=pDowy9q2oiywIEBcDtx2EEFl1FDY2uV1ydfnRM7gUM3JNt3l/xgd5xWV70QU1Es9rP
 AaJsawwIAubA02p/0Z3nMElOnfQMA+rBdYCZlu63juB5B+DnYwoH4qtE0KcvoKXXkGRA
 ACJ8nP3bUlnvoHztJ565bWp0XPe6GuipuSSKV7IDInzvmTDnilTfl802Ss5LFG9jOl3g
 sBt8uuODvzhruCIFnSkbBdSekIWsYWiOR2ty0TqSW6NFOlJgLc1/cfY5DkKf2FaYtWqU
 F0mlM4+v6xn57mAhkTrhd20SN0yrSLfEaSKuwxzhIPv6PcPPYRQ33ArUQliVSARNcqMa
 GLRw==
X-Gm-Message-State: AB4q+uGyzySuSAXgCn0Nk9Q4Jk2K+Lx6shWa7a4kTXO5Sm0QCAQpP9kO
 3xn5nsByOWcJg3Nwh06lYuzv36noT9JWo0qrcXGjIDzjAJb/9Bw6zEjbMArBNBZmZdwvcD+0Dkn
 T0AsLeYftwJHSBJ4TTbuM+pH9qz0XJ5rLu2M/COYbVw90XjAF4T1HL2/M5A==
X-Gm-Gg: AZFdTZfAIyR06NgtBCYxVn5pVQl+SCl84SO/EvJBYW2LnGhY2MRb/vwoZ5hwlK7syEn
 1ubj2Ekmh66j4GAYQGCDzVp2VH0vHNJG9wRT+q2Mxjz+VKllOiYw8mN8uurf6NX0tLOWSfpB+/s
 qorGc0cVcJrkReShuxn/1Mlp6s/VOZ/BkmHo9VkliOA7dn9e5EzIQyFaCzb4odaDeW3glMqjLoR
 XV/nSw++ssfzi59LtG5VyVw0HApLt1CYuRudScIfoTPdnyPiHh38v/n2ADLBOE8/obLkj3dBEME
 pr667qB1fDtKufnAu/dz2JwPjlgP5LC6dR6fq+SJHWpXPMdHPjNBsXpd4jAcPbGBwI9GV5Qhphz
 XU+w4botZLa+B5NixTbz8LS1veDEe2SePB1R3xHWtjbaLaNgvEPnNvZ/0/+DbhzROugOFH8WQlC
 ZtSgt2kiLsb9uAUHybdUW95miqjGU9jbs/TFXhBVpi0QaLkezTSV9Yjw==
X-Received: by 2002:a05:701a:cbc5:20b0:1b2:4e79:bfb0 with SMTP id
 a92af1059eb24-1b859ade2c2mr3295734c88.23.1797445522057; 
 Wed, 16 Dec 2026 10:25:22 -0800 (PST)
X-Received: by 2002:a05:701a:cbc5:20b0:1b2:4e79:bfb0 with SMTP id
 a92af1059eb24-1b859ade2c2mr3295701c88.23.1797445521399; 
 Wed, 16 Dec 2026 10:25:21 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b784187b93sm12269345c88.5.2026.12.16.10.25.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 10:25:20 -0800 (PST)
Message-ID: <3fa549ef-8d61-489c-99b1-b05659da1cd2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:25:20 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 49/49] hw/virtio/virtio-mem: unconditionally expose
 'unplugged-inaccessible'
To: luoyonggang@gmail.com, =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?=
 <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, Markus Armbruster <armbru@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261216154249.1633998-1-berrange@redhat.com>
 <20261216154249.1633998-50-berrange@redhat.com>
 <CAE2XoE_hMqOYE3uBZ6z140k+oLaf6bFA34yJUR3k+vft2ySsHA@mail.gmail.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAE2XoE_hMqOYE3uBZ6z140k+oLaf6bFA34yJUR3k+vft2ySsHA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22d793 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=20KFwNOVAAAA:8 a=pGLkceISAAAA:8 a=UJF3qmUr_XGEyC-OSzQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: WhevwPdsWZc27yEAqgjzw08Qz2FNv4ze
X-Proofpoint-ORIG-GUID: WhevwPdsWZc27yEAqgjzw08Qz2FNv4ze
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfX86tHi+zuIylA
 Plh9fxPq6457YdnGKcnAh3TCpWwKjyw88FB6YGfl/NQ+QjAaXs6SF0mhCpX4EgcHw54kAvUu3k4
 95CyRSpehT/GqTPPYZhJm2/grr+qvM/4OdGp9E/RgPZJA+aRmxpeJ7U+T3v2FXzo+fxp1YsFiqm
 Yew6UqQ6TFALs1YulG+ybmDaGYNop3SyY8DIIhRPmfOJmLiBBNRh1bG20Kp3gWOwZDryFOcK08g
 vzwb+foppA6X8iqT217u7wHMSt4yy0Ue1HZDlqYiCO9bw+sjPEtzAyKXLJAWzY0O6RxpSHH5iEN
 Ck4ueCipK0e6GXCKwPn2CY+ysUE/qI7dRjnByc5scmFtlHyabNlu1dPW5OKHHEUyi4fckxOlBkd
 TfJlZInbtRdrMXDy/e4+/L8qIuGBXFWd4D5UDNVCcwI0kgDhcgPSdnElhkaHA4/qVB/Mav6Z677
 TcD/amIQGgXbaek8Ycw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfX1MVt2U6NS2Tx
 rPFdu6HFwOxo157mrS1jQuPmi+Z4G6Ujq8CYqqiDQC3673Wop2J7FnyUoSPKR81dcwrABmL+QTU
 5S6wAC5MTj1iBD+9fWvDIJOVuwlKeQQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160073
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 10:05 AM, Yonggang Luo wrote:
> On Wed, Dec 16, 2026 at 11:44 PM Daniel P. Berrangé <berrange@redhat.com> wrote:
>>
>> With the multi-target work, the goal is to move to a single
>> unified QOM tree that applies universally across all targets.
>> This complements the migration away from instance level
>> properties to class level properties, which again aims to
>> ensure a statically defined stable QOM object model for each
>> class.
>>
>> This requires that properties are either unconditionally
>> registered in the class, with invalid options rejected
>> at runtime (for example, during realize()), or that distinct
>> subclasses are used for specialized use cases that need a
>> distinct impl for some targets.
>>
>> It is harmless to have the 'unplugged-inaccessible' property
>> registered unconditionally so take the simple option.
>>
>> Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
>> [DB: check virtio-mem legacy support on the machine instead
>>      of using 'target_i386()']
>> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
>> ---
>>  hw/i386/x86.c                  |  2 ++
>>  hw/virtio/virtio-mem.c         | 37 +++++++++++++++-------------------
>>  include/hw/virtio/virtio-mem.h |  2 ++
>>  3 files changed, 20 insertions(+), 21 deletions(-)
>>
>> diff --git a/hw/i386/x86.c b/hw/i386/x86.c
>> index 5f842351daf..08d8fc3be47 100644
>> --- a/hw/i386/x86.c
>> +++ b/hw/i386/x86.c
>> @@ -37,6 +37,7 @@
>>  #include "hw/i386/topology.h"
>>  #include "hw/core/nmi.h"
>>  #include "kvm/kvm_i386.h"
>> +#include "hw/virtio/virtio-mem.h"
>>
>>
>>  void init_topo_info(X86CPUTopoInfo *topo_info,
>> @@ -437,6 +438,7 @@ static const TypeInfo x86_machine_info = {
>>      .class_init = x86_machine_class_init,
>>      .interfaces = (const InterfaceInfo[]) {
>>           { TYPE_NMI },
>> +         { TYPE_VIRTIO_MEM_SUPPORTS_LEGACY_GUESTS },
> 
> Do we ensure all x86 machines ensure this.
> 
>>           { }
>>      },
>>  };
>> diff --git a/hw/virtio/virtio-mem.c b/hw/virtio/virtio-mem.c
>> index b8780982ff1..55cf33e9b0e 100644
>> --- a/hw/virtio/virtio-mem.c
>> +++ b/hw/virtio/virtio-mem.c
>> @@ -36,20 +36,10 @@
>>
>>  static const VMStateDescription vmstate_virtio_mem_device_early;
>>
>> -static bool virtio_mem_has_legacy_guests(void)
>> +static bool machine_virtio_mem_supports_legacy_guests(void)
>>  {
>> -    /*
>> -     * We only had legacy x86 guests that did not support
>> -     * VIRTIO_MEM_F_UNPLUGGED_INACCESSIBLE. Other targets don't have
>> -     * legacy guests.
>> -     */
>> -    switch (target_arch()) {
>> -    case SYS_EMU_TARGET_I386:
>> -    case SYS_EMU_TARGET_X86_64:
>> -        return true;
>> -    default:
>> -        return false;
>> -    }
>> +    return object_dynamic_cast(OBJECT(current_machine),
>> +                               TYPE_VIRTIO_MEM_SUPPORTS_LEGACY_GUESTS) != NULL;
>>  }
>>
>>  /*
>> @@ -860,7 +850,7 @@ static void virtio_mem_device_realize(DeviceState *dev, Error **errp)
>>      rb = vmem->memdev->mr.ram_block;
>>      page_size = qemu_ram_pagesize(rb);
>>
>> -    if (virtio_mem_has_legacy_guests()) {
>> +    if (machine_virtio_mem_supports_legacy_guests()) {
> 
> Yeah, here is the right place to access the machine. Basically the
> machine somewhat
> means target, so I didn't see the advantage.
>

This removes dependency on target_info, by adding directly in QOM type
system the information that a given machine supports this or not.

Long term goal is to eliminate target_info from anything out of vcpu
context.

>>          switch (vmem->unplugged_inaccessible) {
>>          case ON_OFF_AUTO_AUTO:
>>              if (virtio_mem_has_shared_zeropage(rb)) {
>> @@ -880,7 +870,11 @@ static void virtio_mem_device_realize(DeviceState *dev, Error **errp)
>>              break;
>>          }
>>      } else {
>> -        vmem->unplugged_inaccessible = ON_OFF_AUTO_ON;
>> +        if (vmem->unplugged_inaccessible != ON_OFF_AUTO_ON) {
>> +            error_setg(errp, "'%s' must be 'on' for this machine",
>> +                       VIRTIO_MEM_UNPLUGGED_INACCESSIBLE_PROP);
>> +            return;
>> +        }
>>      }
>>
>>      if (vmem->dynamic_memslots &&
>> @@ -1573,9 +1567,6 @@ static const Property virtio_mem_properties[] = {
>>                       early_migration, true),
>>      DEFINE_PROP_BOOL(VIRTIO_MEM_DYNAMIC_MEMSLOTS_PROP, VirtIOMEM,
>>                       dynamic_memslots, false),
>> -};
>> -
>> -static const Property virtio_mem_legacy_guests_properties[] = {
>>      DEFINE_PROP_ON_OFF_AUTO(VIRTIO_MEM_UNPLUGGED_INACCESSIBLE_PROP, VirtIOMEM,
>>                              unplugged_inaccessible, ON_OFF_AUTO_ON),
>>  };
>> @@ -1640,9 +1631,6 @@ static void virtio_mem_class_init(ObjectClass *klass, const void *data)
>>      RamDiscardSourceClass *rdsc = RAM_DISCARD_SOURCE_CLASS(klass);
>>
>>      device_class_set_props(dc, virtio_mem_properties);
>> -    if (virtio_mem_has_legacy_guests()) {
>> -        device_class_set_props(dc, virtio_mem_legacy_guests_properties);
>> -    }
>>      dc->vmsd = &vmstate_virtio_mem;
>>
>>      set_bit(DEVICE_CATEGORY_MISC, dc->categories);
>> @@ -1680,9 +1668,16 @@ static const TypeInfo virtio_mem_info = {
>>      },
>>  };
>>
>> +static const TypeInfo virtio_mem_supports_legacy_guests_info = {
>> +    .parent = TYPE_INTERFACE,
>> +    .name = TYPE_VIRTIO_MEM_SUPPORTS_LEGACY_GUESTS,
>> +};
>> +
>> +
>>  static void virtio_register_types(void)
>>  {
>>      type_register_static(&virtio_mem_info);
>> +    type_register_static(&virtio_mem_supports_legacy_guests_info);
>>  }
>>
>>  type_init(virtio_register_types)
>> diff --git a/include/hw/virtio/virtio-mem.h b/include/hw/virtio/virtio-mem.h
>> index 5d1d19c6bec..d0a9b1b457d 100644
>> --- a/include/hw/virtio/virtio-mem.h
>> +++ b/include/hw/virtio/virtio-mem.h
>> @@ -29,6 +29,8 @@ OBJECT_DECLARE_TYPE(VirtIOMEM, VirtIOMEMClass,
>>
>>  OBJECT_DECLARE_SIMPLE_TYPE(VirtioMemSystemReset, VIRTIO_MEM_SYSTEM_RESET)
>>
>> +#define TYPE_VIRTIO_MEM_SUPPORTS_LEGACY_GUESTS "virtio-mem-supports-legacy-guests"
>> +
>>  #define VIRTIO_MEM_MEMDEV_PROP "memdev"
>>  #define VIRTIO_MEM_NODE_PROP "node"
>>  #define VIRTIO_MEM_SIZE_PROP "size"
>> --
>> 2.56.1
>>
> 
> 


