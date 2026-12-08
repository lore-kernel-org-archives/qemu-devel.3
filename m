Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB95D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ftHGrxgt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=js/u6Bv6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48a-0002dS-1e; Tue, 08 Dec 2026 17:58:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48Y-0002d2-A1
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:18 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48W-0000pn-Np
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:18 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KkK1T1262904
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=jUL6lDUYvfP
 Ks8nev1glnvKL4m+ORmtoFq1NWzfXu44=; b=ftHGrxgtDqjzuCiB6yPJtOoKfe9
 BDCMJTENkTIF0UCFGW+K82lgHaYBSYvu6zWRs5+S3+ADCzU/2uwW+c8Lb1fkLWF7
 MjYs8eOYFXz4mt3+YX0YEMdbVbJe866r3CA2NGX4sh7BYoMqjFpkTkVvLAd7p5se
 PCY7n0PN4cES9ALOcB4AFyZSGMmXbJQLbuuUrJgMFa2QMbeDC6cD99Ms0v45owf4
 vymM9ziTgmcgNZym0nSiD/EhV0QYUNW8u2p24cPJSUmvLZfnYmSFnnwI182vIj0H
 Lxb0G9HVrrFEy0D4WXNo1/6TjPOkIoYLS3RpSQaRsql7bz3zHJwGbjOsdog==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekava65k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:15 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-383ec96a7deso574483eec.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770695; x=1797375495; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jUL6lDUYvfPKs8nev1glnvKL4m+ORmtoFq1NWzfXu44=;
 b=js/u6Bv6lTi5Y2eME1c944glO79ra8NSfhnvawRoputxsxpwS83nc4lnaCDuwdMuE1
 blD36EvCJv4AusCUaFl/FwVuYn1KNkG4DvJVDb5q1W3SWNqZMInjx/7DN+xq4qRgoSrW
 XwRXIHASCRORZzsDQ7zndf6A672YPTJP1X5+BA+7LRNu1xoHQ7vNc/FyLKxVMl2L5Hms
 uovvCqfFjN/6jZAT9G7jfZET3BMgD+j3GHmgQhbdS5zd7VQl2yJE1ijejnZe2dA1fdvk
 S20BC//vv8vtqJi8HckiOv/vWrSeyU0eQIgrb+rzZ4E4OR3YmSz5uQuJp12+UovwuyBM
 A7rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770695; x=1797375495;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jUL6lDUYvfPKs8nev1glnvKL4m+ORmtoFq1NWzfXu44=;
 b=mBJkTNr6kg06Wqf5f30oDJh6H/y3p2mJeumOZlw0xPBfvsDr8HtCKJEekNrw1tiFjY
 A2HsXYSfCEJx9DJsPpEqkpTH2RNApXOIB93Wf5/01o3yXVeVZsAlKe/WY9odKfrByhjN
 toeWtp52lH+5DhZZy8xJGvOHAgy2Zxuhf5TgwEHbgobpbomgZYkHgmCx0VbCiLtPBFKG
 yX+suyxSG5lLHVmDNcHlT48y4D4PbBVYdTV02KC5rFK67K6sM8vre9hHwmv2iH7zGuWK
 QLN2a2o3cSs0OT0YGbr7MCJ/+f73RxPSYExwH2xb6bxlaMxnJmd2jcAGgua84N7MwWUU
 qmSA==
X-Gm-Message-State: APuU4Z/IDnuvQK5MZdeziPQCh2itA0WEQ1Ds4lXfgCbDPqKSwOq5sgA7
 IGBQxmO8CXAbz6HG3kCzmLnkhw8zz0iyl5dF9Av3aRr2q6JVZsyUbO2znRg5fAjL9g7Uvtm6htI
 ItqTtPGKQj+W7kKwEPu3mNrvc5dXJm/JQ3W1vt00cT9lz0NSrRwaYSFg5KYZWea4FhQ==
X-Gm-Gg: AZFdTZc0qzYFp7u+eWYCvBkY+pexfB7pcETjMPOI+uWjiVJsB5mHL1soE4YypuZP3KH
 ShEGl1KaRNo1KBPD75db/ogRgDTHQfnpwW0gHdy95LOrW3mCY8yLGmOFptXezMNTETvn+uWbIX3
 4qGWNdnH7N83oKcDgg16BDQC66wNRt9mWTQikWOJdIAZSrlFZU/E4NWjKWuJcGgxixNxl28GTZr
 OpV2pFLhsHNtMXjricd5UGRAF2WZQ89MBJRUyt02kYQ80xklDN1uIZ+Tx53uK0lk+zyhO/gN29u
 BxohklNhSxcG9atrOPhX+EssBoi+yLSf/AdWQJg8x8uXUjFckNoxEvyvK4ny/lXGu5jZ+YCbmgL
 552N3jSvHMeRyo3+j2D44crB5uzVOYsXyhr8Kh4IpOC7e0kdVOxZ3XPLmkt/keTUaIWOeNqMnAy
 CGTsjSanvPG/7xzFCy/6NE7LMtGt6v7UZXqg==
