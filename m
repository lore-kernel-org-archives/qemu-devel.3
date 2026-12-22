Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C269606A681
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqSzhSmT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoC2-0004C4-Lq; Mon, 21 Dec 2026 19:57:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBg-0003s7-At
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:09 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBc-0002oY-If
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:08 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so106099b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901023; x=1798505823; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zUMECzc0a3vSIji1Xr8hsIaH0ZtGseZ5S3/dsNYh6J4=;
 b=vqSzhSmTYLaTlVXPYjzhtszWOeqbHNbDTyQkSakdkPMSKaXX5aO1eaHkbXxST8nHsZ
 Iq4YgzG2jPHTOomoL3kSNuecqXPlcMoahoqx/bzyLco/ITvYpWWYYYJ24zQRxd8IBiJl
 MmG3FPBU06Hx/t2rVh+Byewa5Gt4iBBfZUHDO6eTSS4QNdU03Ig8fGQU9/AXcdE+H6mD
 RCtdv1lDRLOPzPodwCqoqDCCVOOpmX/ktSuLgOKeYJ02C+Wk8OmOadeEJE1NoQ0kqbfv
 AmS+iup2Ff0A0pi0O52TdGGxFUgrj2OEhbCFSCu8V7KW8LyMSA3ydKzPHLV2I3J13lyz
 FbNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901023; x=1798505823;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zUMECzc0a3vSIji1Xr8hsIaH0ZtGseZ5S3/dsNYh6J4=;
 b=VpzZSOF/gSMwWWI/SZzbo/4zc1dlBg/1g5gmU+gG6chpDPrJErNZD8o+qRKJFim+//
 rpR8jXoE0dJJ4JwamreLA2+fPGbHQmbM7fEaaZw94R2N0YslsWBuaVUAcND9sDcRYmGx
 mni8ZoVicyKLQS3We+zzlqueLfvDEkD6i0AHKg8LUJ/nrPqBF4uSn2jYFeUfohbZtsON
 UrGGwISPJTh8KYhuuIoOZQpom7oQ/vBdl/L+dBpKbc07RbvDZbDyxukjeHm8R8NIyx6C
 uPMPWiA0X/+kHEYSrfdPdLgVBJsuFClByPkuokfOnF/cOpNohTQby7LfN3fdYuuHcAOi
 uF6w==
X-Gm-Message-State: AB4q+uGIlBPQ2HKLDzW0yBvQ5+rR1oV2WcNgVFCl3EFT6hdj6BjGf243
 t30DbOotHMs7WDsmkIpsyS6OUdyUJrtDLdZ1NUOTyPvVyoOEtTYCw5b9s8A0e/AH
X-Gm-Gg: AZFdTZfMtyrEJHJcceayDRdqlpYQO0rrke4M8f4WKirEwWtPmItCvgGUCuotmmo2yl2
 AU2idoVMWXi2RVrJCZt+9mfgBP0+RvUk9j99pIlbk45yyD5L5OOyCleN8rSXW7vrarJKDz7KMdA
 NvEZ0nQS3WA1GrVmfZVULwy8W/5L58x2gucOh73DL0EcwdffXRPP0hunIIAS5mI4zswRwfACYjv
 gTWLIilIsOqkv6jO0XxyHz0q27EBM6SXS7C7f6ALp5hwoELNrnb3n6KY7BhIB9TUUeIMM/vcixz
 85mfodIgwrSmLreiXjE+pWDd9b7vDDJRrKEUQS0BUEenBJUfHCr8dN/s71hamQKhAkxTo/orVQs
 U+FlmoRWb9HJ2/NfuDr/BhA3ahjpVkD+CiEoTO0NX9Kn/xbAo+UFLcz506Nombc1Rkyj4uNoDC1
 LTRDR/eWZ/1vr23xJrFTFyLhQWQ4TjvY2PL8Eb7qi39UMHhjVPCDoedq5fJa9OO7DHULEk7qn6r
 KRO6TmNoAdT+5sHOpkSkgkS7EliYZJWhKCEqjEIVogeNTEGKgKzEhfH3+y1nQh22jjXiaTn4B+F
 VIkPnl7Pv/n5DPbF8ufmJsYJnQZUtaloGqQich+SHjbk52h307eNvkI0froAkbEARwYi
