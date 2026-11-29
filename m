Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED064606A31C
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=AOWQ//pu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXiPe-00011S-36; Sun, 29 Nov 2026 12:10:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXiPZ-0000zd-Ve
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:10:02 -0500
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXiPU-0005ZP-Ih
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:10:00 -0500
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b0ca1ebc8bso81781827b3.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 09:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1795972195; x=1796576995; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d7xQzn4Jf2V4KUwzltZSGilgUKyTPB3O9z50rO+WoIM=;
 b=AOWQ//puWxarzvxgkxrzagfGaOj4IpKRb2UhPDlAJlS28VL1Fy6PXaNRuEBIOduI4A
 lvgv5nWTgc43hOWh1fcI9aQlyXv4zE4GKiwotaOUrqXxRAbbMjQudP6JsrQpm7Q7JQg5
 c+mIPYCLTmAP7TbhCQKbc7BLp/rgq/I2BAwjYXPjA0yi2IOwrIs7JICkL4bItHB8Tx4s
 HzACdP/6ADhjYeDMBbZzTXMOGHvKkjjLgwNMPUt+dsmkWJGADW3jXKltE/hwANW+PN/F
 RCYKqC7SWeRAvI6T4dBNZhVzuXPf62FhR5mTHW2VpJb99Xjd85awvr5ANLPQN7Iy0DuZ
 gdaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972195; x=1796576995;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d7xQzn4Jf2V4KUwzltZSGilgUKyTPB3O9z50rO+WoIM=;
 b=lmwNNAAz1cjVeNSLQAY2Nhe2EDcc4PnTp4+LdUGho8HXsZVqIPSRE7UcS8h2bL6NoA
 y9/+5LshAp13CIK3ytY7yn18VE1e04lecmUCxvugZ6i+T71Q9/YLuJFTVZva0kYtQ+9I
 L/1P78FLTu8Orv+BL5Er2uLklvm75JcEXdRjqyfBgOvkw+q/GXNAvSGGBzljGlhboZ05
 ZaTHLW4JSYfxri6k0LaY12C7CaYno7QmBTvO0EhdIurp7/2z+GnZ4T4m79eJK4tU++CJ
 v9e9xswVQeb2xpYc37W1hwSMx/Qb5I7bXjluTwWY4P9RsDMUEIblrWNY86oMU3jNHTJw
 OebQ==
X-Gm-Message-State: APuU4Z+KkNDr+0NCrHQSomxPW9Jq0DydMslpH4M7AsDIpiaMOVX96HGn
 Rq3m9/eXmbKZMA0v4ihMtl8jZ6i5KpZ2wcXEY63qW8IRJrp6K7CYPFko6TFbabJOgIzzrPd6/uQ
 WBDK76mM=
X-Gm-Gg: AZFdTZedBaBjMcLUkn6hPedhNoaysnTpVnNT5SSN0M+i0ndRqmFowtF/drBI2HR2eEc
 7LQT6503e+ITwTjoYQme6t1XdFdWlJrZjspQT3ULpACtZ6xaq6Eudxgj/cVIWHJx4f8AdmGub1i
 CiJVZUHTdGDkoC47yz9tRaJ5ATj3SJzUWf0VJl8w84aJZ9ySjgOCuOtGm/Lo3l1RIh72bLw2vsy
 HF7MXc8wjCqGZDuyKuA4pIwdZSlIVhSb369++NVcQE1AUFRjmpj1pf51z7zfpjpEstDQ5hwvuSa
 DwlxSIFko9E7p9EmyjrU8ThKZrsIJaC3B0J6UaVsfBBzymFqsIGgNIzXVsEpAYqL5IBOTRullxg
 uA9Y14E16Rfj74iJQhzeqvLm18uOEKjU3acca3QoR8p8pnsUGfvJ16IwL/xSXV1QeUH+4nCttnh
 pLu1VvDNmmagNWjrODKW9XyvA48bz4SINruoeqoOhW8kl6549nmf8ZQRtNytDFY4h4gzHlHD8+W
 QEhRXbJl67WHrOAf4o9Fmt8+94cU8/nu/yJZcayJO6ze+FVngxUaUg7jJFOSKdexApX0VmpAiVd
 rGaxAKHiCiWVYNeofy7weIbJSf2kGMh/9yHE/+J36M2mJr2RzBqOwfdn9XDR0VzXDP4GauJQdJp
 Uidw8HKwu
