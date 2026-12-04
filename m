Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5317606A32F
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HWBud99k;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QoTuB8Ba
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZRi5-0002b9-NJ; Fri, 04 Dec 2026 06:44:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZRi4-0002aw-DG
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:44:16 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZRi2-0004zu-D0
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:44:16 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4BI9ls1011889
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 11:44:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 +7AFbpV/kKwk1TaC0FKMqzU7PufUUSIbTCSyDJrfoEY=; b=HWBud99kK71RhhgS
 aSSeytWvh2Xgp5US6U0qmc3ny0gsh7rWcO1InSiTvv+8C20xb7UYBFfa3usAMyG2
 DgWQdx/+EJ5sgC0opm/UFyuYCSmfQM/r8bKs2+MOYhEZnbT+PU3YvAyAuV9Tzfpb
 WXAEdeq1FRK7eEof6L23fXVRfd0O+buiyWv9T3WMYpyykMP3NQsKq7zFGsjeXTW0
 UvOjHiYJrqEwxUmv9UsvSqIt2gxkPB7Obx02i7dUSYDDOzyocMSDpSXouhG0Layg
 94t2z05Wkd7D1MKcS2IccXsxPM99imRy8YY1QcjxwWlDSiIlloQggbQ/2fn9rGRK
 uziv8g==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r1447-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 11:44:11 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-990aa76e3daso182075241.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 03:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796384650; x=1796989450; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+7AFbpV/kKwk1TaC0FKMqzU7PufUUSIbTCSyDJrfoEY=;
 b=QoTuB8BahnyXuxFcXwvaPBZR598LUWK01YqVHFCZyj+xJfX+OAc6fcXqxAo0fq71Am
 Z9BtM29X3NLfMcyfJ/aCO1XmEKmvOnnL3vyhTVGpxo+iLpX2EQoEPXiMj6QyR0c7Tvu4
 vdNRAew/X2+KGBBAXEFRRqNvAEx3b4+nqOUnm8wmcHMAoic/HytC0t34XpkqF4V0fSox
 dNHugVscru4KPuVi/ZNnSSv6+bZhFWFMKaYkADOzXcsAEjzVwLsisY5wa+4hHYCITw8p
 i7/WQMhET7ZXlH6l6Q6xDmMdgnXz0RMNcbKQBhWNTmXY2JaZbdfFr3x4i46LdfCGk9BC
 fRBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796384650; x=1796989450;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+7AFbpV/kKwk1TaC0FKMqzU7PufUUSIbTCSyDJrfoEY=;
 b=bSO1uB61qdZZI8w+3RYIAYyzRlLHW1Q4ztmfXdQHwr/rVxITghj1nKZUyRRXmerIle
 ZvVro0UfyddGm5wXR8f3RutwpkrgqDNnY+MIp0eE3HMRnQbvGsCiH3KSnKpYNQWtnyh0
 7CnP/PEkY04kLnbuw0+bJX83rKhNgo23bBjGYZuwOSyLOk3qBZvRJp9LWkGMwDDSz0uH
 NxPXY56KbBg6El8t+ntpgoHpRL/k4w73X+3EUeF5+8jAju2yeA3wq4JbAqoLKSjXYr82
 f55nAxRNaCBjkRiii1LpopLhRIO//DvMH7MYG++kGHAR8dKRbcr+OfxB7lNcOoHE26zY
 4EJw==
X-Forwarded-Encrypted: i=1;
 AL+hErEhW/x91lg/Q9u5+hDLfugPBx6FcSf7htaxwTHyVcJih5OOCGSVz1DnZ44L0TcoV8Yp3RNQo+faDSfI@nongnu.org
X-Gm-Message-State: APuU4Z/MsDP3fzanmVF9uJEYXFfUExicW+MogZkofxv9oA0ORppEraYe
 VY40hmoMB6SvLoa9dopymO2wdN7AtaMbmZB8qeO7xLlKGugMhvFO8IH9BHTeWGdW1UeVR9vu/LI
 Q0yvgQE/Fzznps9UTXJaB603c0xkq1A4KUKlEMxiWvt7Am85IyVCukd135A==
