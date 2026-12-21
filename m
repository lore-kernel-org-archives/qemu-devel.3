Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE722606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=K0wo4LRx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfla4-0000kw-15; Mon, 21 Dec 2026 17:10:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xfla2-0000ib-Hh
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:10:06 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xflZy-0000dD-Ho
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:10:06 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b8f73b7093so1892597b3.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797891001; x=1798495801; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VnADLown8pwv8MSKQL8gj3Nna1m20/h9Kx5mU9/V9UQ=;
 b=K0wo4LRx/x2qS/SSvm72MDVjgSIV3hxJwoZss088D/rNvJgJynFcm9HQ9RRMwtGnZk
 lVXuSeMJxGGMsFCKWcnpxci900fDLJGZMM9OyKB+9czc6bMGgSV7Xq+nNIFbioOZbaY1
 8GHJ8Nb/4w/7P0ZfciURM2XMmLHbMfJqJhWjER7iEcJPiwm1hQduikqiEErue5Iqnah7
 HsZ/MJRYYcxgGjAG9uTKT/Qz4xsuvkkaSYWN4OqxQEoOuNrJD04r/GfQdbZxmDspHNMZ
 UzbUU6P341Rx8aXFKqRBUGFusDr2mGeBiTxhPM/wZGN2O7rRFApnpemX9S+uiLsGXUvK
 jAUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797891001; x=1798495801;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VnADLown8pwv8MSKQL8gj3Nna1m20/h9Kx5mU9/V9UQ=;
 b=hDRIcw8MXJ5GilTUocdwMdSU8RmNSLAzHzd6vjdlLDeSmmBftgniN/ljejbgKpY7mh
 /hOwnIDCpFbEnUOCvoY4e1pNG8gnrwNW3TLQvdK39ZOGjDskvYZvst69lP3CdMnnxLkc
 /y/CRr0n9p3Jpt91H2AwmpqyfWev0lHaKRsMa5La3bkW3GC6tUT1CvSFWARqE4mpslSl
 Q8s3SWbi+dYZRfZCooqvPTNQdV3lJrB9V9NzjJvE/pqKrWEfXb1bH7fZLcatEdnyeMis
 eHotQIbvjtWeYpavAyS6Bx9dM3btqdWLl31riQiYSubM9S0sCR2ApTHYXhQZmfbcFsly
 tKaw==
X-Gm-Message-State: AB4q+uGgqfBOgSBaPaDyJiC7qBqX5F9hYRg8fh776aoCsEpATs5OwJ2N
 T6BU58739FkO2DpANhXKeLnb5dsPAh5FzsSKrEHJpZWmXa++N+6ia5vRH+Ex33lA2XI=
X-Gm-Gg: AZFdTZdRnuvItF43WmOa3JNbUv04MSMlOuVcwI+K4WjOIp+cPniAmARRvB06X/9RWdK
 yY1LWfhaRdbZm+PGWxTU2oLHMgiXWRP/GRtjc7Yze7rEAZBdXvI9ql7coaelSmHdRqxdpex6wck
 baJkn6P4L9/ydjRcDftm/WpnDiM/pUe6bIYmWpJvXrcBM98UgE2V+8iaDBhmjiFWaheNgd3hdsz
 tbAw4EaZo1siC5+lK92ukzLVc2XC1/q8xi7hU5RVN7udrMNiVbyBvRq8B79A1EVfr4gdQ1oq7cx
 MqMmuwXDszgU9366eX9NI++YxXNcqX25L8ICs/1J0AE+a3YE6Vj3NK2y0G+G23IDzQNdUeqee1I
 H9A3bSyj5btC6kH9mpxiHppyiy8NZ91zevl+nfk9j9qfiL+hvniS29XkyrWkj6b+OwtNyle2Fxc
 LCfKnm0ZL8Z/aZ1mEvBzMqSFvP9B48XNOBTn+LX2mYQtrOaifV8RGblMRkyjyv4VnqGUcjFZ01F
 0nTqNHl3bsgxFYx8355RcssO+Yr7ASs2MiGqeXPK/SbBfh+L0kFAqNTBD6khowlM5OJTwfvG/Ps
 paBxUxecPe4Q0bW7Fl48za25c8pVUHxriAwnu3OZoAwRoEFsJY1T1lsK1tjuNWbEERtYrMi8F63
 oqnCBfKXRqYgy8o8KPGk9KMLjRqp32Q==
