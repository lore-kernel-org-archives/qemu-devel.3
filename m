Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DAD606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i7M3i7ZA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3PXVT2y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBS-0006YT-BD; Wed, 16 Dec 2026 18:13:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBN-0006WP-Tb
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBL-0003M5-SS
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:13 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6coi854799
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BKJyQagS6FB/D2uQS1JMka0L8DwKD42oZ16JCSbCRSI=; b=i7M3i7ZArLNStA7M
 kwTw08w4UNE5RAV8LlRt/SjZURdSAKfiF7NpVG2ahEANKWGWmFt61BhMafP9v3m2
 fd4dwmCqTN1QRzg0aiFiyYgVuwZBF1SHQLFzPcXCrNErqXAFam8vd1ANpJfNjWVe
 wkqEpH3iLF+8axbDTJIBVLsyta3ykHSyMTyxZycwDMb/wtntgCTVc4w2Dbd4RWvX
 M6//0tkls58+ze9ff1t7hjCgXXA0RQF6y6dURsR8TkO2zi0PziPSfCxULhtYRJXJ
 NlOeich18+iz3LNw6CYtiNK/ym1fr/ZDWQHxri6tTvBU8r0Yva2Ev1Pxjjm+2cur
 rmxtqA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhdsg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:10 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-383ec96a7deso90431eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462790; x=1798067590; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BKJyQagS6FB/D2uQS1JMka0L8DwKD42oZ16JCSbCRSI=;
 b=b3PXVT2yo8ftzHLUyxzs+rP21s0ThCJuWjVpkSAWQqr5y+zbNyP7ZgNoCvxsj1NCID
 1TIiWuYCgP79W9P/YLBXaqVPneIHqBuvhSD/mvGp5pZ7fDKkDhySj4SFiTSe9SvaS5Ei
 1Mp06KsiBnE4U08Iqb8wmGdibkYq94DoyvEcPd3Y5qkc2ZoLGHO/tVRHpcgNxl4yjlOl
 wbJRG/Y2mFy0/OncfWmFnLyrq5ET2oXk+HttFjbUsp6ZcKjMOtHwLZ2Ibi0MGZ4A4CP+
 a8mOv6ZfPTAteJONBO/JfPY1GN9wQKe4M6KBakgtovlyPYQdJKXsqnJd7YVee4szzGKh
 7kXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462790; x=1798067590;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BKJyQagS6FB/D2uQS1JMka0L8DwKD42oZ16JCSbCRSI=;
 b=PsTPq8wRLKjsjyZOdCA0o4sncjjjKva+4+eg8m2/RRg51s1D+1l+tjKOkp9OYK6wVw
 J65OCyUJDGUbNutO9mJDxNkTPwtujzt85b9HbxAGy8SmqKXLih2xbJ+u1A3YPayWrTAg
 q0oEn88JxNh4Tc2oOZYaK+6IfDbJqUvAK7p3haAv9a4LEx/xIQvWSKeUGVj5Ng0a4Jfe
 b4QJCY68BIh8RaGFlHs8I2ceekrH5FlsLc39Q4Ur2dhMA2HK8o3odpsXZ4D5uMbaZB6e
 wKAMLsdvdjaCBombl03KLOryIKliNwkXLuXf7qrGPNivz13dlV4FqqWqthJVVy0tyPsw
 dJpg==
X-Gm-Message-State: AB4q+uHLTOiqXqu9kUpXcVdHuSpx9PGHDZtyNR9sffn9jVQlS2fkV8V5
 UC4apjcqxovqhxK0m8704HT0Q/Q8L/N5Pfwyk/i5ORJdCM/cAn71eZOGVck5UBHXW7Z0QFwN9Ao
 6NDYJ649DAkpJsX6KglFzH3JvD2Irmh8u+xSIXTFHWDgxwCkQ1AwW+km12YbR8jyNFg==
X-Gm-Gg: AZFdTZfqvZxZDVjbUUZ6yyJhBgn6jdwGuWdRBD7ddQ1n7Gl8/o0jEqlnnPDQ67yJsn1
 jQUY8qLOMa/i9DzOI427nTAw2ljKdcby1nIWfSFrMMGNyAsVshQF91msD2mqB1fkgp/G6n8xP8m
 4a8Y+0lSf6ayFzGXOn89GhC6ii44/MflzjG3S/lKtwGePp/0c1QVoTt4+zc3tq3FrZUDC+rsdQ+
 fx1enw9+bcG4coG/P/Cbf90Hl988GGBwLO+F15dIa3+w4Lk8YluM+6EuP5oOW+LYdNw6JFuH7uu
 92VjymZDP2qLCnmaklzgoAKp7citfeMEXUb2bACElpPp956vHvPyhFDgIRNAB1NqloRsAVBoA/T
 O2VmFFf6XdMHSnmcGhgtiWAkavICf06HlJptTD83JefIYUmwAkbYjoX2qNEt15zvm/LvUeFEnXN
 2RuW9lax24mzhsIi65pmmfgE2jRxv+UJUhBL4kA90yvuph
X-Received: by 2002:a05:7300:2d09:b0:389:f672:a6af with SMTP id
 5a478bee46e88-38a5442c3c1mr5573269eec.25.1797462789765; 
 Wed, 16 Dec 2026 15:13:09 -0800 (PST)
