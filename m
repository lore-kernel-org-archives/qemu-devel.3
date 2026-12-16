Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2953606A338
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnYD8IBY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krMTBwgj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBI-0006SG-5n; Wed, 16 Dec 2026 18:13:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBG-0006Ro-RR
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:06 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBE-0002n2-QK
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:06 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6wEC3167136
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 GfkcvNRfAQsnIDYTZz2giq/w8JhTXawEJsa2M28dsUQ=; b=lnYD8IBYA8oN8ZdZ
 wrTFjeT1QHC2Yi+z4gEJVIOzzwNMT99Vhvv2TzxLKd4z0yVMM6d4DAsK7La1w07z
 YCRz5cUX5qkW3rweKD738wTAxceAMhm5Fymtj+MVds2FAA+XLKbWMME3m+aCRu8w
 tIUGPBBo/4WRMaM/36jqDKupZhhBthBOs8NU95fXFd/2E6F4eNDns9OG8PN/VEIX
 WJXoLewXZeUn8SP2DIssdrnmbR7DUzLVKDug5SMK69e5X2tWNCtCadX2TA2vVDIm
 tvhDHVFNx/kcBX/pgSpMGsZ8Rq0E9wTrMgyxF20RM3vP/A4pvh8OfMlrAq0VXTg+
 tuiBfg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0sqd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:03 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-139b62317d0so289266c88.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462782; x=1798067582; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GfkcvNRfAQsnIDYTZz2giq/w8JhTXawEJsa2M28dsUQ=;
 b=krMTBwgjpYx0qRISZVsoQUtU8hUlhNDGKr7MtkCHyZi+PZx1o7VOpwi+hK/FIVFcZC
 H6AsERIuepqsYRrvPfufeRPGnMVJy0rrS/OW6LtZkA3QjPoR5BBNdAUg/Hah2M/AQjTu
 9hq3aOLE7nZ5IcPjWUbPIYJOwgwGeOLiN/Hgk30ObbuqLMAu/RfjBNFUqpYucS6lalRr
 5bkEtCycuwMtAd+BspLhH4FrfZsIykWGAgAWG1xVq2sf4BVwIgM1EZ32J8rrDuU7NWI3
 NEpuZbycUK2u7VYF6T3UxANb/Z2CX0/0yWeWDkCSuU5DpBySrfjSEd8AcJW3nOX8yAyK
 a1ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462782; x=1798067582;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GfkcvNRfAQsnIDYTZz2giq/w8JhTXawEJsa2M28dsUQ=;
 b=erYOVwqolysRuRqD3JMOkH5XBhqmVWn5wpDxTMxXB+DiBFkWwTNh0mkroGFpnrgVXJ
 lbK2jqXU/KVlVzYrgLpdXSNOh38+Oq39Tku1e6iQDI8JPbAVOoUEESihkv8/nwNpFyY0
 Ui43XRpWNacXw+F9NiqZ6SFbcRVzmK2L6Oie6HRQHGxoSxZA88oM5ul5m8e3RT+Zrx7q
 KgFq4c7DGHrYqHdPeMY/b67LZ0RQJmuofRAliKM0aE3OU2HYsbjj3u5a1RkNWTQAhNLk
 w1DZLCp6lfUomjSKw8YyZeeTDsH0bxeE9B/6oeWpiFpFfQgFcEQOFi7n/hsEAtA8ZH5j
 aaJw==
X-Gm-Message-State: AB4q+uH93C3cgIkWDI/ns7yA7qVPnThOiVBpTTLOBcGVIt/BdmIVBwBn
 BO5ztcI06kMKT1qD1roPpmxl8VwAB8d4aZ6T7YXrJnF4qAOb6Wab2Ay/sMRke99mnA1k4sMa9BZ
 j0Qr64Yu9/LtX25MwMj2cF/xTVB9JbX4ZpO1eBQQVsrJN3D2jGXwXsNt1JtDwVJplJg==
X-Gm-Gg: AZFdTZcfiEmRvfV7IqzpGK+TNAeWGz5utQzMHzGeXih9UIRXUnTGQxcnVZp+YDTYTVq
 VnaP7DJxb3iudaJLYFBLhfM6HI1Qsl7hn1z5a38FNlEjH6pOD+wQCXDg4nDOWSFw+C3/f4FFUq4
 j7K2SKlzBQTo/s1LAo+8/HDKye5p3myHaHSvd+XUb75xUQA+NGGMEiwnCfQ/RI4kGZrAXm/vs4H
 FnqnSFMC4Kl3O+Nlfh2yqT8BNPcJQvtgc9Vq6DmRqbd5O5sBEQK+BKmmar6psmTRE5rWBxjE8pk
 WhNfKN+y4y+lD0XvpzKF1yZhXGSbyeVAUHpBKLzgKodgtDF1yXtzWvRh9g2qhuzPklF2y7KO6WD
 fXtEUdoODRiehT9Ud42CmCzjC0meE8NOLYylEjhdTS7ZBXyEt77X+gOYAkzfRNi3j0/NsUGoEgS
 Qsw6jl0VXTMlrA2d3jxh6FXtIJYyfEgm7GEHoG0yifS1k8
X-Received: by 2002:a05:7023:c9d7:20b0:1b5:b1a2:9873 with SMTP id
 a92af1059eb24-1b8eddf2ad6mr3428665c88.25.1797462782494; 
 Wed, 16 Dec 2026 15:13:02 -0800 (PST)
X-Received: by 2002:a05:7023:c9d7:20b0:1b5:b1a2:9873 with SMTP id
 a92af1059eb24-1b8eddf2ad6mr3428634c88.25.1797462781943; 
 Wed, 16 Dec 2026 15:13:01 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.13.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:13:01 -0800 (PST)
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
Subject: [PATCH v2 05/15] hw/dma/xlnx_dpdma: add a mandatory dma-axi link
 property
