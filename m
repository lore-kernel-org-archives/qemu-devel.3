Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F1B606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 05:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DNzJbpgk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeQ5v-0001MF-Nc; Fri, 18 Dec 2026 00:01:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xeQ5t-0001LP-2A; Fri, 18 Dec 2026 00:01:25 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xeQ5p-0003bD-Lz; Fri, 18 Dec 2026 00:01:24 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI40IKD305862; Fri, 18 Dec 2026 05:01:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=noUTvV
 dabYH0Juixf4b6tYNgq6LrLur4IhXhRM8RSaY=; b=DNzJbpgkzgnE30nv7ygLAi
 mPgfqIXxdqrP7MqWYpU0TlLlIx5W2JfXrx0Eg9ZZ+JkShR+v+gUC2XGEh238DzEh
 KflENwr0ryPItKHzJASTc+J641UifW+3wp0xQgZhphLhsfOslhUxHGFkSEQyTL1w
 KNb/eMq6zU85HxZ1pGOT2Q3UFr1z/n/A5S9uNH/PhLLRm+X6A3/jzfiErZUVMq2m
 dlap9f2X8uZXZbCoTNhxccg7xigR8x0UZNOYIljCxpNtD47gAR49KpQ0sykJwrAz
 mdrKGz7lCCLqJy/UXbqZStLsIT4FCOY3cI/hayGvWbQGmjLO189Qxm3VsEV/hUUg
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmwpjx-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 05:01:19 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI3nLm23601470; Fri, 18 Dec 2026 05:01:19 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmbh044n3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 05:01:19 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BI51H7x13042292
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 18 Dec 2026 05:01:17 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5535058043;
 Fri, 18 Dec 2026 05:01:17 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DF1AA58055;
 Fri, 18 Dec 2026 05:01:14 +0000 (GMT)
Received: from [9.43.77.239] (unknown [9.43.77.239])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 18 Dec 2026 05:01:14 +0000 (GMT)
Message-ID: <40a226e3-c5ec-4e0a-948b-1ab6cb60b188@linux.ibm.com>
Date: Fri, 18 Dec 2026 10:31:13 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] hw/pci-host/pnv: Fix a pair of invalid CLI uses
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org
References: <20261215214043.72103-1-philmd@oss.qualcomm.com>
Content-Language: en-GB
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
In-Reply-To: <20261215214043.72103-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b24be1f cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=f7IdgyKtn90A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22
 a=rK3uyQw9zGKRlxCl-BsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: BKjPgDaxlCCCYv1C9ScUxuUWpssPAOUY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfXxlwA454/p3+q
 yNo5Lnb3QR8b8KcGh7CgHTGYOC4RmrvqhLF4OnxrCisKk/EGKKkW5BhXewxZFkqAL5Hkzgz8onv
 bvXVBnkZFfZ6IHJuzMOyeB9y7fParQc=
X-Proofpoint-GUID: jQ8yZXz7FIz8OUdCANrbF_wWuVudxDfB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfX2Hsa9NsHCSnA
 7o2SG0StE2DJKTJxqEPATwRPUW/utl9QUF+KLnS+RcDtDjgvDpbkNOVjQGGiMxQ5iEaBkHM1LPw
 RlYMkJ6sIIXaM9zZHcS1HMWRsSRtHJoaEBGpGyzSWC2Mn5mDhS3ZYNOoF4y2SzY4emvGq862XuQ
 VaRP2/+abQTM/fG+PeBMc7CVdXh5O/s0ghL7NTKG5QGdQViHtY/z4MylF6/VSyI6dTv+iEvyvPh
 JyqQrgPNJHWyb7ad86mOBVVaCVFyv59egXBAgAO1pHFtz8Yhr+7zUXTE8BM1SjcaSHWHTvZj/Bi
 s/32FjjelIx6BqnXPp8R/nRnYmPv6HSKO4qsQx2Zwp2Ciq0OGpeF+4F/29ucruBfQw41BRKSTWB
 EUt5BRTEbx+cGhkm58kc8Igku9mSzIIAYr1viu+CG9iPVOj3S3W8ZTKyrfAweh6cQIkdbxIpbkh
 Jhp1V7ysTOUQIZZpyQw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180019
Received-SPF: pass client-ip=148.163.158.5; envelope-from=harshpb@linux.ibm.com;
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



On 16/12/26 3:10 am, Philippe Mathieu-Daudé wrote:
> Fixes for the following command lines:
> 
>    $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=6
>    ERROR:../hw/pci-host/pnv_phb.c:132:pnv_phb_realize:
>    code should not be reached
> 
>    $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=4
>    include/hw/ppc/pnv_chip.h:78:PNV9_CHIP: Object 0x128470000 is not an instance of type pnv9-chip
>    Abort trap: 6
> 
> Philippe Mathieu-Daudé (2):
>    hw/pci-host/pnv: Reject an invalid PHB version
>    hw/pci-host/pnv: Reject a PHB not matching the machine or chip
> 
>   hw/pci-host/pnv_phb.c | 24 +++++++++++++++++++++---
>   1 file changed, 21 insertions(+), 3 deletions(-)
> 

Queued patch 1/2, thanks.

