Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B27606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tpjl+vy0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hX8wAPDk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd3se-0003dy-U2; Mon, 14 Dec 2026 06:06:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd3s0-0003cy-TB
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:05:30 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd3rx-0007fV-EU
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:05:28 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEAh6T53230120
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 11:05:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=BLEtP1WcsD+IF2AtE13sqY
 8V0zZGarqqFZGFdLdsqro=; b=Tpjl+vy0DAcEgxp4Pp2NmXBhStliS4x0tUGBgq
 9YiEf6VWg/8jNoCPd4eZ+Xp5YMDZkLNBKx/3gDjuWMhbkINNgmj46cuMH6SfGvtw
 BXgBHcFmD7nbW6inb2nIn/v0hA3tnqccHxCQtvshS+YJrPPM00dt7oAHveA9sdI+
 U9zCna6nHZFq3pgSQgjse0L0ew6wgXqmM07Iah03O6qABB9OIN3imjZiqZhf2XYI
 X7PTcGvniZbyO729B0X+nFbOa3TYqrk3NVSPJ/3kXgwXqGuNqEzo4glUwDfxC+vL
 Zh0uD6vdN1ewCW+ZtDsgQ3jp4iBStwNvkUwTsOB0wgrem3FA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98g1w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 11:05:23 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55d53d0bd3dso49314591cf.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797246322; x=1797851122; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BLEtP1WcsD+IF2AtE13sqY8V0zZGarqqFZGFdLdsqro=;
 b=hX8wAPDkSk5LVxNdki1iLjthql8hcm5ChtC2M4xkGyLMM2kMezwVH5xL2budQ2nL2V
 weKxpV4RVPvgwn8xQmKTrRfsvmmqAsgp1fYFsrXaU7hEHnnYya1bbRq+gObGJU9ZzJuw
 UJslIuTpm5aTXcd1ORMJcMKH9rbGhyULAIAWO1pdWsjcL0fCa+Uv5cpMr8WwpdYyXYrg
 OeXnUMd5FmexAC7moT28U61spTri2UvUqgrXfuAz1yg6JE2CqC84FLDv64agATiU17up
 +QNyzm+v15baxVpH3PLwMUiWKQ+6EA4L8bKRv8F+TNlPC1MAoXE4gHL7m8JmbRWm2AAK
 neOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797246322; x=1797851122;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BLEtP1WcsD+IF2AtE13sqY8V0zZGarqqFZGFdLdsqro=;
 b=wauBsBJCZ54t2h9shxw7mjMFLU0brijfQYA2nCtwBX9Vps/2RAVIcvHW06TsyiPP1D
 cdLsQCQ1GQfEidxdbRNYWPVKW2bK9SLIWDV8xR//OCQ0lUseTLIOpPapad2QItXr0BpZ
 7cROCuNUjr7zzPV16rQH0LD/HNdDF0NgWcjG10KVLphfD/5eIc8bDfZcjmRFoXI6ceFY
 QXNwZmwNpsYDv04j3g4cuSd/KRV7pA9cxD3/boulUerILW/C13t0o6ERBCvEWinasV96
 ZEQ9AUpctNiog5RBUL7ONwPwZkO2ZQWzY2oR2p6+/LvHX5zqYMb+gG7uxHxIr9acewWF
 JxoQ==
X-Gm-Message-State: APuU4Z/BzF3fOfpYooLVoiqIPiTjsIKnUUgsZ7xISHCUp9rn5XnM90uC
 DWGb9uVBJO6oZKF2HwKWwUX9Pa6rYyics6T0vAokyt2WawvHIpRJQDnZWp3WL9ZQNvh3UEVPuUu
 pEbpwO7m3bji2CC3ICM0rsL6XpDkhy/G5bxTBQyRJnDdc54IlpYj6lhpbPHD3GInUyw==
