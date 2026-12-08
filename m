Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C381606A334
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mn5Npn7b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ek8mAOyh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48h-0002ey-Nb; Tue, 08 Dec 2026 17:58:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48b-0002dw-MZ
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:21 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48Z-0000qG-Jt
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:21 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KjvYh3868097
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=VluZ/cTbrJc
 YJk6v9aCQnsx/Zx+YihcpG7EZ6WiL5h0=; b=Mn5Npn7bn1hQ13twFqGTKSUvqZu
 EWEd/HZNP/EFdPHzblc+lE5pQPRnlDl98fsZVlmE7y8xjLRQBbC5eYJ1d9fRWL9C
 k3vZli0FTSSu7z389ylYy5Yre1fp1HnjY1SaThkHhlDdQEPyi00aLKASIDpxsHuW
 SZecfs2UqWvGkzTproUVU2wzB+VWD+wut1CGp5dQGefkCNF4bN0Ng4yM0NX4MtiN
 pjUiBL1hc+A4rdIjKzOi++FYu8IVdW+J6+cn4QJ8upyEuL1k7Ffd135FdFalBa+C
 PsIt5sOfK2lZbGn2EccfM9c73+PzqVHG6kJyCGmfHlU5YJFPD/XDoRjrOPw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh18tns-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:18 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-387568f8f14so385942eec.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770698; x=1797375498; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VluZ/cTbrJcYJk6v9aCQnsx/Zx+YihcpG7EZ6WiL5h0=;
 b=ek8mAOyh7zfYTl01+b/irO4AhonKPBpeiDswMTbKi/VijfLw6pPIiPiZG9wT32p/bI
 oWr/WckGSnMVXM8rHcZzssmaaIs1COHfYoP8VRUXbr/px/UHYghGM1Qs18LbtegPUPxC
 90npJqG8+GDtfBzA5jtgdi2hTSzF32zFXYw7NyjgGBPTLkiwCj/p+D0uBpjWtXPklJjf
 QTOuXrUT8mn+LsfRwv4e+yYOknhgHMm4eJzbJLeiwQxO61qaqEwOVGbB7lRCIXu7sB8E
 FZOZrqJ7Iz4PQjl7tDiUyA5i93aI9tgxsQvKpPQiKhBLZAMTwOrgWsGmEezLvQrY9p4r
 p7tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770698; x=1797375498;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VluZ/cTbrJcYJk6v9aCQnsx/Zx+YihcpG7EZ6WiL5h0=;
 b=DcpbNsLHbf0YnI7nn+7WzlLwg/WxPeRHSI4UZyF+YJq9DNIWEnegoDZYw/0TfAIO0b
 0tPhhwFFxsYQwooSGxXmItz/GJMw8nALeVT847dLNvxeaM50yHEXjsivMqXpz6Nq2au9
 1DXZXWOmko84Rc/nfVHjmu1rWWnHQe9c3uDd+eVCMfe+/DOhczus92dS4Px/3LQQnBma
 g/cDXiZwzLsQo5IcXvJi8SI+ZhsEWLyFS63Q5eV8TwzYTwBYwrjQeRrWadXZMYhUWzEX
 nJK4ffrOJKC5fgoqP6TzUpbmLYwwnFCyG0Ebr51GQvrZ5ccB2r1ogm60HsLcgP0abRWL
 GVVw==
X-Gm-Message-State: APuU4Z/yO2592fwkfq0gxnSYOivvLvmB/cz5VqxqMWHh4VxS0T2uIYnn
 dKXmupKsBLdY2vEyos4oJqZuYvChI88w+etYzWAgmak893VNTgUOo7pvhKiH5TcyE4uGloSDuQP
 HbO8jwlrWEFSGX3UdDeKc1WpyG/PJO/pYtwfUakhBSj/r3d/n5d5EsoS0AMh7T8dxPw==
X-Gm-Gg: AZFdTZel9Jp9Wxwbxy4HKp9BobmQ8KkRt1qZbOuwbkoF50d9Ct+3amO2Ghwe0dxme+O
 MHBcfzCbookjnehA+8t3vorSKeK47lEKuZHVzfYdqeMZmzxKls6icowmt6S/xqnnFrZIh0siY0u
 Q5vAnFf97XTtesVn+y6r9S8/gHm3aeHy9dnUBpuN3NOdLtCddHfMCk19JF11dlGjDHM0icCNiXA
 D43sDUpq8uz4NFLUF9shylB6a9Df3rnBRXWZ5OJ4hMEZ+sUBItSez7O8gI7kyF+W50TskwgYnOu
 YLTppDGw8rqHuucFl8ipl8TpVIPZXli+NRixUB5xjncJt9jUlhwMgHeZ5r9fhSa2hrgcgX9kGVw
 jnYDv3BpPeK7Cz9VAddbuUXYXzo08ffUhVawH9vKKmMfPqXdKapWkppVbg1knOgazBD1rExOV34
 FbfboYWFe0/KRsE7qRD3aXvGqzr0bUTl3GOQ==
X-Received: by 2002:a05:7300:cf8d:b0:383:f646:9feb with SMTP id
 5a478bee46e88-389bc23be53mr739307eec.2.1796770697047; 
 Tue, 08 Dec 2026 14:58:17 -0800 (PST)
X-Received: by 2002:a05:7300:cf8d:b0:383:f646:9feb with SMTP id
 5a478bee46e88-389bc23be53mr739284eec.2.1796770696403; 
 Tue, 08 Dec 2026 14:58:16 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:15 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH 07/15] hw/dma/xlnx-zynq-devcfg: add a mandatory dma link
 property
