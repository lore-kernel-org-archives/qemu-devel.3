Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CAC8606A6A7
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ffDPbkW9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXT3-0001bq-Oa; Fri, 18 Dec 2026 07:53:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asahu1x@linux.ibm.com>)
 id 1xeXSz-0001WA-Px; Fri, 18 Dec 2026 07:53:45 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asahu1x@linux.ibm.com>)
 id 1xeXSy-0002Pp-04; Fri, 18 Dec 2026 07:53:45 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIC0Ra61373112; Fri, 18 Dec 2026 12:53:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=QI+JdR
 jR4EgUa3P41TsfcEwf+vnXvxgTbwtGy0muPAQ=; b=ffDPbkW9QbIu+nh/QFFF10
 /ec3ukrA3yEZUxLFFNyi2aNteCjQh26Rtc8OJRoThtAlH52EvxdpF80vbYfx7Zuo
 S5orak7/NYaZWkiMP8SMbqlBkEtyqyggGfl+2tJafm8wB34QHyM/QyTfWqaIeNUZ
 SYsnKqL19fEDEGE51xgdqiKVfoS6IiSOjweVssB82+l/hJVd0e6mnewFiwLsXEDT
 pZhIEm9XgyT94WKcATjll7MX10fRsvPuPv7b0n8VqeCU6cghRkp4QFwwpL6cHvXJ
 F22hnUXrTsK0TApUFyNhfZd6bToHX27R3MFW1KDvx7FdxJthmiLs6Yw7bM+mdVPg
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jmy6u9dxh-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 12:53:41 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBnUsa2275313; Fri, 18 Dec 2026 12:53:40 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jknvfj5jw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 12:53:40 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BICrdcf6882200
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 18 Dec 2026 12:53:39 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 88C5D58058;
 Fri, 18 Dec 2026 12:53:39 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B1FE75805B;
 Fri, 18 Dec 2026 12:53:33 +0000 (GMT)
Received: from [9.39.17.103] (unknown [9.39.17.103])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 18 Dec 2026 12:53:33 +0000 (GMT)
Message-ID: <4cc49250-d66a-4e8b-9597-873f090e300c@linux.ibm.com>
Date: Fri, 18 Dec 2026 18:23:31 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/4] MAINTAINERS: add pseries hotplug and caps
 functional tests
To: Anushree Mathur <anushree.mathur@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org
Cc: Thomas Huth <thuth@redhat.com>, Amit Machhiwal <amachhiw@linux.ibm.com>,
 Miles Glenn <milesg@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, misanjum@linux.ibm.com,
 Chinmay Rath <rathc@linux.ibm.com>, Utkarsh Verma <uverma@linux.ibm.com>
References: <20261124110030.30097-1-anushree.mathur@linux.ibm.com>
 <20261124110030.30097-5-anushree.mathur@linux.ibm.com>
Content-Language: en-US
From: Aniket Sahu <asahu1x@linux.ibm.com>
In-Reply-To: <20261124110030.30097-5-anushree.mathur@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXx1r5brlC1x8k
 MmEukzOJjc9cluwywKejYTvf/lRQg2q5PGL8fRQUVow7VliO8ShkOF3VDNJX3vX9Xr3cOHgKmZN
 PM41EHcfURj9iFEmemYtl4JERpf5y/atUipf6ieBemIHgR/P6C6++0OuTORYnqoMTC5F/05R9nQ
 gKxv9i16sAZJ2Vzg3kAd19E4dxZQoTZGCxEViikRkpNOogZaS+dpXjaF8KKNyJKBhPttOLdTfqh
 ggEPtRCG452MfWyIIH0jKIfj8otYSV5/HyR73xJs9s/p6bYAfxExwdTIg6Y0NWJlQk98NcpKFqZ
 zCn5OBiu4MZ1Dh/UlsSXfCJJM13CRo7tyd4K49eL7KjShxXMRt5gEgP8Y2hs7hySzPFtD2WFnen
 uspG5x9b3sLNtCmwgj52uT6YNpeWU9kVPG2Xnk5+upYfvW5JZfsqXQJA04SaZnMbGZxzCnz8LBe
 NvnbzV6bHo4FXPmjGCw==
X-Proofpoint-ORIG-GUID: bSrLaWZP1WtdKg91gmIH-OYi5Wb7BE0O
X-Authority-Analysis: v=2.4 cv=WsG+otfv c=1 sm=1 tr=0 ts=6b252cd6 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=pGLkceISAAAA:8 a=3DRMBFGmiF_B3TERf8UA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: pukxaD_jLXUz0L37vdOaWCbUR4LtfTLR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX77KCAqmGR6ek
 5ISfmEdGEvop5HjL98UPYkEeu58iVEi2MbeQ/vVLcEUycW8usDb9BsnZSbaCDEGc0cbSLQU+s19
 3IdN8LQszFME+z+Z+C8HRSE4cs+MeFQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 spamscore=0 priorityscore=1501 suspectscore=0
 bulkscore=0 impostorscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049
Received-SPF: pass client-ip=148.163.156.1; envelope-from=asahu1x@linux.ibm.com;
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


On 24/11/26 4:30 PM, Anushree Mathur wrote:
> Add entries for the three new pseries functional tests introduced in
> the preceding commits:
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
Reviewed-by: Aniket Sahu <asahu1x@linux.ibm.com>

