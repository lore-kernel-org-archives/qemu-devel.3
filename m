Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C686606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=rjBjcbO1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXywc-00063k-IE; Mon, 30 Nov 2026 05:49:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xXywZ-00062t-Rc; Mon, 30 Nov 2026 05:49:11 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xXywX-0007iI-Uf; Mon, 30 Nov 2026 05:49:11 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9YUUV1164905; Mon, 30 Nov 2026 10:49:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=qjJgu+aM8rqc783OzVh4lVoArBWQXUzfypT1NhM/1
 TI=; b=rjBjcbO1+Xa11wRfUIREZVY0FstCewzqzTGL1pw1NJkj69+veSj+JJxKC
 PY98nC38pvGxxZBqU1/e99lQLdY657gPskc2Kkw6B3weVflj+nJhmy7dbaUHKgLn
 8NSTpUodtyg8F/vtAvgx1QDopCuf1femNbkZiVHc6EZDlJGk/vN3mm4IQDMlaG1c
 5gJguGZYbtG8/tvBZOkBNhi5wPBuhzuxLOCyZq4VUHeSaHQ29P2rqXTA6od485My
 Zm1JQVh9GcoYklF8/RwCGMPQaea0rSrTbTpGpmZUU2+IIQucgIGrnziwOV/HBwzj
 /PdUhhwwO3v0B9EEV6iwJLBhB/0Zg==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmsycrv-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 10:49:05 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9YHVI4042844; Mon, 30 Nov 2026 10:49:05 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8byxvadf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 10:49:05 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6AUAmBIL8979152
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 30 Nov 2026 10:48:11 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8948F5805F;
 Mon, 30 Nov 2026 10:49:03 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EC00558045;
 Mon, 30 Nov 2026 10:48:59 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.bl1-in.ibm.com (unknown
 [9.123.12.1]) by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 30 Nov 2026 10:48:59 +0000 (GMT)
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org,
 Utkarsh Verma <uverma@linux.ibm.com>
Subject: [PATCH v2 0/3] spapr: nested: Fix OOB read and return codes in
 H_GUEST_{GET, SET}_STATE
Date: Mon, 30 Nov 2026 16:18:47 +0530
Message-ID: <20261130104850.190510-1-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: V8jAkDZfTjnBetmeByZkbiTClGsXws_Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX5P7XumLXymP/
 lI1zao3EW6KAFcDpLJBrO42QLvR+U/ldPpc0QsRm/poHULFxukjdR7j4zKXcB5PQEY0Zjc1GoYi
 mdwJXtPxjJMBCZIul7ZL3cWMpCiSq95Jby0Ap+mB/vdhMdVdCcFff9FRbVDsUKIyPXYhwJw99YQ
 sOJ310GP6B2wzpq2Xfu+IAup8+dSQiDLgEnKk73kTo6BmoqSPvCV5/r4UXDyxl85lmpkJPCnzmO
 RPvk2Gt9y3YF47E9aZZHd6CT89HpLclnoTC+CBzU1075iB2uti9kv/xIa8pR0CN2Hq4GBgEqQ8d
 Ykifr1AfXdL/ikOkkq+PA49yeZeHZmbKCWH74vubR9V85QjQVCASenHPk4Z6ZXZpbeJ+Af3k1P3
 d4GIro3Acbe0MCKnZOSzFPCRFkLJAI0wD5vZ3IzNHw/OQZsLAsbSLJEpWedTBVljUVEM0hVrvCp
 MxH3ce43CWaX25FR2og==
X-Proofpoint-GUID: o7Xe_-WzNZRVmf3C7f2cWq5tVLp_NUke
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX1n+JbluVelPz
 BdCBlp0/6y/V700wMjZaRciH+Q/3r19y3qY/8JZx4mz1URtXNk104SrEDQQ84vbH2HY9KhrjmGE
 zkkVnkctH9dDhAEVMOStA62dImZcj3Y=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0d54a2 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=p0WdMEafAAAA:8
 a=QVNxV7qvNjMemyBpoDAA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1011 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042
Received-SPF: pass client-ip=148.163.156.1; envelope-from=uverma@linux.ibm.com;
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
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes an out-of-bounds read of the guest state buffer in
H_GUEST_{GET,SET}_STATE (and H_GUEST_RUN_VCPU, which shares the code),
and makes these hcalls return the error codes PAPR specifies instead of
asserting or returning H_P3 for everything.

Patch 1 adds length checks before the element header and payload are
read, and fixes the over-read in log_element().
Patch 2 makes guest_state_request_check() report why it failed, and
returns PAPR-compliant codes per hcall.
Patch 3 (from Amit) rejects buflen == 0, which crashed QEMU with a
SIGSEGV in address_space_unmap().

Changes since v1:
- Split the original patch into three.
- Return codes now depend on the hcall, as PAPR specifies.
- Added Amit's zero-length fix.

v1: https://lore.kernel.org/qemu-devel/20261120080829.195131-1-uverma@linux.ibm.com/
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4741

Amit Machhiwal (1):
  spapr: nested: Reject zero length buffer in H_GUEST_{GET,SET}_STATE

Utkarsh Verma (2):
  spapr: nested: Check guest state buffer len in H_GUEST_{GET,SET}_STATE
  spapr: nested: Fix the return codes for H_GUEST_{GET,SET}_STATE and
    H_GUEST_RUN_VCPU

 hw/ppc/spapr_nested.c         | 78 +++++++++++++++++++++++++++--------
 include/hw/ppc/spapr.h        |  4 ++
 include/hw/ppc/spapr_nested.h |  1 +
 3 files changed, 65 insertions(+), 18 deletions(-)

-- 
2.55.0


