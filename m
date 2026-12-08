Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50764606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=avFL23dA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0epHJ2o
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48p-0002kN-6L; Tue, 08 Dec 2026 17:58:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48d-0002eD-QT
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:24 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48b-0000qU-JF
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:23 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Kk8nE3770004
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=GNUbItNf9Ub
 JYQ+FooHiq9OmL57LG2JYbHNkSXtF8as=; b=avFL23dA988gfVDFMp0MJThYvSM
 GA3I/OJiyD+Nybwz3U3xFDwpCkXccI72RidZ4x5vnh84dge6i9RKMNKJfJgztecW
 A6h0TvDEN3E7HXd2En9WZ7os7DCgR7sV1LN50W5jKrMFZL7KMrJbPoFeGu+s8kRc
 AcdUmA9koLR5UlRrakrlQfIO/mhyjw3nLsns/ZxhfgTfc2EHzSdBOxSFCsjG9vSO
 SmuO3VgmlXAnHlDhrm2ypnGJ6wvOISwquubJ8Wx6PKyKaDqtidorZ9/2n6d1Bt4f
 +LOdwItaOW17X1UACeS+kmpoJN8eazeARLB6kOzRLStMW8bbd7ibj1rhVLQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres8kg0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:20 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-387568f8f14so385965eec.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770699; x=1797375499; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GNUbItNf9UbJYQ+FooHiq9OmL57LG2JYbHNkSXtF8as=;
 b=I0epHJ2o2oJ50EaxqLcq+sjcp3UC4zW5dPAWht6UG78sgKToRi6N4KCo+jggeb1z3w
 Ya0ilWee2+HbpM3s1WEv6bLBTEhJIehQjUxBV/pPtPtdJMU4Rpfgnm3e72q2qNz4jS47
 W0/xtAyMrauVqnjtkJvdyS5lZGarA4HjTMRfflS9d4NXaOLSOqFm3sLAY+yWKbf0E8oq
 g9E3dHh6uZUayE0yFpbXjBmNCqhKMwsXxnlswPJEEf+6Lcg0pbu+JwDdiQ7p7uhZiy/c
 AQL8vE248LOSRit6kdye1wuhBDVbEmwYhiZjb5I01JVV+zWMNjTfygIRSsQLYLmLqVs1
 6rXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770699; x=1797375499;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GNUbItNf9UbJYQ+FooHiq9OmL57LG2JYbHNkSXtF8as=;
 b=gZjhJutP2S6AUAxCtYZEwiT56vKBe5K5KgYoOgI+d6+ZpxtJatc8jVy0Qi5P3ict07
 MjUz7Zqt1C7zccXUZgeGU9J41kEsAfzd7InjYVK+TfASvQhCEtP09vwHL8Ygj6o2A0AZ
 LeU67iwzTE8tx66hObdfPbrLHNM3hPt4ok42PP4t4sZUra2MHrJsrCHmkX46JMXULPAz
 sW/eKe5FSMWWVV9JMfjaixaNbVubX6GLS2EB8isn/aDnTYZnVQ0rlBkc8DdzWJbJ/qTN
 0Lw3koSO3ukeIZbBIhHTFwZ9xCMGJHFz58UmashlY/AV7CQuGOAAtex0v/hnAQD3KJgG
 EMGg==
X-Gm-Message-State: AB4q+uFSvCJrQXdjEm+6vaJnFWVQ4/z5M1Ca/4tSd7Cxnh3lbv0KNI58
 Ecy1qVvgV+VUr+EOz+9y+N0x6QAVh1hNhvaRoVsDQ2aFTdHcucyRxYZZ+SiWKs71QAyb3wQC8h1
 ALF6LCOzraFH1ujB/JnmpJdVT6HBW2zA5ZDAkAyCEC5BAv4ZFI6vnmppmyp8swcVwhA==
X-Gm-Gg: AZFdTZdIWUw28vS1xenFRbw/0tZIyGJk33Rvd9xguAgVPVqp1M0gRlp/wUOhFv1rbIh
 vgknfbgD+fJmkuaFUcPLAf1ptIwui2SKGGxI9io1UIiIcNXqzBPS4gKjesR9uUUPTU22xzW82b1
 ZdagCTLR9p3z4P8wseS+ZlUd0EZN0dp+aQLZ5E2YDipnDOZpFcTzQSXHq/D6ct1WhbxjXz+/BFW
 iA4VxLB1Jayjdly9S0zwlT/dRjTy/rLASlGhvsP4U6iKC8bLoRslR7fFqt2TSZ/aAcfBjpHP1dW
 rgPA1prWf59nJtmCV/dg2aPL8IdwxWvKdB/mEdc9pH+RY52zcRngDJg9m6QGagwt5DtcRx/PTeG
 jkXBiNwMjDT/FkaDoaLLsYLQf6ItXWnkI0MoxSy7A+gnKAA7UJqX283YHHsqw/p6ioBS85gMRrY
 cTYIegOJRVTi6+qaXdeLNOQc3elUp5pEpAEg==
