Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFAB606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIxZC/mR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rraq0baG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdaGj-0007zY-KV; Tue, 15 Dec 2026 16:41:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdaGh-0007z0-5r
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:41:07 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdaGe-00043e-47
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:41:06 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLHTX73169006
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:41:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dypWMtk3owLqaTc2JT1yCdWSGPiaDmKdcvtHXMo9JKY=; b=PIxZC/mREz3y4UOc
 lU2AGCpyK9F3QitEJ8OtJauvPr+1Kg/ly8MiaVIzfUW/cWqqIDNzLjYpSExjS86/
 aCg2HOuNI3toGUgrC54R0O0EB2wjdLcrnZ8LI9/A6KoXB5YEUbUyd8He0gTDgFqO
 DIaJPiHtsIfdC/yMIbKtOa+6Q1RQmEUNdf8iXW81jDAiitWdhEmPqIUs3ZcP9Cme
 qEJVzT4AwbmWd4r3pn3UiSFiXqUBP9zY1+vRmJXdJYAOhjloJSp4d8b4BU6vU2sM
 4VOBEK1kAoFJiLUAmS62eR+7iFE0FZtZu14sDkV9g/i3E+jTQdEmwTo2fKStD/wi
 8N98Sw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy9s5g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:41:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5602a8d7ca4so21146261cf.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 13:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797370861; x=1797975661; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dypWMtk3owLqaTc2JT1yCdWSGPiaDmKdcvtHXMo9JKY=;
 b=Rraq0baGcSpUaQjaj96AtYC9YJSDFod68hcHfGYJc9wLcPFnUSyxTwgiNTewdYjEZs
 ycLkJbNSYPsJLorTTOIDYSh3N4Nr6XZeWCXunKXATk9BLZWe2FoAjVKQwtN0K0SX1B3A
 00BOPNMRuFcIwGtCCQ427Z/oYdKUqU/+0oWW33Ja7YmU3oDYHMGVxPCHXFXveKCWtzFR
 3iyJwF09H8liYY5+pe3JP7/UUttzpyHuVkhdqLtywqCpAtRyFXmV/DBnAqnzikqPaR9c
 aVrMFfze8OqawQ4o74DGwdK9KDfJJWIOMdZ9jOGL5CK7C2rW/lqhpcZlpYC23ZDgA5+o
 vUVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797370861; x=1797975661;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dypWMtk3owLqaTc2JT1yCdWSGPiaDmKdcvtHXMo9JKY=;
 b=Bwbtu4wcGNJ+DodBAOPttJqbXhCMcY6AA4jrI3e978+K4GHKYn/axfPZ/RjAI8acCW
 c1MGqx+On6b868q7c05UPvHnezHXJNBMOjIH9DhSmY3bO5VMFaomCNckngsbUTWeJzg5
 Wv4ENmrEe2yxsfKB9ObOc008QPO1+SOpDr8Psfron/PoVVcrcjQG9D/uyXHer/BgbQ7E
 weaBWFX9CcPyzhfdIpoYInPQ83gkOab9GQPE3rahM4BzI48hnreXUkos+pkXDQj6QJxE
 CDM2G/xUlh8SpUjeTnNoFyygO8nK7LkizZsoY+S/GJJvmFHV5LeaKDt4stIaXvU67ZBv
 yMdg==
X-Gm-Message-State: AB4q+uHYK/I5obusxxERCJ9jOAxgVA8OAYpcPllbtxxpcE1og6X0mYwD
 rpba4Xd68iWzSBHoR8xL1QTXvztRsVGNNKavOgLYo+f5PM5fb8o0Cl825LWpU14VBuLlmcL1Zo2
 XSMEREhAsA+dK4YmHx166qtYyOHe6K8Bp/EKQVY44BDG4klug+9BQBhB6X79YqSAshNxK
X-Gm-Gg: AZFdTZfOAzRssBiM+jbfbKLhj3HHxjCyDp1Y6WiZ9Aqf9LNYIsXJGUwL1ch1DfqWAjI
 f1k2eNXkyQ2j/UafB3VCZBaMnnCi7lGyKBoNF2+gxdGWl00sOT7Q/N3ZF6yBGCgrCZ8vLPn14kh
 2blyliZABMvIO1t0HukPhK8nSWwRsT0mV+/+9CrjBny+lRxlV5cn5z6WnSJWF6y3iQaoJDYTqxE
 /gsrSdvKSzTxDAvw6Pju5jExU7/xqmKILZBK75uHxfVBh3YcpZqeOdP2QlCd1bGd2G6tAywaK5v
 BdkRq41PzjyPiV9hUrAbOsXwI0U5tUnwbHrcqAAHKHMeYardAFDiYvehsDMtsAb1OoRuSweEcWm
 76hidCDXnlCU1mYkwi4D5UHVZEwmbXFsOfMMUj3T+6gwN4QpZ9FzSDb4vVZf2Gwmb06B+er9Zi0
 0PwOR9kQ6wjjwCea7+D8S8Tc0L
X-Received: by 2002:ac8:5e4a:0:b0:55f:2513:fa33 with SMTP id
 d75a77b69052e-5603fe28cdamr219851cf.42.1797370860980; 
 Tue, 15 Dec 2026 13:41:00 -0800 (PST)
