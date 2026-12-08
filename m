Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39470606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hASsLAxY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K3AMiRUn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48X-0002cW-T8; Tue, 08 Dec 2026 17:58:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48V-0002bc-IG
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:15 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48T-0000p9-4c
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:15 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Kjq1c2796152
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=s66rsQoFjwF
 jX0kMtxGuw6/2FWeNnlrIsfPvs08Wmu4=; b=hASsLAxY1uKDChE+cg4IZwqH6Je
 syvlz3XFqblRjzDBViu85rk+Bl8HkBD7HOGVg94WiDCqHa0CvF+4c5xQ0JmUMRzv
 9htAOdP2C49WJ5dirp3h0Af2VlueftGScfnn+J84yc4jbLLdpUPytZVTzsfekoxh
 45Qwrg8ZbpX5QwGM8aATRVsQ3tcH6Uc1RaG9XMIjqCd+RWqW0Rt8SbzJ9FXWkZ1G
 3WxI1lZTstnO8UIn0Lu1v0rfCsOsFZdq1KCJmR1pOzhPBmJOSB0FpxwVTGrfg8D7
 YBiBcHlloADEurfkalcpPQ2dcl/mp1w3MpJpo58tHWGgev1bKYuoqd8Ua2g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv0ujr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3869865a304so551909eec.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770691; x=1797375491; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s66rsQoFjwFjX0kMtxGuw6/2FWeNnlrIsfPvs08Wmu4=;
 b=K3AMiRUnAMQYpBK1QAaYFyeoEs98IYtQuuAPZZWpncFJhT/UxXa3PKn/gbK2+br+7y
 H45Kg9DHUFDZfIP9xWYk4e1ctM0YGuIFUuyDgF/1EJ3dG8aHMM0zyF9F0EwZtqdKUT6v
 aVksvEbrRQDXtToSaRrGXgFSEe+OQZXhn7+tITJSscfNCNf3KM+E3ffbcWxTzj7EKDo8
 cIN92PoWE2e3h8P3F4HVlpNswxNOt2gq+JqCWps6fojq5zO1i/eikJ00KoUNLFYEltdd
 FZz529MdMsGrdFo0qVjeRDMjUtyN6KX+E8DFlByqA+Y+gtmMh1OdbeQU9d9Ijbg3jx76
 fRFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770691; x=1797375491;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=s66rsQoFjwFjX0kMtxGuw6/2FWeNnlrIsfPvs08Wmu4=;
 b=Z27BX8jWL8EwsYgXiK8wpCdSrzPMCbwKfsm3u+V4ihd/ULIsgRVajD80O2+ERLizCz
 700dUZkeRw5jpkR6tebanuzYKE2IYgPtIcQy3iwJT7ZFFfUyR1KI+cxZ+CFUxmI1vhBa
 ntOj94f92ehpIdvPlxrjD8aVVbnUC55hKK2TZyDu7ILF5FmjZMfSutNz4bZ4qhM0ez8w
 r7ri0XzpNdZ/FG8iFolLHOUh6mgioEj4aV9YJBMjBpnmya1ncHXs6ofuI4iH2tKjpMaM
 UZSp5nqFz+ZpdGXwoJZu1MvCjv0o8/QfJqgv184JdTni74InE9HBp9F5HN1zs6rfXiju
 8kCg==
X-Gm-Message-State: AB4q+uEVAUH1M1P5xP/6VLx3py022aOGwvR46s+a64COSvYIp9mVaAeG
 k2QEceOFjLsPkJ7Dwa2pgdoHUHGuZJ2fCuk3ULLdWMO+DhdwYPfmhvaH8GHeBo0Ny7SbScsodv4
 JLfx9GmdvDXdmwmHZNDffoy3QN/EJhyTwxtxuU2dNbZvRhIsZ8dexkcCslUAqzI+SAQ==
