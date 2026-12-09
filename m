Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8D0606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=G5VA2lQZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb5hS-0005Cl-CQ; Tue, 08 Dec 2026 19:38:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xb5hO-0005CZ-JM; Tue, 08 Dec 2026 19:38:22 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xb5hN-0000aO-6a; Tue, 08 Dec 2026 19:38:22 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8L0DmT1894329; Wed, 9 Dec 2026 00:38:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=uTsYQR
 vVF1TuEqiutFIwHfBKpWp0EvRywDvUeLvqziM=; b=G5VA2lQZ1KPmW/rANzYWpg
 lzsvMV/koYZ9He/1J80vU9/TVLtrJ/BLGF/Fajs8bPkRXcOJSlgvJseJyuB7ZxKJ
 FUNoL3fG1UKDVZVRDn3Te7hOI9lWRjzTJmGvpElJoF46cCDKQ56a9mSkyVVYQ6T7
 jKFWUiMQyCDsrSCEGzUnRZsMbOPwJUWMa2xmO0tL3saZULu3T1TCKJc92Z5gBeQ+
 uB+7qXUZAA55DS4mduLHEGt//0soSkns0SSmy/FBePN550ktncAYymxK4OG7QN2e
 D47tcLCMgSta3nSdSBSSgJo48m8//gY6nE/EFXx3Sq9eDHy1WhRGh1ZFLm6cVl0A
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78ud019-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 00:38:17 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KnExV393253; Wed, 9 Dec 2026 00:38:16 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjju57-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 00:38:16 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B90cEvd28377738
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Dec 2026 00:38:15 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E4B0458053;
 Wed,  9 Dec 2026 00:38:14 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3150F58043;
 Wed,  9 Dec 2026 00:38:13 +0000 (GMT)
Received: from [9.61.23.215] (unknown [9.61.23.215])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
 Wed,  9 Dec 2026 00:38:13 +0000 (GMT)
Message-ID: <dbb6813d-804b-49a8-92b1-30e3f6175192@linux.ibm.com>
Date: Tue, 8 Dec 2026 19:38:12 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] hw/s390x/ipl: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Jason Herne <jjherne@linux.ibm.com>, Eric Farman <farman@linux.ibm.com>,
 Matthew Rosato <mjrosato@linux.ibm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Ilya Leoshkevich <iii@linux.ibm.com>, David Hildenbrand <david@kernel.org>,
 Cornelia Huck <cohuck@redhat.com>, qemu-s390x@nongnu.org,
 Farhan Ali <alifm@linux.ibm.com>, Zhuoying Cai <zycai@linux.ibm.com>,
 Joshua Daley <jdaley@linux.ibm.com>
References: <20261130-s390x-resettable-v1-0-84ae89a7bc53@gmail.com>
 <20261130-s390x-resettable-v1-3-84ae89a7bc53@gmail.com>
Content-Language: en-US
From: Jared Rossi <jrossi@linux.ibm.com>
In-Reply-To: <20261130-s390x-resettable-v1-3-84ae89a7bc53@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwMSBTYWx0ZWRfX3EXb1pmWncNW
 SCc3vKgm7kQUl89c5+/rEwRRfj1F/NmoTfdYG5tgG2A5UGL8Z1nzeuw+FUV9lCV07NC2UXZyAAQ
 bP4igRU3wwttTWPQEQn8CrYxQj9C95E1GxHqDqMFe55gjTR89Zqcdw6DTOLErSfrGy7XdySkE5n
 5u0A3Bwnvceg7VP1jNJgnJJ75HEasRwvw70lADUirkim2qS+JPuvgBdjGyhvbMV/seYImScKAsL
 g7V2rOL32WiiibSF0/PB2sJ8pDYKt6sjudj9nxsYxGLKecojAacRG2/dY5bovsNFByx8AsyhRAU
 776B9Iyo53HnAx43R56myzeqg1wC0p3IMvUvOIXIIi/XP/lejyiw7Apz3BEZs7ueWStxXDMZBmc
 b57UA28FzCW5rS4UtBGDTWLGVFKU9Y548zUpIo/Uj9PNEY5Z5DHMGlmcK091julFr8K2KZ3iDQ2
 27ufkv4mvtYx3Ee0GyA==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b18a2f9 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=d0bGjB124TRMJ7Uk2U8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10
X-Proofpoint-GUID: VC0OiA9vQsln4vHe53Xj66YoVg6nhWFH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwMSBTYWx0ZWRfX2sRWlrxYG9zX
 gJNvY64y8NyyYdHNs3KmF1DMz+Q+2dEURCGS9EvlzvwLYgCYQ34MB3ph0E57aoNEuDbR3B3m0Et
 S/BcczRbCVZSbU+N0jWgSav4XVVhU+0=
X-Proofpoint-ORIG-GUID: sQn_tcQKSklXKGh2ialfoU34MHDN_UvD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090001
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 10:14 PM, Oscar Alejandro Sánchez Lucero wrote:
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>   hw/s390x/ipl.c | 8 +++++---
>   1 file changed, 5 insertions(+), 3 deletions(-)
>
Reviewed-by: Jared Rossi <jrossi@linux.ibm.com>