X-Gm-Gg: AZFdTZckmPIJppCgskripHoihw/V1bVjOncRFHRRfmypu1tbh0ThjpmsKIaRShc6OBh
 cZhpnRtwmPrxUL00jOLsUkmJRzU7sS4mLecQqeH+37GEEyVz6+mh6ppjuP56Xr025DYsVT1QUhF
 ATsJU1+aflxkYjNFXysPzNf05AUXZOk7VqZ+NrgahuRXPZTWE8wV8iCqlCtOjGucZIG65ydQ55d
 wHQQ99bdCa9vB4iSqxry4RSmPXs0Nt5DXKG6kKKVViUbRELN4sEQwQ0oqLnaDCsHMM7/VVLt6V9
 /DQaV4xRQQbZQnJtMrkxoB1SBUAfZeiYXit4fNL0qXIVe73Vrgh34638kCBQfTEU1GjaKCTFVh/
 cUPXMLmbozy6kG5SCRCWbGw2Sa3yCSUvCALHClxAYPtdQk0dwuYNXh/WLSApT4HHaMzlKdn/31X
 x428HskyVHzSyxKeOFbfTx6QUP
X-Received: by 2002:a05:622a:8892:b0:55d:31ac:d86f with SMTP id
 d75a77b69052e-55ea6afe932mr118945641cf.13.1797246321872; 
 Mon, 14 Dec 2026 03:05:21 -0800 (PST)
X-Received: by 2002:a05:622a:8892:b0:55d:31ac:d86f with SMTP id
 d75a77b69052e-55ea6afe932mr118945081cf.13.1797246321283; 
 Mon, 14 Dec 2026 03:05:21 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd83021f3bsm68746995e9.1.2026.12.14.03.05.20
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 14 Dec 2026 03:05:20 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-ppc@nongnu.org, Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org
Subject: [PATCH v2] hw/pci-host/uninorth: Initialise AGP and internal PCI
 regions
Date: Mon, 14 Dec 2026 12:05:19 +0100
Message-ID: <20261214110519.52206-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fcd73 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=OW9QoqpoKXspdfEKZd4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: 3VpxX8r1u2pY4cmgRkhdvNcWBaQUaNJW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXxWfb7cBlMqyI
 dWe1Co90R7z2z/FiOghFGRlXznejxpuvFQGCWlDJb81W03hhyw8XpXVAoaKyK+bLZ09+qsFu4eJ
 OnsqR2377qUHURDD5loLODy/tqHfMdnUxlHbCe0V70biqeX0+WAga8eNdWQ5QORoOTPkKgdxag9
 lKe3u0cyP5n2BKjWGlxFSqjxgFmsiytvMfMZJ7ZQ8sMCZdpygRJSS5T9i8pmJwtBPhVPrRaFjgW
 UQK29TxLY8Lqh2Nd08kRU5jTWmfnd7n1MU0HhqsSp5Vc4OeaBDeWrGJS5q6I+qoiQiurnMD9f36
 ctOg0DoszJDiZ3j5EsM1hmjs3ErYK5lGapIQ5bNLLZLys2XlwNS7OoKkIrhbNihDzDNex0dHSfk
 GRY4zLiZg+9X4ILNW9tvN47VBzfFiffwuffeYf7HKQV282HJiQsqzQmOc4Y+XHQ/CNP5/Bmj+h0
 WZBYB9AzIpPoDuWQZ6g==
X-Proofpoint-ORIG-GUID: 3VpxX8r1u2pY4cmgRkhdvNcWBaQUaNJW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXzP42Y5uEt+vQ
 Mbq63eX9VN2M6Zfd99KiNEX5X7pQvIKGWFhnhulxZ6gCi2qKFU2X/BGeVUKLAMy1ZesINP4sNC7
 42VQZb9yt4tq3O1XXfvHFNAokBu05Ec=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