X-Received: by 2002:a05:690c:800e:10b0:8b4:e17f:f801 with SMTP id
 00721157ae682-8b8e327b128mr18891517b3.9.1797891001315; 
 Mon, 21 Dec 2026 14:10:01 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:ab11:99cd:85e4:d8b2])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm26919177b3.8.2026.12.21.14.10.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 14:10:01 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Mon, 21 Dec 2026 16:09:38 -0600
Subject: [PATCH v3 6/9] hw/riscv/spacemit-k3: Load next stage from boot
 media if bootrom is not supplied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-spacemit_k3-v3-6-aa515cbd887b@oss.tenstorrent.com>
References: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
In-Reply-To: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112c.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

When the bootrom is not supplied via -bios, simulate the bootrom's
loading of the next stage from appropriate boot media based on the
boot selection pins. A boootinfo block is read from a fixed address on
boot media to determine the offset to load the next boot stage from.
A CRC check is done on the loaded boot stage, and compared to a value
stored on boot media. If this check fails, or the boot media is unable
to be read, the next boot media as per the boot mode order is chosen.

Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
Tested-by: Zixin Wang <w1355457260@gmail.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/misc/spacemit_k3_syscon.c         |   7 ++
 hw/riscv/spacemit_k3.c               | 224 ++++++++++++++++++++++++++++++++++-
 include/hw/misc/spacemit_k3_syscon.h |   1 +
 include/hw/riscv/spacemit_k3.h       |   7 ++
 4 files changed, 236 insertions(+), 3 deletions(-)

diff --git a/hw/misc/spacemit_k3_syscon.c b/hw/misc/spacemit_k3_syscon.c
index 6ee60347df..93add0e737 100644
--- a/hw/misc/spacemit_k3_syscon.c
+++ b/hw/misc/spacemit_k3_syscon.c
@@ -26,6 +26,7 @@
 
 /* CPU Config register offsets */
 #define BOOT_PIN_SELECT 0x20
+#define BOOT_DEV_FLAG_REG 0x110
 
 /* Syscon APMU register offsets */
 #define APMU_RCPU_CLK_RES_CTRL 0x14c
@@ -236,6 +237,8 @@ static void spacemit_k3_cpu_config_init(Object *obj)
     SpacemitK3CPUConfigState *s = SPACEMIT_K3_CPU_CONFIG(obj);
     SysBusDevice *dev = SYS_BUS_DEVICE(obj);
 
+    s->selected_boot_dev = 0xff;
+
     memory_region_init_io(&s->mmio, obj, &spacemit_k3_cpu_config_ops, s,
                           TYPE_SPACEMIT_K3_CPU_CONFIG,
                           SPACEMIT_K3_CPU_CONFIG_SIZE);
@@ -263,6 +266,10 @@ static void spacemit_k3_cpu_config_reset_hold(Object *obj, ResetType type)
 
     memset(s->regs, 0, sizeof(s->regs));
     s->regs[TO_REG(BOOT_PIN_SELECT)] = s->boot_mode;