X-Received: by 2002:a05:693c:41ce:10b0:376:19bd:2af9 with SMTP id
 5a478bee46e88-389bc2295b1mr930486eec.5.1796770694525; 
 Tue, 08 Dec 2026 14:58:14 -0800 (PST)
X-Received: by 2002:a05:693c:41ce:10b0:376:19bd:2af9 with SMTP id
 5a478bee46e88-389bc2295b1mr930465eec.5.1796770693943; 
 Tue, 08 Dec 2026 14:58:13 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:13 -0800 (PST)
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
Subject: [PATCH 05/15] hw/dma/xlnx_dpdma: add a mandatory dma link property
Date: Tue,  8 Dec 2026 15:57:51 -0700
Message-ID: <20261208225801.1458801-6-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXx1aPJDQvD/Uc
 oAPVBNLQFV1DdgG8akh+/FIn1JFsQ1vydU+wOD/BUHf+qS4y/7PyKE/c1aXJ6tNLQolPoWjXrEl
 WSf/fEg5V0FYWfj226UGhtfQiXzeUMTWTG8FEiAJoMyN36y+wdkMFTqrC/zWlnwtu+93ccxzz0/
 EthwO+y2Nfh5oa2Z08SjUbF1TLkhPjEPbMPv6hmINc4xWLfTIAnP1G/zRSIxQ31xRNEi7X4TWK3
 i+tK0g2tZbeWS6NqeMCppTC66xECk/RkA0gq4+dWNj2unNP8PjLvDy/v3ZO05dQS5PR5WIEHs3A
 pL312VVslNNDNRz9g7AZtOlhRBTwYtaBLAiRE+NLTulqB3YAKefBF73eEBBc4Uyc/cBViRrkhW1
 g6hoAmWNrKbKY524VTaUE6VK7DfgLB6+ttUVaB371g6ALOfLBwrLvOBUuRHP6cY/7c3tu7s77Qi
 Z4hiQIb6d68ULM9H6aA==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b188b87 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=-jxszAfaRmZ-XfTgczwA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: Ia9vEE3BwjXoJUiyF8bE-X3iaD5EdEEY
X-Proofpoint-ORIG-GUID: Ia9vEE3BwjXoJUiyF8bE-X3iaD5EdEEY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX12/zmc+liLKH
 Hs8UjUPno3Jd5+L4TrZl4mGY5mPdbqnvrSoeWk8zkJSWWG9pmdU2eb4Vp92/4BMIpHKopNSVtZ2
 4x/UAIU93EF3MugBBcRKJID54eJUJZM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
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
As the device is not user creatable, make it mandatory, and set it
where it's used.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/arm/xlnx-zynqmp.c        |  2 ++
 hw/dma/xlnx_dpdma.c         | 15 ++++++++++++++-
 include/hw/dma/xlnx_dpdma.h |  1 +
 3 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/hw/arm/xlnx-zynqmp.c b/hw/arm/xlnx-zynqmp.c
index 979e55e3057..aa8349de26f 100644
--- a/hw/arm/xlnx-zynqmp.c
+++ b/hw/arm/xlnx-zynqmp.c
@@ -804,6 +804,8 @@ static void xlnx_zynqmp_realize(DeviceState *dev, Error **errp)
     sysbus_mmio_map(SYS_BUS_DEVICE(&s->dp), 0, DP_ADDR);
     sysbus_connect_irq(SYS_BUS_DEVICE(&s->dp), 0, gic_spi[DP_IRQ]);
 
+    object_property_set_link(OBJECT(&s->dpdma), "dma", OBJECT(system_memory),
+                             &error_abort);
     if (!sysbus_realize(SYS_BUS_DEVICE(&s->dpdma), errp)) {
         return;
     }
diff --git a/hw/dma/xlnx_dpdma.c b/hw/dma/xlnx_dpdma.c
index b024de6bd31..cc09800f47a 100644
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
 
-    address_space_init(&s->dma_as, get_system_memory(), "xlnx-dpdma");
+    if (!s->dma_mr) {
+        error_setg(errp, "'dma' link not set");
+        return;
+    }
+
+    address_space_init(&s->dma_as, s->dma_mr, "xlnx-dpdma");
 }
 
 static void xlnx_dpdma_unrealize(DeviceState *dev)
@@ -608,11 +615,17 @@ static void xlnx_dpdma_reset(DeviceState *dev)
     }
 }
 
+static const Property xlnx_dpdma_properties[] = {
+    DEFINE_PROP_LINK("dma", XlnxDPDMAState, dma_mr, TYPE_MEMORY_REGION,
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
index b9027b2a4c7..3a3bb412158 100644
--- a/include/hw/dma/xlnx_dpdma.h
+++ b/include/hw/dma/xlnx_dpdma.h
@@ -37,6 +37,7 @@ struct XlnxDPDMAState {
     /*< public >*/
     MemoryRegion iomem;
     AddressSpace dma_as;
+    MemoryRegion *dma_mr;
     uint32_t registers[XLNX_DPDMA_REG_ARRAY_SIZE];
     uint8_t *data[6];
     uint64_t datalen[6];
-- 
2.47.3