Date: Wed, 16 Dec 2026 16:12:22 -0700
Message-ID: <20261216231232.85017-6-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: _W0HI2Q3C1HV8E9KR21PYqhlixo_GZGH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+oAXEYQW7Yob
 KVovUvICe/1B0kS6fexm9SB5ssgM9DgdZERIGXEwUiypI9shI4l+uB6e2HdJpUtktFeIa6MSeZG
 n4keGIIDDlmZ6AMPr4yGLjciWvlT2VnfzXre0ahP6FeAx9rta0uhVQs3G3NWwJzR44MxoQyteyl
 NttZFKUUryPacHlx155BCgIUijOanriLWZ4wj0bA1N8ABM9W7Mf53vt/ShHpNHt/tFxoyjjTqpl
 H0JjJx57zsL+6Lka/ZPIuAoZn5G7VkUtLqHyYTpxEELMAiENHAZGYaBECegOGNDT0bzNE66RqRb
 eSuN7ia2pT5JyDs0Kvqdznly7MfPkpeBvILuod+tTJctcqVGIwHbi/fohkwTUwiwKjv4yir/b6G
 IlLygfvbmq0TKt7ybUoB/7nKZVhm4KjsEbpFtLtb5zqR18Lkt23H7b1R3rs+ibA0MiMUQNm7+zo
 iJ9vLPd9GCyoOQguOWA==
X-Proofpoint-GUID: _W0HI2Q3C1HV8E9KR21PYqhlixo_GZGH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9KMVp8XEux3L
 k0nJ2CQAjrXQJl2IhIKyOSo6afd6xNZ4T5z3PmnS9ak3ZpoWaKl5QCvvM7OgL86oqNTVymjvdZV
 W/caHxtO3ZnfzDhHHAUYZqCxeVKRano=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231aff cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=mSnzQNd2oeIOaqXn4z4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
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
As the device is not user creatable, make it mandatory, and set it
where it's used.

Name it "dma-axi" to make it clear this is the DMA AXI master
interface of the controller.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/arm/xlnx-zynqmp.c        |  4 ++++
 hw/dma/xlnx_dpdma.c         | 15 ++++++++++++++-
 include/hw/dma/xlnx_dpdma.h |  1 +
 3 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/hw/arm/xlnx-zynqmp.c b/hw/arm/xlnx-zynqmp.c
index 979e55e3057..0ec2e25055b 100644
--- a/hw/arm/xlnx-zynqmp.c
+++ b/hw/arm/xlnx-zynqmp.c
@@ -804,6 +804,10 @@ static void xlnx_zynqmp_realize(DeviceState *dev, Error **errp)
     sysbus_mmio_map(SYS_BUS_DEVICE(&s->dp), 0, DP_ADDR);
     sysbus_connect_irq(SYS_BUS_DEVICE(&s->dp), 0, gic_spi[DP_IRQ]);
 
+    if (!object_property_set_link(OBJECT(&s->dpdma), "dma-axi",
+                                  OBJECT(system_memory), errp)) {
+        return;
+    }
     if (!sysbus_realize(SYS_BUS_DEVICE(&s->dpdma), errp)) {
         return;
     }
diff --git a/hw/dma/xlnx_dpdma.c b/hw/dma/xlnx_dpdma.c
index 943f905f47e..0816a13c6b2 100644
--- a/hw/dma/xlnx_dpdma.c
+++ b/hw/dma/xlnx_dpdma.c
@@ -23,6 +23,8 @@
  */
 
 #include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "hw/core/qdev-properties.h"
 #include "qemu/cutils.h"
 #include "qemu/log.h"
 #include "qemu/module.h"
@@ -580,7 +582,12 @@ static void xlnx_dpdma_realize(DeviceState *dev, Error **errp)
 {
     XlnxDPDMAState *s = XLNX_DPDMA(dev);
 
-    address_space_init(&s->dma_axi_as, get_system_memory(), "xlnx-dpdma-axi");
+    if (!s->dma_axi_mr) {
+        error_setg(errp, "'dma-axi' link not set");
+        return;
+    }
+
+    address_space_init(&s->dma_axi_as, s->dma_axi_mr, "xlnx-dpdma-axi");
 }
 
 static void xlnx_dpdma_unrealize(DeviceState *dev)
@@ -608,11 +615,17 @@ static void xlnx_dpdma_reset(DeviceState *dev)
     }
 }
 
+static const Property xlnx_dpdma_properties[] = {
+    DEFINE_PROP_LINK("dma-axi", XlnxDPDMAState, dma_axi_mr, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
+};
+
 static void xlnx_dpdma_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
     dc->realize = xlnx_dpdma_realize;
+    device_class_set_props(dc, xlnx_dpdma_properties);
     dc->unrealize = xlnx_dpdma_unrealize;
     dc->vmsd = &vmstate_xlnx_dpdma;
     device_class_set_legacy_reset(dc, xlnx_dpdma_reset);
diff --git a/include/hw/dma/xlnx_dpdma.h b/include/hw/dma/xlnx_dpdma.h
index 0d506db7be2..b38d4434275 100644
--- a/include/hw/dma/xlnx_dpdma.h
+++ b/include/hw/dma/xlnx_dpdma.h
@@ -37,6 +37,7 @@ struct XlnxDPDMAState {
     /*< public >*/
     MemoryRegion iomem;
     AddressSpace dma_axi_as;
+    MemoryRegion *dma_axi_mr;
     uint32_t registers[XLNX_DPDMA_REG_ARRAY_SIZE];
     uint8_t *data[6];
     uint64_t datalen[6];
-- 
2.47.3


