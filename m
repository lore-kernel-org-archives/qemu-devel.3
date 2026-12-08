Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544E4606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nDcPrpow;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jC1KfHob
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48r-0002mo-2d; Tue, 08 Dec 2026 17:58:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48j-0002fE-6D
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:29 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48h-0000rj-9O
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:28 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Kjpse2796139
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=jC794VPDjSa
 oBfi9+/wG/y9Q/Mfn7ZpCrSW78EdUDFk=; b=nDcPrpow/lfd2HQA8PFhJJGF8jJ
 Tl0o25KnpExIv8pYJ7yMMaiSnWcBZV2rkk+ylD35unEfinqwh/ABl7vJ9Mvz0LC2
 7/g4WYtYIv/RMBBPADaPjmiEE2FfYs2rdWvwZQ5xjG9L1ELty+yuAW7+qFDyP50y
 mDBQMqZWJ1j0Lf0QplO1SC2z4selPYcas19lh6wz1V8FvBXsKyrzlAyzbYX09CgR
 l3EGkVyzCp3e/Y7QU3RYr1oohk8i+Uq+XGzwdDXFN6Nmwp4FDxHa1wN4Pe3v6kJl
 5IaJuiBFMNcUyKsOj/KihFeu4wsmVJHp2pvubWQ6k/NBekHQyP4mXuOo4uA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv0uks-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:25 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38355b03cb8so305073eec.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770705; x=1797375505; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jC794VPDjSaoBfi9+/wG/y9Q/Mfn7ZpCrSW78EdUDFk=;
 b=jC1KfHobz9xuNGK/OF91Bgl0SQIWFe2vAFJ9bWMmMmq3piX+il8Mm6XIX6oj4wEDDa
 9hj5m2B3riY6HzfZ8Uaot1xtEX5x2/Y38NOOYvs9p9nc19GXoH4BcTQRAHT/fOUmKKay
 zL9/SO+TBOJPzNpkJBn9Tzzrd4FYjcmdYVkO3rlu9JRz8Jh+XvRODat9j97NA4mbKLe/
 tjcV8N2tBpSS7pbNBEfZCRAct2XM9IQThWL8g5QwXEi+4bXaGM/HtNMXd6OYrrtjE/c/
 esUInuQtD2IUQkO+/sLcWKo/wDdWN/21xf3FOft/qtu11BSV5SteCSO81LRLwLrhrmAT
 PzOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770705; x=1797375505;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jC794VPDjSaoBfi9+/wG/y9Q/Mfn7ZpCrSW78EdUDFk=;
 b=1fb4AS4sOoUGNkdVEPgn5DjEzvVN5DDkBxgHWmdL2Iv59pru0IZlni22L/nVnxvQ2t
 Dc8s3B9eDfGX6ks89th+pEFLhFG4NECcHigchSLeYl32oTYs5n/NhHOQq77iuxd2bNjV
 1hIf/MBTjD/VXV8KAzNhqMBKSJRZVgpghdjUK3wLQRY7eNYqfzdPu0iH8tJ4dI8Vp7lN
 QC6cMT1+rj5pnTNlWDFNDiX8jyvs876NjzHdTUKGyQEqsBR16Ic8Og+WXkQ4pQGnm2ul
 g7V58VdU2w80ZO5zfZAyJUfaTuxHqV2mCz0WChBOutq3tRA9Y9P80WByQWoq71jMx+EM
 MxPQ==
X-Gm-Message-State: AB4q+uGWD20lqoCYqiXdDIg6t5N4FM2SomTkgI/iyNbX0K5I83bag05t
 I9Pes2zAdorwTNAUoZpuCGmYXYOVjtdW6I+s7QM+JMZuGUptTSRSPTL3jNPEFZGrhGUYUjOQKfl
 oaXcSHxqyI2k6h/kPmfK8+CFUKNAgdNwECEQqWsNW4um/DVoMJ6bQOkZtlckEKNf42g==
