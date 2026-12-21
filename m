Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9585606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=P8TQRQjQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xflZz-0000fZ-7R; Mon, 21 Dec 2026 17:10:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xflZx-0000cw-4V
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:10:01 -0500
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xflZu-0000Fl-C5
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:10:00 -0500
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-8b7e7436bbeso1818617b3.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797890996; x=1798495796; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FKEBYvwPVqoxsDrK/JJfmFbUCWGu0/+DKoHm3rd3GVw=;
 b=P8TQRQjQuHbJBMG61qL2L/0sDFpAT9AbiiSc1egJWd5diM8EFp1YmhE616/nHxZn5K
 VJYr8sXd1mGr3KFvXRbb2GaW7ma2Pjz6G7rWZHydO9+LPS6lhnBfnGepkfJjN59EU3n7
 DIVxwrWlrPk2HqQ1ggeUk4K1PtXtMdAh3nIdlUuoVEAUdo5KRV5ugZrmKTAwDy1j9woD
 lXZH4kcvsCw45AfNMLza4VBY5H9PA//WK6gt5hrhpK7calAV3sVfVMxcvPyPmIbHR7rf
 o8lRZ0RD80Q8SKI1aioESA/p661K4RDI8fzO5UGG3mtplh9ZC6+UFpo8827GD90KreUx
 N+7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797890996; x=1798495796;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FKEBYvwPVqoxsDrK/JJfmFbUCWGu0/+DKoHm3rd3GVw=;
 b=l0wSAOkRJMO8Ba4d0Y6ZgSeFjMlml3Nl4Y7jyK2Q4n+7P+YLH5ZcsnkYuPChOagOd6
 8S7+oh/zuZGkfxVVUTCEb759NffALW8m2CaLRnN/FaGmt1hspp5JVAKRUKEibCcfT/el
 oddXZPA4RCsqkvmtZAcoza2XlcAjYhi7KaX+L2fZus2YFrF6kFmVOOcw0Jb/OW5P/Hv0
 dMJjUVA5j/SdcnI+52TOwpuDGOM0sf6O6dKdZBooj1jZntM4Fb4geIPpFXlROa9GRvN1
 S7j9ySmDtiBB6w+vO2kRziRclnk80VclLJqAI+jsrtsW5c85ApqAOtZ9STu/nZFFWJ6E
 Pakg==
X-Gm-Message-State: AB4q+uHlSb4Uh5KHocRHjXz68JPL3K+yTCgdXDRSPxSAAQ7CxvUKb5pA
 VBg6SYJtZK4dYqtCbNH6LE3svWeijGnfuPCq/jX+y66obQlBGOp4uFCGm8xUVX/00Mw=
X-Gm-Gg: AZFdTZfkb4daylNiVk8rEHE3ehj1RolInHzyHFQwTh6u3G0iqFi6uHhT8h6vAKp4C93
 EA0FIg8AOjlxykRtVNzE78apZsbuOkSigfXgJmS0WGBZjaY3KS11Cof0hkGF1++Ydoux8nvoz9W
 uW0I3dUN+CN83MffOWILh3dPrgQ35vk6OOj1hOFxSlqC9NtLR3ZcBQ2A/K3g6IhH4YjqbiEeEU4
 KturQe0ZbaPHX4w5cHIKjd9YS1XGke8O75WXRwM6OnrFXZz7/DV/99lzslw052qTjSQal3DU/5r
 mrgRC7uN2QqTtjpFuoyJhAb3V8jALouMvaoGI1WuUs/4e107164b/AivSvbV5eVzlJEn2Va19Bf
 w5oMiaRZW81Pcl1P1/qrdQHcBxvTMH3VQ9KuGVznWb6j28TZzCCme2kxNRXxNvAcX9TvkgMx386
 kiNi91RUovLVRHTjEXvDtdV9R5O9d2DrAzhPGrRyAv6eJINH4b9tqxeFPjfH1C5VCarvFJraTOI
 fKb8uXsv8PSHsbKpVbnETa5G353Rb4RZjT5VA642Ega5aImNHo6Atdk30TR+Rk2GxMlSIKxGug/
 pqTMnBSijoXrVlGvX7x/doc2ryRm2cPQIm0ry4xPBrgKET/1R5DXzy7LB4Uve7euHQZ7S2Ullxg
 54jnQ+HSx0pLvxsdIi5ucE8B145RySw==
X-Received: by 2002:a05:690c:6808:b0:8b8:f6eb:4f6d with SMTP id
 00721157ae682-8b8f6eb51f2mr17588927b3.74.1797890996435; 
 Mon, 21 Dec 2026 14:09:56 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:ab11:99cd:85e4:d8b2])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm26919177b3.8.2026.12.21.14.09.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 14:09:56 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Mon, 21 Dec 2026 16:09:33 -0600
Subject: [PATCH v3 1/9] target/riscv: Add Spacemit X100 CPU type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-spacemit_k3-v3-1-aa515cbd887b@oss.tenstorrent.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1129;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1129.google.com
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Acked-by: Alistair Francis <alistair.francis@wdc.com>
Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
Tested-by: Zixin Wang <w1355457260@gmail.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 MAINTAINERS                     |  6 +++
 target/riscv/cpu-qom.h          |  1 +
 target/riscv/cpu.c              | 92 +++++++++++++++++++++++++++++++++++++++++
 target/riscv/cpu_vendorid.h     |  4 ++
 target/riscv/tcg/csr.h          |  3 ++
 target/riscv/tcg/meson.build    |  1 +
 target/riscv/tcg/spacemit_csr.c | 83 +++++++++++++++++++++++++++++++++++++
 7 files changed, 190 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1a9248e4ed..49e03f9e2e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1863,6 +1863,12 @@ F: hw/*/*sifive*.c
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
index 15c27f4ce4..fa6cdfc79b 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -3616,6 +3616,98 @@ static const TypeInfo riscv_cpu_type_infos[] = {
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
+        .cfg.ext_zicclsm = true,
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
+        .cfg.ext_zcd = true,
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
+        .cfg.ext_ssnpm = true,
+        .cfg.ext_sstc = true,
+        .cfg.ext_svade = true,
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
index 0000000000..1813d9f669
--- /dev/null
+++ b/target/riscv/tcg/spacemit_csr.c
@@ -0,0 +1,83 @@
+/*
+ * Spacemit X100 CSRs
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * Copyright 2026 Tenstorrent
+ * Authors: Anirudh Srinivasan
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


