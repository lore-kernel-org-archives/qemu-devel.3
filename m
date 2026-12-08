Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFCC606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hItc7EIj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h3SP5XHp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48o-0002ji-Ra; Tue, 08 Dec 2026 17:58:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48f-0002eg-Qv
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:27 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48d-0000qw-TH
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:25 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Kk3KZ403138
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=n/Ys5BbOO5q
 tD/20tGLTYl/JGiu2h8lcBwRT9MZyef8=; b=hItc7EIj5+xxL06eJZNP2mfm08U
 6o9fxoDUzDIZFDRrvX+Ic0fANZo9Y9nZGbp7FeAVedlyNTd84styuwuJne8RoIee
 MzNN1bLKj/JseaT4RWHLBtiPocFzKci2Dy1Da328Hv9ZAZUijxf0Hk4FR86sI2en
 PkngdRdEWUt+n/em8MQ3/1eGoi7HVGp6JGpyrSSmXjZfBKxFkfeH+xKSDwNGXYTW
 Wd1Nbbg3Cz1I97VDLo87mQGIlRl0EYYYAUAgVj0mP5hShQOaFA3n8WmC87qLZEer
 jdyJeV6HxJFJilmxd8jL6PQ1mgV5zFoaAfruEehg0zfNbNnwaJ+isrcfFkA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nbdnh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:22 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38751f8cc15so744252eec.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770702; x=1797375502; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n/Ys5BbOO5qtD/20tGLTYl/JGiu2h8lcBwRT9MZyef8=;
 b=h3SP5XHprrq70K3jqHdtSxefglSS65AaIO1qozRkTgF8sPzdRdvRp4qP3k5qWIsiyC
 lhaIshecJD3hZvLj6c7+XkfImlqPE1E3e6iA+KNT9d3ltRkyaWzHPa7fGT7JH2kYdGRA
 Gt+vtLiyDjUx97CAQ7Prq/9l65gx2/Rr6lvR5SZAVr4OYsPDxYv5qMmYLZUQ9Bqu1Aph
 NhlyJ74KAOXjtrbPBMdnGJYW8/5Dv4OMJFgGFiSe4CjKcg3x6lcaOGcxovt/i0i1DnuR
 nNVTslnXY2VcEdX/Yco9dqJ3/Y2FsM+Jt4XIjcTEaiN/aelNxGsuO+s5jC3VmG9PjwAA
 0VLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770702; x=1797375502;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=n/Ys5BbOO5qtD/20tGLTYl/JGiu2h8lcBwRT9MZyef8=;
 b=xFzBH0DBOQwldy/L4uEWmpxob4mwDnBAsC9r5DAg4NttpDSx6AFk4x/rVS97nttjRF
 Rt69O3VhktSHsiYhDK1KOclDhnjGXwCQ04O5u2R0X2P0BNxKGZJakHreYpF7N6andKEm
 v4hZ0OU9og88lnnxBe0PedS/2+YBmP8ur6kwy2vGjQZK6gByiliuC3fC5qduf2ZVuiE9
 ryNSUXxAQzN7EnvWI53jZyGNE7fsqjwnGspz0KPOan9datVk70faZtzSk6kBHSpy6XfI
 RU+1XwTPuLk6vl/SIEJ7r6ppSoCrTryLrhecwMaJsnTJKGeCem6x6tqAznlj5sFmOBdE
 RGUg==
X-Gm-Message-State: AB4q+uHTYsZp8DvlScQw8RDvmsHvBbN9pkJuvy+fEsLIGnNvz+Ejvr0Y
 2lsVDgzuIj/ZdaMCftNnnN7jKEcCWMiXFhzbCVC1Uq9lThuDA8l8BioUs8POjLo4NcpAMavSeTS
 ojn6l5OKjuJesV2nKaLWpq655cvo3Jp0XpuEV3B53y9GDmY6LDkJNL816CV7HgfLhyw==