X-Received: by 2002:a05:6a00:4107:b0:8bf:cc92:55c0 with SMTP id
 d2e1a72fcca58-8f274e03878mr300564b3a.37.1797901023183; 
 Mon, 21 Dec 2026 16:57:03 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:02 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Kangjie Huang <flamboyant.h.01@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 74/91] hw/riscv/k230: Attach a standard SPI NOR flash
Date: Tue, 22 Dec 2026 10:51:05 +1000
Message-ID: <20261222005122.284896-75-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kangjie Huang <flamboyant.h.01@gmail.com>

Add an optional `spi-flash` machine property and attach the selected
M25P80-compatible flash device to logical spi0 CS0.

Add qtests covering the Standard 1-1-1 JEDEC ID read, a read at a fixed
address, and an EEPROM read with a multi-byte command and a non-zero
address.

Standard 1-1-1 transfers against the attached flash were also manually
verified through the U-Boot and Linux SPI paths of the K230 SDK.

Enhanced SPI, IDMA and XIP paths are out of scope for this series.

Signed-off-by: Kangjie Huang <flamboyant.h.01@gmail.com>
Message-ID: <20260831-t_v4_spi_patch-v4-3-370d416f26b5@gmail.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 docs/system/riscv/k230.rst      |  1 +
 include/hw/riscv/k230.h         |  2 +
 hw/riscv/k230.c                 | 66 ++++++++++++++++++++++++++
 tests/qtest/k230-dwc-ssi-test.c | 83 +++++++++++++++++++++++++++++++++
 hw/riscv/Kconfig                |  1 +
 5 files changed, 153 insertions(+)

diff --git a/docs/system/riscv/k230.rst b/docs/system/riscv/k230.rst
index 0c28d24e123a..13d595c24c87 100644
--- a/docs/system/riscv/k230.rst
+++ b/docs/system/riscv/k230.rst
@@ -24,6 +24,7 @@ The ``k230`` machine supports the following devices:
 * System Direct Memory Access (SDMA)
 * GZIP Decompress Engine (Decomp_gzip)
 * 3 DWC SSI controllers (Standard SPI mode)
+* Optional SPI NOR flash on spi0 CS0
 
 Boot options
 ------------
diff --git a/include/hw/riscv/k230.h b/include/hw/riscv/k230.h
index fdabf454be01..9b581ff3e016 100644
--- a/include/hw/riscv/k230.h
+++ b/include/hw/riscv/k230.h
@@ -59,6 +59,8 @@ typedef struct K230MachineState {
     /*< public >*/
     K230SoCState soc;
     Notifier machine_done;
+
+    char *spi_flash_model;
 } K230MachineState;
 
 enum {
diff --git a/hw/riscv/k230.c b/hw/riscv/k230.c
index ceab4fe559e7..fdfb8f2bddf5 100644
--- a/hw/riscv/k230.c
+++ b/hw/riscv/k230.c
@@ -21,7 +21,9 @@
 #include "system/device_tree.h"
 #include "system/system.h"
 #include "system/memory.h"
+#include "system/blockdev.h"
 #include "target/riscv/cpu.h"
+#include "hw/block/flash.h"
 #include "hw/core/loader.h"
 #include "hw/core/sysbus.h"
 #include "hw/riscv/k230.h"
@@ -30,6 +32,7 @@
 #include "hw/intc/sifive_plic.h"
 #include "hw/char/serial-mm.h"
 #include "hw/misc/unimp.h"
+#include "hw/ssi/ssi.h"
 
 /* Align K230_SDK k230_canmv_defconfig */
 #define K230_DIRECT_OPENSBI_ADDR 0x8000000
@@ -579,6 +582,49 @@ static void k230_firmware_boot(K230MachineState *s, MachineState *machine)
                               memmap[K230_DEV_BOOTROM].size, 0, 0);
 }
 
