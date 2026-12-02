Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9462C606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CKsYRUfO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqVd-0005LF-Nt; Wed, 02 Dec 2026 15:00:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xYqVR-0005Jm-IZ; Wed, 02 Dec 2026 15:00:47 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xYqVP-0000To-Hz; Wed, 02 Dec 2026 15:00:45 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2J4a6P1457451; Wed, 2 Dec 2026 20:00:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=UGRazVE0WdZPOvcVyjWHDZC5YTPaLvxyEFO8ODgVi
 yM=; b=CKsYRUfOkfTcDlwH00wQKaeeo90vMpGQrSIO8nVmDCXYe3QnU+oHsVpkf
 NrRfz+Ux6QpPS48h1mhpaijQ210xCj+7LACA26zbYd/r5QUDoB/HmlFyi52LWZU1
 8IDv+XxrUEnxMktUMqrpqoLKJrU2skbl7yUxupHs3Jm3/S/R1QFvbrL9Uj64/DTq
 XB8plpU3MtT1+j3vYeWc2nX1aN7Yn7c44DEOwjwM7H2KdMKMx9MF4OTV9xHCJ8i4
 gxMACth4sYiEC2olnnI8GMcJ3fReHrOwk5+IyOP3VaXC2axAr7XhGPpy2BC1u+HG
 e8CveioWxAbt4ZSDVWwhkzLjBZT0A==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf43rh6-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 20:00:37 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2J4KNp479569; Wed, 2 Dec 2026 20:00:36 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv4y1e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 20:00:36 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B2K0Y7638076938
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 20:00:34 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 839A558043;
 Wed,  2 Dec 2026 20:00:34 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 900705805E;
 Wed,  2 Dec 2026 20:00:33 +0000 (GMT)
Received: from fedora-workstation.ibmuc.com (unknown [9.61.19.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 20:00:33 +0000 (GMT)
From: Zhuoying Cai <zycai@linux.ibm.com>
To: qemu-s390x@nongnu.org, qemu-devel@nongnu.org
Cc: jrossi@linux.ibm.com, zycai@linux.ibm.com, borntraeger@linux.ibm.com,
 jdaley@linux.ibm.com, pasic@linux.ibm.com, farman@linux.ibm.com,
 mjrosato@linux.ibm.com, richard.henderson@linaro.org,
 iii@linux.ibm.com, david@kernel.org, cohuck@redhat.com,
 walling@linux.ibm.com, jjherne@linux.ibm.com
Subject: [PATCH v1 0/4] Secure IPL Migration Validation
Date: Wed,  2 Dec 2026 15:00:24 -0500
Message-ID: <20261202200028.81527-1-zycai@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX5LOdLHHFV92I
 5IMumMVisN77GpICk7+9NeCKAnqqO4xGr5iL+DClR+zu2KcAfAq95siBKLKpfXrvH1tRNLdBbIQ
 SXOh7FWe+Y6iumwEwkL9rlUEA6+hEN0=
X-Proofpoint-ORIG-GUID: U35fPKYuOzKHXkedA5OayiFRlyETVQx5
X-Proofpoint-GUID: U35fPKYuOzKHXkedA5OayiFRlyETVQx5
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b1078e5 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=vXS8KK1QHOzdveTa3PcA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX3+eTuckIa5vD
 W0l16zN9P5PCBVhQkcxdrb0Z/TyHbhZq6hGMNZj2u7uUrUy9JddWiB3tnzDnaNMpZtBbyD9GpDB
 XjFkX6LUW5Md37/Q+SfFFhSG/UjC7bMzVLDpCMzg6FBCvreBvq1nMUSAzy+SLmALkYixO+9jqPa
 FIjgFSP4vCJi/5AmHaVzxSmvqMD583KNRwMlHnTzFCTUiKZ2CnoE7YclJVJMqmoY5h7v9fWUHwa
 xFFNpgL6BhYckHBtZHTSbewbCvlCsQs8NKKEVcoByb1XIliiKzU6ZxzAUa06g5a03dfLxBEPVXE
 0ITMLZro1W3UVb8uoo3n93FdTcHpx828fM7RWqJwZPX5SRBdgSuRqk+7/pgS8wDDC09HWiqWZwV
 PRP064C29AIig/jamEl8N3LoKL++uYJoitMb42IIO3Y09FFUmBu17p04LLCOjrKkgn6d9XOPNZ3
 oa+g9afpA7lnUBm2RCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1011 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020078
Received-SPF: pass client-ip=148.163.156.1; envelope-from=zycai@linux.ibm.com;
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During live migration of an s390x guest, the destination host must match
the source's Secure IPL boot mode and provide any certificates required
for guest verification. Without validation, migration may succeed even
though a subsequent boot on the destination would fail due to
mismatched settings or missing certificates.

This series adds migration-time validation to the s390 IPL device. It
verifies that the Secure IPL boot mode matches between source and
destination and serializes the name and SHA-256 fingerprint of each
certificate used during verification. Migration is rejected if the boot
modes differ. In Secure mode, missing certificates also cause migration
to fail. In Audit mode, missing certificates generate a warning but do
not prevent migration, since signature verification is not strictly
enforced.

Zhuoying Cai (4):
  s390/ipl: Compute and store SHA256 fingerprint per boot certificate
  s390/ipl: Track boot certificates used during signature verification
  s390/ipl: Validate boot certificates during migration
  s390/ipl: Validate boot mode consistency across migration

 hw/s390x/cert-store.c |  59 +++++++++++++++++
 hw/s390x/cert-store.h |   6 ++
 hw/s390x/ipl.c        | 146 +++++++++++++++++++++++++++++++++++++++++-
 target/s390x/diag.c   |   3 +
 4 files changed, 211 insertions(+), 3 deletions(-)

-- 
2.56.1