X-Gm-Gg: AZFdTZdnUQdgMhkZxfSEabw9xtNr7FzU+cpL/uSnU5l3dykEAVgDgblRyq0kfFNN6wX
 NldxgGDuxsuIOWbL0yumIDvINdgdC6K+NbtMwuQ9K5ok1E3imf38fOvcaQxHwJcFcWrdJj9kNC7
 4k4musXWOIbSPI8h3A3EsZ+MWM7dtL5zAiRJdTQ3hZr/ynd1d8CfPtMgpgQpcSB0e83L5SyY8Cr
 rOJY5GjvXapSGovP1rqRsXmnTnnon6OSvcJLHMNtRRSpytcOr8PQ5nXd3isPEWwsxMvKD1PWKeO
 pIH3wbQFzAzQssRtkHlsom3zx0vl+2G3m1s9iY+6Qpev0Ku0mhJaPLpuT08Bp5M1HShtpdrv0Mg
 OEABhNsQSjJ8FbjEedcSA0p+qYW3K3nOZYNSmgN3sEZIKFWfWsST0nn1/emeI7kthUupKWtpNvB
 W8Gw9EFUbyAfh+vx/bxFW7XhCoN2Y7tYRaRA==
X-Received: by 2002:a05:7301:4b0a:b0:386:c724:cc68 with SMTP id
 5a478bee46e88-389bc22a6c3mr823000eec.2.1796770704909; 
 Tue, 08 Dec 2026 14:58:24 -0800 (PST)
X-Received: by 2002:a05:7301:4b0a:b0:386:c724:cc68 with SMTP id
 5a478bee46e88-389bc22a6c3mr822978eec.2.1796770704429; 
 Tue, 08 Dec 2026 14:58:24 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:23 -0800 (PST)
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
Subject: [PATCH 14/15] hw/dma/rc4030: add a mandatory memory link property
Date: Tue,  8 Dec 2026 15:58:00 -0700
Message-ID: <20261208225801.1458801-15-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: bZKtYNJnw07wmbkKS03nM_RZ2TB91PKW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX+0t5xfN8SVB3
 dIttwDg6LaAFE61QqyYWlrvtmmvlkExVzrqoD/dtHqZXtJ+HPqw6sGNcq74PcaGlSxxJSq8KXQG
 YgEi1ShCZkNlA/obumJE+U2EsoA65+pZ66taUg6RK+/ZfMh+Y9rNRtb0D8e1mscZYkNoKnfyeji
 QYPEsPWXoOs3hLA95Kj7MIDFSzLM+JqujP1MtgIyUFaA2ciP3m0VUBrxdEkuzaxzWm6H+vPPBT1
 muo2j0oyhYTFThywvWivsJqHACRYn00dOAdkxho9BGjrSVifwkJIP403CdK2t/nyDhmEz/ZTERr
 z351/RmEJLIkfAEfPfDngh2pt2i03kTRnlaemPFySJjW+m6TEiEQFVKisQtJTE97TRzZJGKR9Ps
 jDO0frRlkcB5rDnFmVDVVvjoiNH1iZ3hp4SO8tF7sLIb0/u6LaakXfudASxW3BakJUbW61iq5dl
 FpydDjKybkt4PoO7kjA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b188b91 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=5dMm3ErkS-hTmHg2nPoA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: bZKtYNJnw07wmbkKS03nM_RZ2TB91PKW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXxntIUGR+Hadl
 4BjJ5OpWNeI06IDfr12hF+5qvWc0w5mSrtBqXy7PZcb1Tzpnmf5BNrRP4SD44VPDyKO4h4Gn2BS
 m4SlmuB/iktayvB5RWLbA0Jt6ef3oY4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080084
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

Instead of accessing system memory, add a link property for it. As the
device is not user creatable, make it mandatory, and set it where it's
used.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/rc4030.c        | 21 ++++++++++++++++++---
 hw/mips/jazz.c         |  2 +-
 include/hw/mips/mips.h |  3 ++-
 3 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
index c951b569ea7..e67d3c92c51 100644
--- a/hw/dma/rc4030.c
+++ b/hw/dma/rc4030.c
@@ -23,6 +23,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "hw/core/qdev-properties.h"
 #include "qemu/units.h"
 #include "hw/core/irq.h"
 #include "hw/mips/mips.h"
@@ -33,7 +34,6 @@
 #include "qemu/timer.h"
 #include "qemu/log.h"
 #include "qemu/module.h"
-#include "system/address-spaces.h"
 #include "trace.h"
 #include "qom/object.h"
 