X-Received: by 2002:a05:7300:2d09:b0:389:f672:a6af with SMTP id
 5a478bee46e88-38a5442c3c1mr5573232eec.25.1797462789171; 
 Wed, 16 Dec 2026 15:13:09 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.13.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:13:08 -0800 (PST)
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
Subject: [PATCH v2 11/15] hw/dma/sifive_pdma: add a mandatory dma link property
Date: Wed, 16 Dec 2026 16:12:28 -0700
Message-ID: <20261216231232.85017-12-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 0qaO4nkIl30tqW-4GbxpcQb13RDUt94r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9m/r75+kgyOD
 uuOKtHLqK2QY+gFmmUUJe5JHfDSRo3DJGnXrRlTfdi4IofOP8OfPKm6u65dGIwamy9IC2TexBnr
 FCHvhkuUOA66IcOkXNP1EHivELJIO+0=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231b06 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=4pOn3eYLkKT1T-ZpWEIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX/6wFYumKv8od
 yZEZo8komI+Crt2UPu7kP9/rkWJBLgiuTNyzeY5ZeTCyUStbq9blNDFUIx7I0qUDWEMMHKJuFYF
 qweIN4F5CNvCYa2DQK6IjKOOzrIwXsy8MkQeUrApF4S0q7AwisKWsgCdTy3oN+4U8NtrGrFI99Z
 XLUZ12ZaA1xb5Ucz0U7BwkGBBSMXCN2nY/orUgilvmagFGKPZ4y6m/iy9lWdZQnrmoP+GYALSIp
 Tv3ZFB84pYIWSA+N5rM/BcqFrVwT/zWsDdLYvApjV5ekLd7yMEYr66FmhezR0/Sp570NIxBiWz+
 OOxrpcQoGAVH53wowaRuOzdimFK3V651Fv4EXJXPyeoU5KZnvCjsSSzal5HiijVdwZ/zTWtJILc
 iQ6s/ksbVQ4X6bl3XBBbaQRF4DLzTrFj+lJkI6AzW1dBYB0a300s3lSApzFdojGoSV0l57S/NDg
 kLl28mIvZr0r0cp3TlA==
X-Proofpoint-ORIG-GUID: 0qaO4nkIl30tqW-4GbxpcQb13RDUt94r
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
 hw/dma/sifive_pdma.c         | 14 ++++++++++++--
 hw/riscv/microchip_pfsoc.c   |  4 ++++
 hw/riscv/sifive_u.c          |  4 ++++
 include/hw/dma/sifive_pdma.h |  1 +
 4 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/hw/dma/sifive_pdma.c b/hw/dma/sifive_pdma.c
index 41476e44d24..5faef47be40 100644
--- a/hw/dma/sifive_pdma.c
+++ b/hw/dma/sifive_pdma.c
@@ -30,7 +30,6 @@
 #include "exec/cpu-common.h"
 #include "migration/vmstate.h"
 #include "system/dma.h"
-#include "system/address-spaces.h"
 #include "hw/dma/sifive_pdma.h"
 
 #define DMA_CONTROL         0x000
@@ -463,6 +462,11 @@ static void sifive_pdma_realize(DeviceState *dev, Error **errp)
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
@@ -471,7 +475,7 @@ static void sifive_pdma_realize(DeviceState *dev, Error **errp)
         sysbus_init_irq(SYS_BUS_DEVICE(dev), &s->irq[i]);
     }
 
-    address_space_init(&s->dma_as, get_system_memory(), "sifive-pdma");
+    address_space_init(&s->dma_as, s->dma_mr, "sifive-pdma");
 }
 
 static void sifive_pdma_unrealize(DeviceState *dev)
@@ -481,12 +485,18 @@ static void sifive_pdma_unrealize(DeviceState *dev)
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
index 27c7c42231a..a7602ff63ac 100644
--- a/hw/riscv/microchip_pfsoc.c
+++ b/hw/riscv/microchip_pfsoc.c
@@ -297,6 +297,10 @@ static void microchip_pfsoc_soc_realize(DeviceState *dev, Error **errp)
     g_free(plic_hart_config);
 
     /* DMA */
+    if (!object_property_set_link(OBJECT(&s->dma), "dma",
+                                  OBJECT(system_memory), errp)) {
+        return;
+    }
     sysbus_realize(SYS_BUS_DEVICE(&s->dma), errp);
     sysbus_mmio_map(SYS_BUS_DEVICE(&s->dma), 0,
                     memmap[MICROCHIP_PFSOC_DMA].base);
diff --git a/hw/riscv/sifive_u.c b/hw/riscv/sifive_u.c
index b7d5e7b4dac..3014be6c22c 100644
--- a/hw/riscv/sifive_u.c
+++ b/hw/riscv/sifive_u.c
@@ -820,6 +820,10 @@ static void sifive_u_soc_realize(DeviceState *dev, Error **errp)
     }
 
     /* PDMA */
+    if (!object_property_set_link(OBJECT(&s->dma), "dma",
+                                  OBJECT(system_memory), errp)) {
+        return;
+    }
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


