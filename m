Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE10606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Xnm4B9VC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfobf-0005Lv-TU; Mon, 21 Dec 2026 20:23:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfoba-0005Ef-3o
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 20:23:55 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xfobW-0000gi-2L
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 20:23:53 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f75d3d46d5so218045ad.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 17:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797902629; x=1798507429; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pEqqDGbrJ3Jl8LcRYrmbWD9j4/OvY/imYnZkBpa31SA=;
 b=Xnm4B9VCqMwtYlGFX6kIpuvU11aXQI3J3E3ySLC1IjXJFVgoEWVmqDMQVVzPeYTbd5
 FuO/3WCJQqxyjAvYgIy9+Sv/WIF49SoJZ/AM3LEHh8tP5X6iyxg8E2cdQhya/sj3kDak
 MQqDXNGO1mF+spo8ZswymnZNgM9eR8/amG6bslgpVQdXZq1Jk+yvKyZIBFu+LQs1Uzqs
 RBrnTuiw9PAYBBxj4Mv7JJJ/HXRyRG5pE1Z0gZWj1CocHIJds8pFhk9zI0FSX4n5VHxx
 F8ryuH8egEBVPQZhQVbMEnn16sEXhoWrkjaGawPRgmuSuNPArrG+RNPZRiPIWoOTYbrH
 ONxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797902629; x=1798507429;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pEqqDGbrJ3Jl8LcRYrmbWD9j4/OvY/imYnZkBpa31SA=;
 b=sp5TDaPEIpSS15TTWUkv8J7Wogwi4WGLQhMW0ZZLEk0rKFsCNGyUoJTmzHmv1B3z9+
 ERMCXKuvMXk4IXk6y+P1t/m1lreg8jkQsTbRGZ1Nq1e6pMS5zaqRRRzNK7Fyqu0Nym/h
 P/31sO45QmLqcI+8ceYO92RBUyGxfx3sUxy94Zh+cLRIS0g+Zc1/Fj4Ojk6a95IuVIsq
 3XJd6Ri5u/ZEnhqQKEPdeXBpkfd31HNU5Um9ohiSCfyZ5oiOXu/kLt3dxKNEu32kYFJd
 9dodFlSXrpbWCGL74bAD4XPl1HMgw/O0WSOvEGbZGntYSsRRpHw38toeDCMLubGXXQto
 Y1/g==
X-Gm-Message-State: AB4q+uHrhH4BPoVzeO1qUYPnnVGhpswTmqUlGGiwauQZGc5u+rj7WOv2
 D3zUJ3OTjYWMkcSwfZ55zAG8XpblqXl+c8eiy8hZe294gb+bymsUT+94l5chOcOnbGWnBomuX9P
 ghJ3lfBc=
X-Gm-Gg: AZFdTZdWOfSq79AfsvrfJo8QEUA1uvaJiZCMIkt4VBiHS8aNiX+ofUgLzV5986JFGgZ
 o1HzwWAitigr7zbHcDsnUiPftOdTmeKzZlGL3XzHKKt4wtLHSAxQZayIAHPwJC0thT5BLEpB78c
 fR0TEM6VQ6Tj9+JVqwzKj/lICsokxpCpkj8eVakQuG+jK04v07RPdBEn8FATK8vJqkpzylGkdNZ
 YUmLtAllc1AJm/wIPSA/qjDkNiZvpBHowdg1m6nad7nwyWqLK9Hk9heOU3LKblEJchBEqIxdpL5
 JEtWC8H4JiIamjhTJSS6E42wVg4Zo1Sv668ByMCYbGeERwzDC0dvAv0K6a/btSNMGeukOwM7VOV
 5pQymoskTQL1QJdMG9UIrxNCFqZp/0/2uREYRXqIYCBfVfv6HmEIvZ4ENvKSCepapfaGHUZlp9d
 0ARL9HEiLMNd3x8kom94Pq9Vo+FKKUdKP93sWSgTgH18yL0iTmUqW+Jn/cXCfKUopS0mZd5gAmE
 5B/tOrE9eaOe3F5jOciNtoc/vW1VI/CQXaZy0IXEo6PS2sHXBf45nWAICDN3MQSrIQ0bMaFQMHU
 WMUgyK6S0uDb9WiJUFe1pYkXxqm5GKr9NV+GVTicPPL1UaXQimIy7ultk0zDTooc29SlXtmKlXd
 ma92EFR3GbIE=
