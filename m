Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39D1606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fInUEgqJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfdM0-0000bC-FL; Mon, 21 Dec 2026 08:23:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfdLy-0000Zi-Pj; Mon, 21 Dec 2026 08:23:02 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfdLw-0007x2-MF; Mon, 21 Dec 2026 08:23:02 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBUKL4174240; Mon, 21 Dec 2026 13:22:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=nwf7ba9vwXxz91y6Zk+EaSTKEXNbLqHN7vkRHLT0j
 OE=; b=fInUEgqJKfrW6jgF8fLtapQ9hDOWtXYB/BCcrzfHYhF5vnJ6Pivk0Wxfl
 uZD7po9NaUtZgSgCvRlNf3lMd9aszAMyTuG7e0gEkboG4i4D6Xq3wi+WgG9cT6bb
 azhoB2JcOkXKzwI9pcD9fzCio0jWtbNZS3E2k8Fhpe5nM4FDLhsac6MjBdo+oAWF
 LIessXOxAfRMsYGyq3FhQF2hBz2vOOnknJe2ctW3w2xTiuI6DAn95cndhwh2k3Ml
 gbfUXuCq3nCq/QtgALN6FcOn6tWAbryPR703V+PXhQC4Vl/ncRHXrksQAbZS/lJi
 o+fQu8u04bHLqiaWN0gC+Z2F1gnRw==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfnwq3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 13:22:58 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBYhZx3214602; Mon, 21 Dec 2026 13:22:57 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pvx3d-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 13:22:57 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BLDMuwO8454864
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 13:22:56 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CA07D58056;
 Mon, 21 Dec 2026 13:22:56 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 172925805A;
 Mon, 21 Dec 2026 13:22:54 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Dec 2026 13:22:53 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: [PATCH v2 0/2] hw/intc: Reject XIVE TIMA accesses without a CPU
Date: Mon, 21 Dec 2026 18:52:47 +0530
Message-ID: <20261221132249.65662-1-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: Sp6DhhY-u0doGarJjByFZNEfAFPKWWoW
X-Proofpoint-GUID: iFuijruWb-n-2RtW9t2Qvj_7QBo12Wk4
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b292832 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=85A2a5S2bnVC26XrD-MA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXw+gboYGshzmb
 ZKFxLGzuKdtl4PV1Xs5cb1mggMYtVyCn53PlzhV5prRV4OlDLss79V8LkOZ0ZQWSn2OsyL67xiK
 nptwD+eAE4oZyvsJEfhXZiSbzhK0hRc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX1YioEX0g0S5I
 Ble+DMrSvSiydiI1VhQtyTfr5d2dlFHUiDo1R2GPvZNL6qz/vZCeNXkCnhKaRH6u0pJo8KlVlsE
 /qsR5VGFADuKVP5pzoSqYwW+FYfwHMn0Jg4IAoGq23qageq11Q8kNqkLol8nBIze7MkNwkdUrQu
 baKlZ5rvpWSnLlFHEQcP+rwnJHRTEz8OAUk/1ZhB9z4C1Ebd9rcSKTgYPAZNVz38sPFwa8LzN8F
 IZlknW82y6+nSHg2omNilAilHA7kt2Xq7M7MffEUvUIPnksTNIouAIc7NZrv2wbdfBZicFhahM3
 CNsRiqZW2+rzqWywe8ypOpJqELfVJjzmCDYfwMQSVPzXm4vbaJMn8h2k7xcyggeJQb7hBuRcY75
 Bwo+7tJ0VkQN5qM3eB5FUoYt3/FhZwejOOeHJ3NzPXxEtJP+oKA8ZJRH+1gG09kiY9gyzswy4/6
 b1kbLUl1tn4A8JCIfwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes NULL pointer dereferences caused by XIVE TIMA
accesses originating outside a CPU context.

Patch 1 fixes the issue in the pSeries XIVE implementation,
where TIMA is mapped into system memory at realize time.

Patch 2 extends the fix to PowerNV XIVE and XIVE2, where the
same issue can be triggered after configuring CQ_TM_BAR through
XSCOM.

Both fixes use MemoryRegionOps.valid.accepts to reject accesses
without a CPU context before invoking the TIMA handlers.

Change log:
v1 -> v2:
  - Replace "vCPU" with "CPU" in the pSeries commit message and
    code comment, as suggested by Gautam Menghani.
  - Add a separate PowerNV XIVE/XIVE2 fix based on Amit Machhiwal's
    review and reproducer.
  - Retain the Reported-by,Reviewed-by and Tested-by tags received
    for patch 1.
  https://lore.kernel.org/qemu-devel/20261221045422.2688-1-nnmlinux@linux.ibm.com/

Amit Machhiwal (1):
  hw/intc/pnv_xive: Reject TIMA accesses without a vCPU

Narayana Murty N (1):
  hw/intc/spapr_xive: Reject TIMA accesses without a vCPU

 hw/intc/pnv_xive.c   | 7 +++++++
 hw/intc/pnv_xive2.c  | 7 +++++++
 hw/intc/spapr_xive.c | 8 ++++++++
 3 files changed, 22 insertions(+)

-- 
2.54.0