+static char *k230_machine_get_spi_flash(Object *obj, Error **errp)
+{
+    K230MachineState *s = RISCV_K230_MACHINE(obj);
+
+    return g_strdup(s->spi_flash_model);
+}
+
+static void k230_machine_set_spi_flash(Object *obj, const char *value,
+                                       Error **errp)
+{
+    K230MachineState *s = RISCV_K230_MACHINE(obj);
+
+    g_free(s->spi_flash_model);
+    s->spi_flash_model = g_strdup(value);
+}
+
+static void k230_connect_spi_flash(DwcSsiState *ssi, unsigned int cs,
+                                   const char *flash_type, DriveInfo *dinfo)
+{
+    ObjectClass *flash_class;
+    DeviceState *flash;
+    qemu_irq flash_cs;
+
+    flash_class = module_object_class_by_name(flash_type);
+    if (!flash_class || object_class_is_abstract(flash_class) ||
+        !object_class_dynamic_cast(flash_class, TYPE_M25P80)) {
+        error_report("'%s' is either abstract or not a subtype of m25p80",
+                     flash_type);
+        exit(EXIT_FAILURE);
+    }
+
+    flash = qdev_new(flash_type);
+
+    if (dinfo) {
+        qdev_prop_set_drive(flash, "drive", blk_by_legacy_dinfo(dinfo));
+    }
+
+    qdev_realize_and_unref(flash, BUS(ssi->spi), &error_fatal);
+
+    flash_cs = qdev_get_gpio_in_named(flash, SSI_GPIO_CS, 0);
+    qdev_connect_gpio_out_named(DEVICE(ssi), "cs", cs, flash_cs);
+}
+
 static void k230_machine_done(Notifier *notifier, void *data)
 {
     K230MachineState *s = container_of(notifier, K230MachineState,
@@ -610,6 +656,12 @@ static void k230_machine_init(MachineState *machine)
                             TYPE_RISCV_K230_SOC);
     qdev_realize(DEVICE(&s->soc), NULL, &error_fatal);
 
+    if (s->spi_flash_model) {
+        k230_connect_spi_flash(&s->soc.dwc_ssi[2], 0,
+                               s->spi_flash_model,
+                               drive_get(IF_MTD, 0, 0));
+    }
+
     /* Data Memory */
     memory_region_add_subregion(sys_mem, memmap[K230_DEV_DDRC].base,
                                 machine->ram);
@@ -622,6 +674,13 @@ static void k230_machine_instance_init(Object *obj)
 {
 }
 
+static void k230_machine_instance_finalize(Object *obj)
+{
+    K230MachineState *s = RISCV_K230_MACHINE(obj);
+
+    g_clear_pointer(&s->spi_flash_model, g_free);
+}
+
 static void k230_machine_class_init(ObjectClass *oc, const void *data)
 {
     MachineClass *mc = MACHINE_CLASS(oc);
@@ -631,6 +690,12 @@ static void k230_machine_class_init(ObjectClass *oc, const void *data)
     mc->default_cpus = 1;
     mc->default_ram_id = "riscv.K230.ram"; /* DDR */
     mc->default_ram_size = memmap[K230_DEV_DDRC].size;
+
+    object_class_property_add_str(oc, "spi-flash",
+                                  k230_machine_get_spi_flash,
+                                  k230_machine_set_spi_flash);
+    object_class_property_set_description(
+        oc, "spi-flash", "Attach an M25P80-compatible flash to spi0 CS0");
 }
 
 static const TypeInfo k230_machine_typeinfo = {
@@ -638,6 +703,7 @@ static const TypeInfo k230_machine_typeinfo = {
     .parent     = TYPE_MACHINE,
     .class_init = k230_machine_class_init,
     .instance_init = k230_machine_instance_init,
+    .instance_finalize = k230_machine_instance_finalize,
     .instance_size = sizeof(K230MachineState),
 };
 
diff --git a/tests/qtest/k230-dwc-ssi-test.c b/tests/qtest/k230-dwc-ssi-test.c
index 42e3190cb414..a0ec58067968 100644
--- a/tests/qtest/k230-dwc-ssi-test.c
+++ b/tests/qtest/k230-dwc-ssi-test.c
@@ -80,6 +80,7 @@
 #define K230_SSI_XIP_MODE_BITS          0x0fc
 
 #define K230_SSI_FIFO_DEPTH             256
+#define K230_SSI_FLASH_SIZE              MiB
 
 typedef struct K230SsiInstance {
     uint64_t base;
@@ -593,7 +594,87 @@ static void test_icr_total_clear(void)
     qtest_quit(qts);
 }
 
+static void test_flash_jedec_id(void)
+{
+    QTestState *qts = qtest_init("-machine k230,spi-flash=m25p80");
+    uint32_t id;
+
+    k230_ssi_configure(qts, K230_SPI0_BASE, K230_SSI_TMOD_TR, 8, 0);
+    k230_ssi_enable_cs(qts, K230_SPI0_BASE, BIT(0));
+
+    /* JEDEC RDID (0x9f): m25p80 reports 0x20 0x20 0x14. */
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x9f);
+    (void)k230_ssi_read_frame(qts, K230_SPI0_BASE);
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x00);
+    id = k230_ssi_read_frame(qts, K230_SPI0_BASE);
+    g_assert_cmphex(id & 0xff, ==, 0x20);
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x00);
+    id = k230_ssi_read_frame(qts, K230_SPI0_BASE);
+    g_assert_cmphex(id & 0xff, ==, 0x20);
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x00);
+    id = k230_ssi_read_frame(qts, K230_SPI0_BASE);
+    g_assert_cmphex(id & 0xff, ==, 0x14);
+
+    qtest_quit(qts);
+}
+
+static void test_flash_fixed_read(void)
+{
+    QTestState *qts = qtest_init("-machine k230,spi-flash=m25p80");
+    g_autofree uint8_t *image = g_malloc(K230_SSI_FLASH_SIZE);
+    g_autofree char *flash_path = NULL;
+    uint32_t byte;
+    int fd;
+
+    k230_ssi_configure(qts, K230_SPI0_BASE, K230_SSI_TMOD_TR, 8, 0);
+    k230_ssi_enable_cs(qts, K230_SPI0_BASE, BIT(0));
+
+    /* Standard 1-1-1 READ (0x03) at address 0x000000. */
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x03);
+    (void)k230_ssi_read_frame(qts, K230_SPI0_BASE);
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x00);
+    (void)k230_ssi_read_frame(qts, K230_SPI0_BASE);
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x00);
+    (void)k230_ssi_read_frame(qts, K230_SPI0_BASE);
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x00);
+    (void)k230_ssi_read_frame(qts, K230_SPI0_BASE);
+
+    /* Without a backend the flash is erased and reads back 0xff. */
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x00);
+    byte = k230_ssi_read_frame(qts, K230_SPI0_BASE);
+    g_assert_cmphex(byte & 0xff, ==, 0xff);
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x00);
+    byte = k230_ssi_read_frame(qts, K230_SPI0_BASE);
+    g_assert_cmphex(byte & 0xff, ==, 0xff);
+
+    qtest_quit(qts);
 
