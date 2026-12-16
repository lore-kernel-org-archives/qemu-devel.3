Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED843606A333
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4CswWD/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jTlNH6YK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBM-0006Uu-2a; Wed, 16 Dec 2026 18:13:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBI-0006Su-RT
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:08 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBH-0002zO-0Q
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:08 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6ZoD854763
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 i2Nu/ynWwZ52cUyDoN4zW2WeBA9PeGPg+t8+YcM2UBw=; b=h4CswWD/LQijo/L5
 an49wjObxuEg9dy3lN3kDtcAxq3EpamfhivyOs3M7nDwX8CgqnUyMkKvSfDDhJWF
 iY9jqeWvqzFhhwCVHeEpygZ31kwVyrL7uOffO126yh7RwqkL3siJxyWfLj4wblCO
 wKCfaXYxDHz71vgjcv2wxOK8mcQSWFNyFh8ldTkqFzTApJx96oDf2eRKY5/A1jya
 Bq2CDfRUWCuzjqSHFSsc45Uj5ztth5xwOVPGuFq72gGJ7qFzUp9yu3GDheYA3xRX
 uT8iw15A6h8k9cJCWcfbF2iTFGZKOOVLckZwBT72ahRyVbCUtdpU1Ri882nLS2Ku
 Une5hw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhds0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:05 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38a486ff73aso291531eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462785; x=1798067585; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=i2Nu/ynWwZ52cUyDoN4zW2WeBA9PeGPg+t8+YcM2UBw=;
 b=jTlNH6YKeWll0G1JQs6hE6SvJpse4y1olBG9+roWr7EIfOz3t2hY0VyVE8xMb0kS3V
 m52+VNDlXnUpqXKsX+cRMmb/mHABFStatgev31c2fCM7tfd7ve6wlx438HZz7yroEXEe
 LvG205ztJbaGVOLoO2kLHelxokYgrOVTNBDk4wAdcVEVruXFCjvR6h27FiUXA95mfAez
 L+zn06qMC4scfwAdLmAEHofcjTy1XmqMbqZWP1qkl0PE8GqkdjGj/wdl1puWVONexoFA
 bpNsTbVseqkq8o5rX7uMVt1fZmq92XXSrAPm8GdmGBFZaftbwTF0oa+TpUOGFq3gPxUX
 GM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462785; x=1798067585;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i2Nu/ynWwZ52cUyDoN4zW2WeBA9PeGPg+t8+YcM2UBw=;
 b=kYrgmsuEjan/Ek9ZRpqbzPOc9wU1ceCFRnj1ZQ9ltXde5cLK3LhXEXyB7or7d1Yvs0
 j3tAs6SfeImEIMYhMcAsH0XCmjCzAGKb/N2opfpa66gPhD+fFgF/mXHBi/fOpbIAEWH6
 8NS9YmrPoNqLb6Q1H/x9d6SSzrdTl6NMh/Hg8giX5ptSisoGKZDWa1W3GSSVIPH31xoa
 KG1bgn0znrFbGd4bMPu7iDZmfxA1dBd0JR9Dyhf4RWn+yPSZ/OKyt3iJ96UpXk9tDpE0
 Qbee3bF4t2yKuHaijqE7Suu1cY6p7ghKahxMEB+VBckt62WJQH9XnQFshon2hl/icONv
 hkgg==
X-Gm-Message-State: AB4q+uE0VNrNcYMgAEr7pXt9twf6uwy+fwRcE4oV0Hw2R/6ed+6Fqka5
 o8J4UlT4JKsU6EkXH3je4woQHbgj50OaQxR5Cn9rNcKHQaU8KZXC23qzC9Dt1zUdg7HTSQKIO73
 pNvoYkQ91HDWKtUTWnFD5bJeOEvAA+ljjBckP4q2WWtSbmgF1yBsd8ZWlzYqZGYNaZA==
X-Gm-Gg: AZFdTZeFHMiWwQXKyo2jeJmM0ZKeoshKkDzsJN/x05NGBMtTbu2s8CQP1cloGw9oW3l
 d5+q7qRWGpIUuiYKOEhOmcwdQe5z5ezAP85jfgO8i8XkpzxzXD2pFblmZdw/E35GVyf4ELATAYq
 7QeTZVU5Kh9i8UY6yXqXtPkOBC3hH4Uyx9gewKYrHKXaJzvprv+m0xwMoPRT2m/lDO+/uOLRr/X
 ouVcm2GCjv5xxHpPFyi3nJv7pgFLpMZXH4EVSyj4J42tK4s3yKU+JtHeHqfQIebFgyMzyIM1rJ4
 U1YvKHoInu7ydinVRT8YiWCxIH64Qp1WXkPeO/A3njUab283MD2j0Mktq+RocfABBtpSmaslO8m
 9g6ZM2YR7DRvwovdqyDjhSD+fIvv17K9JIejrJsJVbXy2XdRSG8LNt+C74/VhmReii6+J9vgjoN
 GMf+MnKDkCG0BgeSmWC016PM0VeTv9KMiH30vneMPEcgFq
X-Received: by 2002:a05:7023:d208:10b0:18c:e014:6f1d with SMTP id
 a92af1059eb24-1b8e6e7d981mr3771701c88.1.1797462784749; 
 Wed, 16 Dec 2026 15:13:04 -0800 (PST)
X-Received: by 2002:a05:7023:d208:10b0:18c:e014:6f1d with SMTP id
 a92af1059eb24-1b8e6e7d981mr3771681c88.1.1797462784311; 
 Wed, 16 Dec 2026 15:13:04 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.13.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:13:03 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Peter Maydell <peter.maydell@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v2 07/15] hw/dma/xlnx-zynq-devcfg: add a mandatory dma link
 property
Date: Wed, 16 Dec 2026 16:12:24 -0700
Message-ID: <20261216231232.85017-8-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: vUJSLHs5VCtL8yxbR7TlbC10vXrX2EDp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX0eVN8Ae1eYmV
 u1Sfx2T1hAiuoxrXfAcYIXaENrTqTM9oGhcHcDZOkSAk4cNruUhGdKw8eIgwmIYwJ29aWqcMnpN
 XjnE6mKnC+rgTqFuQjzcumkwA5AhTEY=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231b01 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=5DMF9D8strQ8DeCtIJEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX6slQXmWQQ6PW
 iTFHhOQrWeqncpOvfytEhED/hScYltBf8uJ43+HU85uzq8XZcof3B8Gbi7ja3fPu2qgIOs8ESRw
 3S9FSk8d8PMnY7c41mD/k8hNnkbunXxVgPx7d0KOSzrN6IE5y3OR8r57PtqYRy0+qcdQR+jak+M
 dMjgLx/f7qFQjXZZcbiJfnwhzB4P6OqDXz+Ml6Qfuj+wTQs1WSlivakaRXjxBwJNF1mS/GSVBpU
 FkcnyMIipisdW8szt3uguFZ0rIUgdAyczT82OYNbdoVXl0Qz4nfb0RX8rA7qB1VmMQkBZvug+V3
 Xz5s9voWkXUsicVlfAViN4jn+At9ZV/3QgWY+v0XJDWy4jounGgBOwS0Z/sSEvHso1SSi816fyJ
 Sc3iKCZb5ZBqNL58ljbcxZH5EqE50kQQvWjt11LbGUFjSpLbJXasCMocETYFSNjFpy/oBr1+Jp/
 muw78eWV5N38iTgn/UQ==
X-Proofpoint-ORIG-GUID: vUJSLHs5VCtL8yxbR7TlbC10vXrX2EDp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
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


