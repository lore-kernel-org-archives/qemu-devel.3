Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94414606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mo6VUyrr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfXPu-0005j2-9R; Mon, 21 Dec 2026 02:02:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <borntraeger@linux.ibm.com>)
 id 1xfXPq-0005iQ-41
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 02:02:38 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <borntraeger@linux.ibm.com>)
 id 1xfXPn-0001s5-Ir
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 02:02:37 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL50Ybe3096601; Mon, 21 Dec 2026 07:02:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Fb90ZG
 tlwxrnG8pQcj81QWc5fypZUYT4jhO8a7d1jbU=; b=mo6VUyrrVDG172lYs4NQYY
 5wTD7SdWZsJhVchLa1dFDxvkYqaEDlzAx28m67a4nLy77cZeSduAO+0VtbQnEmzl
 rr3X6Br7vkJ2xrhIMWBmbYKkSN05TYXpFZmlhZGuOz/5hhhJ7iFaNGHlUzqAQ3By
 Kae+iR/F+jdigN8szoa7kg6veyEGmyPUi3/O7U+rAP2WV1v6xmMy5Cn1Z0UoOMqw
 L9AKPU5HTndbr2ThWsqM9zQAR/vp2n66Er+xVGuJarsM92auOS/tVSdytxrkCed2
 74CKdjCdzQjV9JgXHaL/A8035/+ufSWPMp4+ve3AiJWQgzubMZs2JUu15222eYpg
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpkyfxd-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 07:02:30 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL4amZu193126; Mon, 21 Dec 2026 07:02:30 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jusst-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 07:02:29 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BL72SeZ21955296
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 07:02:29 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AF3B05806A;
 Mon, 21 Dec 2026 07:02:28 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F273A5805F;
 Mon, 21 Dec 2026 07:02:27 +0000 (GMT)
Received: from [9.111.40.169] (unknown [9.111.40.169])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Dec 2026 07:02:27 +0000 (GMT)
Message-ID: <437a572f-be4c-41f2-a4ae-29b4ac30b753@linux.ibm.com>
Date: Mon, 21 Dec 2026 08:02:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 11/27] hw: add 'secure' marker to built-in devices for
 s390x machines
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-12-berrange@redhat.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261218111704.1516266-12-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfXyl8M99/xp43Y
 N2Kl3jdJeSTjOS9dZaseZ4ZD+RHH8EUd77LAQnuv7c6A69UFxaZynQc7eJV+XU8sMNI/mVdornV
 ShPag3f4CTLjIvbHpVE1MtJEs4zszF/AX/+fbcFJod55kUVknLyE/tTHxopk4NuKZF0AdHemAD+
 SUKAEtvT+nVoi8ZQ+PMltJJUDvYkgeHTF+5YTXvLHISu+FJ46z6irDKIsTGx2diuMiw1Mb+G9FZ
 pP36erZsZX1plSUqNjlXjQAJ68bsIMoqPeiOQ15njpn6KqFW0LcYJCAAeWK7TF7EySBjAxYB9dA
 hEXMl5XBXBG7lXl58EcFgkXWDZ4Ycp041yFV5epxZDCEZ4Su7swnVQaXwwAJbm9vjqw3L0nZfAQ
 sOXhn3t1/e9ATsi1iTL2DNjGmE1P5sNmNqVBZefLoGJOuRtEyDm7UC0A1vF5gk0D+fIt0gaFGKP
 nL6PRoxk8CwDplZqTaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfXzE64fD30jm37
 539Lkvbb0g3pyILCa5u9bBgWhW07GF9RPlTDhrvuj0sekCXdP5dqFVJQNdDt296O8aiN9/LaBEG
 yjPwF/ZHnCD/XdFRAA5fvCu/CHG1+ak=
X-Proofpoint-GUID: 1_LpQNAfrZfabn-jSJh25PxGvOcJKA1z
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b28cf06 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=20KFwNOVAAAA:8
 a=1Zb6N-VRWIsGhH5SLFEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 1_LpQNAfrZfabn-jSJh25PxGvOcJKA1z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210019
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
> Mark the devices built-in to the various secure s390x machine
> types as secure.
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>   hw/intc/s390_flic.c       | 2 ++
>   hw/s390x/css-bridge.c     | 1 +
>   hw/s390x/event-facility.c | 1 +
>   hw/s390x/ipl.c            | 1 +
>   hw/s390x/s390-skeys.c     | 2 ++
>   hw/s390x/s390-stattrib.c  | 2 ++
>   hw/s390x/sclp.c           | 1 +
>   hw/s390x/sclpcpi.c        | 1 +
>   hw/s390x/sclpcpu.c        | 1 +
>   hw/s390x/sclpquiesce.c    | 1 +
>   10 files changed, 13 insertions(+)

can you cc qemu-s390x?

> 
> diff --git a/hw/intc/s390_flic.c b/hw/intc/s390_flic.c
> index b5256b3ba88..97ef18a6f7b 100644
> --- a/hw/intc/s390_flic.c
> +++ b/hw/intc/s390_flic.c
> @@ -493,6 +493,7 @@ static const TypeInfo qemu_s390_flic_info = {
>       .instance_size = sizeof(QEMUS390FLICState),
>       .instance_init = qemu_s390_flic_instance_init,
>       .class_init    = qemu_s390_flic_class_init,
> +    .secure        = true,
>   };
>   
>   
> @@ -502,6 +503,7 @@ static const TypeInfo s390_flic_common_info = {
>       .instance_size = sizeof(S390FLICState),
>       .class_init    = s390_flic_class_init,
>       .class_size    = sizeof(S390FLICStateClass),
> +    .secure        = true,
>   };

You should also mark
kvm-s390-flic, kvm-s390-skeys, kvm-s390-stattrib and ap-bridge. The qtest does
not use KVM so it missed that we have some devices for kvm/tcg split.

[...]

