Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF9A606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=BRBwtXTp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYlmi-0007kx-Ie; Wed, 02 Dec 2026 09:58:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xYlmd-0007ka-Oo
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:58:12 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xYlmc-0000TK-46
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 09:58:11 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2Ea0mn3675007
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 14:58:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Si9ZfX
 xgTtcq56/gZTZxF4HXFVo11nNqS+Ca1L0xjUo=; b=BRBwtXTpsyEZ+sNOjzyp9x
 Mo0qqNJXoJaDPi1dwun468GnpuUGHEgT/xwW+qmr0AtL1ZfarRw2PwA+BNJ4TqNF
 953cmfeOWgROWCMfj1blNjiKD0istKChne6W46uK5aDbaxcUvJmGbJtEEdGciMhO
 tLSY5sxLRe92C4ftqjdT54p1OqahGNM840sLJYEm0rrDSGRWnY7F3Ai55s9GZuHE
 fQoF51NdRBO00RbyGNyrtXtvM0n2M6knhMWnx/vAOXJmkekirJ2zliufUTox8Kf8
 Tvqcrjt9Xv6Vft/ETIhp+WDcqm8m7Kq6lG7l2WZGa41F8v9lQPooMSyXU/o0R3EA
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7ncht6jv-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 14:58:07 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2EYLZB2554285; Wed, 2 Dec 2026 14:58:07 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsa73w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 14:58:07 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B2Ew6m96685386
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 14:58:07 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 91AE658065;
 Wed,  2 Dec 2026 14:58:06 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 55B6158052;
 Wed,  2 Dec 2026 14:58:06 +0000 (GMT)
Received: from [9.47.158.153] (unknown [9.47.158.153])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 14:58:06 +0000 (GMT)
Message-ID: <1c92d1c2-b5cc-4bcf-848d-d1f4c2f870be@linux.ibm.com>
Date: Wed, 2 Dec 2026 09:58:05 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] hw/tpm: Convert TPM TIS devices to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Stefan Berger <stefanb@linux.vnet.ibm.com>
References: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXyheKUAdOkMbL
 bbl1O4kx5xxrm9Tumh5d0VN5JSHJAno7dr4v/yrxdzSskktxGvDohwrdv4t4C/boAx1Jdwvhu/+
 YqqcGZ0WCUfOBu2C9gKoqgZ6d7PTaRVRqDVqEj3GrstAg1ImI8x/hmsqcTVoqQw2t9I2WUqACr/
 WoR5Fpip08rq0khXOO7eed532TCXp43p08wsMFfCNWyLYT0TgYIBYwd1ATudI+qs2ykxd7u2BMU
 FkOxxCq2e3qJLn40eR+S7/5yGQVpTSk9i7A52H5bWlapn0lZ0Enzt4e5bhwR96u/CWTa8LSZlRI
 wIfDzT4NczLbJhadAz4WiqSHqgwrUDrOqUtxyA4AwtsirT1/mXP/1z2SLtEVbk+dMMDMUagDbm5
 n1x2wYVHWXLJIS9SO0ryEv6y9W5XlEms/we0aGmJO8/GO0QZ0YVzPdfaneytsNisj2xwL9hNEuo
 slkaY4TAjasCWEpd2eQ==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b1031ff cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=pGLkceISAAAA:8
 a=z-wYKM5XCx07EPVina0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: v9QFypqZlvAKkSP0lPsiBGPEyL-vFzor
X-Proofpoint-GUID: ni4goEIwcgpxz7uA5H2a2l2o9h8Y8e9P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXxbmR/z5LIaqV
 BL706+SUaEm52Ec2d4lx5hDAzEvg5kPXcS/j+Fv0QdLqRE6h/mtDXqwaRIX6UEWz4iWbpAGNllK
 nJ8IHA9a9JyOHMZxL9AejOmrAeOYI9c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/26 5:59 AM, Oscar Alejandro Sánchez Lucero wrote:
> This series converts the remaining TPM TIS devices in hw/tpm/ from the
> deprecated device_class_set_legacy_reset() interface to the Resettable
> interface (implementing the hold phase).
> 
> All three devices call tpm_tis_reset() during reset, which lowers the IRQ
> line via qemu_irq_lower(), so the hold phase is used in accordance with
> docs/devel/reset.rst.

Do you know whether the legacy reset also invoked a reset on 
RESET_TYPE_WAKEUP? That's really the only case where I am not sure 
whether we should clear all registers.

> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
> Oscar Alejandro Sánchez Lucero (3):
>        hw/tpm/tpm_tis_i2c: Convert to Resettable interface
>        hw/tpm/tpm_tis_isa: Convert to Resettable interface
>        hw/tpm/tpm_tis_sysbus: Convert to Resettable interface
> 
>   hw/tpm/tpm_tis_i2c.c    | 9 +++++----
>   hw/tpm/tpm_tis_isa.c    | 9 +++++----
>   hw/tpm/tpm_tis_sysbus.c | 9 +++++----
>   3 files changed, 15 insertions(+), 12 deletions(-)
> ---
> base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
> change-id: 20261130-b4-tpm-resettable-dd282d31c475
> 
> Best regards,
> --
> Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


