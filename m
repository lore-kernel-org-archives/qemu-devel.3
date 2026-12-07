Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D813606A31C
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q3R0vaJc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeit-00043o-Mt; Mon, 07 Dec 2026 14:50:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xaeis-00043Z-4z; Mon, 07 Dec 2026 14:50:06 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xaeip-0006dm-LH; Mon, 07 Dec 2026 14:50:05 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7JVD3N3033646; Mon, 7 Dec 2026 19:50:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=ARYx75
 m1dOuvjSP+TIz2EgPMi4Flk8WWyQUAcW0DJ/c=; b=q3R0vaJcKpuTAhMXWvWi1q
 ArwooPSFleuGrDqMdbTM+7ZRhUtLdsInheTVhJPNL31yp08YSRe/dtf75QFMmhVb
 ZPgwozq4y6zuJaw+/WXwRnmOveIuyNekOKhkRhoNiTWFn3LN690iInC9LbtV9KiY
 MZ2IQOdG8wWiMyWBpvBqd6TVljzCh5pBee9npQRYfPkVdBWsq/iOsVRyrO2wGU7f
 IVMCk+P/NZgYTgy99PMHRNi1UrB1OOIW9Nj2BY5jpGXTr+WqXwzdOkwfVoeD+uTn
 LbnP5XUwALIVEp//tfHfA+Hf/ciplKxNnpj0fgm7Qotk3vuwjcojcdTbyonXPgsA
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s2c5n-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 19:50:01 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7JYKqj234630; Mon, 7 Dec 2026 19:50:01 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk73n7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 19:50:01 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B7Jnxkk13894344
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 7 Dec 2026 19:50:00 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 91AF558057;
 Mon,  7 Dec 2026 19:49:59 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 28C305806E;
 Mon,  7 Dec 2026 19:49:59 +0000 (GMT)
Received: from [9.61.87.126] (unknown [9.61.87.126])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Mon,  7 Dec 2026 19:49:59 +0000 (GMT)
Message-ID: <50ccfe83-70a3-4178-beab-acec557e4c02@linux.ibm.com>
Date: Mon, 7 Dec 2026 14:49:58 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] pc-bios/s390-ccw: Print message if maximum boot
 attempts reached but devices remain
To: Matthew Rosato <mjrosato@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-s390x@nongnu.org, cohuck@redhat.com
Cc: farman@linux.ibm.com, zycai@linux.ibm.com, jdaley@linux.ibm.com
References: <20261207141840.3112671-1-jrossi@linux.ibm.com>
 <11a62e89-b4a0-4fa3-a635-cdcdf39edb46@linux.ibm.com>
Content-Language: en-US
From: Jared Rossi <jrossi@linux.ibm.com>
In-Reply-To: <11a62e89-b4a0-4fa3-a635-cdcdf39edb46@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b170de9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=H3o1ArOSyzzfzmhLsncA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: yzDyaC5IRMUaunIbH87CEzC1ZsmUU9GW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NyBTYWx0ZWRfX/pHCbzDQAOGE
 KCA2ZsZ1F3m5fI3n/QMcJhOA16eIlxETFVY4DCapA5pn9MPHRMqeFGonwvytQodKRXJMbErpdXi
 Cytu/MgZDsqiK/x3PE57sxoCpJNMphFMMXvt3VlovBhDHBrT3XPcO/m4A3MxHm0d9Jy1PYEYBzQ
 1foKexTxc9dlC+rcs/oyOYNlpWJRgiBVL+/F46uTST+Wea7vw7na5bjOpKS5QsNiK8exng5HkCC
 VS0CkOjLGnsS91zpBVZ5C5SJeQAXSN+TizQbyZn8LQBY6X74tWB9lMv36pKqsdNFLUR6ZYviEQw
 nqU0pigAkoaCIrtxsq51oyZzk0TFpPfxqg1Xa03jVvqFqgLfVNgge9uzVxN7DrOwZXTKIO4yhrS
 00/TUOpEfNzIPXg9wruc+NwA/Sku2s1SphbswB0zXQa901qtxiDnaoqoSaQPmFO4DtXVDmhgPDt
 cDxBJ5VpRGCHHre0stw==
X-Proofpoint-ORIG-GUID: yzDyaC5IRMUaunIbH87CEzC1ZsmUU9GW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NyBTYWx0ZWRfX4l1QRXPn7Jg7
 9BUym+lIueKTjpsiBKQ23Hl43si1P1Cf6hQ8NHndJO+gQ3zh2Hkh7W+QZULW9FiA2vCIi3bNlIv
 Y3EStUnO9poQjhzeujnm4b0ynJBvGZw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070067
Received-SPF: pass client-ip=148.163.158.5; envelope-from=jrossi@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 2:19 PM, Matthew Rosato wrote:
>> --- a/pc-bios/s390-ccw/main.c
>> +++ b/pc-bios/s390-ccw/main.c
>> @@ -439,6 +439,11 @@ void main(void)
>>           have_iplb = load_next_iplb();
>>       }
>>   
>> +    if (qipl.qipl_flags & QIPL_FLAG_WARN_TRUNC) {
>> +        printf("\nMaximum %d boot attempts failed, aborting without trying "
>> +               "remaining devices\n", MAX_BOOT_DEVS);
>> +    }
>> +
> I wonder if this should be its own panic message instead of printing
> both this + the panic below?

Yes, that would probably make more sense.  I'll change it.

Thanks,
Jared Rossi

>
>>       panic("No suitable device for IPL. Halting...");
>>   
>>   }


