Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDD9606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WrhCg40L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ddtxy+6P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKKl-0007LQ-5d; Thu, 17 Dec 2026 17:52:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeIrM-0004BY-40
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:19:02 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeIr9-0000QL-Gs
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:17:45 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHJaFoD4040628
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:17:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 XjiwLBZUxHt9pg3O9baeLvpBqejbJ0XD/GZEqcRCEk8=; b=WrhCg40LKVr19ovl
 0iQP6eOSnJiGgAEmUM0wTmbD1i/1DHfAl9O/ahUD3D4dYVnvjnRx26E7i5eBQNOS
 +UOMQjRsahW1N1RFmpGkSfyTgn99o7iBiW7yqpmrfhleqZo0qVUxAjSO0/jXfyjQ
 VBPO20vPc6z5DhhSFQ6jDA/w8dWdANP4AlwClXrFI4idMXqJ4w/D+z/zvnpEp3jM
 OJkn09stZuLUPJBcuxjHjMKUcv6rqlretD3nDuyKAIwB9XvCq07IV8gdcJX8cli3
 MIiHdxvCpjGJKKrub8erw7TRl13EorOK0wN2TIt7ajLqyCSZ8uwWqeaRdK376ZoB
 DvaWuw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwsu1k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:17:37 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-9a1935f5f24so251672241.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797542257; x=1798147057; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XjiwLBZUxHt9pg3O9baeLvpBqejbJ0XD/GZEqcRCEk8=;
 b=ddtxy+6PIaG6/JRZv9/NjhdEfj5Ee4UwmVes6sQlgf9SN35d6qZlvYwykzxPRHhsGv
 CG1qYInU2qpVND5EiyxGmswPgy1/ir+TF0LZnMxoWhvY/IFqrfssZLfCaWti/WZzp5j8
 Z6SP7fzKYFCLgU8bkcplpvp/OZ4etcGQUWNfPvtEuxTw/u/++DmCogesemYPS7rv1H3a
 OzZcCWuOJHiZ5CJw8MmdGIYxWoO1TjIpG75O1xBwlM372m5lLlXDJlHIzFQ9OYVa2Lpw
 LFFWp/fFtrnHPEYx/YF/VOXg42HsNoQCJaOu2g0IRHaZ13MUAd0x+F/fWSw2YnNKNEeG
 hAuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797542257; x=1798147057;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XjiwLBZUxHt9pg3O9baeLvpBqejbJ0XD/GZEqcRCEk8=;
 b=Lmc5WePigVfnxzWik3mGvcqzVBiFRaZ6C0g7y0j++D0Xny/uu9hXpC9LsdbxZEkcLZ
 pmsJRUF6AkdUmJv8avacYSfZWd/BcMCdNbRCcOfMnAs81U4U8mVaNLQ5D0LwQcLDjSmN
 OQZXeifYOqYA+bgEm5vBDMUhHrVgJt5bwC7YB4KVu2rWvXoELlYj9Xlim+T7TYg0MYeQ
 c0QzBBOanpJ0CtSaWpqCSBl/UxsNvnxoZBwUlXPBriFMYoG2BUOPmUc2IpeF9wVDR1ts
 8Juvdnbq7lPIL9vxTTXtp8L7NMAPve7vyZ5F1cdHDOsalHJ0urrZevdiZkneA4QA4TJ3
 /lyA==
X-Gm-Message-State: AB4q+uGHsJOll3sjvnnkgUigCYIcyqdsiryVXSdDxbrooCzsuCxZwaLY
 4RmrRjzf5SgjEn3GlhRYzARgeb7XacdV0Zo+6Lz8KenRbKy0FmVSXJPD86781C3SgleXtWjUHMl
 EgtvROjsdESgS30mUIaFzObfHtj/74WV2xsBXIIpeIlzIMeizaj611piSjKkrKesVEraJ
X-Gm-Gg: AZFdTZfzy0YbFjHSgIwFVVN0Pb6R1Vr89NEdv8QRg75fy2dN5F2KjaG1GXlrocQDpfP
 kzP4012gcDzikP71WAyW1shia0U+1Uw+BlS0OHmDA4HDQCqN6HEyickBhpfAj1oALssHRBR6JOE
 7wSjAqgOk6YSq817CKqtPW57trP1FmsrHJLDHF8MJSW8eIM46i1ni5DezgmFUBdEPeFli7QlE9w
 XVgPw+iRL6arrm3hlcpGItCyb4Roio54wcvWlb3mj6EGWRE/QCdDn9SeK3c7/AbPIdyptMMKllE
 WzQTxNdlBE8TQw7wiakcvr//KI2xLv5JeQGiemJfKDNgJ7JhZJfKUMBTRWJvuRElK5/n6P+7g3x
 HylMymYjyBnaLAYxpWz1Cc0MWv/nEYqSMVCQrrPFRnY6E4hCNBqfzxiiZUAopbvbnBOH6Rod6qS
 Lo33NFsE7pelEd/9NdBr3ZHWw5