X-Received: by 2002:a05:690c:3703:b0:8b4:cba5:fd6d with SMTP id
 00721157ae682-8b520556149mr119163257b3.66.1795972194906; 
 Sun, 29 Nov 2026 09:09:54 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:c9dd:5601:d0c8:5eb6])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b52028d160sm120348927b3.10.2026.11.29.09.09.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:09:54 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sun, 29 Nov 2026 11:09:20 -0600
Subject: [PATCH v2 1/9] target/riscv: Add Spacemit X100 CPU type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-spacemit_k3-v2-1-462c078463e9@oss.tenstorrent.com>
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
In-Reply-To: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Jeuk Kim <jeuk20.kim@samsung.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net, 
 tgamblin@baylibre.com, w1355457260@gmail.com
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112e;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112e.google.com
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adds a CPU definition for the X100 cores present in the Spacemit K3 SoC.
The CPU definition is based on information from datasheet[1] and Linux
device tree. The custom CSRs are based on what the Spacemit K3 bootrom,
U-Boot SPL and OpenSBI write to during the boot process.

[1] https://github.com/spacemit-com/docs-chip/tree/main/en/key_stone/k3

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 MAINTAINERS                     |  6 +++
 target/riscv/cpu-qom.h          |  1 +
 target/riscv/cpu.c              | 88 +++++++++++++++++++++++++++++++++++++++++
 target/riscv/cpu_vendorid.h     |  4 ++
 target/riscv/tcg/csr.h          |  3 ++
 target/riscv/tcg/meson.build    |  1 +
 target/riscv/tcg/spacemit_csr.c | 82 ++++++++++++++++++++++++++++++++++++++
 7 files changed, 185 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 40bf63651c..a9dbb39815 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1854,6 +1854,12 @@ F: hw/*/*sifive*.c
 F: include/hw/*/*sifive*.h
 F: tests/functional/riscv64/test_sifive_u.py
 
+Spacemit Machines
+M: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
+L: qemu-riscv@nongnu.org
+S: Supported
+F: target/riscv/tcg/spacemit_csr.c
+
 Tenstorrent Machines
 M: Joel Stanley <joel@jms.id.au>
 M: Nicholas Piggin <npiggin@gmail.com>
diff --git a/target/riscv/cpu-qom.h b/target/riscv/cpu-qom.h
index 61234842e3..d88a56f514 100644
--- a/target/riscv/cpu-qom.h
+++ b/target/riscv/cpu-qom.h
@@ -56,6 +56,7 @@
 #define TYPE_RISCV_CPU_THEAD_C908       RISCV_CPU_TYPE_NAME("thead-c908")
 #define TYPE_RISCV_CPU_THEAD_C908V      RISCV_CPU_TYPE_NAME("thead-c908v")
 #define TYPE_RISCV_CPU_VEYRON_V1        RISCV_CPU_TYPE_NAME("veyron-v1")
+#define TYPE_RISCV_CPU_SPACEMIT_X100    RISCV_CPU_TYPE_NAME("spacemit-x100")
 #define TYPE_RISCV_CPU_TT_ASCALON       RISCV_CPU_TYPE_NAME("tt-ascalon")
 #define TYPE_RISCV_CPU_XIANGSHAN_NANHU  RISCV_CPU_TYPE_NAME("xiangshan-nanhu")
 #define TYPE_RISCV_CPU_XIANGSHAN_KMH    RISCV_CPU_TYPE_NAME("xiangshan-kunminghu")
diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 15c27f4ce4..03a44452d4 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -3616,6 +3616,94 @@ static const TypeInfo riscv_cpu_type_infos[] = {
         .misa_mxl_max = MXL_RV64,
     ),
 