X-Received: by 2002:a05:693c:2a0a:b0:387:1743:6bb7 with SMTP id
 5a478bee46e88-389bc40a3bamr867777eec.41.1796770699207; 
 Tue, 08 Dec 2026 14:58:19 -0800 (PST)
X-Received: by 2002:a05:693c:2a0a:b0:387:1743:6bb7 with SMTP id
 5a478bee46e88-389bc40a3bamr867748eec.41.1796770698578; 
 Tue, 08 Dec 2026 14:58:18 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:18 -0800 (PST)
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
Subject: [PATCH 09/15] hw/dma/i8257: add a mandatory dma link property
Date: Tue,  8 Dec 2026 15:57:55 -0700
Message-ID: <20261208225801.1458801-10-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX+XBMAxs14l+2
 QYVy5sFcg1fzBwiRgC58XCT20y4gNPFwyBb7uBl8I1nVC1A71GgTfGOw6WQAjJW3jGccIhG8tdd
 ARWUrkVqAp/jOqeW0Pun65+uEaxEk0o=
X-Proofpoint-ORIG-GUID: AFxjX0X1U1_h0MK7H7oZXIhLyx2dsDds
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b188b8c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=SgRYSTeYWKrf-uc8vY8A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX2e5wtRVzaZyI
 7V3zrFSeDDsgh23UB1rwSNDUtCkFrpOzwBHs7w1R2YqndmF8jbsGZuIuCOI2LolcDfsNkrqeh9k
 JMtkBcgqZpeyLEjZiWN7WBrQyv4DmOfvR6j5psTcNqhQq4mQWi60HKjx4Y4toVcCY8kzR5kzV8k
 w3w5DT133KuobIsD0OoyGZf+Ga6McKvnftt/FXE7AqJAU/sead3Fo0tQtqI2JneVOTKLPU0KPTk
 sCIEj3flXdZcoDFrL/bIx+o/XkZU3Kau9ndjR4tQe+4T+9npDHKXnSVPehZxnxVM6CETbYojhRV
 xiESxMw/GwXQlqzQGR8Fn+OKAaaPBSbgfZIkmHdc8gHa2MW1z6kZ7hIjQfsrEV8Tr/P7umMXllJ
 fR8mbwuKzcNLMqKS5005XLvZKietIrw7ZShJPZ6tcBpOvIKWsoLDxMRFgixAyqBPqRUk68bMdCn
 cCOhXpFyqWqAPIGz4Ew==
X-Proofpoint-GUID: AFxjX0X1U1_h0MK7H7oZXIhLyx2dsDds
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

Instead of accessing system memory, add a link property for it.
As the device is not user creatable, make it mandatory, and set it where
it's used.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/i82374.c        |  3 ++-
 hw/dma/i8257.c         | 15 ++++++++++++---
 hw/i386/isapc.c        |  2 +-
 hw/isa/lpc_ich9.c      |  2 +-
 hw/isa/piix.c          |  3 ++-
 hw/isa/vt82c686.c      |  3 ++-
 hw/mips/jazz.c         |  2 +-
 include/hw/dma/i8257.h |  4 +++-
 8 files changed, 24 insertions(+), 10 deletions(-)

diff --git a/hw/dma/i82374.c b/hw/dma/i82374.c
index c909cf46401..b6e8fd7fcd8 100644
--- a/hw/dma/i82374.c
+++ b/hw/dma/i82374.c
@@ -23,6 +23,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "system/address-spaces.h"
 #include "qapi/error.h"
 #include "qemu/module.h"
 #include "hw/isa/isa.h"
@@ -129,7 +130,7 @@ static void i82374_realize(DeviceState *dev, Error **errp)
         error_setg(errp, "DMA already initialized on ISA bus");
         return;
     }
