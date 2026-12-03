Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574B2606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PzF8NNJX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7v2-00040n-59; Thu, 03 Dec 2026 09:36:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xZ7uo-0003ut-Bt; Thu, 03 Dec 2026 09:36:10 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xZ7um-0006Zf-6U; Thu, 03 Dec 2026 09:36:06 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3EZ1Gf2021828; Thu, 3 Dec 2026 14:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=LRZYXI
 PLBmDetEOxrpDPm0i/pumE5Apg0J1kD8IC928=; b=PzF8NNJXsqH3z8cERENX/r
 oitmjaJdFAFctIASdDQXmaU+bxMz8nYwxQ6y+6AjAT9TpVmeZMc30SHZA2Tr0PMw
 braESmhXudbspdDiA5a9B4XaI/nPXFTG/umNjXG+e4UMZLYPs+hnq9v2vIq72D+v
 c+LnTccd4iE5qDv93OPoVR0A/lPIAHOaCB8t1Mc7Ik71qmF4ahDTbbvY5asbG7sI
 tmMpWX8KoaFOVm5zNBs25eMcJ67fbc8dVBHqCX3EVEhvs+a9nxYbHivdhOseTvUm
 15XxfetNtnB8FQnbq1piIz/TQYIdsU5wBYMdvB2O6ispFwj3X4bkXAbSkyZUFH6Q
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtfdbu-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 14:35:58 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3EJDvF671123; Thu, 3 Dec 2026 14:35:58 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h98mrd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 14:35:58 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B3EZuEd43909558
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 3 Dec 2026 14:35:57 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CD44558062;
 Thu,  3 Dec 2026 14:35:56 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 766615805C;
 Thu,  3 Dec 2026 14:35:51 +0000 (GMT)
Received: from [9.39.22.220] (unknown [9.39.22.220])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  3 Dec 2026 14:35:51 +0000 (GMT)
Message-ID: <b8c9fc4b-245b-42c3-8cf7-4536d071c57a@linux.ibm.com>
Date: Thu, 3 Dec 2026 20:05:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] ppc/spapr: Fix MSI-X shadow and BAR mmap handling
 during EEH PE reset
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>, qemu-devel@nongnu.org, 
 qemu-ppc@nongnu.org, sbhat@linux.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, adityag@linux.ibm.com, npiggin@gmail.com,
 harshpb@linux.ibm.com, alex@shazbot.org
Cc: amachhiw@linux.ibm.com, hbathini@linux.ibm.com, shivangu@linux.ibm.com,
 anushree.mathur@linux.ibm.com
References: <20261123081546.49210-4-nnmlinux@linux.ibm.com>
 <af9fde4f-47fc-4a17-8a01-09ca23877907@redhat.com>
 <e2fc5cdd-ecc2-409f-a9f4-2fa1786fe0f9@linux.ibm.com>
 <9252d7c9-c802-4867-9b48-1c5e8fb36038@redhat.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <9252d7c9-c802-4867-9b48-1c5e8fb36038@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: UMlm0YHR_mLR3tYNBbKd0bSCFG2fkBV9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OCBTYWx0ZWRfX4CV8aBqrzGfP
 8Tm3/6pQGXCIgy4roPAsPxsOvlD55cT7mGoqSX10mbzyjI1GGtcTiF40kjR2cWsu6WbrnP8RD0F
 4wPbPhQDPm1TsKNxlNR7is3W7Tt9YsqgqOLAgBzVMEXa6t2aUjxkvusge2+GT/vPWfqkwaX2xUD
 PhmS2pB5Oc5xKr6Jk+NqmgUJZN2w+TfS2Q5d+/Rlzumsex7oL6Z4x4oIvJPH0QWOoeia+JqIvgf
 2biqosT0kxACzvBzh+k6erZILJ55JAmfwbk8IOHocNydXO48THeom/IoisIqP6tsfqJpdeCubHo
 zm7Ib2ohBnEP7wIlZsIWKSfdG5ShnRQyeMbNFS/t31jklMAl6DN8eaNmXFu9kUif3n8wL5aSxoG
 /TV1+srMRMZ4+O3B+GsUl6SD9fDJN8O6PfnboGfwp3UM4DtZikIqKWPGNyy+OIX8UEAwuFVPHc+
 C9aULehXEQJ+45rDGQQ==