X-Gm-Gg: AZFdTZfE++uQrTybVouCqGlWSDO/dfBq1Cs/8Oe9jJ+u6YRUVQ2FTZWY175ZH8cuC3W
 4vQ2r9fL8AiZLcMeg1GgrPawMghSREW0TxybLe4g/EGEbGZ+Q7zvwOzN/8bOgDPT9OLsw4CbE08
 sYnmnxtKS36Rqke/Nu25rX4MbQjs0zxTiTD402XPj1gRwoLfXia6gb2Pk2+wvydjslF3SRBxfrw
 DCinBNQZWglSMeQ6N5p8IkWpo+s2D2xF7IoH/cbxsKKFnVuukODpfLCtEtwgoWBAdOfALL34Bvq
 qa/QymejNKwSAPr79ur1Y0/bYPgXvRvmGBOl17kTWfTUfZIhKu47ofX0bVuW6yyU0YK210MtLzw
 wAu8hZO31gRBnGsTM3Y+2+0wvUrA1mrWlH32wsRuFtRCnOOTU8l2oEXuurGDbdfGz+++pfMeskJ
 MzGCl1Jx+JE5DX2gdqGkbxupIr4ohwt41OQQ==
X-Received: by 2002:a05:7300:e5c2:b0:358:3426:d601 with SMTP id
 5a478bee46e88-389bc408b77mr782578eec.2.1796770701599; 
 Tue, 08 Dec 2026 14:58:21 -0800 (PST)
X-Received: by 2002:a05:7300:e5c2:b0:358:3426:d601 with SMTP id
 5a478bee46e88-389bc408b77mr782556eec.2.1796770701001; 
 Tue, 08 Dec 2026 14:58:21 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:20 -0800 (PST)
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
Subject: [PATCH 11/15] hw/dma/sifive_pdma: add a mandatory dma link property
Date: Tue,  8 Dec 2026 15:57:57 -0700
Message-ID: <20261208225801.1458801-12-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: AN1rLkLEHN5Ade2PCxtTgQc0FA7MVq0L
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b188b8e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=nvN56HqNrqplGQmn9owA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXxwyl6I0i/kVR
 oyH4lRxjmq5Sgo9hYARkb3sJAyqWxh4vO3L/8l/lq2Ooyv9Bm7bufmn8QdYtGxAeQbIQyaVHV9d
 lNpbBlSdgjt3XAbhPiAL/XbzSDv+EfI=
X-Proofpoint-GUID: AN1rLkLEHN5Ade2PCxtTgQc0FA7MVq0L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX8iV8F813QFy2
 XrDLx0e2A8hLazLOp2QeHiftZzvLarH/uEnBiSvVPr8G8VrUen/83wvpuhV52ZzlB8lsIqccit2
 GCx2O3GFyHWSf62tf0wwlSpa6YwebLSZkw1M1pEMSjBYpzSrJqzIasnH0chWGSJgEIQxUpL4Jxw
 aU+r3SmPrfTviVL6+ubdYtbS/CH8sNr2NUFSeXxLKFB+jvwshd7F4m45uBqo08laoFsJa8nbObo
 rMn2uMnXz93ZlMAYAzhjKqYsCQUMUCsjBawnQzUUsRpiJh8rfevYS4cyKSdA7PTnaXU/8Hb3OOW
 BO2yHZGjeuODOOBKzl0YdzQJ/bSMnfXbfnHBeDkuAqZHeZoqiUyJycYLpY3ZJiXdHdXAL6kojlG
 CXAqi97rCJ13jESuBZVIs7TJ1UMVq/AGIbOHPEX7Lt9lvbXVNSgOkoHlxE71NCmJUaxnoSW8Nlf
 7nxrD3a8xHKm19mewCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080084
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
 hw/dma/sifive_pdma.c         | 14 ++++++++++++--
 hw/riscv/microchip_pfsoc.c   |  2 ++
 hw/riscv/sifive_u.c          |  2 ++
 include/hw/dma/sifive_pdma.h |  1 +
 4 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/hw/dma/sifive_pdma.c b/hw/dma/sifive_pdma.c
index 7c98af45956..87af0934bcb 100644
--- a/hw/dma/sifive_pdma.c
+++ b/hw/dma/sifive_pdma.c
@@ -30,7 +30,6 @@
 #include "exec/cpu-common.h"
 #include "migration/vmstate.h"
 #include "system/dma.h"
