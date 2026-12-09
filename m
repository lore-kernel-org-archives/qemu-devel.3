Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47474606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qWE47FXQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb5hf-0005Gg-Uw; Tue, 08 Dec 2026 19:38:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xb5hb-0005Fd-On; Tue, 08 Dec 2026 19:38:36 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xb5ha-0001cH-9G; Tue, 08 Dec 2026 19:38:35 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8L0LCb1894777; Wed, 9 Dec 2026 00:38:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=jZI5P5
 K+Md4hyN2PRlq+epJDBL5oeL/DnXIVIqQXbL8=; b=qWE47FXQ4h4jxbflbyYoRZ
 jXMSEE/zTxfBtpcGYYfPt0pIpcMy1qIot+oMrxLBAPoCJuNP4a58YCFP9aTNAtGp
 VJwVGOboZr+TFuzKU2LQr/ZVO0zDzSWXuL5g4uIdHhEcQyeHn28nmJaZewwDmzXR
 x8haV0NZ6YzrtfVHMS5H0We5ZbNu+W3z6mcBeNtMs2cxiAd0enYkmc4dphlsEPWx
 ivhv5VnbWAssc5anznhj/JtoPlQFy8i9Q4WxH7NxtkAtFYx0k5KpfJuE900Ci9uQ
 Roz0iZruTmTcvmJHu0/1GK7FQhuRQSWJJvmH9keUjKEw9CKySxXNfRJ8133Yo0aQ
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78ud01h-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 00:38:30 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KnGkP1924502; Wed, 9 Dec 2026 00:38:30 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee2837ry-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 00:38:29 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B90cRiP29426288
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Dec 2026 00:38:28 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D6F7158053;
 Wed,  9 Dec 2026 00:38:27 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5E67758043;
 Wed,  9 Dec 2026 00:38:26 +0000 (GMT)
Received: from [9.61.23.215] (unknown [9.61.23.215])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
 Wed,  9 Dec 2026 00:38:26 +0000 (GMT)
Message-ID: <fa839b5d-d065-4478-9ffa-e049b8239420@linux.ibm.com>
Date: Tue, 8 Dec 2026 19:38:25 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] hw/s390x/event-facility: Convert to Resettable
 interface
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
 <20261130-s390x-resettable-v1-4-84ae89a7bc53@gmail.com>
Content-Language: en-US
From: Jared Rossi <jrossi@linux.ibm.com>
In-Reply-To: <20261130-s390x-resettable-v1-4-84ae89a7bc53@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwMSBTYWx0ZWRfX3IbfFVfFy2+0
 DNkj4YDHx+/BI42z2jL/RW+jA6YhxNkGZC739GtWC1As7HpJ3Ic/L/sSq7mBp3N0BMtex0asNN3
 ax5JbKQGbpfXQ6VtJGgPHPjlD/cSyfr/e2xcpQhrdh/Koo1TxNhKdkLMaW1TSpi/5GuIqZ4RGvb
 cilCCWK7ZNjjVGQJ6FaeebSLJRyuGxKOezhyOAh7AUKDKU01LGTB9VUtqjNb2V7ldoFBnbWqPGI
 pcBacrsa4c4dkN20wJdt1RQ32KYRN9Otq7eUBhwS1VZGDN1fKmmpVWG40Mu33LoIya6AD6LO1aQ
 0lsB7cNc/6J1hXiNTxZbP8u7pdYJhwvpMk8myFfD01kb9Ez8uPWFDeSO/nUCnzSAYS1PMbbUpqb
 RkEbvmnhvCt7ySFXvkVIusXnMDf38/ECN/VKrAy4U+tp88vvawHZX03M6CJSE5lInkXy30i0LYr
 DKGDbmbrrtAx0lsjBDQ==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b18a306 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=d0bGjB124TRMJ7Uk2U8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10
X-Proofpoint-GUID: dvA1gs4UIMaUbpry6R9RUnxSb251M8KU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwMSBTYWx0ZWRfXwDFa+NGDeYMB
 Sa8MAEwnaPgPJFhvCgQjSprQz/M8LpGWDrJJX9Ajdi4mvStSu3dBiEv66DeOwxoiZ8r+I+Qy/TH
 PpgOK0bAAGX+7dL9ZPTViSLs33BDWFo=
X-Proofpoint-ORIG-GUID: t7Pb5SRpLELajSRBsvUc8COSQwt3JqvY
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
> as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>   hw/s390x/event-facility.c | 8 +++++---
>   1 file changed, 5 insertions(+), 3 deletions(-)
>
Reviewed-by: Jared Rossi <jrossi@linux.ibm.com>

