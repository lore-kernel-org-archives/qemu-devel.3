Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1A8606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 16:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cbw52I48
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xexY8-0004TO-1Z; Sat, 19 Dec 2026 11:44:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xexY5-0004S8-Mg; Sat, 19 Dec 2026 11:44:45 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xexY4-00025H-1e; Sat, 19 Dec 2026 11:44:45 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJGUHI0497783; Sat, 19 Dec 2026 16:44:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=SdM5iH
 8/U6IByyxEu+rz84dO20GiIjZHWBIfgXKr/XY=; b=cbw52I48eRFzWn2ZJhqlSF
 A72DDBFcj4eVkQqeR+HnZNeI4mJo3+48WCyuuEA4lWXjMMqmgNVPRX9gEMFEkd2O
 2oYkn5FP7KmcuyQzh9wZUATHmQjtFawjkqYjsJTsLaLRebJiBJHQ7LydmB7JrqF7
 0Ce8r6oBM8PdEfCXOvyEfjsB+80vWa1BlB+lJDc1W7l+iqaugF+5TZKZnBGe+nGp
 zwgO41IJ83k6Z3Cx1y6ojGVbkWDmpwbo4m3QUJAex+S+DX1Ccx7qKKQtZqGj1F9G
 ect8yfoA7M8LKGOs3jGN1bMP2jzP1hrzUk4FdbK/Awj+H9Il0V96Ps0PdFK1EBjw
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnknesb4t-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Sat, 19 Dec 2026 16:44:39 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJGJJNl3707498; Sat, 19 Dec 2026 16:44:38 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jnkdg1g13-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sat, 19 Dec 2026 16:44:38 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BJGicc758982892
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sat, 19 Dec 2026 16:44:38 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0EC9958058;
 Sat, 19 Dec 2026 16:44:38 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6E52858057;
 Sat, 19 Dec 2026 16:44:33 +0000 (GMT)
Received: from [9.61.3.229] (unknown [9.61.3.229])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Sat, 19 Dec 2026 16:44:33 +0000 (GMT)
Message-ID: <612f616b-ab16-44c3-b557-5599a861e431@linux.ibm.com>
Date: Sat, 19 Dec 2026 22:14:31 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/4] MAINTAINERS: add pseries hotplug and caps
 functional tests
To: Anushree Mathur <anushree.mathur@linux.ibm.com>,
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org
Cc: Thomas Huth <thuth@redhat.com>, Amit Machhiwal <amachhiw@linux.ibm.com>,
 Miles Glenn <milesg@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, misanjum@linux.ibm.com,
 Chinmay Rath <rathc@linux.ibm.com>, Utkarsh Verma <uverma@linux.ibm.com>
References: <20261124110030.30097-1-anushree.mathur@linux.ibm.com>
 <20261124110030.30097-5-anushree.mathur@linux.ibm.com>
Content-Language: en-GB
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
In-Reply-To: <20261124110030.30097-5-anushree.mathur@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=HOhWhYtv c=1 sm=1 tr=0 ts=6b26b478 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=f7IdgyKtn90A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22
 a=VnNF1IyMAAAA:8 a=pGLkceISAAAA:8 a=zMHKWDX2I_sJD04XyZEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: FcEJRz-xb-b--0-JFruNVMybR_1mtlLO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA2NSBTYWx0ZWRfXwU+AoVGFKXWq
 eJtsNF31O1lirs6V6ahicRKX1+YuZ+C9Xy/OLg6lJp/p7N2UnfvAzwde9r8h2or8UNV+KO6spjl
 e/cLYV/2P9mWvttMkgc51MLJlh6WPF8LccBvAtNJZTgUH/l/+T2zPa22Xt/iZC7stxSQOvozQoK
 tWAQYimPzRdcxJFM6eSKyHWB97iNJrGNA5jlyTpSuXnANMy+oip69hsDYTbSBlwXp/WKJMY6O9t
 QhPTHIiIKfrTCSpHk5ufm68yjj8qmGjeZf/MolLxuYvOZ5+L96EBGJwww9VdVdwQC8NecpdZGVY
 0d36/lWA0iH4ZXRXxw11GLrB/DCSlZz1T++9v+UrpiZ9QKgo4TL5utaJoX9C2VWTccfYOUuJ3Ga
 rjkN2vOHuft37+e2NKm+UTd+ajZSocykjMaffjtGlyoOdpiFgGQQVu5GOXOT9Px1Vp7tVbS+kDm
 Zm6+bkl0/jpch+ksUBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA2NSBTYWx0ZWRfX86wZD8RJCv5C
 ilmjWC6XAjeS0kOOZIqmId25V+rZ434ZIOstOTNx2ExexZBJxuTxaGWtVA06jT/uoPzMzLynVXS
 zVOVz/sV0f0edU810JBc0zsesyAB1TI=
X-Proofpoint-GUID: wN3g5p9HuRQfpraW5EfWCN4SCt--aJjP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 malwarescore=0 bulkscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190065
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anu,

On 24/11/26 4:30 pm, Anushree Mathur wrote:
> Add entries for the three new pseries functional tests introduced in
> the preceding commits:

Usually, we update MAINTAINERS for each new file in the patches where it
is being introduced. With that, the 4th patch can just do the renaming
of existing files as Cedric has suggested in his review.

Thanks
Harsh

>    - tests/functional/ppc64/test_hotplug_blk.py
>    - tests/functional/ppc64/test_hotplug_cpu.py
>    - tests/functional/ppc64/test_pseries_caps.py
> 
> All of them belong under the sPAPR (pseries) section.
> 
> Signed-off-by: Anushree Mathur <anushree.mathur@linux.ibm.com>
> ---
> v3: no changes.
> 
>   MAINTAINERS | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 15942aaba3..8456c5fbec 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1705,6 +1705,9 @@ F: tests/qtest/libqos/rtas*
>   F: tests/functional/ppc64/test_pseries.py
>   F: tests/functional/ppc64/test_hv.py
>   F: tests/functional/ppc64/test_tuxrun.py
> +F: tests/functional/ppc64/test_hotplug_blk.py
> +F: tests/functional/ppc64/test_hotplug_cpu.py
> +F: tests/functional/ppc64/test_pseries_caps.py
>   
>   PowerNV (Non-Virtualized)
>   M: Nicholas Piggin <npiggin@gmail.com>


