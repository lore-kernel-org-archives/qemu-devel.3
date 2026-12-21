Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C485C606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MXtZv1pO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfXSd-0006iX-Da; Mon, 21 Dec 2026 02:05:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <borntraeger@linux.ibm.com>)
 id 1xfXSX-0006cP-Mp; Mon, 21 Dec 2026 02:05:26 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <borntraeger@linux.ibm.com>)
 id 1xfXSW-0002TU-64; Mon, 21 Dec 2026 02:05:25 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL50TDB535730; Mon, 21 Dec 2026 07:05:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=KzosPt
 Lt1NM7ojJ7gHs66Ol6jdnNuFY1xiRILqag9U4=; b=MXtZv1pOOkV4Lsvjdz9QLC
 SwPIOU0IexJbct3mzhIFhXxQz4ZinWMGv3GRKqQRg/fdufOI6biA/xAcNtirr4ZZ
 O944MbT2bRCM0gGDhpeISAk7svHlOYJ6M8f4MyOQjw8LlvnQE+yiiIzbHOngJe3T
 kiclsmPizN3y39YrzGDS4srFiX7uOGmalyzf1yXRIU3T1RcHqSNAU/UVOIZqH6Hq
 ohBjsXqwl/PVqZmpz2/qgDq/7SL9rQk4w8tv3CcR6apBqDFkTzhAMXKZU/KNS13K
 Omxh02vazPcBzEjf/TLsDMztlliUWLTZZeJf7fMVNnSZ0VhdH5gG0PHjpL1mu9uA
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk7d6n-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 07:05:22 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL4ad6U2882822; Mon, 21 Dec 2026 07:05:21 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xybh8q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 07:05:21 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BL75LXk8455142
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 07:05:21 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0F15258062;
 Mon, 21 Dec 2026 07:05:21 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1F0705805A;
 Mon, 21 Dec 2026 07:05:20 +0000 (GMT)
Received: from [9.111.40.169] (unknown [9.111.40.169])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Dec 2026 07:05:19 +0000 (GMT)
Message-ID: <445c0d74-49af-434d-9106-e441b9dd51b4@linux.ibm.com>
Date: Mon, 21 Dec 2026 08:05:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 21/27] hw: mark buses as secure if used from secure
 machines
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org, qemu-s390x <qemu-s390x@nongnu.org>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-22-berrange@redhat.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261218111704.1516266-22-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: ZPNYprbf9IThUP2xKtTFIzUV1uswYRkq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX+VQgY1csEq5t
 aYJqVU312ru59d1V0k8MP6fpLriQsgpdp5t0JB/PucCmEL9iquxh3y7Cn/ybQX9/oY7mEzgiY7v
 TOztkY5V+YpVnBZcu9cN9F+QGCeybf4=
X-Proofpoint-ORIG-GUID: ZPNYprbf9IThUP2xKtTFIzUV1uswYRkq
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b28cfb2 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=20KFwNOVAAAA:8
 a=uhZLnXMt2-mCQPb4F9kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX8NqY+TMJEXWf
 sXOKx1mSo+BlSHORng0VgL/Ac9X+IykiDI+x1+qP1qqerVOhfpX5ZOmIE1+fOkp2FCReSuVOiWZ
 FyrYDhsgJfnn5mcr+3hOCwPuodDYCNIImwJb7F+KpqodTj0yEPhLIzAwwLCsfeCpRWj1BCkZ5y6
 LFBpRzAeZK11ZalsNx7w6fcM8IEAcO40wBO0PblTO/opnFuDOzvF1cL6MmjbIjMnNHSy2s8ZmF6
 m8krmBTIH2eQPElV41OHBeH9rVYQykqE04Mbm6IiVTkhbMmtT8vcDOjxRitCV5qoxeFiNl5N1XD
 F2V27slk3hgD8eQHtrtbvhRWhf4gC5Wd+uA8v5axL7EFW5L186pqG0VX1ybub28wm5sGjL1C3z6
 s4YE0k/tFMWwAN7t8NfdKQRoQLG3AI5m7Aaf9B6YMD+6mFvF6rg8stNhtrvnNli66BtHzdX/DxV
 6AH6oz9LHAXvOxbmYNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=borntraeger@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
> A number of buses are used by default as built-ins from machine
> types that are marked as secure. By extension these buses must
> be considered secure, so mark them explicitly.
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>   hw/block/fdc.c              | 1 +
>   hw/i2c/core.c               | 1 +
>   hw/ide/ide-bus.c            | 1 +
>   hw/isa/isa-bus.c            | 1 +
>   hw/nvram/fw_cfg-interface.c | 1 +
>   hw/ppc/spapr_vio.c          | 1 +
>   hw/s390x/css-bridge.c       | 1 +
>   hw/s390x/event-facility.c   | 1 +
>   hw/s390x/virtio-ccw.c       | 1 +
>   hw/scsi/scsi-bus.c          | 1 +
>   hw/usb/bus.c                | 1 +
>   11 files changed, 11 insertions(+)

The ap-bus is missing.