X-Received: by 2002:a17:90b:4ad0:b0:3b9:6402:1e5e with SMTP id
 98e67ed59e1d1-3bbbb7dc6b1mr829124a91.4.1797902628653; 
 Mon, 21 Dec 2026 17:23:48 -0800 (PST)
Received: from tt-p14-portias.tail89d63.ts.net ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db32f32sm9301746a91.2.2026.12.21.17.23.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:23:48 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Hanna Reitz <hreitz@redhat.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 qemu-riscv@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>,
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org,
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH 5/9] hw/riscv/atlantis: Add the QSPI controller and NOR flash
Date: Tue, 22 Dec 2026 11:22:57 +1000
Message-ID: <20261222012301.201324-6-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222012301.201324-1-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=portias@tenstorrent.com; helo=mail-pl1-x632.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Atlantis SoC has a DesignWare SSI QSPI controller which can be used
for loading firmware. The evaluation board has a 16MB Macronix MX25L12833F
flash. The SSI controller is memory mapped to the Ascalon cluster and the
RCPU. The Atlantis SSI QSPI IP is configured with a reset value of 1 in
the slave select register and the enable bit set in SSIENR.

Add the dwc_ssi device to the Atlantis machine and memory map it to
the Ascalon memory view and the RCPU memory view. Attach the flash as
an mtd drive, if one is provided.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Signed-off-by: Joel Stanley <joel@jms.id.au>
Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
---
 hw/riscv/Kconfig               |  2 ++
 hw/riscv/tt_atlantis.c         | 52 ++++++++++++++++++++++++++++++++++
 include/hw/riscv/tt_atlantis.h |  2 ++
 3 files changed, 56 insertions(+)

diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index ccdd27d250..272a2837d5 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -157,6 +157,8 @@ config TENSTORRENT
     select TMP105
     select CPU_CLUSTER
     select UNIMP
+    select SSI_M25P80
+    select DWC_SSI
 
 config XIANGSHAN_KUNMINGHU
     bool
diff --git a/hw/riscv/tt_atlantis.c b/hw/riscv/tt_atlantis.c
index af68de77f3..588cf766b8 100644
--- a/hw/riscv/tt_atlantis.c
+++ b/hw/riscv/tt_atlantis.c
@@ -28,6 +28,7 @@
 #include "hw/intc/riscv_aclint.h"
 #include "hw/misc/tt_atlantis_prcm.h"
 #include "hw/rtc/ds1338.h"
+#include "hw/ssi/ssi.h"
 
 #include "system/system.h"
 #include "system/device_tree.h"
@@ -54,6 +55,8 @@ QEMU_BUILD_BUG_ON(TT_IMSIC_STRIDE != (0x1000 << TT_IMSIC_GUEST_BITS));
 #define ASCALON_CLUSTER_ID     0
 #define RCPU_CLUSTER_ID        1
 