+    DEFINE_RISCV_CPU(TYPE_RISCV_CPU_SPACEMIT_X100, TYPE_RISCV_VENDOR_CPU,
+        .misa_mxl_max = MXL_RV64,
+        .misa_ext = RVG | RVB | RVC | RVS | RVU | RVH | RVV,
+        .priv_spec = PRIV_VERSION_1_13_0,
+        .vext_spec = VEXT_VERSION_1_00_0,
+#if !defined(CONFIG_USER_ONLY)
+        .cfg.pmp_granularity = 1 << 12,
+        /*
+         * QEMU doesn't allow setting this yet
+         * .cfg.pmp_addr_bits = 38,
+         */
+        .custom_csrs = spacemit_csr_list,
+        .num_triggers = 4,
+        .cfg.ext_sdtrig = true,
+#endif
+
+        /* ISA extensions */
+        .cfg.mmu = true,
+        .cfg.vlenb = 256 >> 3,
+        .cfg.elen = 64,
+        .cfg.pmp = true,
+        .cfg.pmp_regions = 16,
+        .cfg.cbom_blocksize = 64,
+        .cfg.cbop_blocksize = 64,
+        .cfg.cboz_blocksize = 64,
+        .cfg.ext_zic64b = true,
+        .cfg.ext_zicbom = true,
+        .cfg.ext_zicbop = true,
+        .cfg.ext_zicboz = true,
+        .cfg.ext_zicntr = true,
+        .cfg.ext_zicond = true,
+        .cfg.ext_zicsr = true,
+        .cfg.ext_zifencei = true,
+        .cfg.ext_zihintntl = true,
+        .cfg.ext_zihintpause = true,
+        .cfg.ext_zihpm = true,
+        .cfg.ext_zimop = true,
+        .cfg.ext_zawrs = true,
+        .cfg.ext_zfa = true,
+        .cfg.ext_zfbfmin = true,
+        .cfg.ext_zfh = true,
+        .cfg.ext_zfhmin = true,
+        .cfg.ext_zcb = true,
+        .cfg.ext_zcmop = true,
+        .cfg.ext_zba = true,
+        .cfg.ext_zbb = true,
+        .cfg.ext_zbc = true,
+        .cfg.ext_zbs = true,
+        .cfg.ext_zkt = true,
+        .cfg.ext_zvbb = true,
+        .cfg.ext_zvbc = true,
+        .cfg.ext_zvfbfmin = true,
+        .cfg.ext_zvfbfwma = true,
+        .cfg.ext_zvfh = true,
+        .cfg.ext_zvfhmin = true,
+        .cfg.ext_zvkb = true,
+        .cfg.ext_zvkg = true,
+        .cfg.ext_zvkn = true,
+        .cfg.ext_zvknc = true,
+        .cfg.ext_zvkned = true,
+        .cfg.ext_zvkng = true,
+        .cfg.ext_zvknha = true,
+        .cfg.ext_zvknhb = true,
+        .cfg.ext_zvks = true,
+        .cfg.ext_zvksc = true,
+        .cfg.ext_zvksed = true,
+        .cfg.ext_zvksg = true,
+        .cfg.ext_zvksh = true,
+        .cfg.ext_zvkt = true,
+        .cfg.ext_smaia = true,
+        .cfg.ext_smcntrpmf = true,
+        .cfg.ext_smstateen = true,
+        .cfg.ext_ssaia = true,
+        .cfg.ext_sscofpmf = true,
+        .cfg.ext_sstc = true,
+        .cfg.ext_svinval = true,
+        .cfg.ext_svnapot = true,
+        .cfg.ext_svpbmt = true,
+
+        .cfg.mvendorid = SPACEMIT_VENDOR_ID,
+        .cfg.marchid = SPACEMIT_X100_MARCHID,
+        .cfg.mimpid = SPACEMIT_X100_MIMPID,
+
+        .cfg.pmu_mask = MAKE_64BIT_MASK(3, 16),
+
+        .cfg.max_satp_mode = VM_1_10_SV39,
+    ),
+
     DEFINE_RISCV_CPU(TYPE_RISCV_CPU_THEAD_C906, TYPE_RISCV_VENDOR_CPU,
         .misa_mxl_max = MXL_RV64,
         .misa_ext = RVG | RVC | RVS | RVU,
diff --git a/target/riscv/cpu_vendorid.h b/target/riscv/cpu_vendorid.h
index 751a13aace..885604604d 100644
--- a/target/riscv/cpu_vendorid.h
+++ b/target/riscv/cpu_vendorid.h
@@ -10,4 +10,8 @@
 
 #define TENSTORRENT_VENDOR_ID   0x7a1
 
+#define SPACEMIT_VENDOR_ID      0x710
+#define SPACEMIT_X100_MARCHID   0x8000000058000002
+#define SPACEMIT_X100_MIMPID    0x33d8a600
+
 #endif /*  TARGET_RISCV_CPU_VENDORID_H */
diff --git a/target/riscv/tcg/csr.h b/target/riscv/tcg/csr.h
index 53ba3b4a4d..e2515a9e4c 100644
--- a/target/riscv/tcg/csr.h
+++ b/target/riscv/tcg/csr.h
@@ -81,6 +81,9 @@ bool riscv_csr_is_vpu(int csrno);
 void riscv_get_csr_ops(int csrno, riscv_csr_operations *ops);
 void riscv_set_csr_ops(int csrno, const riscv_csr_operations *ops);
 
+/* In spacemit_csr.c */
+extern const RISCVCSR spacemit_csr_list[];
+
 /* In th_csr.c */
 extern const RISCVCSR th_csr_list[];
 
diff --git a/target/riscv/tcg/meson.build b/target/riscv/tcg/meson.build
index 86805b30cb..3d7fc5fcc7 100644
--- a/target/riscv/tcg/meson.build
+++ b/target/riscv/tcg/meson.build
@@ -24,6 +24,7 @@ riscv_system_ss.add(files(
   'mips_csr.c',
   'pmp.c',
   'pmu.c',
+  'spacemit_csr.c',
   'th_csr.c',
 ))
 
diff --git a/target/riscv/tcg/spacemit_csr.c b/target/riscv/tcg/spacemit_csr.c
new file mode 100644
index 0000000000..8f7a9b9418
--- /dev/null
+++ b/target/riscv/tcg/spacemit_csr.c
@@ -0,0 +1,82 @@
+/*
+ * Spacemit X100 CSRs
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright 2026 Anirudh Srinivasan
+ */
+
+#include "qemu/osdep.h"
+#include "cpu.h"
+#include "cpu_vendorid.h"
+#include "csr.h"
+
+#define CSR_SPACEMIT_TCMCFG   0x5db
+#define CSR_SPACEMIT_MSETUP   0x7c0
+#define CSR_SPACEMIT_MHCR     0x7c1
+#define CSR_SPACEMIT_MHCOR    0x7c2
+#define CSR_SPACEMIT_PMACFG0  0x7de
+#define CSR_SPACEMIT_PMAADDR8 0x7e8
+#define CSR_SPACEMIT_ML2SETUP 0x7f0
+#define CSR_SPACEMIT_ML2HINT  0x7f7
+#define CSR_SPACEMIT_MVMD1    0xbf9
+
+static RISCVException read_zero(CPURISCVState *env, int csrno,
+                                target_ulong *val)
+{
+    *val = 0;
+
+    return RISCV_EXCP_NONE;
+}
+
+static RISCVException write_none(CPURISCVState *env, int csrno,
+                                 target_ulong val, uintptr_t ra)
+{
+    return RISCV_EXCP_NONE;
+}
+
+static RISCVException any_x100(CPURISCVState *env, int csrno)
+{
+    if (env_archcpu(env)->cfg.mimpid != SPACEMIT_X100_MIMPID ||
+      env_archcpu(env)->cfg.marchid != SPACEMIT_X100_MARCHID) {
+        return RISCV_EXCP_ILLEGAL_INST;
+    }
+
+    return RISCV_EXCP_NONE;
+}
+
+static bool test_spacemit_mvendorid(RISCVCPU *cpu)
+{
+    return cpu->cfg.mvendorid == SPACEMIT_VENDOR_ID;
+}
+
+const RISCVCSR spacemit_csr_list[] = {
+    { .csrno = CSR_SPACEMIT_TCMCFG,
+      .insertion_test = test_spacemit_mvendorid,
+      .csr_ops = { "tcmcfg", any_x100, read_zero, write_none } },
+    { .csrno = CSR_SPACEMIT_MSETUP,
+      .insertion_test = test_spacemit_mvendorid,
+      .csr_ops = { "msetup", any_x100, read_zero, write_none } },
+    { .csrno = CSR_SPACEMIT_MHCR,
+      .insertion_test = test_spacemit_mvendorid,
+      .csr_ops = { "mhcr", any_x100, read_zero, write_none } },
+    { .csrno = CSR_SPACEMIT_MHCOR,
+      .insertion_test = test_spacemit_mvendorid,
+      .csr_ops = { "mhcor", any_x100, read_zero, write_none } },
+    { .csrno = CSR_SPACEMIT_PMACFG0,
+      .insertion_test = test_spacemit_mvendorid,
+      .csr_ops = { "pmacfg0", any_x100, read_zero, write_none } },
+    { .csrno = CSR_SPACEMIT_PMAADDR8,
+      .insertion_test = test_spacemit_mvendorid,
+      .csr_ops = { "pmaaddr8", any_x100, read_zero, write_none } },
+    { .csrno = CSR_SPACEMIT_ML2SETUP,
+      .insertion_test = test_spacemit_mvendorid,
+      .csr_ops = { "ml2setup", any_x100, read_zero, write_none } },
+    { .csrno = CSR_SPACEMIT_ML2HINT,
+      .insertion_test = test_spacemit_mvendorid,
+      .csr_ops = { "ml2hint", any_x100, read_zero, write_none } },
+    { .csrno = CSR_SPACEMIT_MVMD1,
+      .insertion_test = test_spacemit_mvendorid,
+      .csr_ops = { "mvmd1", any_x100, read_zero, write_none } },
+    { }
+};

-- 
2.43.0


