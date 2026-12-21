Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE58606A33A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fggNbi4C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfdME-0000fK-HS; Mon, 21 Dec 2026 08:23:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfdMB-0000d4-KT; Mon, 21 Dec 2026 08:23:15 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xfdM9-0001VE-PG; Mon, 21 Dec 2026 08:23:15 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBUMYx4004979; Mon, 21 Dec 2026 13:23:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=cqkQjfrYwJJxT67zM
 WNfiO7PjseF3AwiOZwuSHOSG5E=; b=fggNbi4CiHTiMSEueS8aDlbdiaZ/scrdA
 hFYetiUoTpZfaU7cIzgfgq65LghA5fsgTmLHv6/W7Jwp1po5qLJyN0rvvMxYE2Er
 MFx1gPZigzPq8Ti2qKZrVTgrIq+mfya4dHKtQI7L0z6KlBcLG1aLLXQ2313W1ZrY
 MS/P1R7VFy7IgyaFbGPBC8gIKfN0zikcQC4rEBSxZlC5IblHh7nwWAn/pmFFvNUA
 8hFLMUgFXmtUHrFbe3FUskOPIdZihZ4tGL9VmCpodcL+MUDKJFtrBLJMd8mQuaTN
 CtUGzbv7oQsB1JsMooAvSTaRrOizbthwR4EPtlEMu6f140ZoWbPbw==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm0r5w-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 13:23:11 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBYOLu2224432; Mon, 21 Dec 2026 13:23:10 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffvmds-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 13:23:10 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BLDN91232637546
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 13:23:09 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B22DD5805A;
 Mon, 21 Dec 2026 13:23:09 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0A9FA58056;
 Mon, 21 Dec 2026 13:23:07 +0000 (GMT)
Received: from Narayanas-MacBook-Pro.ibm.com (unknown [9.39.20.4])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Dec 2026 13:23:06 +0000 (GMT)
From: Narayana Murty N <nnmlinux@linux.ibm.com>
To: Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>
Cc: Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: [PATCH v2 1/2] hw/intc/spapr_xive: Reject TIMA accesses without a vCPU
Date: Mon, 21 Dec 2026 18:52:48 +0530
Message-ID: <20261221132249.65662-2-nnmlinux@linux.ibm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221132249.65662-1-nnmlinux@linux.ibm.com>
References: <20261221132249.65662-1-nnmlinux@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXyb/E2XZ55c5v
 NtXcjwp9tQVBlPMvpxZc84Mdg+TxA4XfHeTn4q7QHbTPWjD3EkLkhBhfLXxNpxFPrfH4TQ7bRFS
 0bYEolCDLhuoBUDBNgp4KSbqdKHMsq3z5tbPlEXS9oJ75xUSin0WmTRkEJ+D6MygktPDePk9DwO
 lYT+ktrmdcjjgBbWjIUwVsuR9h5VXyjHJCvJRc7T5wjzajioRl1Wcj3hacrqCD498tgBgvL4tf6
 nefYx4heLVIoLaZE7rfR582lb8gtbH3Nc4KuI3DJuwGzq92xjlM2YU9ntNGLBBN/Ez0Adv8iJA5
 08LWSCZui+Y+/H2dtq1Oh2ew77V9buf8z9mK+45UPZTk6l5TJGKEzpWztZf8s/4kYSfn07puhib
 OoeWJ1hKPfLuo0yHZIMfeWSHioDLYgqyWu9Cx+S2ObmYgxgRGFL5q4VwDahAYfTwLKuKqPRXlR1
 ILovc8grGbkToi6SzXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX/gZkXMb0C/kc
 lOaE+N2hybxadq5KjhHzROpfyaRsbbiALKPJO2uVDfcQldSWHbWt49Pb7vvu1Jw8Q3Y15Al4Aqo
 eqifFn3jER8aUoLHe+QPLZDRD+mBXw4=
X-Proofpoint-GUID: 1Pem7YrfW3fre18Wh5B2G1LkQwTiW2Sh
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b29283f cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8
 a=ZLBCZkLcIrVXsURKB8AA:9
X-Proofpoint-ORIG-GUID: hYw_YkS3x4iy5yzCedKLyuOcp3xog6zB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The XIVE TIMA is banked per CPU thread. Its MMIO read and write
handlers use current_cpu to obtain the corresponding thread context.

When accessed outside a CPU context, such as through qtest,
current_cpu is NULL, causing a NULL pointer dereference in
spapr_cpu_state() and crashing QEMU.

Add a MemoryRegionOps.valid.accepts callback to reject accesses
without a CPU before reaching the TIMA handlers, while leaving
normal CPU accesses unchanged.

Verified with a UBSan-enabled build using a qtest TIMA read:

  Before: NULL pointer dereference in spapr_cpu_state(), abort (134).
  After:  Read completes without UBSan errors; QEMU remains running
          until terminated by timeout (124).

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5021
Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Gautam Menghani <gautam@linux.ibm.com>
Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Tested-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Narayana Murty N <nnmlinux@linux.ibm.com>
---
 hw/intc/spapr_xive.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/hw/intc/spapr_xive.c b/hw/intc/spapr_xive.c
index c30dace4e2..2aabff2a17 100644
--- a/hw/intc/spapr_xive.c
+++ b/hw/intc/spapr_xive.c
@@ -227,6 +227,13 @@ static uint64_t spapr_xive_tm_read(void *opaque, hwaddr offset, unsigned size)
     return xive_tctx_tm_read(XIVE_PRESENTER(opaque), tctx, offset, size);
 }
 
+static bool spapr_xive_tm_accepts(void *opaque, hwaddr addr, unsigned size,
+                                  bool is_write, MemTxAttrs attrs)
+{
+    /* The TIMA is banked per thread: it requires a CPU */
+    return current_cpu != NULL;
+}
+
 const MemoryRegionOps spapr_xive_tm_ops = {
     .read = spapr_xive_tm_read,
     .write = spapr_xive_tm_write,
@@ -234,6 +241,7 @@ const MemoryRegionOps spapr_xive_tm_ops = {
     .valid = {
         .min_access_size = 1,
         .max_access_size = 8,
+        .accepts = spapr_xive_tm_accepts,
     },
     .impl = {
         .min_access_size = 1,
-- 
2.54.0


