Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19E3606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cnSC/FzE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYmW6-0001HU-Su; Wed, 02 Dec 2026 10:45:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farman@linux.ibm.com>)
 id 1xYmW2-0001EP-Qk; Wed, 02 Dec 2026 10:45:07 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farman@linux.ibm.com>)
 id 1xYmW1-0002cY-28; Wed, 02 Dec 2026 10:45:06 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2EYV7e3308160; Wed, 2 Dec 2026 15:45:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=RGKTDfiyvrV+IrVZzFdNeqtgdCmQMGv1jnB3pWHHl
 Ro=; b=cnSC/FzEh8AQxEixD3tX4FUu31qC/ND/kqaZMa4rmTZ1ormCDctNDMpj0
 47SwK9G6wGmwCHF+WkbGs5YfA9le1bVBgHqSqewnV+mUrOkhRrtH/gG+XVLkisl/
 0axlfLTe1joZcuOYXnyauminOHvYiz9jSNjgnuWlgWXlmacsVLmG62VXFGkfoizN
 6KVUGolzbq3mDlUbsUV8OLplXGsSB0dWBbqV4WxgBzM1ActTCWUUb4JyKBWPpbde
 /4Hd5Y/Bp4TxaaBhArkvnJS0fxf/dmamCjEh8hcV6TGVg4zK043jfnANfWqvddfj
 ynrOGZY8pw05c8sVsYElosHp0ndvg==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtaj75-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 15:45:01 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2EYNB63192048; Wed, 2 Dec 2026 15:45:00 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujnnq8n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 15:45:00 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B2FixAL26214994
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 15:44:59 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 782555805D;
 Wed,  2 Dec 2026 15:44:59 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1446E58055;
 Wed,  2 Dec 2026 15:44:59 +0000 (GMT)
Received: from farman-dell-pro-max-16.ibmuc.com (unknown [9.61.151.80])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 15:44:58 +0000 (GMT)
From: Eric Farman <farman@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: qemu-s390x@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Eric Farman <farman@linux.ibm.com>
Subject: [PULL for v11.2 0/1] backends/iommufd fix
Date: Wed,  2 Dec 2026 10:44:47 -0500
Message-ID: <20261202154448.1590968-1-farman@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: nCf7FN3GqrKPiS-4W4mHni-tXpwjWxwV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MiBTYWx0ZWRfX5fmXIyfo1z3W
 1oLZ3VtcAysTuYtst5QF+e5dVOSIZZoUPADis7+/7TKoOMebazq5Soi8BUfBAWM+bCaIsuZif2/
 6WmDSzhGAsV2t1VlOxIEMBtI+vLKUXcytzXpNUicLWPgJp3BlYoJaX6X8G4bRkyXvFaYy3xIOzZ
 W86XJocRtVhbhIRYBXG7hSQVI+l0veKA3+ktSP0pF5ZRlZtWZJiYjKUQBuWzQ3nRup1kGMvDJNj
 9OX6JDcsSlxAe1Vk/JLr5IPQFE6p58LMyAFOeVu7Bu2gMe6ZpU7SU8L+GKF9mxBklp95s4tyMBZ
 Gt+E3VD11b3Y/eM1yUF2fEac+cwhRVy1nhVuTZMNkT5Ipec+rfBr0uUyo7XxNkXdzifggxYokWh
 r6SN/bAxmh5ZGoqc/rRvKTYKYPbUcbhtAOU2qqWuiUUgFM9xLPhOJxhJZ9PSKfer96gOoA4691F
 bN3fvX9hbR4GnmyrzGw==
X-Proofpoint-GUID: nCf7FN3GqrKPiS-4W4mHni-tXpwjWxwV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MiBTYWx0ZWRfX615wIBpJ3Tqw
 FcgB8/KyvEd41b62maW3yPpWz+paRP6oiCniO9wheydXiH4kC0E0uVRdrca3nFTv6saWbh1OCrm
 V4J7dI0DRPc1X8qibSO8Ujevafe/wcA=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b103cfd cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=-AnQz9JOAAAA:8 a=p0WdMEafAAAA:8
 a=R6tzO3Df5tBwV_n4RNAA:9 a=3bnadFWGKyIZm4bBUiDd:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020062
Received-SPF: pass client-ip=148.163.156.1; envelope-from=farman@linux.ibm.com;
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 3c061218fcf37a98c944ecb88cff56f94f5c0a43:

  Merge tag 'for-upstream' of https://repo.or.cz/qemu/kevin into staging (2026-12-01 07:34:03 -0800)

are available in the Git repository at:

  https://efarman@gitlab.com/efarman/qemu.git tags/s390x-20261202

for you to fetch changes up to 9a3f339ca17adcb60cb47d517bd721933c0dfa2b:

  backends/iommufd: Delete FD during backend cleanup (2026-12-02 09:06:53 -0500)

----------------------------------------------------------------
Fix devices connected via iommufd

----------------------------------------------------------------
Eric Farman (1):
  backends/iommufd: Delete FD during backend cleanup

 backends/iommufd.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

-- 
2.56.1