The AGP and internal host bridges pass their pci_mmio and pci_io
regions to pci_register_root_bus() without initialising them, so
mapping anything on either bus (PCI bridge, device BAR) crashes.
Initialise them as the main host does.

  $ qemu-system-ppc -M mac99 \
    -nodefaults -display none -S -monitor none \
    -device pci-bridge,chassis_nr=1,bus=pci.1
  Segmentation fault: 11

  (lldb) bt
  * thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x0)
    * frame #0: 0x1002e5564 qemu-system-ppc`memory_region_update_container_subregions(...) at memory.c:2511:5
      frame #1: 0x1002e5508 qemu-system-ppc`memory_region_add_subregion_common(...) at memory.c:2529:5
      frame #2: 0x1002e55e4 qemu-system-ppc`memory_region_add_subregion_overlap(...) at memory.c:2546:5
      frame #3: 0x1002402a4 qemu-system-ppc`pci_bridge_init_alias(...) at pci_bridge.c:162:5
      frame #4: 0x10023f794 qemu-system-ppc`pci_bridge_region_init(br=0x13e017200) at pci_bridge.c:195:5 [opt]
      frame #5: 0x10023fd94 qemu-system-ppc`pci_bridge_initfn(dev=0x13e017200, typename=...) at pci_bridge.c:389:5
      frame #6: 0x100248480 qemu-system-ppc`pci_bridge_dev_realize(dev=0x13e017200) at pci_bridge_dev.c:63:5
  (lldb) fr sel 4
  frame #4: 0x000000010023f794 qemu-system-ppc`pci_bridge_region_init(br=0x000000012a809400) at pci_bridge.c:195:5
     192 	    PCIBridgeWindows *w = &br->windows;
     193 	    uint16_t cmd = pci_get_word(pd->config + PCI_COMMAND);
     194
  -> 195 	    pci_bridge_init_alias(br, &w->alias_pref_mem,
     196 	                          PCI_BASE_ADDRESS_MEM_PREFETCH,
     197 	                          "pci_bridge_pref_mem",
     198 	                          &br->address_space_mem,
  (lldb) x/x parent->address_space_mem
  0x14b019850: 0x00000000
                 ^^^^^^^^ uninitialized

Cc: qemu-stable@nongnu.org
Fixes: 1ff861d289bf ("uninorth: enable internal PCI host bridge")
Fixes: 32cde6154cd2 ("uninorth: move PCI host bridge bus initialisation into device realize")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
v2: Express aperture size with "qemu/units.h"
---
 hw/pci-host/uninorth.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/hw/pci-host/uninorth.c b/hw/pci-host/uninorth.c
index 10972de694df..15fbc4d9f7b9 100644
--- a/hw/pci-host/uninorth.c
+++ b/hw/pci-host/uninorth.c
@@ -26,6 +26,7 @@
 #include "hw/core/irq.h"
 #include "hw/core/qdev-properties.h"
 #include "qemu/module.h"
+#include "qemu/units.h"
 #include "hw/pci/pci_device.h"
 #include "hw/pci/pci_host.h"
 #include "hw/pci-host/uninorth.h"
@@ -235,6 +236,10 @@ static void pci_unin_agp_init(Object *obj)
     memory_region_init_io(&h->data_mem, OBJECT(h), &pci_host_data_le_ops,
                           obj, "unin-agp-conf-data", 0x1000);
 
+    memory_region_init(&s->pci_mmio, OBJECT(s), "unin-agp-pci-mmio", 4 * GiB);
+    memory_region_init_io(&s->pci_io, OBJECT(s), &unassigned_io_ops, obj,
+                          "unin-agp-pci-io", 8 * MiB);
+
     sysbus_init_mmio(sbd, &h->conf_mem);
     sysbus_init_mmio(sbd, &h->data_mem);
 
@@ -268,6 +273,11 @@ static void pci_unin_internal_init(Object *obj)
     memory_region_init_io(&h->data_mem, OBJECT(h), &pci_host_data_le_ops,
                           obj, "unin-pci-conf-data", 0x1000);
 
+    memory_region_init(&s->pci_mmio, OBJECT(s), "unin-internal-pci-mmio",
+                       4 * GiB);
+    memory_region_init_io(&s->pci_io, OBJECT(s), &unassigned_io_ops, obj,
+                          "unin-internal-pci-io", 8 * MiB);
+
     sysbus_init_mmio(sbd, &h->conf_mem);
     sysbus_init_mmio(sbd, &h->data_mem);
 
-- 
2.55.0


