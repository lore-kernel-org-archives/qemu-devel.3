Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827C5606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TS04j11R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dIgE8e74
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBC-0006Lx-D9; Wed, 16 Dec 2026 18:13:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyB9-0006KS-EC
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:12:59 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyB7-0002DR-OS
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:12:59 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6f8m1238305
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:12:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 seYQDis7PBG58dkRnXD93e9M78WyYS/1KxMDIXv/nVY=; b=TS04j11RbS54BFdW
 yFfq/Q8r1yfPZRwipmPAB024X1ao0eb4pCGz9O1vcnl6Qvpa1CB2c5Io4y/Q5h/o
 TZ9RYNXbVfT0oz5QPlFmK//xprlRWMUYLPHpAUFnXRvNb5me5BueHI1NPvUYtNO6
 4l1Xyv3Vphedg7ClfsblxhFc5/iQ/KKJfGyIuBnMfsZq8qTl2aUJxHzQt5VssX9O
 DtbSEt/omTX07dr1P9O2tK3/prjjIoEhITr5ZvMUYHtIf79mrvo6c+TaG1SOlGVv
 BajCNzDkDEYznwGq01cZ3sLENFsCjRDKgF7NRYQB5IDwtW6ZvxKBf2SEWbL9E1z4
 06eMtA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e11r4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:12:56 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b620482f57so52475c88.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462776; x=1798067576; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=seYQDis7PBG58dkRnXD93e9M78WyYS/1KxMDIXv/nVY=;
 b=dIgE8e74twgZFZlJlr1pkXNWB39Z/0E5XyKOYohOrN8/JK2O6QvAOAbhNyHRd6P7Uc
 tDBKufFzoRbUEoEvWg2/+yR0f9IGB4xLCH6JW5iPIFewogbb3dNzbUA7P/EtmzKHnItm
 Fib7BaZTWpMAlK9wc9/R8aG8LZqRAbYRxRa9E8B6TWWMYcOgdlg+wRqEANIsg5qxbsZQ
 Ph/OgiY1x2CUCtZpo6vz67UxG1TTkcfdEnKfGO8BKPUgATdzQ+v769WxfnUowBxEZXDf
 K99FYzapWXDN9dMzGx98kDEowfC9oWwRMTYWrr70WUWqdBxl2SyIZq2ykg3/UIvVqtY3
 rO/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462776; x=1798067576;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=seYQDis7PBG58dkRnXD93e9M78WyYS/1KxMDIXv/nVY=;
 b=EudmIU0AMB1Wm5dNV6yw4ZYYiLUfw4lViBqfeCaE+u3039AW/zpr+SVjTTixescEsF
 a7kdiL0AgtHBA3oqoDdzrwFBYcnzcJpkKCtWFXMTO5ZpG3800EGim7GWhjJiN89AJF35
 bpjOudI5dGASevvfCuL8tJaQQDaYgKY0Yr5vmTqNLc1ZJb8/ykvH52EIjjNi/E0fgMjk
 q7tNv3CYispvy7fJoOLmx5siQbd3yDgtWujdFAa2KiZNqLSd0DO1h+g+5HsPVTY8deUl
 sMwDvQ8q/iEshUUNdCDdPZ3Z21WjnP5qmYLgp16etDhreh7RoaG9FzZfBBUR7xq4C+K6
 SZlQ==
X-Gm-Message-State: AB4q+uGUBaQF/altxUC/Mu3d5PoejHQ3Zfc7VxUbSUKp2POhkxf6lh2C
 A1xc2e/fNYuslXGnDeRha0DJhX6nUWagOQbSc6fDygWpac7L8Yh0t6tGOAthPzUKZ6nla2/x9h4
 m7RVt5sOrWpDWlxNbT0c5RYKLd5qE7umM3LLklBPhID6S7u3atG/rcm2P+4kVncRssA==
X-Gm-Gg: AZFdTZftYCJ6Wg2xJsdNZN2dX7LenpiUkS8V3mVrg+kRcecou5s3OOSIfRTP1sm/5Ao
 sLI0rG+74cLCz9Ll+EWy12g0arDyDaapY2SlpI/OAiPNqTL4xrrF9bexu3tDr+WUVAb76dLkxTH
 XKuWkiecRMf2C0QcHL51Hgdk6ZCzQE3T4cZg37UN8kPCD5kBP55me7JUmemtD0gRiHD/99qq7vc
 dGvCtlya2v6r8tm0xIt7oMMnfZh04e0KjWeOfS3NiYG8jWh/ABowpqN39dXWg5/Hx9pRiiiwuxO
 f9i4nGKrwzbctVALcDEkKB12UwjkDY9AAWewHAliNSkfagexhSScWClmXWfGI6CmF5TllzPzVuU
 Ozp4H2v2wMxL8F1QeyeGaBtDLdhFJektlTJTSd376cxR6c0rWvpeBUPRmKAGXIYtRlxX5SQ6duV
 NTSTIK4ZXYZrSllXfN5nfnzr9gqrAiFKtnDnFAUBSzed9k
X-Received: by 2002:a05:7023:d203:10b0:1b7:7bba:4245 with SMTP id
 a92af1059eb24-1b8e763251emr3499395c88.4.1797462775530; 
 Wed, 16 Dec 2026 15:12:55 -0800 (PST)