X-Received: by 2002:a05:6122:e250:b0:5f0:4c5c:7608 with SMTP id
 71dfb90a1353d-5f1bfb74bdfmr1877355e0c.21.1797542256793; 
 Thu, 17 Dec 2026 13:17:36 -0800 (PST)
X-Received: by 2002:a05:6122:e250:b0:5f0:4c5c:7608 with SMTP id
 71dfb90a1353d-5f1bfb74bdfmr1877334e0c.21.1797542256273; 
 Thu, 17 Dec 2026 13:17:36 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c8e75a6sm14781305f8f.52.2026.12.17.13.17.34
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 17 Dec 2026 13:17:35 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: linux-cxl@vger.kernel.org, Anisa Su <anisa.su@samsung.com>,
 Jonathan Cameron <jic23@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>,
 Junjie Cao <junjie.cao@linux.dev>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 3/3] hw/pci-bridge/cxl: Add a vmsd to the switch upstream and
 downstream ports
Date: Thu, 17 Dec 2026 22:17:11 +0100
Message-ID: <20261217211711.70009-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217211711.70009-1-philmd@oss.qualcomm.com>
References: <20261217211711.70009-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX0MtFNSYxN8gh
 BbyF063qI50TYD+iBe2qemmsUYLCEFfz6BLYSLsTWmIFExaSBBCM2kQ/kN+j4d9C/s1hFpwNisv
 HXBNs6l3dC+XfYzU3Trj/Y0DjRk/AOI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX/fkL02p3QR9i
 j1ykcjdMWJ2wTJH19Z2RvREzH5U7Q9xIfJ//mqJ7UwfsM9Rfz5t4m7vl/fAiW+rHOWhvRm0L+HV
 Se84NSBHWNbRS7mmnyJzTtWs3PFCfhMbH0R3/rZkiFAnhPk89fah0EOlcfApCHAhkfDHhsJ+Cd4
 R7owHNyAGwWPwaGqsDdb8P9s53V7Q0GCMaO6olOWximDnOj7lLUIwLwak8nZrovB6n1W47gCXrV
 Q4lLksnMUzYm8rE5KhLYIGOciuPJ/JLp3tQ9Fn2gT8Yiztpy0eujpQpEX3959gl3LJOqFP+k0Wz
 Ff3sHMczC2bPzxamcDG4PfC6oSXMOaUaoVQongS3BfOzXB8eMokRG7UXZ+iG1pBtqfpGd0sewWa
 k9Su7rMFrOOk5wGC3YFDgZ+b+1mrvJtn0b+9wxGnzcw5hUi38oFPoHZuNNqqZpRTjxV68zRKnMD
 RI2TR3BAfuHsK3LA5Pg==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b245171 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=4AuksXGLV8R_qIu-nxkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: KOp6wPaI71mLh4k76ziXahbEiX8cOHfb
X-Proofpoint-ORIG-GUID: KOp6wPaI71mLh4k76ziXahbEiX8cOHfb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170084
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

The CXL switch upstream and downstream ports set no dc->vmsd,
so none of their state, including PCI config space, is migrated.

Follow xio3130_upstream.c, xio3130_downstream.c and
gen_pcie_root_port.c: reach the PCIDevice through the PCIEPort /
PCIBridge (and PCIESlot) chain, save the AER log, and run
pcie_cap_slot_post_load() on the downstream port. DVSECs, MSI and
the PCIe capability live in config space.

Migrate the guest-writable component state: cache_mem_registers
(HDM decoder and BI registers) and bi_state[].last_commit
(BI COMMITTED is derived from it).

Not migrated:

 - cache_mem_regs_write_mask,
 - dvsecs[],
 - cdat (rebuilt at realize/reset)
 - io_registers (never written)
 - doe_cdat and swcci (no DOE or mailbox CCI vmstate exists)
 - perst

Migrating between builds with and without this vmsd is not supported.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
VMSTATE_PCI_DEVICE(parent_obj.parent_obj.parent_obj.parent_obj)
is CXLDownstreamPort -> PCIESlot -> PCIEPort -> PCIBridge -> PCIDevice
Ugly but funny. Nothing in the parent chain registers vmstate.
---
 hw/pci-bridge/cxl_downstream.c | 25 +++++++++++++++++++++++++
 hw/pci-bridge/cxl_upstream.c   | 22 ++++++++++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/hw/pci-bridge/cxl_downstream.c b/hw/pci-bridge/cxl_downstream.c