-    i8257_dma_init(OBJECT(dev), isa_bus, true);
+    i8257_dma_init(OBJECT(dev), isa_bus, get_system_memory(), true);
 
     portio_list_init(&s->port_list, OBJECT(s), i82374_portio_list, s,
                      "i82374");
diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index 762fe2632d6..2ad7bcea8b5 100644
--- a/hw/dma/i8257.c
+++ b/hw/dma/i8257.c
@@ -28,7 +28,6 @@
 #include "migration/vmstate.h"
 #include "hw/dma/i8257.h"
 #include "exec/cpu-common.h"
-#include "system/address-spaces.h"
 #include "qapi/error.h"
 #include "qemu/main-loop.h"
 #include "qemu/module.h"
@@ -585,6 +584,11 @@ static void i8257_realize(DeviceState *dev, Error **errp)
     I8257State *d = I8257(dev);
     int i;
 
+    if (!d->dma_mr) {
+        error_setg(errp, "'dma' link not set");
+        return;
+    }
+
     memory_region_init_io(&d->channel_io, OBJECT(dev), &channel_io_ops, d,
                           "dma-chan", 8 << d->dshift);
     memory_region_add_subregion(isa_address_space_io(isa),
@@ -609,7 +613,7 @@ static void i8257_realize(DeviceState *dev, Error **errp)
     }
 
     d->dma_bh = qemu_bh_new(i8257_dma_run, d);
-    address_space_init(&d->dma_as, get_system_memory(), "i8257");
+    address_space_init(&d->dma_as, d->dma_mr, "i8257");
 }
 
 static void i8257_unrealize(DeviceState *dev)
