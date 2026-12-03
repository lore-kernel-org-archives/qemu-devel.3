Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1C3606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=LhN6Qq0q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7RH-0000ts-4V; Thu, 03 Dec 2026 09:05:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7PO-0007ES-SP; Thu, 03 Dec 2026 09:03:44 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <w-yf22@mails.tsinghua.edu.cn>)
 id 1xZ7PM-0000oU-Ny; Thu, 03 Dec 2026 09:03:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
 Date:Message-ID:In-Reply-To:References:MIME-Version:
 Content-Transfer-Encoding; bh=WK5vWR9M/DL8AN0c7CHFLJPHnEHwD0zM15
 JKmbUn0kI=; b=LhN6Qq0qJ9b7inUXzWfYqHXl5dd07fU4/FUOD8U9Vt9fIxjLkE
 RZs26vth85n22u6/fFKIDsGtm1JuLB2s9xRUo89XY3EssM9p5NSq7GAMeyZ4GL3h
 TwDM7fd7jMIw5TZQ5w1rgHl/vRpEkJbjOBCZN3VxSWsyROeqi90VE2M+g=
Received: from ubuntu (unknown [101.5.155.157])
 by web3 (Coremail) with SMTP id ygQGZQA3242SdhFrYrvpAA--.57140S10;
 Thu, 03 Dec 2026 22:03:25 +0800 (CST)
From: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
To: qemu-devel@nongnu.org
Cc: bin.meng@processmission.com, tangtao1634@phytium.com.cn,
 Chao Liu <chao.liu@processmission.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Subject: [PATCH v3 08/22] hw/arm/rk3588: add the unimplemented device map
Date: Thu,  3 Dec 2026 22:02:42 +0800
Message-ID: <62460a2fd9f2eda97252a00625c8795d167c01eb.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
References: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ygQGZQA3242SdhFrYrvpAA--.57140S10
X-Coremail-Antispam: 1UD129KBjvJXoWxuw15urWrKw48uryrCFWruFg_yoW7Wr48pw
 1DG398JrZ5JanrCrWfAr17Ww45Aa1Iq34jgr1IkFyDXayYvr93Zr47Cr4vva4xWFZ2yr15
 Z392gws8GFs7GaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUmmb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
 jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI
 8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E
 87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20x
 vEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj
 6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7
 CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ry5MxAIw28IcxkI7VAKI48JMxC20s026xCa
 FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
 Wlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I
 6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r
 1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1U
 YxBIdaVFxhVjvjDU0xZFpf9x07j8vtAUUUUU=
X-CM-SenderInfo: fzn1wj2s6ptxtovo32xlqjx3vdohv3gofq/
Received-SPF: pass client-ip=162.243.164.118;
 envelope-from=w-yf22@mails.tsinghua.edu.cn;
 helo=zg8tmtyylji0my4xnjqumte4.icoremail.net
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chao Liu <chao.liu@processmission.com>

Add placeholder regions for the RK3588 peripheral windows that are not
modeled yet, so that guest accesses do not report errors while the
devices are being brought up.

Signed-off-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
---
 hw/arm/Kconfig  |  1 +
 hw/arm/rk3588.c | 68 +++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
index 79b66de041..55fdc78364 100644
--- a/hw/arm/Kconfig
+++ b/hw/arm/Kconfig
@@ -778,3 +778,4 @@ config AXIADO_EVK
 config RK3588
     bool
     select CPU_CLUSTER
+    select UNIMP
diff --git a/hw/arm/rk3588.c b/hw/arm/rk3588.c
index 8255aee7fc..ecaaa09721 100644
--- a/hw/arm/rk3588.c
+++ b/hw/arm/rk3588.c
@@ -18,6 +18,7 @@
 #include "hw/core/qdev-properties.h"
 #include "hw/core/sysbus.h"
 #include "hw/cpu/cluster.h"
+#include "hw/misc/unimp.h"
 #include "hw/timer/rockchip-hptimer.h"
 #include "migration/vmstate.h"
 
@@ -26,6 +27,71 @@
 
 #define RK3588_CNTFRQ                24000000
 
