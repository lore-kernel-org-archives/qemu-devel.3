Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33A4606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PS/Y+x8g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb5hL-0005CD-2i; Tue, 08 Dec 2026 19:38:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xb5hH-0005BL-Gr; Tue, 08 Dec 2026 19:38:15 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xb5hF-00006w-N9; Tue, 08 Dec 2026 19:38:15 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8L0CVx1906354; Wed, 9 Dec 2026 00:38:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=p5MKJI
 DPK6grr+kIp8pwYh1wSN1vIgd2/cnb4VneKKs=; b=PS/Y+x8gseDFakoUnG0foq
 W83rHmp6Ii3v6X3C8UP9Tmr/neNqbHbMXsoVxQQswHFaRiGxQs+CcUnvrQO7GDVD
 NIyW7+o9ZQOdk7q0E+812kIRdb56leJ2qiQG1Itg7nJkEhAc/cjM9pAA5z4K/LL6
 BAletgUeR+chmLvtLeHwyfprWt5Hz+P5ujBkuJNQfW1kufBsZTiEKjZ98RcLaYdD
 Ke/P/V9k2DOV3z6+bHlxWT0R8fPct5WclAtKla2MMcxSXufW0P8ZGVLVmzlU9IZP
 MCk7E4ZoujR/h+Ixev8+fNHmjLrFPstwtr4jil1e1FKC0C7EuHc9nB++4ZwVGTUQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab40s0d-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 00:38:08 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KnEuI523371; Wed, 9 Dec 2026 00:38:08 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jegf6jr16-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Dec 2026 00:38:08 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B90c6Jr19727018
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Dec 2026 00:38:07 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C02B65805D;
 Wed,  9 Dec 2026 00:38:06 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4B7E958053;
 Wed,  9 Dec 2026 00:38:05 +0000 (GMT)
Received: from [9.61.23.215] (unknown [9.61.23.215])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
 Wed,  9 Dec 2026 00:38:05 +0000 (GMT)
Message-ID: <fe4d53b5-3e87-46f0-8765-cffa95fe2b75@linux.ibm.com>
Date: Tue, 8 Dec 2026 19:38:04 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] hw/s390x/s390-pci-bus: Convert to Resettable interface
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
 <20261130-s390x-resettable-v1-2-84ae89a7bc53@gmail.com>
Content-Language: en-US
From: Jared Rossi <jrossi@linux.ibm.com>
In-Reply-To: <20261130-s390x-resettable-v1-2-84ae89a7bc53@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwMSBTYWx0ZWRfX6GBG/epgEIyU
 w90OOVlBWpsSiS95z3mc99Nzn0Hz57mC8WR57qOvFiobfb951UklGIkN0nXt0F8aBVtfpx+U0gt
 MO8nEs4Jrbv/FL8afVIz5dPQlkanlRICTobcGv2lfOM4xCDj3asnqGniTGP0p/RzNYgeROMjuI9
 Jsl3kRjQ0rVVM/hA0/vvmoZK113mD7Q6nGq4ytNd4Rv86IME22YCSqsgmyM7BjhM7xGDP+NRBdb
 in602tYS0/Z5r7x60lDmF660oYAC90JF//v1PqmkJeTrszf/pds6X/CHiuZWNPGS0+zR8R90qsr
 ghhDMCsvQfloQFoYw8gM0N0pmRkJurAwcjXegQMNgixYF9CFRmuuohTkYyR005cO9zke76ud/RD
 a+v0SmS7i9p4qGDEbcNSzanXnJUmgtwkPG50h8NpPZlxlF0/S0K31MJD4/GYNo9V2nlZ68QX6jc
 0PVm1epccTUpop4EY6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwMSBTYWx0ZWRfXzepWiJ4ZmI5E
 UIIYSdXrwCuaDix3ci0Qj5iyA1fEA+Io3ol4pAN0/LcsbLkFac6Ow+EExDpRty0QmJCTw4QA5c6
 oPxbR1PMR1gL/D4scBGFBM6WZfRv9k8=
X-Proofpoint-GUID: KVqHy1Q48lhpaR-THBq8XLqziaXlvAtF
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b18a2f1 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=9QuLqhN-wzJYYNdu5MkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10
X-Proofpoint-ORIG-GUID: 1_zIFV81SuBHkC2wwMb50W3YvWmDUwRU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090001
Received-SPF: pass client-ip=148.163.156.1; envelope-from=jrossi@linux.ibm.com;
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 10:14 PM, Oscar Alejandro Sánchez Lucero wrote:
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_PCI_HOST_BRIDGE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>   hw/s390x/s390-pci-bus.c | 8 +++++---
>   1 file changed, 5 insertions(+), 3 deletions(-)
>
Reviewed-by: Jared Rossi <jrossi@linux.ibm.com>

