Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FDD606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hg4bqBau;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5ib+nGt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBU-0006aB-8w; Wed, 16 Dec 2026 18:13:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBR-0006YP-VW
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:18 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBP-0003gU-Tv
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:17 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6dba325204
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mGytknig2Q3ODyNJjUysq6XBzjPQpI1/K/AdoSsY3UM=; b=hg4bqBauHDEGw2Nn
 S0iqUMBL7RaxdIxbXo5+2tuirkLT2Ns0WYcHw9wC5MB0rV1KvyHb/O/NDhvBGvga
 aBhO45kHb9/YnrvSpzy0hpE1c7MQnuaa1jtRPQsoSkGd6r+X4vVh5lHirj3A2SHM
 0gdwzIkfMHow9Bt9FSCZLaX5oZJeVQoN75+fTIzQQEdlQ5R6PsCPQ1bWs3aO7NwU
 O3vh4FdAJdIMCrYKkJ8/QfU3qrPwSiwFti+qvosnoAkYp7tmoZcQmHo9B8AJbbUX
 +v7KOVT6VUrNqboQF1EHoQVShDDnJwU9typp23zmSCU1RixPsn6RTO6H+0X1dB/X
 SL3/ug==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abmng-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:14 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386a0f79047so81837eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462794; x=1798067594; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mGytknig2Q3ODyNJjUysq6XBzjPQpI1/K/AdoSsY3UM=;
 b=g5ib+nGtEvX6tpuLus26JltTqoXnIzTmQlfcnMdJlPVHbXwuiyozh7iO6FkcLLhxSG
 lMqqC/Te48Widl6rfsiHBJN1R6SrL6Tk4pFdGRAp3105wj0O21G1xLn0iJhuQT6OGNDS
 Pf2WLEn0hOGJrDG1MxH3NgAFLN70fWZnvkIKbGhxFgUYQex5EME19vTI24kjol9LqPEz
 0oU6iiGm0f976LnrIEBotyZxhWR4st8/4XuTIWSlDnUXLECAsaqU8GcSFkDop/xGUpeq
 kc2MjQWOn2wU3pwfb5mjgzFplcDO0S1z0fb6tQm2EdQADabWbdlQs7QGAuN7Ek5p3ryt
 HJCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462794; x=1798067594;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mGytknig2Q3ODyNJjUysq6XBzjPQpI1/K/AdoSsY3UM=;
 b=xOXWqAjYJ9LSsSo2XGPBbsZSP6sFNR89Ap/TlCb4WO9L/JQv32oVoxN6Hhk0Wq9f8c
 Rjj4Dj+qkvOTWpi/z2VcRdp2QuXpYOW9Za/42x7iUTuKrQSdiFdUBXpm7I/8xCxYxpXf
 G6o4UbJhsHeM2gMdQCcWZJDRpsYCZNS8/NJ4wr7uImKFj3K7Wflfr9F+EgbCqfOnJtFQ
 oNQklQK72DcGqZOPoB9ORf9hIMv9cadcMByiawdi2IdR9Bab2RX4NxzNG46G0HAqds29
 RqhwIq7+Y5e7Y5fwmd2lqKTP3ElQ3EVkBhaE2QM4HK/crYEEM+JvQTtd1zsIWnyG7Op0
 86BQ==
X-Gm-Message-State: AB4q+uFYm2/9wICb8E7CjQ99A+vozQRFGah4BVAhfDJhmwzsfC3Y1Ouh
 w3MdF7S82oETg9MLrWXrO9CejNMZExoiUdDB5DhBhXxns2hsRr9krUXxoup4ggdp8sJxj0/ypiP
 KcPVHEQNXMzb6NLtrmVn74PUvEFhNMvnvHb/y5Vv6PF48RrsDp5S/jaDiu0rI2aoNkg==
X-Gm-Gg: AZFdTZd0y41bVdGWcHW9EYO5l0IWi95m/0EdczvM4KNUk9rrSyZky4gLWRD5OsPMTlf
 DWJfu52eX4BrnjOXGEfsjC7JKeFLf5GKjUJNErNq7Z/NO6/J1E2L1t9g+2HXFJbVbNQEKvixt8z
 Ec2lNktEvMb0RdFt8RQ08jKLmlaYMyBC9p678i0wdqqgp81+dNiR78Rv8Ogib45CzwvTrer0dYh
 wPGgBBvWTaPkIxRDNDKfT5NROFtnLOmIu/y78qPvIaV3XBim5pUO2yhye1fud+RqSdvssrQmWFD
 u25JD9XsmmgfZJi82LolhSGa+rDVBO2XPA6BToNY7Z3cWkFqV3is2EvlWV4bNtUChNfG4Pml3kU
 RWs9MsR7yd7AIVg9hssCLDWwEH8L1xAH5XU5/rWY/h8Is6RadSF2iNgNlfSuN5Fnrg89Am87LmL
 4XscDuXDSbiX3dfEt3kx9G1CdgWsf01yBdkykuUTyx3nq4
