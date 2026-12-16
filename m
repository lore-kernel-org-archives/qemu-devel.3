Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FE4606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cl7+uWlM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZqoex+H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBO-0006WL-1r; Wed, 16 Dec 2026 18:13:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBL-0006Ut-N2
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:11 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBJ-0003BV-M3
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:11 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6Z7o854769
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 cob9AJd3i1s+aMFhEpqU9H5Yqccfam+RtsX4vxcoCLo=; b=cl7+uWlMRtTIBhly
 5fGj2moZv99rvf47OF9OUduURF9NYkArGVya9BrJ3FCAZ2P9F0HkSwdtxNUKpbsB
 pAuOEMpcoKfFwHAfnqiO6VnIMIq9lQYkS5YUeaNj6EZsT7TcoJz5B/I8dm8gyCAR
 CPSa/4alJBxZijNt5ZaNdOBw8jM+FqtaGMnO7yrMghStP97JrisKFRmgdtxLEBF+
 fnBpdx00KuCE7oEu1Cq35ArNOjkOK0d9B1QRtB3qEZdd4PyTRt2igQIyqjPh/88s
 LR3ia5/TqQSLhGN0+cCOQR8LKaZtYrDGio7sbWZnwnk3qhKxBeqNqvA83rT82kfs
 J6JH6g==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhds9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:08 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b56c696405so220590c88.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462788; x=1798067588; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cob9AJd3i1s+aMFhEpqU9H5Yqccfam+RtsX4vxcoCLo=;
 b=TZqoex+Hcv8MXfe3eCtrVPPnqh/c7z27Sx1V9/TBTXaSV5BjrUySBqnHa+AqnSGyGI
 b0djIhfhDksd6SdwL4JIjwLLvr3t09tRQWNSCsi7Jcc3JIs1rHk20sJ9LYhZprWqqUlc
 7cWHEaQ3Z2H9EXOk56hFGnK4ADGDZCQU5VQ0xvePqrbC8+AxVNmO3szbt4dv5cBj/D1e
 w4btLeykRaNL39TCs1e9AkNVHUGBeupZVS+4wG+XSbITaSgi9fQSK3Elw+qPCqwzVrnp
 NO3asWb0YNbWG19CbdCMDKh1O5DDSKL2QCCAtaqKjaZs8xOxwhWpzcWxgLm9xjsTTdQe
 EKyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462788; x=1798067588;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cob9AJd3i1s+aMFhEpqU9H5Yqccfam+RtsX4vxcoCLo=;
 b=Uo/Hlibymfr+ACjJhQDdXmsXgrpNTUV9sYb05uTBshBq+T+ZqgZlnOYp3N7K40WTYf
 SURKPOdJR1zc3CQzQ6iLy1CDf9Emv3W7+BZI3GmJJzv0Et4+mBMRDSRmdY3kIajztoZz
 yeOBrybIiyt5vFJOhVwnWqnTunhSQ9ScHaX52H9izuJJZich/jtF/aI66kMvAPgs8RqH
 YLSMAl43/ZIk9Q4dsVzV0q2rN5Zl6jgHvysCT3Zo4/gzXkHrQu/QC3pyM/E2xOLRamk7
 nHaRmJxqJlgTBjqQ7dPY3FnDGsFAb0bWwNmcedKV9AfsTI7nLhFUBkWzi0Ws411kVJ+7
 A/ug==
X-Gm-Message-State: AB4q+uERwaBztC1PQvvA8AZadLQ7NLDnZyotwYG9g/0s9OfKjMeLfEHi
 ejX1/OJQWw6Lnk6txEh+NDEUfNd4bRySVjjjvyX0gbec2dclpZjVGjpXfejXZTE8zBx9rWvEtl6
 dTtYOA9LjKZOFn3GCjE9baaOaQb8/JYrQrn9l1eGyn++zxO1mUTrX9q0MXZMzVdo8TQ==