+#define RK3588_UNIMPLEMENTED(name, base, size) \
+    { "unimpl-" name, "rk3588." name, base, size, -1000 }
+
+/* Peripheral windows from RK3588 TRM v1.0, Table 1-1. */
+static const UnimplementedDeviceConfig rk3588_unimpl_devices[] = {
+    RK3588_UNIMPLEMENTED("firewall-ddr", 0xfe030000, 32 * KiB),
+    RK3588_UNIMPLEMENTED("firewall-sysmem", 0xfe038000, 32 * KiB),
+    RK3588_UNIMPLEMENTED("usb3-2", 0xfcd00000, 4 * MiB),
+    RK3588_UNIMPLEMENTED("pmu0-grf", 0xfd588000, 8 * KiB),
+    RK3588_UNIMPLEMENTED("pmu1-grf", 0xfd58a000, 8 * KiB),
+    RK3588_UNIMPLEMENTED("sys-grf", 0xfd58c000, 16 * KiB),
+    RK3588_UNIMPLEMENTED("usb2phy1-grf", 0xfd5d4000, 16 * KiB),
+    RK3588_UNIMPLEMENTED("usb2phy2-grf", 0xfd5d8000, 16 * KiB),
+    RK3588_UNIMPLEMENTED("usb2phy3-grf", 0xfd5dc000, 16 * KiB),
+    RK3588_UNIMPLEMENTED("pmu1-ioc", 0xfd5f0000, 16 * KiB),
+    RK3588_UNIMPLEMENTED("pmu2-ioc", 0xfd5f4000, 16 * KiB),
+    RK3588_UNIMPLEMENTED("bus-ioc", 0xfd5f8000, 4 * KiB),
+    RK3588_UNIMPLEMENTED("vccio1-4-ioc", 0xfd5f9000, 4 * KiB),
+    RK3588_UNIMPLEMENTED("vccio3-5-ioc", 0xfd5fa000, 4 * KiB),
+    RK3588_UNIMPLEMENTED("vccio2-ioc", 0xfd5fb000, 4 * KiB),
+    RK3588_UNIMPLEMENTED("vccio6-ioc", 0xfd5fc000, 4 * KiB),
+    RK3588_UNIMPLEMENTED("emmc-ioc", 0xfd5fd000, 4 * KiB),
+    RK3588_UNIMPLEMENTED("cru-ns", 0xfd7c0000, 32 * KiB),
+    RK3588_UNIMPLEMENTED("php-ppll-cru", 0xfd7c8000, 32 * KiB),
+    RK3588_UNIMPLEMENTED("pmu1-cru", 0xfd7f0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("bigcore0-cru", 0xfd810000, 8 * KiB),
+    RK3588_UNIMPLEMENTED("bigcore1-cru", 0xfd812000, 8 * KiB),
+    RK3588_UNIMPLEMENTED("dsu-cru", 0xfd818000, 16 * KiB),
+    RK3588_UNIMPLEMENTED("i2c0", 0xfd880000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("gpio0", 0xfd8a0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("pwm0", 0xfd8b0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("fspi", 0xfe2b0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("sdmmc", 0xfe2c0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("sdio", 0xfe2d0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("emmc", 0xfe2e0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("trng-ns", 0xfe378000, 32 * KiB),
+    RK3588_UNIMPLEMENTED("gic600", 0xfe600000, 4 * MiB),
+    RK3588_UNIMPLEMENTED("dmac0", 0xfea10000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("dmac1", 0xfea30000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("i2c4", 0xfeac0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("timer-ns0", 0xfeae0000, 32 * KiB),
+    RK3588_UNIMPLEMENTED("wdt-ns", 0xfeaf0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("spi2", 0xfeb20000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("uart1", 0xfeb40000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("uart2", 0xfeb50000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("uart3", 0xfeb60000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("uart4", 0xfeb70000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("uart5", 0xfeb80000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("uart6", 0xfeb90000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("uart7", 0xfeba0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("uart8", 0xfebb0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("uart9", 0xfebc0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("gpio1", 0xfec20000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("gpio2", 0xfec30000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("gpio3", 0xfec40000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("gpio4", 0xfec50000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("i2c6", 0xfec80000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("i2c7", 0xfec90000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("otp-ns", 0xfecc0000, 64 * KiB),
+    RK3588_UNIMPLEMENTED("dmac2", 0xfed10000, 64 * KiB),
+    { }
+};
+
+#undef RK3588_UNIMPLEMENTED
+
 /* The RK3588 CPU map has one A55 quad cluster and two A76 dual clusters. */
 static const struct {
     unsigned int num_cpus;
@@ -101,6 +167,8 @@ static void rk3588_soc_realize(DeviceState *dev, Error **errp)
         return;
     }
 
+    create_unimplemented_devices(OBJECT(s), s->memory, rk3588_unimpl_devices);
+
     if (!memory_region_init_ram(&s->sram, OBJECT(s), "rk3588.sram",
                                 MiB, errp)) {
         return;
-- 
2.53.0


