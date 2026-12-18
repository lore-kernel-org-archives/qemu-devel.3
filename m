Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A576606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=a4y/T5ME
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeQ1l-0000Dg-9m; Thu, 17 Dec 2026 23:57:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xeQ1j-0000Cn-Iu; Thu, 17 Dec 2026 23:57:07 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xeQ1h-0001AN-1G; Thu, 17 Dec 2026 23:57:07 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI40I7G246559; Fri, 18 Dec 2026 04:56:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=XRPwgZ
 aYoOfL3cDxa07xPsPLcJwiIkO0fML1WI6Ef6E=; b=a4y/T5ME2t2WvATzg86I1h
 D8obQ5qGFfbu38xOTNrYgOcDdbrIzLh8xSFDm6fQe8Btx170O6/7tjwM6a7CVx1D
 1B37J1gM+swftaNs+e/lpiN9IDo4kaTIfobadUTygJJd0WHqGuF3CLWrPHWIRXAW
 0B44y/8cRggkCqDU/uT3K5nmnQgLJwkkFl2VVdt8UvAlu63GgWrQzttZBKDTLOfh
 n7cWJnO6YSNwUB4i0yGUtdd6EQ566bBIwmUJY9dskUNMEpyNpKqeMrsj1KHjBRy8
 YRlVp5KM4hDXi5iuwrwCrJVmKeC+rwzDxkLoOMnXHWcMcGq5hp1jsW8iVpKVr6ZQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwpet9-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 04:56:52 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI3nGOR2484763; Fri, 18 Dec 2026 04:56:51 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmhp92suy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 04:56:51 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BI4uonD22348396
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 18 Dec 2026 04:56:50 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5BA1D58059;
 Fri, 18 Dec 2026 04:56:50 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5B9B658043;
 Fri, 18 Dec 2026 04:56:47 +0000 (GMT)
Received: from [9.43.77.239] (unknown [9.43.77.239])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 18 Dec 2026 04:56:47 +0000 (GMT)
Message-ID: <69e6d6cf-53bc-40b5-a259-8c274e3f608d@linux.ibm.com>
Date: Fri, 18 Dec 2026 10:26:45 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/ppc: Register the 745's HID0 and HID1 once
To: Showta Ishizaki <zakinko@snowrabbit.org>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>, Chinmay Rath <rathc@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 BALATON Zoltan <balaton@eik.bme.hu>, Fabiano Rosas <farosas@suse.de>,
 qemu-stable@nongnu.org
References: <179336730662.79983.8981663569075755166.745-hid-v2@snowrabbit.org>
Content-Language: en-GB
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
In-Reply-To: <179336730662.79983.8981663569075755166.745-hid-v2@snowrabbit.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b24bd14 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=f7IdgyKtn90A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22
 a=69wJf7TsAAAA:8 a=L9C5IM_eAAAA:8 a=b6Bh9--PYETxQBIULVkA:9 a=QEXdDO2ut3YA:10
 a=Fg1AiH1G6rFz08G2ETeA:22 a=d8_PwHeUR2dB5DzxAQPm:22
X-Proofpoint-ORIG-GUID: HEK0ikkTBsy42V2LO6W9d3svp9LOpfBB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfXx+hdHVQ6F6Hv
 BVV8dp6usalHd0Flf5r9p8TBSoP6MrqDNrVsTDjnHYXq2uTQMKeMdz8rL3caKFm0H2xpdAWSVnV
 hJlxTBCkhAQW0Vt06BX2lLflmp4Yws8=
X-Proofpoint-GUID: Yp7ijE-CXmVDJT3WwGh5mKk-xgYxZ-6p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX3eCjJgtk4AGa
 LC0/EPO/cdCht7B/BHk657MmBAqXbYzZOg6S3UspGcaRC7kTeF04nY/p/tXq42+jwBUqGCJGPq+
 7Eg4fcDmWEIfUfdFeXMiP5mQU4z+lPh9Sgz2KLKdB0qXNzGJqNFB921KFOntz4O1TId2YLFf8v9
 ecTyAqOyNeYGsHqAed/fhIGTWaIp7feqi16z4fpkB/IgOJHoruicF/DFCsQ8Onvwo11rCCTenIG
 /969JyP3gaxNa2AsahNonrQpYG8s36gamWzecKNdz/XbSU4rG99lXsk8H7ZoFzSnzSoQomc0Vl5
 4NsY2kxQzG/j97FLkH/K1/3+HBZgFsSHxwCwZSS0rjg0Ya+I2vBkbNrwAooQ+fsg+Lm/G2btfj4
 AJSX6eHKyTN3dAtidAkHyFRwBDIiDhViCkH3yw0Y+LqjA4bEChdjkMjuFSEmUUcgPbl+M8wqKbi
 9aPa/VBKcbarmal7quw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180017
Received-SPF: pass client-ip=148.163.156.1; envelope-from=harshpb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 30/10/26 7:08 pm, Showta Ishizaki wrote:
> init_proc_745(), which the 755 shares, calls register_7xx_sprs() and
> then register_745_sprs().  Since HID0 and HID1 moved into
> register_7xx_sprs(), both functions register them the same way, and
> _spr_register() asserts that no SPR is registered twice, so the 745 and
> the 755 cannot be created at all:
> 
>    $ qemu-system-ppc -M none -cpu 745
>    Assertion failed: (spr->name == NULL), function _spr_register,
>    file helper_regs.c, line 419.
> 
> Leave the two to register_7xx_sprs().
> 
> Fixes: 0301b39c78c8 ("target/ppc: cpu_init: Deduplicate 7xx SPR registration")
> Cc:qemu-stable@nongnu.org
> Reviewed-by: Fabiano Rosas<farosas@suse.de>
> Signed-off-by: Showta Ishizaki<zakinko@snowrabbit.org>
> ---
> v2: Drop the comment saying where HID0 and HID1 are registered; keep
>      the existing "Hardware implementation registers" line (BALATON Zoltan)

Queued, thanks.

