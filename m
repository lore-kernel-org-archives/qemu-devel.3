Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08789606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mf6+ZKAZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdoG3-00072p-Ej; Wed, 16 Dec 2026 07:37:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iii@linux.ibm.com>)
 id 1xdoFw-00072I-7a; Wed, 16 Dec 2026 07:37:16 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iii@linux.ibm.com>)
 id 1xdoFu-0005Xj-It; Wed, 16 Dec 2026 07:37:15 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGC0bKY3609886; Wed, 16 Dec 2026 12:37:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=KSJ30R
 6CfwCM8zNadU+Bwhk4SLHqIKK0d3t0pFqEciY=; b=mf6+ZKAZWTkq0FNHSsDfPP
 LPt8s3JzBuLkeo1+94xl+mzgpqvPJdcylhjqg6VnY0LrO2TqL+RXTYredPoOhaQm
 /MpZHegJQFnw6+biOtiKzRaHAnDBD/jSiWACrBtR1genh2NL/tzUsNJ+RYDCAYbD
 C30UB97Lgs72jfYzC1idSfYZ9mK540H8Nb5sn/qVLLDLospWTCIkj39PBtoz0Rvy
 2pmvVX2RVENdassCJ6ntRLibLFjNMPZ92LQquv0itvpX2ibRbTLnDZkL47GhfKrL
 QH7WSvpWBNRXcgKoyeHKpTYKs8cZpsRcW8NejfhzxMPBGX+dG6hVA1w6NOBaQi+A
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbn1r4-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 12:37:08 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBnLpl4032616; Wed, 16 Dec 2026 12:37:08 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725vmb8-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 12:37:08 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BGCb64f25494084
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 16 Dec 2026 12:37:06 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C483B58066;
 Wed, 16 Dec 2026 12:37:05 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6144058052;
 Wed, 16 Dec 2026 12:37:04 +0000 (GMT)
Received: from [0.0.0.0] (unknown [9.87.143.132])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 16 Dec 2026 12:37:04 +0000 (GMT)
Message-ID: <e1a1595a-d804-47f3-a4e4-f32091ea3b20@linux.ibm.com>
Date: Wed, 16 Dec 2026 13:37:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] target/s390x: export access_prepare,
 access_memmove, and add memcpy helpers
To: Andrew Holden <andy0x48@linux.ibm.com>, qemu-devel@nongnu.org,
 freude@linux.ibm.com
Cc: qemu-s390x@nongnu.org, richard.henderson@linaro.org, david@kernel.org,
 cohuck@redhat.com, farman@linux.ibm.com, mjrosato@linux.ibm.com
References: <20261209150434.1630603-1-andy0x48@linux.ibm.com>
 <20261209150434.1630603-2-andy0x48@linux.ibm.com>
Content-Language: en-US
From: Ilya Leoshkevich <iii@linux.ibm.com>
In-Reply-To: <20261209150434.1630603-2-andy0x48@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: dTIqdUsH9GgDNO4MAwuqQrnn84A2zYQy
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b2285f4 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=fEiV2cHrTt31HqEOJ-0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX1TrqJ/oRVZ7m
 DmdjFz0qJtDFpPYwy/XjDEdnUFaBW+1itKqsr7Oz1WfAxjo8A2/puxf6XugRGllqnx6jSbeTh+E
 oyAI0YsLfVVjVphU+BzJn04wpgZAXyHf9e9fKdXU5t4wEXgV5v/6kM7lEtNUpV1tstsOn0aVk+S
 m4BC42OTgqDFoDWBl0O3TaW2VfGyk28RMvBGV0ozrEmSMaOxGSgXXYsDDt/isMiuNo3oqGEEJpK
 Bna5kBYBPZYNMAkrm7BLc4w/YlmbTm57ddpaKj/bBaYowBm67FhmG0RTIu7uUCfKPl3GO7jh4DC
 DR1+sfi4ySRNU6qQ897T3vzYvJzG1Stjwud0mTzppSVrzvwIOlYTaKYy0kfZz9Wtf5EhJe8801j
 5Movu1jWxJvCtLL+XnV/L4kUJyIuErMnPA1XcKuPp4fKTzlDa7X1NrSN20ZuqR4r4bVOjwk/4uQ
 sL705ZtutddsbHQI0HA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX99VM4meb7q+9
 Opw+BCp+6obV0Wq34Wf9j9gPHw1PJEEkT9/phJO9ary7u23mCBgdbYt0D/I0mB45DI0+l3gazDD
 7rrBYcrME1w00CbciAjbfMqG4mR5+Fw=
X-Proofpoint-GUID: dTIqdUsH9GgDNO4MAwuqQrnn84A2zYQy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049
Received-SPF: pass client-ip=148.163.158.5; envelope-from=iii@linux.ibm.com;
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 16:04, Andrew Holden wrote:
> The helpers are needed by CPACF AES for a partial completion fix. There
> is no functional change with this modification.
> 
> Also introduce access_memcpy_to_buf() and access_memcpy_from_buf() to
> mem_helper.c. These new functions copy a chunk of memory between guest
> description and a plain host-side buffer. These utilise direct memcpy()
> on the probed host pointer/s, falling back to safe byte-by-byte helpers
> only for non-faulting pages.
> 
> Signed-off-by: Andrew Holden <andy0x48@linux.ibm.com>
> ---
>   target/s390x/s390x-internal.h | 31 ++++++++++++
>   target/s390x/tcg/mem_helper.c | 89 ++++++++++++++++++++++++-----------
>   2 files changed, 93 insertions(+), 27 deletions(-)

Reviewed-by: Ilya Leoshkevich <iii@linux.ibm.com>