X-Received: by 2002:ac8:5e4a:0:b0:55f:2513:fa33 with SMTP id
 d75a77b69052e-5603fe28cdamr219531cf.42.1797370860328; 
 Tue, 15 Dec 2026 13:41:00 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c7f2715sm966675f8f.49.2026.12.15.13.40.58
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 13:40:59 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 2/2] hw/pci-host/pnv: Reject a PHB not matching the machine or
 chip
Date: Tue, 15 Dec 2026 22:40:43 +0100
Message-ID: <20261215214043.72103-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215214043.72103-1-philmd@oss.qualcomm.com>
References: <20261215214043.72103-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b21b3ee cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=SPlIFjvVT5u1n-RTvxYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: LXcKfUclCtqmf1_gSJMk9Z_voiW74AZR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NiBTYWx0ZWRfX9pu5LviO7PQy
 axEPWW0Z2kdstqpuX8gLhJenbDTDSLV4IkVLlDMuAUfKtGgO5paqfYU0lpRSHcTb8wppEiu2gRI
 6ml0O7f4o/JG4Oj8IhdBEQWofhhO7f+2aP4G1sfQH6viVYH2L3h1qOAzUhBL+iXMO5LHz3nCAhw
 dGqW4SR4MZo1+oSJjHieunerYxMKWT6Z/JuBLwBNILzrdhYCQvKT6DAyJCBD149RQ4hlIvZ9VB0
 2vuLozw59DRwcHYRSOIUNzhuUqL1Scu03cp4ydvzM8FsPFRcKRBTMFKPoya6v+F556wQAMgaDq3
 k7jEEsBVAfXVQqnoW0JIEviR4GtOE5wYLgRNHzZ/elM13AFRz75PVaQTWunM1363nLTDmTYQTJo
 MPpkGGmCpl1Jk7h5wJF9sopVQskCGrDRaalLKFIuKjcJGGGd6/7Y4/X1oiAei50krPr+D9vRoKP
 It4kLDs6YhM0Qmypp9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NiBTYWx0ZWRfX83jZhR3oK9sv
 Yrn3QtJD9G92CMAALayJD7pzI78CYSZnJZv/DXoS24kuWV4vra93MNWXquzLwFSiyxwB3753DM0
 37JHXBQ8842APOZIQ6wY5qMublV16lo=
X-Proofpoint-GUID: LXcKfUclCtqmf1_gSJMk9Z_voiW74AZR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150086
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pnv_phb_user_device_init() casts the machine to PnvMachineState
and the chip to the PHB3/4/5 parent chip type without checking.
Creating a pnv-phb on a non-powernv machine, or one whose version
does not match the chip, aborts on the QOM cast. Report an error
instead.

Before:

  $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=4
  include/hw/ppc/pnv_chip.h:78:PNV9_CHIP: Object 0x128470000 is not an instance of type pnv9-chip
  Abort trap: 6

After:

  $ qemu-system-ppc64 -M powernv10 -device pnv-phb,version=4
  PHB version 4 does not match chip 0 (power10_v2.0-pnv-chip).

Fixes: ba47c3a4f888 ("ppc/pnv: add helpers for pnv-phb user devices")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/pci-host/pnv_phb.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/hw/pci-host/pnv_phb.c b/hw/pci-host/pnv_phb.c
index 8695254c0607..70de5fc4ed84 100644
--- a/hw/pci-host/pnv_phb.c
+++ b/hw/pci-host/pnv_phb.c
@@ -16,6 +16,7 @@
 #include "hw/pci-host/pnv_phb4.h"
 #include "hw/pci-host/pnv_phb5.h"
 #include "hw/ppc/pnv.h"
+#include "hw/ppc/pnv_chip.h"
 #include "hw/core/qdev-properties.h"
 #include "qom/object.h"
 #include "system/system.h"
@@ -80,15 +81,31 @@ static Object *pnv_phb_user_get_parent(PnvChip *chip, PnvPHB *phb, Error **errp)
  */
 static bool pnv_phb_user_device_init(PnvPHB *phb, Error **errp)
 {
-    PnvMachineState *pnv = PNV_MACHINE(qdev_get_machine());
-    PnvChip *chip = pnv_get_chip(pnv, phb->chip_id);
+    Object *machine = qdev_get_machine();
+    const char *chip_type;
+    PnvChip *chip;
     Object *parent = NULL;
 
+    if (!object_dynamic_cast(machine, TYPE_PNV_MACHINE)) {
+        error_setg(errp, "%s requires a powernv machine", TYPE_PNV_PHB);
+        return false;
+    }
+
+    chip = pnv_get_chip(PNV_MACHINE(machine), phb->chip_id);
     if (!chip) {
         error_setg(errp, "invalid chip id: %d", phb->chip_id);
         return false;
     }
 
+    chip_type = phb->version == 3 ? TYPE_PNV8_CHIP :
+                phb->version == 4 ? TYPE_PNV9_CHIP : TYPE_PNV10_CHIP;
+    if (!object_dynamic_cast(OBJECT(chip), chip_type)) {
+        error_setg(errp, "PHB version %u does not match chip %d (%s)",
+                   phb->version, phb->chip_id,
+                   object_get_typename(OBJECT(chip)));
+        return false;
+    }
+
     parent = pnv_phb_user_get_parent(chip, phb, errp);
     if (!parent) {
         return false;
-- 
2.55.0


