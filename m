Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A73606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Px1smKe3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UIdlsIFn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd2Jx-0005Pi-0l; Mon, 14 Dec 2026 04:26:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd2JR-0005MY-RM
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 04:25:42 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd2JI-0006gc-Om
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 04:25:34 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE9FUsx1688717
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 09:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=JqMe8VnSs1PHXy7AZEx3vR
 Jt4/+ipn09T7Mq4zqp5Tk=; b=Px1smKe3+UbLqvt9c+0v0cDaXQp7H2IcB/vMxN
 PMJM5zF0arTSARm1lFB/7Kt379IdvMMbAZdAgQgnM8BYenunKGyTNZPJ8Du+S19+
 675e0DPcpmvw1AnagMGMM/mE1hFo8eFTHjxs11see8IOnXlypT2xzkP8g2mYbf04
 rh6VCejVPjR17fhPKKHk3WibXixr5k2Q4czCraCLOx3KEVzr4hcE7S3cmA3B9IHV
 2AxTMthXzE8aOBh5GEvLDDkc3bjVY6W1vSH525Zqhr3H8dtTGGrmzYRmMqW6kXPq
 LOerG3th7RaTLqSC7V58w4TQmnafV+uceTbjdaaQQgisvNqw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu81m1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 09:25:30 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d53d0bd3dso48249931cf.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 01:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797240330; x=1797845130; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JqMe8VnSs1PHXy7AZEx3vRJt4/+ipn09T7Mq4zqp5Tk=;
 b=UIdlsIFnox5yjvPL8v4LywZrEhKAlPQ0hTdgVRIonfjUz7MVjtUB//wp8CyUbcmBmY
 BhXr+XTi18kv6XEvI520daiPcapgA5bOEAWucEHaz7JuhZq3JshatZ1vdRG0KeVDBWzf
 C8ccyvsnFIwNb3DEikWonrHxAiScCIaDItkjZGpRd98wt63qS4RSp9yCXCQ/fIHoAi0r
 sQ5njTKOf+beghHPSwTYrBNkFUrrxTGZepFvsVXPLqkiFmzh9QQxTUXdHlgnVWU+IFsL
 qQExaoZdCPcGLqcHqpX2IiXcqsnT+oHPpEYHbrUkZPDe5BflNo5OM+cANvG2ddPPHs8I
 Bp+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797240330; x=1797845130;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JqMe8VnSs1PHXy7AZEx3vRJt4/+ipn09T7Mq4zqp5Tk=;
 b=vppr4iY3OX75PIVt9QGYkd59COM0UuK700V/2E4mxW4F0gAZ+NQxfT92RPzvDQHK/E
 9DGSPkVRZ/U8aCwVNoUl2+nWRazeQ2YykWpHeFupVQeSHS9wS2X4e/ncE5xUEC15iF9H
 16IYp3LjzDqC0um1nvkT2zHV4wZgC+SJkwXI/0lKArHV1pVBDRu2rFHWSTSzDhYDe251
 Mw3mY/KOLDl9kInXg66M25yyBXwfoPkoW+YP/RqftQ2LMgWQmEz0xJz2pM1790svzEQj
 EeBwJM5ZsmduA4+xraE98EMRdop74cmKiH4CFQk90nspqGc+DgMemk/Gv0dHPj+aoDv4
 5sRg==
X-Gm-Message-State: APuU4Z8nFrFsQ/MxM2fKbwMwJlvXP5gZ1pMty3y7K//0QQzw/+NYZRXb
 qqTmzxnJeDVDLK3GQwOw9hC5LuRVd7gGiphr/JTQT+X71qn9WHC6sYtYI81QDugvNwPCvGDg3Eb
 uGYnNXQIfCEPdMEX56rQmpcqnH0habh9EOpM6FWUad6+RWCAPD6STDew6B6N6alqncg==
X-Gm-Gg: AZFdTZfqgZEV2/ArjXTZNIb4R6MNbg2SBcXc4B8MpfWEC917PxzJF32P9UIeNKr3wOR
 GrZlaAenTk+0xFi7y61d2jTp5oYgR3MU9N2a+E50+jpZvXg8nkluHch5TMG/J5aWX5wfffMSGEH
 Olk5qsbPXDcH4+JAEmTlivSGwXdc5caftnNVf3AmT6+1Np8ZsVkomWCLqhXy2cNq8rDYIE+1+Eq
 K6xSeNm76e6HY/qh43UNda/G4PDdRjoriNEON+RANG83dnuMw9P4pizazdPRTWAO47a8MNpwJQH
 z8ZLEe/VURirvrU7PjKBqeKO+n04IhAsym0wA7hukGVPfadEXFvO2KXDUdXvgbMCzRGnzDxn0mU
 26o3ojXnpQNOZb/ieGnV2VIXrYzueTedvKRdazI8xEII51cN8Ld4z+KAu2VNqd+u9rBeioEOp+H
 CKw9ST3zTGgwc6E1tbgN0FRPr4
