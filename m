Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A230606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MoVRz/Hu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXywv-00067E-NS; Mon, 30 Nov 2026 05:49:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xXywr-00065t-3Z; Mon, 30 Nov 2026 05:49:30 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uverma@linux.ibm.com>)
 id 1xXywp-0007jZ-Er; Mon, 30 Nov 2026 05:49:28 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9YVVV1164930; Mon, 30 Nov 2026 10:49:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=ChRPa2orlIxtfQyfG
 923jRjDJgJg3CTYrQV4Hp1A8Hc=; b=MoVRz/HuGgg24G3ONTNCahSztiIuVBDuT
 eEid35CJWfB38QJyxUj32a0xXtZlF17lz4wk6bJq9e4H8dmx2sA6ehWrOW36I7Vu
 SKfD01uimdrbSAY3jsW3ZBDldsidt7nA1MSjpxT33Vvzmr4J4hVij4EdWrfT+npR
 znoTvVVkQlb51gCwaHs+9ZiPPuKn2/s1XKzmH5vy6yTt8DwjKdwOSvgizi64RRA9
 +6CUO1d2CzEXShiWCgSS5EwbwtG7REcJOpu28j4PqKvyL/DabxAn0fiB0Vg+DJws
 sBkaSfDAMKohbP3ZZkiyU+P1lws4GTqJpawbhzn7+7HFqAVbXm44w==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmsycsu-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 10:49:24 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9YK3a907026; Mon, 30 Nov 2026 10:49:24 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgmg9c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 10:49:23 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com
 [10.39.53.231])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6AUAnMMM21627586
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 30 Nov 2026 10:49:22 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 626F058054;
 Mon, 30 Nov 2026 10:49:22 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 23F3B58050;
 Mon, 30 Nov 2026 10:49:19 +0000 (GMT)
Received: from li-bd0dea4c-2912-11b2-a85c-e84940f94d2e.bl1-in.ibm.com (unknown
 [9.123.12.1]) by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 30 Nov 2026 10:49:18 +0000 (GMT)
From: Utkarsh Verma <uverma@linux.ibm.com>
To: qemu-devel@nongnu.org, qemu-ppc@nongnu.org
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-stable@nongnu.org
Subject: [PATCH v2 3/3] spapr: nested: Reject zero length buffer in
 H_GUEST_{GET, SET}_STATE
Date: Mon, 30 Nov 2026 16:18:50 +0530
Message-ID: <20261130104850.190510-4-uverma@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130104850.190510-1-uverma@linux.ibm.com>
References: <20261130104850.190510-1-uverma@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: OCyfiGYN0a8YIOHrlNEb1sHgOnODcqL8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX/1WwN1bX/Rgw
 fwWk4VTn80Mrg+R0ct0NO6Xs8pozHAJQI5SZ3s+wBjZmX6oVLXi3v+n5GhKGV9q0Q5J+tiyaPTx
 g3LFR4NvWmEJNqj5uxTEGMzf8py4Tl/4flARHJkGFmIEXqrOrmVld7183x+IIhiD6CZI5cQHo4t
 3QjOfQgFzUMhdvP/PUPrk2rS43p6q1WOckUk+C25wbs79jwS562yS4I/1KDuK+eZcPU4Rwsx8jV
 okK5HVSNw32QzCSxBLjB47gxVEx5WPy9bunSEWSKUFQfblRcRmN7JYZ5AVvji1Tnh6Z3lppBnLM
 3rFZGZ0ffLVnjamZBCUSjGWUHksRS5mVpkFz9YO+F8fz8RYnpw+lRQ/1bBPgHMkqApf8aTOturx
 tEYS2U5MUZDcCb+T8PfAcPiRm+xYtv2C1QrcOGSrjeVBpvlL8G2xGhL0/nfjJlTzwthtY/V5mCj
 JqHDJUwp8zQYSBMXfOw==
X-Proofpoint-GUID: Zst3lKZl03wDwK0TuzWvFdlsYENAeMEX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX1IT5UUPSO7yZ
 2J4p97ExTIJFe5MCdJ3jESEZyhYxxMSosAEl6pm95ksoThlag5MX1JENeYTyOQzzAxwfBFqLO0/
 Rpu5+YdpmLRb8+mfNRTeBa0nUyqE+4o=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0d54b5 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=69wJf7TsAAAA:8
 a=WzvyLhdi9GayP7v4DUUA:9 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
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
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Amit Machhiwal <amachhiw@linux.ibm.com>

PAPR requires H_GUEST_GET_STATE and H_GUEST_SET_STATE to return H_P5
when dataBufferSizeInBytes is 0.  QEMU does not check for it, and
address_space_map() returns NULL for a zero length.
map_and_getset_state() then jumps to out1 and calls
address_space_unmap() on the NULL pointer, so an L1 guest that passes
buflen = 0 crashes QEMU:

  Program received signal SIGSEGV, Segmentation fault.
  #0 address_space_unmap (buffer=0x0, len=0, ...) at system/physmem.c:3847
  #1 map_and_getset_state (...) at hw/ppc/spapr_nested.c:1536
  #2 h_guest_getset_state (...) at hw/ppc/spapr_nested.c:1592

Return H_P5 for a zero length together with the existing upper bound
check.  Also return directly when address_space_map() fails for any
other reason, as there is nothing to unmap.

Fixes: 64c43909b297 ("spapr: nested: Introduce H_GUEST_[GET|SET]_STATE hcalls.")
Cc: qemu-stable@nongnu.org
Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
---
 hw/ppc/spapr_nested.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/ppc/spapr_nested.c b/hw/ppc/spapr_nested.c
index b636da8dd0..ee922bb133 100644
--- a/hw/ppc/spapr_nested.c
+++ b/hw/ppc/spapr_nested.c
@@ -1549,7 +1549,7 @@ static target_ulong map_and_getset_state(PowerPCCPU *cpu,
         } else {
             rc = H_P4;
         }
-        goto out1;
+        return rc;
     }
 
     if (len != gsr->len) {
@@ -1582,7 +1582,7 @@ static target_ulong h_guest_getset_state(PowerPCCPU *cpu,
     SpaprMachineStateNestedGuest *guest = NULL;
 
     gsr.buf = buf;
-    if (buflen > GSB_MAX_BUF_SIZE) {
+    if (buflen == 0 || buflen > GSB_MAX_BUF_SIZE) {
         return H_P5;
     }
     gsr.len = buflen;
-- 
2.55.0