-#include "system/address-spaces.h"
 #include "hw/dma/sifive_pdma.h"
 
 #define DMA_CONTROL         0x000
@@ -462,6 +461,11 @@ static void sifive_pdma_realize(DeviceState *dev, Error **errp)
     SiFivePDMAState *s = SIFIVE_PDMA(dev);
     int i;
 
+    if (!s->dma_mr) {
+        error_setg(errp, "'dma' link not set");
+        return;
+    }
+
     memory_region_init_io(&s->iomem, OBJECT(dev), &sifive_pdma_ops, s,
                           TYPE_SIFIVE_PDMA, SIFIVE_PDMA_REG_SIZE);
     sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->iomem);
@@ -470,7 +474,7 @@ static void sifive_pdma_realize(DeviceState *dev, Error **errp)
         sysbus_init_irq(SYS_BUS_DEVICE(dev), &s->irq[i]);
     }
 
-    address_space_init(&s->dma_as, get_system_memory(), "sifive-pdma");
+    address_space_init(&s->dma_as, s->dma_mr, "sifive-pdma");
 }
 
 static void sifive_pdma_unrealize(DeviceState *dev)
@@ -480,12 +484,18 @@ static void sifive_pdma_unrealize(DeviceState *dev)
     address_space_destroy(&s->dma_as);
 }
 
+static const Property sifive_pdma_properties[] = {
+    DEFINE_PROP_LINK("dma", SiFivePDMAState, dma_mr, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
+};
+
 static void sifive_pdma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
 
     dc->desc = "SiFive Platform DMA controller";
     dc->realize = sifive_pdma_realize;
+    device_class_set_props(dc, sifive_pdma_properties);
     dc->unrealize = sifive_pdma_unrealize;
 }
 
diff --git a/hw/riscv/microchip_pfsoc.c b/hw/riscv/microchip_pfsoc.c
index 27c7c42231a..2b3786e309e 100644
--- a/hw/riscv/microchip_pfsoc.c
+++ b/hw/riscv/microchip_pfsoc.c
@@ -297,6 +297,8 @@ static void microchip_pfsoc_soc_realize(DeviceState *dev, Error **errp)
     g_free(plic_hart_config);
 
     /* DMA */
+    object_property_set_link(OBJECT(&s->dma), "dma", OBJECT(system_memory),
+                             &error_abort);
     sysbus_realize(SYS_BUS_DEVICE(&s->dma), errp);
     sysbus_mmio_map(SYS_BUS_DEVICE(&s->dma), 0,
                     memmap[MICROCHIP_PFSOC_DMA].base);
diff --git a/hw/riscv/sifive_u.c b/hw/riscv/sifive_u.c
index b7d5e7b4dac..12e5180efa0 100644
--- a/hw/riscv/sifive_u.c
+++ b/hw/riscv/sifive_u.c
@@ -820,6 +820,8 @@ static void sifive_u_soc_realize(DeviceState *dev, Error **errp)
     }
 
     /* PDMA */
+    object_property_set_link(OBJECT(&s->dma), "dma", OBJECT(system_memory),
+                             &error_abort);
     sysbus_realize(SYS_BUS_DEVICE(&s->dma), errp);
     sysbus_mmio_map(SYS_BUS_DEVICE(&s->dma), 0, memmap[SIFIVE_U_DEV_PDMA].base);
 
diff --git a/include/hw/dma/sifive_pdma.h b/include/hw/dma/sifive_pdma.h
index 763f6bfcbcc..cbe164a55a2 100644
--- a/include/hw/dma/sifive_pdma.h
+++ b/include/hw/dma/sifive_pdma.h
@@ -47,6 +47,7 @@ typedef struct SiFivePDMAState {
     SysBusDevice parent;
     MemoryRegion iomem;
     AddressSpace dma_as;
+    MemoryRegion *dma_mr;
     qemu_irq irq[SIFIVE_PDMA_IRQS];
 
     struct sifive_pdma_chan chan[SIFIVE_PDMA_CHANS];
-- 
2.47.3