@@ -624,6 +628,8 @@ static const Property i8257_properties[] = {
     DEFINE_PROP_INT32("page-base", I8257State, page_base, 0x80),
     DEFINE_PROP_INT32("pageh-base", I8257State, pageh_base, 0x480),
     DEFINE_PROP_INT32("dshift", I8257State, dshift, 0),
+    DEFINE_PROP_LINK("dma", I8257State, dma_mr, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
 };
 
 static void i8257_class_init(ObjectClass *klass, const void *data)
@@ -666,7 +672,8 @@ static void i8257_register_types(void)
 
 type_init(i8257_register_types)
 
-void i8257_dma_init(Object *parent, ISABus *bus, bool high_page_enable)
+void i8257_dma_init(Object *parent, ISABus *bus, MemoryRegion *dma_mr,
+                    bool high_page_enable)
 {
     ISADevice *isa1, *isa2;
     DeviceState *d;
@@ -678,6 +685,7 @@ void i8257_dma_init(Object *parent, ISABus *bus, bool high_page_enable)
     qdev_prop_set_int32(d, "page-base", 0x80);
     qdev_prop_set_int32(d, "pageh-base", high_page_enable ? 0x480 : -1);
     qdev_prop_set_int32(d, "dshift", 0);
+    object_property_set_link(OBJECT(d), "dma", OBJECT(dma_mr), &error_abort);
     isa_realize_and_unref(isa1, bus, &error_fatal);
 
     isa2 = isa_new(TYPE_I8257);
@@ -687,6 +695,7 @@ void i8257_dma_init(Object *parent, ISABus *bus, bool high_page_enable)
     qdev_prop_set_int32(d, "page-base", 0x88);
     qdev_prop_set_int32(d, "pageh-base", high_page_enable ? 0x488 : -1);
     qdev_prop_set_int32(d, "dshift", 1);
+    object_property_set_link(OBJECT(d), "dma", OBJECT(dma_mr), &error_abort);
     isa_realize_and_unref(isa2, bus, &error_fatal);
 
     isa_bus_dma(bus, ISADMA(isa1), ISADMA(isa2));
diff --git a/hw/i386/isapc.c b/hw/i386/isapc.c
index 44f4a446724..a0e3c9ab91f 100644
--- a/hw/i386/isapc.c
+++ b/hw/i386/isapc.c
@@ -117,7 +117,7 @@ static void pc_init_isa(MachineState *machine)
                                    &error_fatal);
     isa_connect_gpio_out(ISA_DEVICE(x86ms->rtc), 0, irq);
 
-    i8257_dma_init(OBJECT(machine), isa_bus, 0);
+    i8257_dma_init(OBJECT(machine), isa_bus, system_memory, 0);
     pcms->hpet_enabled = false;
 
     if (x86ms->pic == ON_OFF_AUTO_ON || x86ms->pic == ON_OFF_AUTO_AUTO) {
diff --git a/hw/isa/lpc_ich9.c b/hw/isa/lpc_ich9.c
index b55b5136a38..e2550334e02 100644
--- a/hw/isa/lpc_ich9.c
+++ b/hw/isa/lpc_ich9.c
@@ -739,7 +739,7 @@ static void ich9_lpc_realize(PCIDevice *d, Error **errp)
 
     isa_bus_register_input_irqs(isa_bus, lpc->gsi);
 
-    i8257_dma_init(OBJECT(d), isa_bus, 0);
+    i8257_dma_init(OBJECT(d), isa_bus, get_system_memory(), 0);
 
     /* RTC */
     qdev_prop_set_int32(DEVICE(&lpc->rtc), "base_year", 2000);
diff --git a/hw/isa/piix.c b/hw/isa/piix.c
index 31fa53e6a40..488ad760fbf 100644
--- a/hw/isa/piix.c
+++ b/hw/isa/piix.c
@@ -24,6 +24,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "system/address-spaces.h"
 #include "qemu/range.h"
 #include "qapi/error.h"
 #include "hw/dma/i8257.h"
@@ -337,7 +338,7 @@ static void pci_piix_realize(PCIDevice *dev, const char *uhci_type,
         i8254_pit_init(isa_bus, 0x40, 0, NULL);
     }
 
-    i8257_dma_init(OBJECT(dev), isa_bus, 0);
+    i8257_dma_init(OBJECT(dev), isa_bus, get_system_memory(), 0);
 
     /* RTC */
     qdev_prop_set_int32(DEVICE(&d->rtc), "base_year", 2000);
diff --git a/hw/isa/vt82c686.c b/hw/isa/vt82c686.c
index 99be41d0adf..61a40b3c605 100644
--- a/hw/isa/vt82c686.c
+++ b/hw/isa/vt82c686.c
@@ -14,6 +14,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "system/address-spaces.h"
 #include "hw/isa/vt82c686.h"
 #include "hw/block/fdc.h"
 #include "hw/char/parallel-isa.h"
@@ -733,7 +734,7 @@ static void via_isa_realize(PCIDevice *d, Error **errp)
     s->isa_irqs_in = i8259_init(isa_bus, &s->i8259_irq);
     isa_bus_register_input_irqs(isa_bus, s->isa_irqs_in);
     i8254_pit_init(isa_bus, 0x40, 0, NULL);
-    i8257_dma_init(OBJECT(d), isa_bus, 0);
+    i8257_dma_init(OBJECT(d), isa_bus, get_system_memory(), 0);
 
     /* RTC */
     qdev_prop_set_int32(DEVICE(&s->rtc), "base_year", 2000);
diff --git a/hw/mips/jazz.c b/hw/mips/jazz.c
index bec534d38b0..ea9fa4567f6 100644
--- a/hw/mips/jazz.c
+++ b/hw/mips/jazz.c
@@ -287,7 +287,7 @@ static void mips_jazz_init(MachineState *machine,
     /* ISA devices */
     i8259 = i8259_init(isa_bus, env->irq[4]);
     isa_bus_register_input_irqs(isa_bus, i8259);
-    i8257_dma_init(OBJECT(rc4030), isa_bus, 0);
+    i8257_dma_init(OBJECT(rc4030), isa_bus, address_space, 0);
     pit = i8254_pit_init(isa_bus, 0x40, 0, NULL);
     pcspk = isa_new(TYPE_PC_SPEAKER);
     object_property_set_link(OBJECT(pcspk), "pit", OBJECT(pit), &error_fatal);
diff --git a/include/hw/dma/i8257.h b/include/hw/dma/i8257.h
index 325aea3d0d9..12c47994ebd 100644
--- a/include/hw/dma/i8257.h
+++ b/include/hw/dma/i8257.h
@@ -37,6 +37,7 @@ struct I8257State {
     I8257Regs regs[4];
     MemoryRegion channel_io;
     AddressSpace dma_as;
+    MemoryRegion *dma_mr;
     MemoryRegion cont_io;
 
     QEMUBH *dma_bh;
@@ -46,6 +47,7 @@ struct I8257State {
     PortioList portio_pageh;
 };
 
-void i8257_dma_init(Object *parent, ISABus *bus, bool high_page_enable);
+void i8257_dma_init(Object *parent, ISABus *bus, MemoryRegion *dma_mr,
+                    bool high_page_enable);
 
 #endif
-- 
2.47.3