X-Received: by 2002:a05:701a:cb90:20b0:1bb:8e57:ef20 with SMTP id
 a92af1059eb24-1bb8e57f24cmr400517c88.25.1797462793544; 
 Wed, 16 Dec 2026 15:13:13 -0800 (PST)
X-Received: by 2002:a05:701a:cb90:20b0:1bb:8e57:ef20 with SMTP id
 a92af1059eb24-1bb8e57f24cmr400484c88.25.1797462792921; 
 Wed, 16 Dec 2026 15:13:12 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.13.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:13:12 -0800 (PST)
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
Subject: [PATCH v2 14/15] hw/dma/rc4030: add a mandatory memory link property
Date: Wed, 16 Dec 2026 16:12:31 -0700
Message-ID: <20261216231232.85017-15-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231b0a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=yJoL9fLtwINObxsTzCAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: obzw5ZHUbzTwuh8XpGF4Jf0zNmc5SGpw
X-Proofpoint-GUID: obzw5ZHUbzTwuh8XpGF4Jf0zNmc5SGpw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXwjLVJwJRNTdh
 TFRIrzpiQiva6tCK6bwMWDdGvguxrjqDsyAwINvEY3txcG3Do/AChgJ93fsOgb8xcjfDtoMfwP2
 3InyRd2OG5lrzHS5snu0/sPJe+P9M8s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX66AZ138ekX8g
 OIISN0Ia3EdDFGEm9A7hfA+8dA83DxUiceVElibcoDlpll/8elKlmflGRBYb6iUJSESawSrpDbU
 g/QeNhk/xRL515QZ4IE7A4xkLyXaqpmjqb/vDSdjGH59XLKdvcgYimcZp8JrYtxLs5OxDiqMBCG
 sCfAMK/1OeJGCMCGtJ2fXTI0+DXYL5eQb/pTa5AHo/YtUpRGXQqZ3K5vWHAREuBuk9FvsQpFD8O
 hbehuZklOjglgnRIWg6phlutSzbXb1BtNSGIndUTI3kBL/6e5LNdt47QCWhfqrBDPRabAra4esp
 J+mIgPjKF+c0in4uMFaMR8xa5m2WsSMOeQ+1t+XZcTWtUB99rc/t3TNvdB5FKVuLgysPa1IpJ7t
 yzkdazJ2Vp4Hl4rbDqKUoyu07Z4g6P40f/TWmDbg/22W40zMGtm8vpL30PUz6e0wJMFJogmMx8q
 FZCcSJr1GQaCHzVl9OQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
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

Instead of accessing system memory, add a link property for it. As the
device is not user creatable, make it mandatory, and set it where it's
used.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/rc4030.c        | 21 ++++++++++++++++++---
 hw/mips/jazz.c         |  2 +-
 include/hw/mips/mips.h |  3 ++-
 3 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
index a82a269e33b..e473cc31c03 100644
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
     AddressSpace physmem_as;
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
-    address_space_init(&s->physmem_as, get_system_memory(), "rc4030-sysmem");
+    address_space_init(&s->physmem_as, s->memory, "rc4030-sysmem");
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
 
-DeviceState *rc4030_init(Rc4030Dma **dmas, IOMMUMemoryRegion **dma_mr)
+DeviceState *rc4030_init(MemoryRegion *memory, Rc4030Dma **dmas,
+                         IOMMUMemoryRegion **dma_mr)
 {
     DeviceState *dev;
 
     dev = qdev_new(TYPE_RC4030);
+    object_property_set_link(OBJECT(dev), "memory", OBJECT(memory),
+                             &error_abort);
     sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
 
     *dmas = rc4030_allocate_dmas(dev, 4);
diff --git a/hw/mips/jazz.c b/hw/mips/jazz.c
index bde5865875c..4a6ed3d3ea6 100644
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
index 6b6ad8fb9b0..48303197c69 100644
--- a/include/hw/mips/mips.h
+++ b/include/hw/mips/mips.h
@@ -17,6 +17,7 @@ typedef struct rc4030DMAState *Rc4030Dma;
 void rc4030_dma_read(void *dma, uint8_t *buf, int len);
 void rc4030_dma_write(void *dma, uint8_t *buf, int len);
 
-DeviceState *rc4030_init(Rc4030Dma **dmas, IOMMUMemoryRegion **dma_mr);
+DeviceState *rc4030_init(MemoryRegion *memory, Rc4030Dma **dmas,
+                         IOMMUMemoryRegion **dma_mr);
 
 #endif
-- 
2.47.3