X-Gm-Gg: AZFdTZcBZfn6HUNGNWvSuMp7/p3Rfflxx+2tiRduv7s6qJpFuYgwFddGNmJ6jvKPSqC
 XsFr+lCH62zzGpDjM49iEstpMXP4EHOkMiBjwtoiEZPb+kuwmbwu7oSoC6Thmq1oBjhImJLc96O
 Nv8ipZVt7/MlLPui9n8EafTQwT1YOFG60q3+RZ5x2rAQyScTLmPe3nFyAOUWwJmpRjy23e2DAf6
 DseM6ckd2TRg9O/aAuO3LTCpEryd8e+xrKi9Vw0uFyj1jjrUS3z7+1BV8IJmISfToXpFm8gwzlG
 eycLkP55Q+FRXgIQ3SMUzA7qcGxaNDguuU0+qUccxgAlfGrJ+kiAyFZMhGAZPCmeLS/c0dPj1HS
 e5H9NcwTUOtUc3oZ42HqRsYKB+ODZdiO3fRaQyheKFDt0eG2wugZfmM8d/8aiod21zyyGSc/dr8
 cacJEEa2L49emHalrXHiutt9IbTuqurEG8VrzBmR4WqEfP
X-Received: by 2002:a05:701a:cc8a:10b0:1b7:8073:c168 with SMTP id
 a92af1059eb24-1bbcc061f8cmr173268c88.6.1797462787396; 
 Wed, 16 Dec 2026 15:13:07 -0800 (PST)
X-Received: by 2002:a05:701a:cc8a:10b0:1b7:8073:c168 with SMTP id
 a92af1059eb24-1bbcc061f8cmr173236c88.6.1797462786679; 
 Wed, 16 Dec 2026 15:13:06 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.13.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:13:06 -0800 (PST)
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
Subject: [PATCH v2 09/15] hw/dma/i8257: add a mandatory dma link property
Date: Wed, 16 Dec 2026 16:12:26 -0700
Message-ID: <20261216231232.85017-10-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: O60MQAbgwWmPjupu0QRc9cQDmnh-Jr00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXyCGjLO5Wfu/h
 aAX8OFZ3qUOy+dT/x9x4/r56lT/YHjtKYrwNrZkoygF1oE0CIjNnVIkK/LTBc8oF7TmG4r/hLkZ
 9ukyLMyKJEIi48HAHm+5MvbEoopWSZY=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231b04 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=SgRYSTeYWKrf-uc8vY8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX3kDG4mSyIP44
 rMuRSiFyeD5vBTOs+5ETLQk9OMDBziXrHhnuBPrLoDev89H+0fMjVMjrAvd5fARb6vR/953idhf
 LonCZNNfPYyPPZaXhCAceZXrwPSaJpPiC10FgoRan5KIcNDMlmltE3B3zUPbNWa/kQ0+yXJU8yf
 RSCHpHoRaghZS5y35elMOnUESOYr/ggEk3Jg926irAjxRTBr+oCeshyUqqawC7SNHBYk+VO19kN
 oznqg4TTCS7oWRmxn2J9fsg2vmawi8XPjOiv39AZ97nScxOR7HV314e9xGJUUa/TtWw85TInSId
 TyZcQ2QnJnkZXDXATU5sfYmsI1PDPXoq4kRcru/TaK+MJUYtWT+C5tinIQSXnI+QmQhNdACZTqh
 5xnXzrQ5fLvQYbSUsApJVHEzHmVMIIU56y+Jke2md+EE+bmotFtSljY8lHzp2eDXjzgHR86fFTS
 WW3la7d+l9Bdcibgp3g==
X-Proofpoint-ORIG-GUID: O60MQAbgwWmPjupu0QRc9cQDmnh-Jr00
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
index 762fe2632d6..1390f6ff844 100644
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
+    address_space_init(&d->dma_as, d->dma_mr, "i8257-dma");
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