index ec450d1aa09e..6b1a6ee34b77 100644
--- a/hw/pci-bridge/cxl_downstream.c
+++ b/hw/pci-bridge/cxl_downstream.c
@@ -18,6 +18,7 @@
 #include "hw/core/qdev-properties-system.h"
 #include "hw/cxl/cxl.h"
 #include "hw/cxl/cxl_port.h"
+#include "migration/vmstate.h"
 #include "qapi/error.h"
 
 typedef struct CXLDownstreamPort {
@@ -230,6 +231,29 @@ static const Property cxl_dsp_props[] = {
     DEFINE_PROP_BOOL("x-256b-flit", PCIESlot, flitmode, true),
 };
 
+static const VMStateDescription vmstate_cxl_dsp = {
+    .name = "cxl-downstream-port",
+    .priority = MIG_PRI_PCI_BUS,
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .post_load = pcie_cap_slot_post_load,
+    .fields = (const VMStateField[]) {
+        VMSTATE_PCI_DEVICE(parent_obj.parent_obj.parent_obj.parent_obj,
+                           CXLDownstreamPort),
+        VMSTATE_STRUCT(parent_obj.parent_obj.parent_obj.parent_obj.exp.aer_log,
+                       CXLDownstreamPort, 0, vmstate_pcie_aer_log,
+                       PCIEAERLog),
+        VMSTATE_UINT32_ARRAY(cxl_cstate.crb.cache_mem_registers,
+                             CXLDownstreamPort,
+                             CXL2_COMPONENT_CM_REGION_SIZE >> 2),
+        VMSTATE_UINT64(cxl_cstate.bi_state[CXL_BISTATE_RT].last_commit,
+                       CXLDownstreamPort),
+        VMSTATE_UINT64(cxl_cstate.bi_state[CXL_BISTATE_DECODER].last_commit,
+                       CXLDownstreamPort),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 static void cxl_dsp_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
@@ -245,6 +269,7 @@ static void cxl_dsp_class_init(ObjectClass *oc, const void *data)
     set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);
     dc->desc = "CXL Switch Downstream Port";
     device_class_set_legacy_reset(dc, cxl_dsp_reset);
+    dc->vmsd = &vmstate_cxl_dsp;
 }
 
 static const TypeInfo cxl_dsp_info = {
diff --git a/hw/pci-bridge/cxl_upstream.c b/hw/pci-bridge/cxl_upstream.c
index 69773ff1638d..29bd33508707 100644
--- a/hw/pci-bridge/cxl_upstream.c
+++ b/hw/pci-bridge/cxl_upstream.c
@@ -16,6 +16,7 @@
 #include "hw/pci/pcie.h"
 #include "hw/pci/pcie_port.h"
 #include "hw/pci-bridge/cxl_upstream_port.h"
+#include "migration/vmstate.h"
 /*
  * Null value of all Fs suggested by IEEE RA guidelines for use of
  * EU, OUI and CID
@@ -367,6 +368,26 @@ static void cxl_usp_exitfn(PCIDevice *d)
     pci_bridge_exitfn(d);
 }
 
+static const VMStateDescription vmstate_cxl_usp = {
+    .name = "cxl-upstream-port",
+    .priority = MIG_PRI_PCI_BUS,
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .fields = (const VMStateField[]) {
+        VMSTATE_PCI_DEVICE(parent_obj.parent_obj.parent_obj, CXLUpstreamPort),
+        VMSTATE_STRUCT(parent_obj.parent_obj.parent_obj.exp.aer_log,
+                       CXLUpstreamPort, 0, vmstate_pcie_aer_log, PCIEAERLog),
+        VMSTATE_UINT32_ARRAY(cxl_cstate.crb.cache_mem_registers,
+                             CXLUpstreamPort,
+                             CXL2_COMPONENT_CM_REGION_SIZE >> 2),
+        VMSTATE_UINT64(cxl_cstate.bi_state[CXL_BISTATE_RT].last_commit,
+                       CXLUpstreamPort),
+        VMSTATE_UINT64(cxl_cstate.bi_state[CXL_BISTATE_DECODER].last_commit,
+                       CXLUpstreamPort),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 static const Property cxl_upstream_props[] = {
     DEFINE_PROP_UINT64("sn", CXLUpstreamPort, sn, UI64_NULL),
     DEFINE_PROP_STRING("cdat", CXLUpstreamPort, cxl_cstate.cdat.filename),
@@ -393,6 +414,7 @@ static void cxl_upstream_class_init(ObjectClass *oc, const void *data)
     dc->desc = "CXL Switch Upstream Port";
     device_class_set_legacy_reset(dc, cxl_usp_reset);
     device_class_set_props(dc, cxl_upstream_props);
+    dc->vmsd = &vmstate_cxl_usp;
 }
 
 static const TypeInfo cxl_usp_info = {
-- 
2.55.0