+
+    if (s->selected_boot_dev != 0xff) {
+        s->regs[TO_REG(BOOT_DEV_FLAG_REG)] = s->selected_boot_dev;
+    }
 }
 
 static const Property spacemit_k3_cpu_config_properties[] = {
diff --git a/hw/riscv/spacemit_k3.c b/hw/riscv/spacemit_k3.c
index 8058d788dd..a03a45622c 100644
--- a/hw/riscv/spacemit_k3.c
+++ b/hw/riscv/spacemit_k3.c
@@ -29,10 +29,16 @@
 #include "hw/ssi/ssi.h"
 
 #include "system/system.h"
+#include "system/block-backend-io.h"
+#include "qemu/error-report.h"
+#include <stdint.h>
+#include <zlib.h>
 
 #include "hw/riscv/spacemit_k3.h"
 #include "qemu/cutils.h"
 
+#include "system/qtest.h"
+
 #define SPACEMIT_K3_IRQCHIP_NUM_MSIS       511
 #define SPACEMIT_K3_IRQCHIP_NUM_SOURCES    512
 #define SPACEMIT_K3_IRQCHIP_NUM_PRIO_BITS  3
@@ -53,6 +59,16 @@
 #define BOOT_MODE_VALUE_USB  0x10001000
 #define BOOT_MODE_VALUE_UART 0x10001800
 
+#define SELECTED_BOOT_DEV_VALUE_EMMC 0xb00
+#define SELECTED_BOOT_DEV_VALUE_NOR  0xb01
+#define SELECTED_BOOT_DEV_VALUE_UFS  0xb03
+#define SELECTED_BOOT_DEV_VALUE_SD   0xb10
+
+#define SPACEMIT_K3_FSBL_NOR_OFFSET  0x0
+#define SPACEMIT_K3_FSBL_SD_OFFSET   0x100000
+#define SPACEMIT_K3_FSBL_EMMC_OFFSET 0x100000
+#define SPACEMIT_K3_FSBL_UFS_OFFSET  0x100000
+
 static const MemMapEntry spacemit_k3_memmap[] = {
     [SPACEMIT_K3_PCIE] =              {  0x80000000,    0x4000000 },
     [SPACEMIT_K3_ESPI_SLV_MEM] =      {  0x84000000,    0x2000000 },
@@ -120,6 +136,152 @@ static uint32_t spacemit_k3_boot_mode_value(int boot_mode)
     return boot_mode_values[boot_mode];
 }
 
+static uint32_t spacemit_k3_selected_boot_dev(int selected_boot_dev)
+{
+    static const uint32_t selected_boot_dev_values[] = {
+      [SPACEMIT_K3_SELECTED_BOOT_DEV_EMMC] =
+          SELECTED_BOOT_DEV_VALUE_EMMC,
+      [SPACEMIT_K3_SELECTED_BOOT_DEV_NOR] =
+          SELECTED_BOOT_DEV_VALUE_NOR,
+      [SPACEMIT_K3_SELECTED_BOOT_DEV_UFS] =
+          SELECTED_BOOT_DEV_VALUE_UFS,
+      [SPACEMIT_K3_SELECTED_BOOT_DEV_SD] =
+          SELECTED_BOOT_DEV_VALUE_SD,
+    };
+
+    if (selected_boot_dev < 0 ||
+          selected_boot_dev >= ARRAY_SIZE(selected_boot_dev_values)) {
+        return SELECTED_BOOT_DEV_VALUE_NOR;
+    }
+
+    return selected_boot_dev_values[selected_boot_dev];
+}
+
+static int spacemit_k3_load_fsbl(SpacemitK3State *ms, DriveInfo *di,
+                                 uint64_t bootinfo_offset,
+                                 int selected_boot_dev)
+{
+    /* Read Bootinfo block */
+    g_autofree void *bootinfo = g_malloc(0x44);
+    uint32_t spl0_offset, spl_max_size, spl_size, target_crc, computed_crc;
+    if (blk_pread(blk_by_legacy_dinfo(di), bootinfo_offset, 0x44, bootinfo, 0) <
+        0) {
+        error_report("Cannot read bootinfo from boot media");
+        return -1;
+    }
+
+    /* Check CRC of Bootinfo block */
+    target_crc = ldl_le_p(bootinfo + 0x40);
+    computed_crc = crc32(0, bootinfo, 0x40);
+
+    if (target_crc != computed_crc) {
+        error_report("Bootinfo CRC doesn't match");
+        return -1;
+    }
+
+    /* Get SPL Offset and Max Size from bootinfo */
+    spl0_offset = ldl_le_p(bootinfo + 0x20);
+    spl_max_size = ldl_le_p(bootinfo + 0x28);
+
+    if (spl_max_size < 0x1000) {
+        error_report("SPL Max Size value is too small");
+        return -1;
+    }
+
+    /*
+     * Every bootinfo block generated from the vendor
+     * BSP seems to have this as the max value, so
+     * cap it at that.
+     */
+    if (spl_max_size > 0x74000) {
+        error_report("SPL Max Size value is too big");
+        return -1;
+    }
+
+    g_autofree void *fsbl = g_malloc(spl_max_size);
+
+    /* Read SPL */
+    if (blk_pread(blk_by_legacy_dinfo(di), spl0_offset, spl_max_size, fsbl, 0) <
+        0) {
+        error_report("Cannot read FSBL from boot media");
+        return -1;
+    }
+
+    spl_size = ldq_le_p(fsbl + 0xfe0 + 0x8);
+    if (spl_size > spl_max_size - 0x1000) {
+        error_report("SPL Size is too big");
+        return -1;
+    }
+
+    /* Check CRC of SPL*/
+    target_crc = ldl_le_p(fsbl + 0xfe0 + 28);
+    computed_crc = crc32(0, fsbl + 0x1000, spl_size);
+
+    if (target_crc != computed_crc) {
+        error_report("FSBL CRC doesn't match");
+        return -1;
+    }
+
+    rom_add_blob_fixed("spacemit-k3.fsbl", fsbl + 0x1000, spl_size,
+                       ms->memmap[SPACEMIT_K3_SRAM].base + 0x1000);
+
+    /*
+     * Bootrom writes to this register to specify boot medium it picked
+     * Subsequnent stages read this register. Simulate this write
+     */
+    ms->cpu_config.selected_boot_dev =
+        spacemit_k3_selected_boot_dev(selected_boot_dev);
+    return 0;
+}
+
+static int spacemit_k3_load_fsbl_sd(SpacemitK3State *ms)
+{
+    DriveInfo *sd = drive_get(IF_SD, 0, 0);
+    if (!sd) {
+        error_report("Failed to get sd");
+        return -1;
+    }
+
+    return spacemit_k3_load_fsbl(ms, sd, SPACEMIT_K3_FSBL_SD_OFFSET,
+                                 SPACEMIT_K3_SELECTED_BOOT_DEV_SD);
+}
+
+static int spacemit_k3_load_fsbl_emmc(SpacemitK3State *ms)
+{
+    DriveInfo *emmc = drive_get(IF_SD, 0, 2);
+    if (!emmc) {
+        error_report("Failed to get emmc");
+        return -1;
+    }
+
+    return spacemit_k3_load_fsbl(ms, emmc, SPACEMIT_K3_FSBL_EMMC_OFFSET,
+                                 SPACEMIT_K3_SELECTED_BOOT_DEV_EMMC);
+}
+
+static int spacemit_k3_load_fsbl_ufs(SpacemitK3State *ms)
+{
+    DriveInfo *ufs = drive_get(IF_SCSI, 0, 0);
+    if (!ufs) {
+        error_report("Failed to get ufs");
+        return -1;
+    }
+
+    return spacemit_k3_load_fsbl(ms, ufs, SPACEMIT_K3_FSBL_UFS_OFFSET,
+                                 SPACEMIT_K3_SELECTED_BOOT_DEV_UFS);
+}
+
+static int spacemit_k3_load_fsbl_nor(SpacemitK3State *ms)
+{
+    DriveInfo *nor = drive_get(IF_MTD, 0, 0);
+    if (!nor) {
+        error_report("Failed to get nor flash");
+        return -1;
+    }
+
+    return spacemit_k3_load_fsbl(ms, nor, SPACEMIT_K3_FSBL_NOR_OFFSET,
+                                 SPACEMIT_K3_SELECTED_BOOT_DEV_NOR);
+}
+
 static void spacemit_k3_machine_done(Notifier *notifier, void *data)
 {
     SpacemitK3State *s = container_of(notifier, SpacemitK3State,
@@ -131,9 +293,65 @@ static void spacemit_k3_machine_done(Notifier *notifier, void *data)
 
     riscv_boot_info_init(&boot_info, &s->soc);
 
-    riscv_find_and_load_firmware(machine, &boot_info,
-                                 firmware_name,
-                                 &start_addr, NULL);
+    /*
+     * Load bootrom supplied via -bios.
+     * If no file is supplied, load next stage from supplied images
+     * exactly as how bootrom would.
+     */
+    if (machine->firmware && strcmp(machine->firmware, "default") &&
+        strcmp(machine->firmware, "none")) {
+        riscv_find_and_load_firmware(machine, &boot_info, firmware_name,
+                                     &start_addr, NULL);
+    } else {
+        switch (s->boot_mode) {
+        case SPACEMIT_K3_BOOT_MODE_NOR:
+            if (spacemit_k3_load_fsbl_sd(s) < 0) {
+                error_report("Booting from SD failed, trying NOR");
+                if (spacemit_k3_load_fsbl_nor(s) < 0) {
+                    error_report("Booting from NOR Failed");
+                    if (qtest_enabled()) {
+                        return;
+                    }
+                    exit(1);
+                }
+            }
+            break;
+        case SPACEMIT_K3_BOOT_MODE_EMMC:
+            if (spacemit_k3_load_fsbl_sd(s) < 0) {
+                error_report("Booting from SD failed, trying EMMC");
+                if (spacemit_k3_load_fsbl_emmc(s) < 0) {
+                    error_report("Booting from EMMC Failed");
+                    if (qtest_enabled()) {
+                        return;
+                    }
+                    exit(1);
+                }
+            }
+            break;
+        case SPACEMIT_K3_BOOT_MODE_UFS:
+            if (spacemit_k3_load_fsbl_sd(s) < 0) {
+                error_report("Booting from SD failed, trying UFS");
+                if (spacemit_k3_load_fsbl_ufs(s) < 0) {
+                    error_report("Booting from UFS Failed");
+                    if (qtest_enabled()) {
+                        return;
+                    }
+                    exit(1);
+                }
+            }
+            break;
+        case SPACEMIT_K3_BOOT_MODE_NAND:
+        case SPACEMIT_K3_BOOT_MODE_USB:
+        case SPACEMIT_K3_BOOT_MODE_UART:
+            error_report("Supply bootrom via -bios to use these boot methods");
+            if (qtest_enabled()) {
+                return;
+            }
+            exit(1);
+        }
+        s->soc.harts[0].env.resetvec =
+            s->memmap[SPACEMIT_K3_SRAM].base + 0x1000;
+    }
 }
 
 static void spacemit_k3_machine_init(MachineState *machine)
diff --git a/include/hw/misc/spacemit_k3_syscon.h b/include/hw/misc/spacemit_k3_syscon.h
index 1b45cccd9a..dafe6a7010 100644
--- a/include/hw/misc/spacemit_k3_syscon.h
+++ b/include/hw/misc/spacemit_k3_syscon.h
@@ -67,6 +67,7 @@ struct SpacemitK3CPUConfigState {
     MemoryRegion mmio;
     uint32_t regs[SPACEMIT_K3_CPU_CONFIG_SIZE >> 2];
     uint32_t boot_mode;
+    int selected_boot_dev;
 };
 
 #endif /* HW_MISC_SPACEMIT_K3_SYSCON_H */
diff --git a/include/hw/riscv/spacemit_k3.h b/include/hw/riscv/spacemit_k3.h
index aea7cf8ffb..e6bbd9bafc 100644
--- a/include/hw/riscv/spacemit_k3.h
+++ b/include/hw/riscv/spacemit_k3.h
@@ -111,4 +111,11 @@ enum {
     SPACEMIT_K3_BOOT_MODE_UART,
 };
 
+enum {
+    SPACEMIT_K3_SELECTED_BOOT_DEV_EMMC,
+    SPACEMIT_K3_SELECTED_BOOT_DEV_NOR,
+    SPACEMIT_K3_SELECTED_BOOT_DEV_UFS,
+    SPACEMIT_K3_SELECTED_BOOT_DEV_SD,
+};
+
 #endif

-- 
2.43.0


