Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D6C606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XiXTx+86
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xasNN-0008Tz-HL; Tue, 08 Dec 2026 05:24:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xasNL-0008TB-2p
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 05:24:47 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <harshpb@linux.ibm.com>)
 id 1xasNJ-00038E-Cb
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 05:24:46 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7JUsuj1381938; Tue, 8 Dec 2026 10:24:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=uH5Qq6
 8xQXXVHCNpzXAWQYoDDTHuHxzVQLIBt0L29TQ=; b=XiXTx+86w23YMtWVYgoUCZ
 glVUDn2ZMBgEdz1AB92X+qUNB+MqrmfhrAhxPJn6BWwb/F6uMQGTJABk/BvLsX+M
 nSOZHuuwIbBieBHjm5jEthksGYkcHjFcLMnrY/ljXeRBxWYEZnPmFt/YSTZcPDt/
 PwQEQYtdQ/4ChyqQng55i5kvTMpobe0KsfMLwo5J/pJ9HpSGmVNxB9CE6IItgmsT
 oS3i+PYcrGrmQMhIxklCiExsKrl6+hTBLala0/V+8xEYmqjK5tPtWsYIpA1BR+QW
 aGbW7uwHhKMDcXbyBMjTlIzstBqQ+MW+fCo/t3sP+6roHB4jrkTrgw5W++mSa+fg
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qnmxe-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 10:24:43 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88f3M03029639; Tue, 8 Dec 2026 10:24:42 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxsq67-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 10:24:42 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B8AOfkJ5440040
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 8 Dec 2026 10:24:42 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 87D0458059;
 Tue,  8 Dec 2026 10:24:41 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F301F58068;
 Tue,  8 Dec 2026 10:24:39 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.36.14.223])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  8 Dec 2026 10:24:39 +0000 (GMT)
From: Harsh Prateek Bora <harshpb@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Gautam Menghani <gautam@linux.ibm.com>
Subject: [PULL 1/1] hw/scsi: send error response when descriptor validation
 fails
Date: Tue,  8 Dec 2026 15:54:25 +0530
Message-ID: <20261208102423.35153-4-harshpb@linux.ibm.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261208102423.35153-3-harshpb@linux.ibm.com>
References: <20261208102423.35153-3-harshpb@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: rU6m_Q9BwOiqfmSwk2JHD4sSfWNo3qfn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX/fnbaE42lFFt
 w+AN7ZptJQ09ODqKCxQLwkgIE9hSOLzBKNJwYAvyiA+n+zecP3KQBYw67Msy4J3cXxMnn91/Lpd
 216T/5FOJ7/BzuZOcYywnMkXSrg4YUNkkjNbuXsOIhD2rFS5oIf+Xs7y7jdSNuTFce4YwS4hupA
 +8G8fSTdB/E/Jmj/2Ptqc1UsfHu0lf/eyzvpiARD6fEI1ZURSPIp81GYABz9TPYKdnuD/vDWi1t
 1g4MJLXz6EXW8Z4KhG5kmkt6gQgN2DdhftSgDmTOheoluW7COsNwQSLlEGhLpV10k/v5m2gLVyV
 4pETpfECFWpPLno/23lzYbCNIoEoWn0gMTJLeei+tcUCuUw3R2eNDpGE3EadTt5NqFhLL+Xo/jG
 qgrL8ml78DYBD3+uKdELBRbS5cPkr7Y3KSZC7Adikon1VW7G8R9ejRtZR6En+d4LUf+WxoKcrKR
 4f0jlPAi4+e7+7arALQ==
X-Proofpoint-ORIG-GUID: rU6m_Q9BwOiqfmSwk2JHD4sSfWNo3qfn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX7kdsL9m73zf7
 k//iW7Oc2At0xysS1GAIg5CFQjV8Ut+t2zZg1unVS6l2Gr54h9Na02HbYM5NgC25Q/MgWoCAyIP
 oZEDDgMwUDFXIVIs9kkZmvRpx8f3kns=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17daeb cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=f7IdgyKtn90A:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22
 a=VnNF1IyMAAAA:8 a=EUspDBNiAAAA:8 a=_4ijFCZXMxIMTcu4jv0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chinmay Rath <rathc@linux.ibm.com>

Commit 8a91c8327c (hw/scsi: validate IU buffer bounds in vscsi_preprocess_desc())
made vscsi_queue_cmd() cancel the request when vscsi_preprocess_desc()
fails. However, scsi_req_cancel() does not send an SRP response by
itself. That is to be sent from vscsi_request_cancelled(), only when
req->dma_error is set, which was missed in the above mentioned commit.

Fixing that in this commit, preventing the guest from hanging until
timeout.

Fixes: 8a91c8327cc8 ("hw/scsi: validate IU buffer bounds in vscsi_preprocess_desc()")
Suggested-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Chinmay Rath <rathc@linux.ibm.com>
Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>
Message-ID: <20261126075213.364201-1-rathc@linux.ibm.com>
Signed-off-by: Harsh Prateek Bora <harshpb@linux.ibm.com>
---
 hw/scsi/spapr_vscsi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/hw/scsi/spapr_vscsi.c b/hw/scsi/spapr_vscsi.c
index 1283590844..466f6d99e6 100644
--- a/hw/scsi/spapr_vscsi.c
+++ b/hw/scsi/spapr_vscsi.c
@@ -854,6 +854,7 @@ static int vscsi_queue_cmd(VSCSIState *s, vscsi_req *req)
 
         /* Preprocess RDMA descriptors */
         if (vscsi_preprocess_desc(req) < 0) {
+            req->dma_error = true;
             scsi_req_cancel(req->sreq);
             return 1;
         }
-- 
2.52.0