@@ -100,6 +100,7 @@ struct rc4030State {
     IOMMUMemoryRegion dma_mr;
     AddressSpace dma_as;
     AddressSpace sysmem_as;
+    MemoryRegion *memory;
 
     MemoryRegion iomem_chipset;
     MemoryRegion iomem_jazzio;
@@ -680,6 +681,11 @@ static void rc4030_realize(DeviceState *dev, Error **errp)
     rc4030State *s = RC4030(dev);
     Object *o = OBJECT(dev);
 
+    if (!s->memory) {
+        error_setg(errp, "'memory' link not set");
+        return;
+    }
+
     s->periodic_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL,
                                      rc4030_periodic_timer, s);
 
@@ -692,7 +698,7 @@ static void rc4030_realize(DeviceState *dev, Error **errp)
                              TYPE_RC4030_IOMMU_MEMORY_REGION,
                              o, "rc4030.dma", 4 * GiB);
     address_space_init(&s->dma_as, MEMORY_REGION(&s->dma_mr), "rc4030-dma");
-    address_space_init(&s->sysmem_as, get_system_memory(), "rc4030-sysmem");
+    address_space_init(&s->sysmem_as, s->memory, "rc4030-sysmem");
 }
 
 static void rc4030_unrealize(DeviceState *dev)
@@ -706,11 +712,17 @@ static void rc4030_unrealize(DeviceState *dev)
     object_unparent(OBJECT(&s->dma_mr));
 }
 
+static const Property rc4030_properties[] = {
+    DEFINE_PROP_LINK("memory", rc4030State, memory, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
+};
+
 static void rc4030_class_init(ObjectClass *klass, const void *class_data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
 
     dc->realize = rc4030_realize;
+    device_class_set_props(dc, rc4030_properties);
     dc->unrealize = rc4030_unrealize;
     device_class_set_legacy_reset(dc, rc4030_reset);
     dc->vmsd = &vmstate_rc4030;
@@ -746,11 +758,14 @@ static void rc4030_register_types(void)
 
 type_init(rc4030_register_types)
 
-DeviceState *rc4030_init(Rc4030DMA **dmas, IOMMUMemoryRegion **dma_mr)
+DeviceState *rc4030_init(MemoryRegion *memory, Rc4030DMA **dmas,
+                         IOMMUMemoryRegion **dma_mr)
 {
     DeviceState *dev;
 
     dev = qdev_new(TYPE_RC4030);
+    object_property_set_link(OBJECT(dev), "memory", OBJECT(memory),
+                             &error_abort);
     sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
 
     *dmas = rc4030_allocate_dmas(dev, 4);
diff --git a/hw/mips/jazz.c b/hw/mips/jazz.c
index 5993bec4fcf..23d95bc0246 100644
--- a/hw/mips/jazz.c
+++ b/hw/mips/jazz.c
@@ -261,7 +261,7 @@ static void mips_jazz_init(MachineState *machine,
     cpu_mips_clock_init(cpu);
 
     /* Chipset */
-    rc4030 = rc4030_init(&dmas, &rc4030_dma_mr);
+    rc4030 = rc4030_init(address_space, &dmas, &rc4030_dma_mr);
     sysbus = SYS_BUS_DEVICE(rc4030);
     sysbus_connect_irq(sysbus, 0, env->irq[6]);
     sysbus_connect_irq(sysbus, 1, env->irq[3]);
diff --git a/include/hw/mips/mips.h b/include/hw/mips/mips.h
index 64bf7c3d172..e13128b0d31 100644
--- a/include/hw/mips/mips.h
+++ b/include/hw/mips/mips.h
@@ -17,6 +17,7 @@ typedef struct rc4030DMAState *Rc4030DMA;
 void rc4030_dma_read(void *dma, uint8_t *buf, int len);
 void rc4030_dma_write(void *dma, uint8_t *buf, int len);
 
-DeviceState *rc4030_init(Rc4030DMA **dmas, IOMMUMemoryRegion **dma_mr);
+DeviceState *rc4030_init(MemoryRegion *memory, Rc4030DMA **dmas,
+                         IOMMUMemoryRegion **dma_mr);
 
 #endif
-- 
2.47.3