X-Gm-Gg: AZFdTZdMIGGeMjo1ihWYGz5QiwaQM1o4SM6zQIZn2F57IZbET3E6wipKl3JgQg6htVD
 tpCo9gAeI422iDlC3QzvTbTd++gNCTReIekhf8WfeUJAXNlwHI65nqq50A/n3tIOuh50BIJuMuH
 bo5nk+qm1b1RmqB1Yy4LmtOXUKc70LdbEqgpppUFzdxYbd2LJetx0MiVIeQ5eMWkVNfVUpk/Psj
 99ZSjOvHM0zhXxC+N5I7JB1s/PVCre6fpWc39ToFU76SoxxGytOHHN26QI4msToUUbViJwMDw+R
 U9TC2G0YYJuVDXm6UpL3RTbsnGL6yW9U0cxOSsyag2+GcoxVx9Ndy+7KMnKv2tCxIbxH65jghcu
 XIYjZ/hvZAzzU4a8MvZu27G5+YUNc7fiEUlS/DyZHCrzXZa0dE6aPQB0aqr7FMru+erYg8ucBIF
 ItzYeEB2NtP0sVu0BIXbqWLDzYzv5oAxaGyw==
X-Received: by 2002:a05:693c:639c:20b0:386:9d4b:9403 with SMTP id
 5a478bee46e88-389bc571004mr731466eec.19.1796770691054; 
 Tue, 08 Dec 2026 14:58:11 -0800 (PST)
X-Received: by 2002:a05:693c:639c:20b0:386:9d4b:9403 with SMTP id
 5a478bee46e88-389bc571004mr731446eec.19.1796770690364; 
 Tue, 08 Dec 2026 14:58:10 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:09 -0800 (PST)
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
Subject: [PATCH 02/15] hw/dma/k230_gsdma: add a mandatory dma link property
Date: Tue,  8 Dec 2026 15:57:48 -0700
Message-ID: <20261208225801.1458801-3-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: yYRBiOhSBJjLxU01mhvYWJS_BSvM40-k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX8oWJ+iAMFC2u
 WoVAfVqzRz+srg9S8STceikqNXbQsZb2xs/3Y8SJ/bPW4w89tKlBv6Tz2JgRDclRVWRXgLcVlHb
 vRgiKCofitCsA7t5SFTFroj7cbXkZ1BxHSq5usHFC1XvkH3BQmZVDS8BaSvEOa8S5FeXN58LM4I
 Sv8dnPNDIz/0Loqpa0EJgEqT0MEpi3P83K9z6iSHL6UcIpTnRNRal1eDKD4laGQNa+jyEa32J1X
 SSwFrgKNU2UE9otxSYbE+U1iiBZYHQV3wnvQB0lZEP1jnJizrlvKLETAU1fx+BwoHw/nMo3Ly3p
 FS6IYnlDrsaBpyoLjjwc3LVfOZge5zy3Icpgn9/3Yl1w22S07jWoMT7c49C9XKAqM0m1c/0SIzB
 vzviTq+5FaKDnASQRz2WzQyqjnrpYImOIJoBZV2pUZDVC4JAw1QKOi/Mex4jzADs15ZFPHpzA5Z
 0NetNA6zmGSZNRbAXyQ==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b188b83 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=2z64Z5fchmUHorNqPJEA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: yYRBiOhSBJjLxU01mhvYWJS_BSvM40-k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX6uj/0P0GnLUQ
 hm0Nrg4eqXFzOXdrb5FZFFTdq5WJMRRF1xVqj7lijwl0KKJe981icUm8Vokj9450UkP9ZWR2ajV
 kT7jp9uAn7BDcyhUvHbc2ZwJPRhKJOQ=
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

Instead of accessing system memory, add a link property for it.
As the device is not user creatable, make it mandatory, and set it
where it's used.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/k230_gsdma.c         | 16 ++++++++++++++--
 hw/riscv/k230.c             |  2 ++
 include/hw/dma/k230_gsdma.h |  1 +
 3 files changed, 17 insertions(+), 2 deletions(-)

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
index 1e4ca385799..34324b5f5e7 100644
--- a/hw/riscv/k230.c
+++ b/hw/riscv/k230.c
@@ -228,6 +228,8 @@ static void k230_soc_realize(DeviceState *dev, Error **errp)
                        qdev_get_gpio_in(DEVICE(s->c908_plic), K230_WDT1_IRQ));
 
     /* Gsdma */
+    object_property_set_link(OBJECT(&s->gsdma), "dma", OBJECT(sys_mem),
+                             &error_abort);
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