X-Received: by 2002:ac8:5f96:0:b0:560:25c4:4b33 with SMTP id
 d75a77b69052e-56025c451femr21462191cf.8.1797240330091; 
 Mon, 14 Dec 2026 01:25:30 -0800 (PST)
X-Received: by 2002:ac8:5f96:0:b0:560:25c4:4b33 with SMTP id
 d75a77b69052e-56025c451femr21461931cf.8.1797240329529; 
 Mon, 14 Dec 2026 01:25:29 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c209b4asm8920308f8f.16.2026.12.14.01.25.28
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 14 Dec 2026 01:25:28 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org
Subject: [PATCH] hw/pci-host/uninorth: Initialise AGP and internal PCI regions
Date: Mon, 14 Dec 2026 10:25:27 +0100
Message-ID: <20261214092527.49746-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX+yYdJz5Eirnc
 fbDHtIHNnDBB0uagy7Xw3LdSq+RWKdPBnowqj/0A8dS4OJzZGVTOGrqGRCeEMG/B8kD56bvLErY
 tQvMPnZ0xFGUZi5Ep3yKuHIOZ6PA/Fj9aaxRktR9gb5x65/TC9tgaZNKyLYW2wx6uBb08KsEHh+
 wTJ+heWFt0t7TPDtMOegSkfLFDgbYJn+zohb88d0OL48wNm4XHL3EPADCE9CBPqfZiUp4m4w6FM
 FR/4q5Ffm9VTg7ei3it44j7ZttkZcmKqbqmjaJoEQxypDC/82rwm6vGp2ExOt8AYEs81BV8iMnN
 ThlzsE8BJD+vxQtnsCECRC9mMNIzqm3B4MPRDq+zmSrCUCsxkxwnvNoixu7eM/a8d0WeF1gn5p4
 ihuKNNaNcbNl2zrud/Ctsr9cwUFcy1a1RQFZxCyaErXCXhW/6B04BYzwvHmhuEpRlYgxY0RFIE4
 3PtXihh1TOb3l6OaXtg==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fb60a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=OW9QoqpoKXspdfEKZd4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: nxbBrlKvFlL5uYgsAvN3rZGyOnnq1mud
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX1zT4ziU7DfFJ
 J96PX9r07nUn5JoFoIAxst47q1WRhVAfLrdnX/DLw1BC9dAZed6QxYqcknrwUlQztirXVLhPYfU
 Ts9QwUMeqYZ6UrgPAOb2Ov0CA15Qrsg=
X-Proofpoint-GUID: nxbBrlKvFlL5uYgsAvN3rZGyOnnq1mud
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140037
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
      frame #6: 0x100248480 qemu-system-ppc`pci_bridge_dev_realize(dev=0x13e017200, errp=0x16fdfe248) at pci_bridge_dev.c:63:5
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
                 ^^^^^^^^

Cc: qemu-stable@nongnu.org
Fixes: 1ff861d289bf ("uninorth: enable internal PCI host bridge")
Fixes: 32cde6154cd2 ("uninorth: move PCI host bridge bus initialisation into device realize")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/pci-host/uninorth.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/hw/pci-host/uninorth.c b/hw/pci-host/uninorth.c
index 10972de694df..82a3e2ba047b 100644
--- a/hw/pci-host/uninorth.c
+++ b/hw/pci-host/uninorth.c
@@ -235,6 +235,11 @@ static void pci_unin_agp_init(Object *obj)
     memory_region_init_io(&h->data_mem, OBJECT(h), &pci_host_data_le_ops,
                           obj, "unin-agp-conf-data", 0x1000);
 
+    memory_region_init(&s->pci_mmio, OBJECT(s), "unin-agp-pci-mmio",
+                       0x100000000ULL);
+    memory_region_init_io(&s->pci_io, OBJECT(s), &unassigned_io_ops, obj,
+                          "unin-agp-pci-io", 0x00800000);
+
     sysbus_init_mmio(sbd, &h->conf_mem);
     sysbus_init_mmio(sbd, &h->data_mem);
 
@@ -268,6 +273,11 @@ static void pci_unin_internal_init(Object *obj)
     memory_region_init_io(&h->data_mem, OBJECT(h), &pci_host_data_le_ops,
                           obj, "unin-pci-conf-data", 0x1000);
 
+    memory_region_init(&s->pci_mmio, OBJECT(s), "unin-internal-pci-mmio",
+                       0x100000000ULL);
+    memory_region_init_io(&s->pci_io, OBJECT(s), &unassigned_io_ops, obj,
+                          "unin-internal-pci-io", 0x00800000);
+
     sysbus_init_mmio(sbd, &h->conf_mem);
     sysbus_init_mmio(sbd, &h->data_mem);
 
-- 
2.55.0