+    memset(image, 0xff, K230_SSI_FLASH_SIZE);
+    image[0x123] = 0x5a;
+    image[0x124] = 0xc3;
+    fd = g_file_open_tmp("qtest-k230-ssi-XXXXXX", &flash_path, NULL);
+    g_assert_cmpint(fd, >=, 0);
+    close(fd);
+    g_assert_true(g_file_set_contents(flash_path, (char *)image,
+                                      K230_SSI_FLASH_SIZE, NULL));
+
+    qts = qtest_initf("-machine k230,spi-flash=m25p80 "
+                      "-drive file=%s,format=raw,if=mtd", flash_path);
+    k230_ssi_configure(qts, K230_SPI0_BASE, K230_SSI_TMOD_EEPROM_READ,
+                       8, 1);
+    k230_ssi_writel(qts, K230_SPI0_BASE, K230_SSI_SSIENR, 1);
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x03);
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x00);
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x01);
+    k230_ssi_write_frame(qts, K230_SPI0_BASE, 0x23);
+    k230_ssi_writel(qts, K230_SPI0_BASE, K230_SSI_SER, BIT(0));
+    k230_ssi_wait_mask(qts, K230_SPI0_BASE, K230_SSI_RXFLR,
+                       UINT32_MAX, 2);
+    g_assert_cmphex(k230_ssi_read_frame(qts, K230_SPI0_BASE), ==, 0x5a);
+    g_assert_cmphex(k230_ssi_read_frame(qts, K230_SPI0_BASE), ==, 0xc3);
+    qtest_quit(qts);
+    g_assert_cmpint(g_unlink(flash_path), ==, 0);
+}
 
 static void test_unsupported_registers(void)
 {
@@ -633,5 +714,7 @@ int main(int argc, char **argv)
     qtest_add_func("/k230-dwc-ssi/icr-total-clear", test_icr_total_clear);
     qtest_add_func("/k230-dwc-ssi/unsupported-registers",
                    test_unsupported_registers);
+    qtest_add_func("/k230-dwc-ssi/flash-jedec-id", test_flash_jedec_id);
+    qtest_add_func("/k230-dwc-ssi/flash-fixed-read", test_flash_fixed_read);
     return g_test_run();
 }
diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index a7769887010f..ccdd27d250d5 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -190,6 +190,7 @@ config K230
     select K230_GSDMA
     select K230_DECOMP_GZIP
     select DWC_SSI
+    select SSI_M25P80
 
 config SOPHGO_CV1800B
     bool
-- 
2.56.1


