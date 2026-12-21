Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D46606A337
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jAXvW484
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfXTo-0007G2-Ex; Mon, 21 Dec 2026 02:06:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <borntraeger@linux.ibm.com>)
 id 1xfXTn-0007E2-Aj; Mon, 21 Dec 2026 02:06:43 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <borntraeger@linux.ibm.com>)
 id 1xfXTl-0002Jn-Ip; Mon, 21 Dec 2026 02:06:43 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL50HwV653860; Mon, 21 Dec 2026 07:06:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=J3O8l9
 RN7gNZMPmXcmx7fFJknc+AKGJ/yqT8r1Vn4m0=; b=jAXvW484ZwkVjN0kty0apz
 kErjki8MbJvzdbcd5ngA3WS62oiuf8Z/kT+vcgrLGlINLKLSxAa/td+bz7PTESJt
 UQND15LKt+cKJGHbYNU1kwIJ6Il8RlxMWm+A5iW/PUlHMzkGkqu5akULkJro/Zdc
 JfQhDg0nQgX7mRznAXqd4hSrNtGHs+oCsIwX9AIVcmajnwebepa3X6dt3TXxzS29
 pcdipWkfp7xzIee32RS6xjrKZ6z9Fn11GZXH4eCMC4yagcinGFBw1f5D/huBoBiW
 jIq3gdasBK8m9wIdE8zDe5UZjHTN1/M2w4+/AirCI2RMvs6e01IJTDZNqbIovekA
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4yg2t-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 07:06:39 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL4aXg44012597; Mon, 21 Dec 2026 07:06:38 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgur5u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 07:06:38 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BL76bjs11797206
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 07:06:37 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 701015805A;
 Mon, 21 Dec 2026 07:06:37 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 65D5758054;
 Mon, 21 Dec 2026 07:06:36 +0000 (GMT)
Received: from [9.111.40.169] (unknown [9.111.40.169])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Dec 2026 07:06:36 +0000 (GMT)
Message-ID: <d04b172d-6b09-44b9-a4eb-dce01f0d378a@linux.ibm.com>
Date: Mon, 21 Dec 2026 08:06:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/27] target/i386: mark CPU models as secure
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org, qemu-s390x <qemu-s390x@nongnu.org>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-7-berrange@redhat.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261218111704.1516266-7-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX0AvhPkkd+lBU
 WkEq3FPkARs70EN6AgBgNAfvPGFXAVstGbRnUBA/Bf/aJk1i7VjGiRQODFJnlVjKsfAQkQymKtr
 fu2QLoynV2rsToAVwDVXAiLm59Qm5K0=
X-Proofpoint-GUID: n7FA89QkjgrXAiYQqWPlGhlDYPLLlatd
X-Proofpoint-ORIG-GUID: n7FA89QkjgrXAiYQqWPlGhlDYPLLlatd
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b28cfff cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=20KFwNOVAAAA:8
 a=rZEBD_AJNx6NVBX5jK0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX3rM2m2fDelZo
 QKCQQ8AU5K+4U7sFFrWZ8rA6G8wFsOQUlOZOPxjqlBGo/ob0QU0pPB1JGtq/MoQj21VdLnMRBOW
 WdhiCQIiKnyVpZ1erJfXG4Oo8+DBozwywilemEecyMrR0Ox4qm5zHSddDWAhXbgwqWQ7vqA3BBs
 JRksZr96ZqSPSORyPKHHfGC/NW+MVzM9gQGYriYzY+kY8SeClP8vrrNUpejlUDOlr26tCgtwL0q
 FJunQ66z9sxEZzECo8SXnt2C0Hkw781bD+fF/sNx0XAyaHYNLCvmj65PGJCoYYCnboB8mfK+J6r
 M6jX1JU+4aslIYlybqh69X/n8rENm/C1ZDG4umCmJEO3QTbZpG+NAEPi+Td9q+68fzYvwFrGWPi
 bqNp2j0kE6WoUR2jBgEXvcG/1iCKtrNbTlwz9VCSv008PONa+bkzeeQEM1KGELGwDa4D4BBIrVL
 0JsbW8mZdZ42urqenRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=borntraeger@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 18.12.26 um 12:16 schrieb Daniel P. Berrangé:
> Although most platforms only expose CPU models via -cpu, the x86
> target exposes them via -device for the purposes of hotplug. Thus
> CPU models should be marked as secure to permit their usage when
> security checking is enabled.

s390 also has hotplug and I think we need the same for s390.

> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>   hw/core/cpu-common.c | 1 +
>   target/i386/cpu.c    | 3 +++
>   2 files changed, 4 insertions(+)
> 
> diff --git a/hw/core/cpu-common.c b/hw/core/cpu-common.c
> index 4f4c87f33a0..ae271e34e47 100644
> --- a/hw/core/cpu-common.c
> +++ b/hw/core/cpu-common.c
> @@ -378,6 +378,7 @@ static const TypeInfo cpu_type_info = {
>       .instance_init = cpu_common_initfn,
>       .instance_finalize = cpu_common_finalize,
>       .abstract = true,
> +    .secure = true,
>       .class_size = sizeof(CPUClass),
>       .class_init = cpu_common_class_init,
>   };
> diff --git a/target/i386/cpu.c b/target/i386/cpu.c
> index 40974bee26c..83055748ea4 100644
> --- a/target/i386/cpu.c
> +++ b/target/i386/cpu.c
> @@ -8548,6 +8548,7 @@ static void x86_register_cpu_model_type(const char *name, X86CPUModel *model)
>           .parent = TYPE_X86_CPU,
>           .class_init = x86_cpu_cpudef_class_init,
>           .class_data = model,
> +        .secure = true,
>       };
>   
>       type_register_static(&ti);
> @@ -11067,6 +11068,7 @@ static const TypeInfo x86_cpu_type_info = {
>       .instance_post_init = x86_cpu_post_initfn,
>   
>       .abstract = true,
> +    .secure = true,
>       .class_size = sizeof(X86CPUClass),
>       .class_init = x86_cpu_common_class_init,
>   };
> @@ -11086,6 +11088,7 @@ static const TypeInfo x86_base_cpu_type_info = {
>           .name = X86_CPU_TYPE_NAME("base"),
>           .parent = TYPE_X86_CPU,
>           .class_init = x86_cpu_base_class_init,
> +        .secure = true,
>   };
>   
>   static void x86_cpu_register_types(void)