+#define TT_FLASH_MODEL_DEFAULT "mx25l12833f"
+
 static const MemMapEntry tt_atlantis_memmap[] = {
     /* Keep sorted with :'<,'>!sort -g -k 4 */
     [TT_ATL_DDR_LO] =           { 0x00000000,    0x80000000 },
@@ -73,6 +76,7 @@ static const MemMapEntry tt_atlantis_memmap[] = {
     [TT_ATL_UART2] =            { 0xd4120000,       0x10000 },
     [TT_ATL_UART3] =            { 0xd4130000,       0x10000 },
     [TT_ATL_UART4] =            { 0xd4140000,       0x10000 },
+    [TT_ATL_QSPI] =             { 0xd6000000,       0x10000 },
     [TT_ATL_PRCM_PCIE] =        { 0xd8000000,         0x100 },
     [TT_ATL_PRCM_MM] =          { 0xdc000000,        0x1000 },
     [TT_ATL_PRCM_HSIO] =        { 0xe00c0000,         0x510 },
@@ -770,6 +774,8 @@ static void tt_atlantis_soc_init(Object *obj)
         object_initialize_child(obj, "i2c[*]", &s->i2c[i],
                                 TYPE_DESIGNWARE_I2C);
     }
+
+    object_initialize_child(obj, "qspi", &s->qspi, TYPE_DWC_SSI);
 }
 
 /*
@@ -808,6 +814,47 @@ static void create_device_alias(Object *obj, MemoryRegion *m, DeviceState *dev,
     create_alias(obj, m, orig, size, base, name);
 }
 
+static bool tt_atlantis_qspi_realize(TTAtlantisSoCState *s, Error **errp)
+{
+    TTAscalonClusterState *ac = &s->ascalon;
+    TTRCPUClusterState *rc = &s->rcpu;
+    DeviceState *qspi = DEVICE(&s->qspi);
+    SysBusDevice *sbd = SYS_BUS_DEVICE(&s->qspi);
+    DeviceState *flash;
+    DriveInfo *di;
+    BusState *spi;
+
+    qdev_prop_set_uint32(qspi, "num-cs", 1);
+    qdev_prop_set_uint32(qspi, "fifo-depth", 256);
+    qdev_prop_set_uint32(qspi, "ser-reset", 0x1);
+    qdev_prop_set_bit(qspi, "ssienr-reset", true);
+
+    if (!sysbus_realize(sbd, errp)) {
+        return false;
+    }
+    memory_region_add_subregion(&ac->memory, ac->memmap[TT_ATL_QSPI].base,
+                                sysbus_mmio_get_region(sbd, 0));
+
+    spi = qdev_get_child_bus(qspi, "spi");
+    flash = qdev_new(TT_FLASH_MODEL_DEFAULT);
+    di = drive_get(IF_MTD, 0, 0);
+    if (di) {
+        qdev_prop_set_drive_err(flash, "drive", blk_by_legacy_dinfo(di),
+                                errp);
+    }
+    qdev_realize_and_unref(flash, spi, errp);
+    qdev_connect_gpio_out_named(qspi, "cs", 0,
+                                qdev_get_gpio_in_named(flash, SSI_GPIO_CS, 0));
+
+    if (s->has_rcpu) {
+        create_device_alias(OBJECT(s), &rc->memory, qspi,
+                            ac->memmap[TT_ATL_QSPI].size,
+                            rc->memmap[TT_ATL_QSPI].base, "tt-rcpu.qspi");
+    }
+
+    return true;
+}
+
 static void tt_atlantis_soc_realize(DeviceState *dev, Error **errp)
 {
     TTAtlantisSoCState *s = TT_ATLANTIS_SOC(dev);
@@ -1001,6 +1048,11 @@ static void tt_atlantis_soc_realize(DeviceState *dev, Error **errp)
         sysbus_connect_irq(sbd, 0,
                            qdev_get_gpio_in(s->irqchip, TT_ATL_I2C0_IRQ + i));
     }
+
+    /* QSPI and the boot NOR flash */
+    if (!tt_atlantis_qspi_realize(s, errp)) {
+        return;
+    }
 }
 
 static const Property tt_atlantis_soc_props[] = {
diff --git a/include/hw/riscv/tt_atlantis.h b/include/hw/riscv/tt_atlantis.h
index 5a200410f3..c69d479cee 100644
--- a/include/hw/riscv/tt_atlantis.h
+++ b/include/hw/riscv/tt_atlantis.h
@@ -18,6 +18,7 @@
 #include "hw/cpu/cluster.h"
 #include "hw/misc/unimp.h"
 #include "hw/riscv/riscv_hart.h"
+#include "hw/ssi/dwc_ssi.h"
 
 #define TYPE_TT_ATLANTIS_MACHINE MACHINE_TYPE_NAME("tt-atlantis")
 OBJECT_DECLARE_SIMPLE_TYPE(TTAtlantisState, TT_ATLANTIS_MACHINE)
@@ -82,6 +83,7 @@ struct TTAtlantisSoCState {
     DesignWareI2CState i2c[TT_ATL_NUM_I2C];
     DW8250State uart[TT_ATL_NUM_UARTS];
     TTAtlantisPRCMState prcm[TT_ATL_NUM_PRCM];
+    DwcSsiState qspi;
 
     bool has_rcpu;              /* Enable RCPU */
 };
-- 
2.43.0