X-Gm-Gg: AZFdTZfBwvthFr79P/mvOVixxdGcjRemJE2T2i456lS+DHL9tNx8eWWEjE650Pq0Qg6
 tMu8PVkmS6aQokerW2N3c+KOJp9rlKyVmYr+dMVCZwcMWIKnJ1wd6M4qlOjTNWQVZpvcWdEho1I
 luJHzdHC8Un9fbszcvTHL8y9W2yxVgJ/Fci8dc0Om/cPCmEuWNj4++/ZH/2Jt3otY/Jm/J9QMa0
 9+jlURz4ObukeNAmrEmbnE+t2MDdyoS2Mlsb6UDlzkuc+H3Qm1UK1iZlG1A/Isw/OlWd42HSntn
 D2h6DmtLRIZeVbzEUJA/XAsNzaW5aU46L0Po2R+zMWja4Z64tRGHL7wnrYIdI5+VAslpxSgisi3
 0CUDU9uVXqtNWmFxth7reLSM7pbTh1TAQwXyv+CN3PYVstc2KD3hsXcu25Je7EPgSt4WE48MPJj
 VNVHIKWqnXfp+zFJeHqIZRRHQ=
X-Received: by 2002:a05:6102:6f07:b0:7d9:1922:5044 with SMTP id
 ada2fe7eead31-7daec57333emr977099137.5.1796384649772; 
 Fri, 04 Dec 2026 03:44:09 -0800 (PST)
X-Received: by 2002:a05:6102:6f07:b0:7d9:1922:5044 with SMTP id
 ada2fe7eead31-7daec57333emr977091137.5.1796384649276; 
 Fri, 04 Dec 2026 03:44:09 -0800 (PST)