X-Proofpoint-GUID: 2OwBb6iAht6Cbkl4j20HTJfvNjldUsAD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OCBTYWx0ZWRfX6I8OtcCcHD9a
 pEIijWz5e+ACQGpxR8VJxFTWfpRxaDAg4zpyfFwIeXLW4LjYZLLexgHaJ7Gw+dt59njAjIunpfL
 pFoR2R/T3bWoB82/S6G5r8VM6K/E9Zs=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b117e4f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=NEAV23lmAAAA:8 a=VnNF1IyMAAAA:8 a=Ikd4Dj_1AAAA:8 a=Z4Ed9hhL7FsP19cRhL0A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030058
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cédric,

On 03/12/26 1:19 PM, Cédric Le Goater wrote:
> Hello,
> 
>>> assumes the reader already knows EEH, PEs and the pSeries VFIO>> 
>>> error-recovery path, and the majority of qemu-devel does not. Please
>>> rewrite it to start with a problem background that answers:
>>>
>>> - What is EEH ?
>>> - How does it differ from PCIe AER ? be explicit about the differences.
>>> - How does this relate to the ongoing proposals to report PCIe errors
>>>    to userspace and drive recovery from it [1] ?
>>> - Which platform, which processors ? PowerNV bare metal ? pSeries
>>>    guests under PowerVM/KVM ?
>>> - What is a PE ?
>>> - How does recovery work on the host?
>>> - How does it reach the guest ?
>>> - What is RTAS ?
>>>
>>> And then state the problems, not just the symptoms.
>>>
>>> Please also fix the cover letter. It seems to still describe the v1
>>> disable/restore design, and has no v3. changelog section is confusing.
>>>
>> Sure, will address these review comments in V4.
> 
> 
> You should mention :
> 
>    https://lore.kernel.org/all/20261123102237.95860-6- 
> nnmlinux@linux.ibm.com/
>    https://lore.kernel.org/all/20260901174110.45356-1- 
> nnmlinux@linux.ibm.com/
> 
> Please go through this design from Shameer :
> 
>    https://lore.kernel.org/all/20260929173305.204856-1- 
> skolothumtho@nvidia.com/
>    https://github.com/shamiali2008/qemu-master/commits/private-master- 
> vfio-aer-test-v2/
> 
> and check that it does not fit your needs.
The POWER platform already has an EEH error detection, isolation and 
recovery mechanism for VFIO passthrough devices through the existing 
VFIO EEH PE operations and sPAPR RTAS interfaces. Unlike the proposed 
host-driven PCI error recovery mechanism, the existing sPAPR EEH 
recovery is driven by the guest through RTAS calls.

This series is not intended to introduce a new error recovery mechanism, 
but to fix two issues in the existing sPAPR EEH recovery path.

> 
> Keeping the BAR mappings alive but disabled after a reset, that should
> have invalidated them, seems wrong.
> 
The first is specific to the MSI-X handling on sPAPR, where the MSI-X 
message information is maintained in QEMU's software shadow and 
populated through ibm,change-msi. Clearing this shadow during a PE reset 
causes interrupt restoration to fail when the guest does not reissue 
ibm,change-msi during recovery.

The second concerns BAR access across the PE reset, particularly in 
configurations where the MSI-X table is excluded from direct mmap and 
the BAR is split into multiple mmap subregions.

I also noticed that Shameer's RFC v3 explicitly excludes EEH-enabled 
configurations from the proposed recovery feature due to differences in 
the locking requirements of the recovery paths.

However, there is overlap in the handling of BAR mappings across a 
device reset. I agree that we should investigate whether the mapping 
invalidation and restoration mechanisms from Shameer's design can be 
reused or adapted for the existing EEH recovery path, rather than 
retaining the original mappings in a permanently disabled state.

I will revisit the BAR mmap handling with this in mind.

Thanks,
Narayana Murty.

> Thanks,
> 
> C.
> 
> 
> 


