Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B8B606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=L/6xYBxm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYky7-00026i-A0; Wed, 02 Dec 2026 09:05:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xYky2-00024v-7R; Wed, 02 Dec 2026 09:05:54 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rathc@linux.ibm.com>)
 id 1xYky0-000409-Ah; Wed, 02 Dec 2026 09:05:53 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2AMMQ8234098; Wed, 2 Dec 2026 14:05:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=nLM/qa
 xqz3wlXNux8EYdD+GWG1SYNOBNzkSEY5NZI3c=; b=L/6xYBxmT3D4BxfklSP5fP
 FwRY8ETa6PonPM4c8XOtbg6eE8eVDAa8VVI9wFX2cRtPQ4S6mvSHMQ5d5WXnZQzn
 macSP9ECjmYSVVdft7QizKV2MLxQsVVeZBr2TIgaG67aGnnlkuuO3yPOsvJPAOja
 XUTCL7A6eNlkOfsXkOc4rAE86TxvZpqjR0IUW1J5/G6e+q0TQ8v0I3sz68G2JZHl
 BQGCINGsL6gGY8kt5D7Tz7JHKeDrVawi/PQt8PHBPOiei0gOf1Vj5sg1Z5hpsAUL
 QoW+KygekSCZ56NncMErl+9XugD4lFDEYDNWWlRvCR2wKOkeHrEwKYtBdcc95cig
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pku9wjc-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 14:05:49 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2BYl8E1626995; Wed, 2 Dec 2026 14:05:48 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq49g7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 14:05:48 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B2E5l809437814
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 14:05:48 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id ABF1C58052;
 Wed,  2 Dec 2026 14:05:47 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BF81558045;
 Wed,  2 Dec 2026 14:05:44 +0000 (GMT)
Received: from [9.111.16.48] (unknown [9.111.16.48])
 by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 14:05:44 +0000 (GMT)
Message-ID: <bca7d7ac-0556-4574-8902-762f2b3d574f@linux.ibm.com>
Date: Wed, 2 Dec 2026 19:35:43 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/ppc/spapr: Implement H_CLEAR_MOD and H_CLEAR_REF for
 TCG
From: Chinmay Rath <rathc@linux.ibm.com>
To: Showta Ishizaki <zakinko@snowrabbit.org>, qemu-devel@nongnu.org,
 ritesh.list@gmail.com
Cc: Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org
References: <179506024552.1941.3792670534300160146@snowrabbit.org>
 <0b48a3e8-adbc-4ea8-8180-d8abd33d2562@linux.ibm.com>
Content-Language: en-US
In-Reply-To: <0b48a3e8-adbc-4ea8-8180-d8abd33d2562@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b1025bd cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=L9C5IM_eAAAA:8
 a=tc3r4HHiGBPjRYJj_6UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=d8_PwHeUR2dB5DzxAQPm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXw/hNTnBgYWAM
 G+XP02Vj8yqxSju9GW3wvITJ6zZFIGKnPywfmSnKdkTZEzAjDUfnA2IWH7g3R45HbKK9A62S2y9
 XLfidyNSw06hyNgTRkThr8Azy+Av/L5laYiUPF561uUVNPWkNLyM3AxBlqR+6taaTfZJo/DPWH7
 5ME2D9io6nO1EdiLbgufaJxjL7Oeo3YTdTQEcB1LUTF8CTOfkSvAzjJN6Yj5ZM4ng+9X/P7KHiy
 pGVJIUJRG61AmH4NlUBvWprXeWxMM1Pb5wVUiVRl/GaIFzkCoLf+PeDY1z6KA84up4rRvgfjW+h
 DxRS4ZPN9v5xVM2ayGCdW96u58oWmQEnPbRCicwUiscSor1sQsw0dH/e5V5RQj6UBAwgVkFY7TU
 0N3ypOoHLhFjsLBOEVzze0NEiUqV43XGOQXI0/MBFvaEAf+8Qs+fxNgKwBnxf4sYteNWDPyLO6e
 ESPC6HgqsKusJrLNRuw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX49wVwN60MkOt
 bfmF/fKsXHgbkvOKLcl4OUron9hHOx+Jt5o8WUV5FOvOpvEH/FhudCnR/BhFXj/u1YPP7Kn9PAW
 fSER7eDcj9mdXf04zqBEnIM+dN7aCiQ=
X-Proofpoint-ORIG-GUID: 4gc3JkhsTOBzOwhxiQgbzIzOIUJa3tYE
X-Proofpoint-GUID: DdKtX0KYm928bEc_pBF2bxIfBaoY44KK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020056
Received-SPF: pass client-ip=148.163.158.5; envelope-from=rathc@linux.ibm.com;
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


+cc : Ritesh

On 12/2/26 19:25, Chinmay Rath wrote:
> Hi Showta,
> Thanks for implementing those missing h_calls.
>
> On 11/19/26 09:20, Showta Ishizaki wrote:
>> The pseries machine advertises hcall-pft, and PAPR makes H_CLEAR_MOD
>> and H_CLEAR_REF mandatory parts of that function set (14.5.4.1.4 and
>> 14.5.4.1.5 in PAPR v10.60).  Under KVM they are turned on with
>> kvmppc_enable_clear_ref_mod_hcalls(), but the TCG MMU never registered
>> them, so a guest gets H_FUNCTION.
>>
>> Implement both.  They return the second doubleword of the PTE as it
>> was and clear C or R.  C is cleared with the general PTE update
>> sequence that h_protect() uses.  R is cleared with the shorter
>> "Resetting the Reference Bit" sequence instead (Power ISA 2.07 Book
>> III-S 5.10.1.2), which leaves V set.
>>
>> Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
>> ---
<snip>