X-Received: by 2002:a05:7023:d203:10b0:1b7:7bba:4245 with SMTP id
 a92af1059eb24-1b8e763251emr3499378c88.4.1797462774974; 
 Wed, 16 Dec 2026 15:12:54 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.12.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:12:54 -0800 (PST)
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
Subject: [PATCH v2 02/15] hw/dma/k230_gsdma: add a mandatory dma link property
Date: Wed, 16 Dec 2026 16:12:19 -0700
Message-ID: <20261216231232.85017-3-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b231af8 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=4pOn3eYLkKT1T-ZpWEIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: p_vWkpSMdpFTsxZ_3FrqLss5bjlq3N0i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX3mypGvf2xnS6
 tLVIJaiT5Z5SUVm7LpXaItfO0Q+Ztm4HvXGhuOp2J3yA2ZtxXHFrriA8V5ZLs3lwa82OB4OpYrs
 Ckw0ffllQ30qbhPzz0PGMfs8dtHOWFc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7WHpjRIpYCoT
 i6aoWqxzhQffqDYWc+Q8mtrMgdQzlXLMeCqEY5SYZjNH8WCop1lMWJ6OrnujiNDY8H/CRezj6lU
 1VFAcn8uGgjGD+Kkl+atuUzSisNXZiDYB29ocIToNmNqWLWdtNOAtTSB/3y0B6wqKKIp5torXkf
 hx1pRFbC+ee2l83+k4OSgxk1+/bn2Y1DM11g7M1BTkzEkgX+XARpcrlJnz7Qx1XfQAeVQCm+rDq
 aayGvaEjILDTOHLXgpMQGVYdjOmZJH+i1xfKG9dFE7qaN2RmvMbLES2wgR+BORgkDeNqU+hwtRL
 Ku2/U9oN5In6lLf1BwMzBQ767Tf7VFvioewzOjeRcA5NNwqZ9VkkOgrHOKiNJ+bvrwLTr7U+Nto
 SNTZLV9tmGHyj7JVZMZZKbLuxjLl/xMhiZo2JQJTmeZfXWBBFt8tdEGiWw0X1C70ysuVik7XMF6
 adXOzYLsTmvV1wDT2rg==
X-Proofpoint-ORIG-GUID: p_vWkpSMdpFTsxZ_3FrqLss5bjlq3N0i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092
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

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/k230_gsdma.c         | 16 ++++++++++++++--
 hw/riscv/k230.c             |  4 ++++
 include/hw/dma/k230_gsdma.h |  1 +
 3 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/hw/dma/k230_gsdma.c b/hw/dma/k230_gsdma.c
index 27e0f464945..b33d91b3ab2 100644
--- a/hw/dma/k230_gsdma.c
+++ b/hw/dma/k230_gsdma.c
@@ -10,11 +10,12 @@
  */
 
 #include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "hw/core/qdev-properties.h"
 #include "qemu/bitops.h"
 #include "qemu/log.h"
 #include "qemu/module.h"
 #include "migration/vmstate.h"
-#include "system/address-spaces.h"
 #include "hw/dma/k230_gsdma.h"
 #include "hw/core/irq.h"
 #include "trace.h"
@@ -517,11 +518,16 @@ static void k230_gsdma_realize(DeviceState *dev, Error **errp)
     K230GSDMAState *s = K230_GSDMA(dev);
     SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
 
+    if (!s->dma_mr) {
+        error_setg(errp, "'dma' link not set");
+        return;
+    }
+
     memory_region_init_io(&s->iomem, OBJECT(dev), &k230_gsdma_ops, s,
                           TYPE_K230_GSDMA, K230_GSDMA_MMIO_SIZE);
     sysbus_init_mmio(sbd, &s->iomem);
     sysbus_init_irq(sbd, &s->irq);
-    address_space_init(&s->dma_as, get_system_memory(), "k230-gsdma");
+    address_space_init(&s->dma_as, s->dma_mr, "k230-gsdma");
     qdev_init_gpio_in(DEVICE(dev), k230_gsdma_handle_signal,
                       K230_GSDMA_NUM_GPIOS_IN);
     qdev_init_gpio_out(DEVICE(dev), s->handshake_out,
@@ -535,12 +541,18 @@ static void k230_gsdma_unrealize(DeviceState *dev)
     address_space_destroy(&s->dma_as);
 }
 
+static const Property k230_gsdma_properties[] = {
+    DEFINE_PROP_LINK("dma", K230GSDMAState, dma_mr, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
+};
+
 static void k230_gsdma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = k230_gsdma_realize;
+    device_class_set_props(dc, k230_gsdma_properties);
     dc->unrealize = k230_gsdma_unrealize;
     rc->phases.hold = k230_gsdma_reset_hold;
     dc->vmsd = &vmstate_k230_gsdma;
diff --git a/hw/riscv/k230.c b/hw/riscv/k230.c
index 1e4ca385799..74d172eaebb 100644
--- a/hw/riscv/k230.c
+++ b/hw/riscv/k230.c
@@ -228,6 +228,10 @@ static void k230_soc_realize(DeviceState *dev, Error **errp)
                        qdev_get_gpio_in(DEVICE(s->c908_plic), K230_WDT1_IRQ));
 
     /* Gsdma */
+    if (!object_property_set_link(OBJECT(&s->gsdma), "dma", OBJECT(sys_mem),
+                                  errp)) {
+        return;
+    }
     if (!sysbus_realize(SYS_BUS_DEVICE(&s->gsdma), errp)) {
         return;
     }
diff --git a/include/hw/dma/k230_gsdma.h b/include/hw/dma/k230_gsdma.h
index c6f90dfff63..34b1f6f221b 100644
--- a/include/hw/dma/k230_gsdma.h
+++ b/include/hw/dma/k230_gsdma.h
@@ -116,6 +116,7 @@ struct K230GSDMAState {
 
     MemoryRegion iomem;
     AddressSpace dma_as;
+    MemoryRegion *dma_mr;
     qemu_irq irq;
     qemu_irq handshake_out[K230_GSDMA_NUM_GPIOS_OUT];
 
-- 
2.47.3