Received: from [10.60.206.224] (196.153.128.77.rev.sfr.net. [77.128.153.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174d08d42sm4393705f8f.55.2026.12.04.03.44.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 03:44:08 -0800 (PST)
Message-ID: <c23eabfd-6884-4690-90c6-e55357ae8c20@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 12:44:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] system/memory: Convert MemoryRegion properties to class
 properties
Content-Language: en-US
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
References: <20261204-memory-class-props-v1-1-a58840aa9cd6@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261204-memory-class-props-v1-1-a58840aa9cd6@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX113Z85Y118kX
 aRsZPTR2sJUg9LevwUTuwN16ks+njl12lwsiEY2fRGjDO4DXdmVLVFH8ZQPRtlQKV4OOuYLrbQQ
 BYzGOzsMQhPDTjzwJUCP1SvWW9QxrRc=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b12a78b cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=IQ6KZ/e+kiAnNLEYD3dqHg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=0UdpZELOeznR9HuJrqEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: O5ynJuAMAc6hoKIjceNqx_akhxgtA-hc
X-Proofpoint-GUID: O5ynJuAMAc6hoKIjceNqx_akhxgtA-hc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX+fOpGJWZBrq4
 8vuv381ogQmLDoFVocELmE+CVSBDua8C07K9XL/LMzS6UupAJDz1gdGFKMUyt74Hl+zGKZYKLmw
 eDkj3qw31umDYS7nkuJDY49UYeu+UZ/xuMi19WBKmEJ9bJkJh4gW+7NNjyD32LXcaA1KeQ36xDA
 TIPCe29Nu4yYBFORBZFrxFfK+ML9Vb5T+0ksKxgMEZIsGy5wHMN09vrhb+3tMbtPccei+PfAYb8
 t+jmJtT/3MuKEe1WLSajNaEq1FCqcKjoBn3XWC2SRDvx6twnVRK0UH99WJokPNEkkXHiz+HadR4
 6Run9rHJnz4z8bqDTv41zlt+nsibfolAHhGgYFbaU2BjirMP08HJiCSxAJ8vaqrMTX1tkuNtBF1
 Ey4bcXhqBmP8XLs0IxxLsbZMWSpkVhVQsH6oyDg0iw4GMXyo0cIZ/xawBXEQZUTWiMkwh3xC7uA
 9oqF1j8wbLa2xRddkyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040046
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

Hi Oscar,

On 4/12/26 11:47, Oscar Alejandro SÃ¡nchez Lucero wrote:
> Instance-level property registration via object_property_add*() is
> deprecated in favor of class-level registration in class_init (see
> include/qom/object.h).
> 
> Move the "container", "addr" (guarded with QEMU_BUILD_BUG_ON to
> ensure hwaddr remains 64-bit), "priority", and "size" properties from
> memory_region_initfn() to a new memory_region_class_init() callback.
> Because MemoryRegion objects are instantiated dozens or hundreds of
> times per machine (for example, 74 instances even on a minimal arm
> 'virt' board), registering these properties on the class eliminates
> redundant per-instance heap allocations and hash table insertions while
> allowing class-level QOM property introspection.
> 
> Verified with tests/unit/check-qom-proplist, recursive QMP qom-list
> across all 74 MemoryRegion instances on arm 'virt', and live QMP
> qom-get queries on both root and mapped MMIO regions.

Just curious, is it done with LLM?

> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>   system/memory.c | 40 +++++++++++++++++++++++-----------------
>   1 file changed, 23 insertions(+), 17 deletions(-)
> 
> diff --git a/system/memory.c b/system/memory.c
> index 56c5dd6c8a..3880e0ee27 100644
> --- a/system/memory.c
> +++ b/system/memory.c
> @@ -1285,23 +1285,6 @@ static void memory_region_initfn(Object *obj)
>       mr->destructor = memory_region_destructor_none;
>       QTAILQ_INIT(&mr->subregions);
>       QTAILQ_INIT(&mr->coalesced);
> -
> -    object_property_add_link(obj, "container",
> -                             TYPE_MEMORY_REGION,
> -                             (Object **)&mr->container,
> -                             NULL, /* read-only: no check means no setter */
> -                             0);
> -
> -    object_property_add_uint64_ptr(OBJECT(mr), "addr",
> -                                   &mr->addr, OBJ_PROP_FLAG_READ);
> -    object_property_add(OBJECT(mr), "priority", "int32", &int32_type_info,
> -                        memory_region_get_priority,
> -                        NULL, /* memory_region_set_priority */
> -                        NULL, NULL);
> -    object_property_add(OBJECT(mr), "size", "uint64", &uint64_type_info,
> -                        memory_region_get_size,
> -                        NULL, /* memory_region_set_size, */
> -                        NULL, NULL);
>   }
>   
>   static void iommu_memory_region_initfn(Object *obj)
> @@ -3650,11 +3633,34 @@ void __attribute__((weak)) fuzz_dma_read_cb(size_t addr,
>   }
>   #endif
>   
> +static void memory_region_class_init(ObjectClass *oc, const void *data)
> +{
> +    object_class_property_add_link(oc, "container",
> +                                   TYPE_MEMORY_REGION,
> +                                   offsetof(MemoryRegion, container),
> +                                   NULL, /* read-only: no setter */
> +                                   0);
> +
> +    QEMU_BUILD_BUG_ON(sizeof_field(MemoryRegion, addr) != sizeof(uint64_t));

The assert out of nowhere is surprising when reading the code.
Maybe move the commit comment in the code instead? But I doubt
we need to check. Cc'ing Mark who did previous conversions of
this API. LGTM otherwise.

> +    object_class_property_add_uint64_ptr(oc, "addr",
> +                                         offsetof(MemoryRegion, addr),
> +                                         OBJ_PROP_FLAG_READ);
> +    object_class_property_add(oc, "priority", "int32", &int32_type_info,
> +                              memory_region_get_priority,
> +                              NULL, /* memory_region_set_priority */
> +                              NULL, NULL);
> +    object_class_property_add(oc, "size", "uint64", &uint64_type_info,
> +                              memory_region_get_size,
> +                              NULL, /* memory_region_set_size, */
> +                              NULL, NULL);
> +}
> +
>   static const TypeInfo memory_region_info = {
>       .parent             = TYPE_OBJECT,
>       .name               = TYPE_MEMORY_REGION,
>       .class_size         = sizeof(MemoryRegionClass),
>       .instance_size      = sizeof(MemoryRegion),
> +    .class_init         = memory_region_class_init,
>       .instance_init      = memory_region_initfn,
>       .instance_finalize  = memory_region_finalize,
>   };
> 
> ---
> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
> change-id: 20261204-memory-class-props-6469c2a680c1
> 
> Best regards,
> --
> Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> 
> 


