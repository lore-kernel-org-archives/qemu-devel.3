Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C460D606A32C
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ea1i+ZmU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeQ2r-0000eF-Mk; Thu, 17 Dec 2026 23:58:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xeQ2q-0000dg-8V; Thu, 17 Dec 2026 23:58:16 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xeQ2o-0002Ke-BD; Thu, 17 Dec 2026 23:58:16 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI407Vk391526; Fri, 18 Dec 2026 04:58:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=IFdJDl
 rWx3udOoYMfrRXk5u1wl+73+E1aV03YVW9imw=; b=ea1i+ZmUauNvwi+S1TKZSv
 n1N6bqRQL2txcMH6rjgbPA7JVHtazUPDhaDpnHZWTwHjdgBeBFpYyfxiTsFtvMI0
 TmUi4/aWJnrEoowqIfpzq7xaYWhibn85BuHGAyUAGWElFC0cyZXe+d4V64AI6rBY
 w1tgpvniZ7CgrDYj/UnrtwXa0cyPGIVK+lQVCQmFANM6AsSJ6jRMm8VI6HNnetuA
 ocZ0Sfok2AELry6fFxk0522JM5t2cUUqmP/pFmWjJk3+EQawziD4BOr/FdGXT0p8
 e2wHCIDo0kwcnJKBTRclTsj2M/zwQwUwZshkF8gY29O35yKEYXAvndeSZb0iTLWQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjq3162-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 04:58:12 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI3nbTZ2484954; Fri, 18 Dec 2026 04:58:11 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmhp92sx7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 04:58:11 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BI4wAwd31589080
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 18 Dec 2026 04:58:10 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 46D1F58059;
 Fri, 18 Dec 2026 04:58:10 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7BFE758043;
 Fri, 18 Dec 2026 04:58:08 +0000 (GMT)
Received: from [9.43.77.239] (unknown [9.43.77.239])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 18 Dec 2026 04:58:08 +0000 (GMT)
Message-ID: <761ab691-1076-4b1b-ad28-ff703f96d289@linux.ibm.com>
Date: Fri, 18 Dec 2026 10:28:07 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] hw/ppc/spapr: Match the CAS PVR list terminator as
 PAPR requires
To: Showta Ishizaki <zakinko@snowrabbit.org>, qemu-devel@nongnu.org
Cc: qemu-ppc@nongnu.org, Nicholas Piggin <npiggin@gmail.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>
References: <1796835446.2.cas-v2@snowrabbit.org>
Content-Language: en-GB
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
In-Reply-To: <1796835446.2.cas-v2@snowrabbit.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 27PfjJryRDbcJDvPSEXtoNHnAsVKYl2N
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b24bd64 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=f7IdgyKtn90A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22
 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=L9C5IM_eAAAA:8 a=PZM6ymNss68m4ntv56AA:9
 a=QEXdDO2ut3YA:10 a=d8_PwHeUR2dB5DzxAQPm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX68ATvET0whmO
 /G0jrVMBS35xhufaFF7Vp3dJY6UBU7P8CSVzBKd52EpZ00o5o6mSqgfFwAuALhJqM0j7Ksf+LYn
 TABDy/AkWsib1M1ubwcpUzQ/GP52TJY=
X-Proofpoint-ORIG-GUID: UOA4Y7_7x-G5bQJteNPlseUDBsvtfxvR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX0pTLmv5w2bEP
 1NgEmR4MI2CXDkeGZdsITCJ9C8K9qHwYGzQxIoSzzEXINH3Khp+Xeajs7E9STIVSdKDisouwf+9
 Za8k9LsOFHfpiwHOW8TJCno0/BsyVhJ9C0UNvWTY6oqUgU4sygo/+SpJATjHGbv45FuoC7kO/wX
 QzuB1JwevIpiVmebzzwtwgL8isZfF4sqBKmUbvvPjtXpbkpe+mvbHXNUUfEBKO+hs6LvhSaFZR6
 OarW/zk6TJkIyiX3rm5UJlN7uvDfq4r1SvuJoSRk6LoZ3h/Vs2+HZw+kP7ZZagnXhnrOaYs/lrO
 mrEQFTrNWxC2KvZdj25A2s5GNeVTZZWcOrRunGCl//KiTqzqQAJZNCOvhmhDOnCuBmNtQiaIvMj
 LctxzdCeLMQdhCs7La5dxSBGqq57puvwSokThT5QdzsWpNu31LgOVeiMaOYKvJjeoeTgRV5RAEv
 AWFNJBY1EUrVjJAG4RA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180017
Received-SPF: pass client-ip=148.163.156.1; envelope-from=harshpb@linux.ibm.com;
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 09/12/26 10:27 pm, Showta Ishizaki wrote:
> cas_check_pvr() stops at the first entry whose value has bits outside
> its mask, before comparing that entry with the processor's PVR.  PAPR
> has the PVR list processed "until either a List-entry allows the
> process to continue, or the Terminator-list-entry has been processed",
> and both of its "List-entry values of special interest", 0x00000000
> 0xFFFFFFFF ("matches any PVR value") and 0xFF000000 0x0FFFFFFF, are
> terminators (B.6.2.3 in PAPR v10.60; the same text is in B.5.2.3 of
> LoPAR 2.9 and B.6.2.3 of LoPAPR 1.1).  The terminator takes part in
> the match like any other entry.
> 
> The check came after the comparison until commit 152ef803ceb1
> ("pseries: Rewrite CAS PVR compatibility logic") moved it in front.
> That commit describes a change in how the compatibility mode is
> chosen, not this one.
> 
> A client whose only entry for the processor is the terminator gets
> "Couldn't negotiate a suitable PVR during CAS" today, and CAS returns
> H_HARDWARE before the option vectors are parsed.  The ofwboot of an
> out-of-tree NetBSD pseries port ends its list with 0xffff0000
> 0x0080ffff to cover Power10.  On -cpu power10 its request for XIVE in
> vector 5 is ignored this way, and the guest stays on XICS.
> 
> Compare the entry first, and only then stop at a terminator.
> 
> Linux ends its list with a logical PVR that doubles as the terminator:
> 0xfffffffe 0x0f000001 (2.04 and earlier) in v6.1, and 0xfffffffd
> 0x0f000002 (2.05) now.  That entry now counts towards best_compat too.
> Linux lists higher levels before it, so unless max-cpu-compat rules
> those out the result does not change: with a Debian 6.1 kernel,
> explicit_match and best_compat came out the same before and after
> on POWER8, POWER9 and Power10.
> 
> Fixes: 152ef803ceb1 ("pseries: Rewrite CAS PVR compatibility logic")
> Reviewed-by: Amit Machhiwal<amachhiw@linux.ibm.com>
> Tested-by: Amit Machhiwal<amachhiw@linux.ibm.com>
> Signed-off-by: Showta Ishizaki<zakinko@snowrabbit.org>
> ---
> v2, after Amit Machhiwal's review:
> - The comment at the terminator check is Amit's wording.
> - The commit message names the out-of-tree port, says what is lost
>    (H_HARDWARE, so the XIVE request is ignored), and says what the
>    change does to Linux's list.
> 
> v1:https://lore.kernel.org/qemu- 
> devel/20261028194120.C7B72C9296@bambi.snowrabbit.org/
> 
> Tested under TCG on master 3c061218fc with -cpu power10 and the port's
> ofwboot: CAS succeeds with new=0xf000006 by default and new=0xf000005
> with max-cpu-compat=power9, and the kernel takes XIVE in both.  It
> applies to current master as well.

Queued, thanks.