Date: Tue,  8 Dec 2026 15:57:53 -0700
Message-ID: <20261208225801.1458801-8-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: mOnaIw9Y6TQXBtHiO41gh1u2k_51nXMA
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b188b8a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=byC2zpZA4yDDAYrznz4A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX4Qk64XZMihLL
 U8dbgiBqq9uC/Ji5SNbea0KID6EX6q9muNrFlKTpr3E7aFNMP1nkX8+n6zxST4UnDLvnFUqE7uT
 SbdpTD5jUkabY5ydSeqoVxNcDDPnxGZjSltMLR7lBJvJK5mQJpLjVXMn6nNyXonIdrlWVD5S/qa
 LAtd/GM6jKvbeC7SWauWRZDJRZdbNyKAzjvaQVRqLkgafGBn2VujtEdiCYyTvDkejiL+tRnk1yM
 m7qjlIQp4fzJz099C9LRvpnwMqmVPphXyFT8WbYxvy5B/UOx9R73kWu+LjxS9CyF7Tt1yV44yIQ
 O0M1uhdI4CkWw4XBjONE+No72YjiKaR6McOEXWyxbhIa2YHmX1nc/5Ka+2uAytWAKjQyMciKErA
 8gmweSkdoJ0vuDmRYQ4WTQciBsGrPNDqE4sLc68Ca9aUVIAlxQI2C55CjlLQuMyV+9rVUcDhGLd
 /HzPTBR/wyl+SUT8uFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXzXSOlvG3+HVm
 LUaDDO8rK8zKEv+yBaWo/de4CnGjM3UFtP0XettgkX8BBMdHYrZ/9sX8OBqibrxbjzXvQP+6vLL
 R8S5pKNRz26GXKIkU+O9+FCtuWTeMuo=
X-Proofpoint-GUID: mOnaIw9Y6TQXBtHiO41gh1u2k_51nXMA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080084
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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

Instead of accessing system memory, add a link property for it.
As the device is not user creatable, make it mandatory, and set it where
it's used.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/arm/xilinx_zynq.c              |  2 ++
 hw/dma/xlnx-zynq-devcfg.c         | 15 ++++++++++++++-
 include/hw/dma/xlnx-zynq-devcfg.h |  1 +
 3 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/hw/arm/xilinx_zynq.c b/hw/arm/xilinx_zynq.c
index c1897ab1cf3..85238a09350 100644
--- a/hw/arm/xilinx_zynq.c
+++ b/hw/arm/xilinx_zynq.c
@@ -370,6 +370,8 @@ static void zynq_init(MachineState *machine)
     }
 
     dev = qdev_new("xlnx.ps7-dev-cfg");
+    object_property_set_link(OBJECT(dev), "dma", OBJECT(address_space_mem),
+                             &error_abort);
     busdev = SYS_BUS_DEVICE(dev);
     sysbus_realize_and_unref(busdev, &error_fatal);
     sysbus_connect_irq(busdev, 0, pic[40 - GIC_INTERNAL]);
diff --git a/hw/dma/xlnx-zynq-devcfg.c b/hw/dma/xlnx-zynq-devcfg.c
index f49ccdedd9c..3e9e45eb7c8 100644
--- a/hw/dma/xlnx-zynq-devcfg.c
+++ b/hw/dma/xlnx-zynq-devcfg.c
@@ -25,6 +25,8 @@
  */
 
 #include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "hw/core/qdev-properties.h"
 #include "hw/dma/xlnx-zynq-devcfg.h"
 #include "hw/core/irq.h"
 #include "migration/vmstate.h"
@@ -405,7 +407,12 @@ static void xlnx_zynq_devcfg_realize(DeviceState *dev, Error **errp)
 {
     XlnxZynqDevcfg *s = XLNX_ZYNQ_DEVCFG(dev);
 
-    address_space_init(&s->dma_as, get_system_memory(), "xlnx-zynq-devcfg");
+    if (!s->dma_mr) {
+        error_setg(errp, "'dma' link not set");
+        return;
+    }
+
+    address_space_init(&s->dma_as, s->dma_mr, "xlnx-zynq-devcfg");
 }
 
 static void xlnx_zynq_devcfg_unrealize(DeviceState *dev)
@@ -415,11 +422,17 @@ static void xlnx_zynq_devcfg_unrealize(DeviceState *dev)
     address_space_destroy(&s->dma_as);
 }
 
+static const Property xlnx_zynq_devcfg_properties[] = {
+    DEFINE_PROP_LINK("dma", XlnxZynqDevcfg, dma_mr, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
+};
+
 static void xlnx_zynq_devcfg_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
 
     dc->realize = xlnx_zynq_devcfg_realize;
+    device_class_set_props(dc, xlnx_zynq_devcfg_properties);
     dc->unrealize = xlnx_zynq_devcfg_unrealize;
     device_class_set_legacy_reset(dc, xlnx_zynq_devcfg_reset);
     dc->vmsd = &vmstate_xlnx_zynq_devcfg;
diff --git a/include/hw/dma/xlnx-zynq-devcfg.h b/include/hw/dma/xlnx-zynq-devcfg.h
index 52af06fe90f..6fab88009b2 100644
--- a/include/hw/dma/xlnx-zynq-devcfg.h
+++ b/include/hw/dma/xlnx-zynq-devcfg.h
@@ -51,6 +51,7 @@ struct XlnxZynqDevcfg {
 
     MemoryRegion iomem;
     AddressSpace dma_as;
+    MemoryRegion *dma_mr;
     qemu_irq irq;
 
     XlnxZynqDevcfgDMACmd dma_cmd_fifo[XLNX_ZYNQ_DEVCFG_DMA_CMD_FIFO_LEN];
-- 
2.47.3


