Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAD4606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oiHbu7FB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcOsn-0003l6-EJ; Sat, 12 Dec 2026 10:19:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcOsh-0003hy-NZ; Sat, 12 Dec 2026 10:19:28 -0500
Received: from [115.124.30.98] (helo=out30-98.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xcOsb-00078d-Hr; Sat, 12 Dec 2026 10:19:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797088746; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=LUjW2/n11lb1gAsAcDkYlMKPzhh1FP+N5INpg2G5zRM=;
 b=oiHbu7FBiMeqJ1TFu3D/zS4u5uJffoIFPdaExNCAlOiieHM+E8NZpr76sJHa3Q0KCXjt3V8r+D+O1kJuFbtpY6okpoTzunhLuRM7PEOlYHK8kNse35MbFMU9xiVagmKMnw/f6LZKOxEbeFUpYfyPeaGBfQDLMBMh3NBnboODU/A=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R121e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033040069076;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0XH0D3u5_1797088743; 
Received: from localhost.localdomain(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XH0D3u5_1797088743 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 12 Dec 2026 23:19:04 +0800
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
Subject: [PATCH v9 1/9] target/riscv: Model Smsd configuration and state
Date: Sat, 12 Dec 2026 23:18:38 +0800
Message-Id: <b6fc08c1dc93b0b4f50b68615518347888d99371.1797007500.git.zhiwei_liu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <cover.1797007500.git.zhiwei_liu@linux.alibaba.com>
References: <cover.1797007500.git.zhiwei_liu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.98 (deferred)
Received-SPF: pass client-ip=115.124.30.98;
 envelope-from=zhiwei_liu@linux.alibaba.com;
 helo=out30-98.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unify Smsdid and Smmpt under experimental Smsd. Model SDIDLEN 0..6,
Bare SDID retention, NZR fields and read-only-zero msdcfg. Legalize
unsupported MODE values and align the Smmpt64 root. Flush cached
translations when the domain or MPT context changes. Reset and
serialize the new state. Fold in the original smrnmi ordering fix.

Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
---
 target/riscv/cpu.c                | 45 ++++++++++++++++++-
 target/riscv/cpu.h                |  7 +++
 target/riscv/cpu_bits.h           | 27 ++++++++++++
 target/riscv/cpu_cfg_fields.h.inc |  2 +
 target/riscv/machine.c            | 21 +++++++++
 target/riscv/riscv_smmpt.h        | 26 +++++++++++
 target/riscv/tcg/csr.c            | 72 +++++++++++++++++++++++++++++++
 target/riscv/tcg/tcg-cpu.c        |  5 +++
 8 files changed, 204 insertions(+), 1 deletion(-)
 create mode 100644 target/riscv/riscv_smmpt.h

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 15c27f4ce4..25b3a9eab2 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -270,9 +270,10 @@ const RISCVIsaExtData isa_edata_arr[] = {
     ISA_EXT_DATA_ENTRY(smdbltrp, PRIV_VERSION_1_13_0, ext_smdbltrp),
     ISA_EXT_DATA_ENTRY(smepmp, PRIV_VERSION_1_12_0, ext_smepmp),
     ISA_EXT_DATA_ENTRY(smpmpmt, PRIV_VERSION_1_12_0, ext_smpmpmt),
-    ISA_EXT_DATA_ENTRY(smrnmi, PRIV_VERSION_1_12_0, ext_smrnmi),
     ISA_EXT_DATA_ENTRY(smmpm, PRIV_VERSION_1_13_0, ext_smmpm),
     ISA_EXT_DATA_ENTRY(smnpm, PRIV_VERSION_1_13_0, ext_smnpm),
+    ISA_EXT_DATA_ENTRY(smrnmi, PRIV_VERSION_1_12_0, ext_smrnmi),
+    ISA_EXPERIMENTAL_EXT_DATA_ENTRY(smsd, PRIV_VERSION_1_13_0, ext_smsd),
     ISA_EXT_DATA_ENTRY(smstateen, PRIV_VERSION_1_12_0, ext_smstateen),
     ISA_EXT_DATA_ENTRY(ssaia, PRIV_VERSION_1_12_0, ext_ssaia),
     ISA_EXT_DATA_ENTRY(ssccfg, PRIV_VERSION_1_13_0, ext_ssccfg),
@@ -1025,6 +1026,9 @@ static void riscv_cpu_reset_hold(Object *obj, ResetType type)
     env->pc = env->resetvec;
     env->bins = 0;
     env->two_stage_lookup = false;
+    env->mptmode = SMMPTBARE;
+    env->sdid = 0;
+    env->mptppn = 0;
 
     env->menvcfg = (cpu->cfg.ext_svpbmt ? MENVCFG_PBMTE : 0) |
                    (!cpu->cfg.ext_svade && cpu->cfg.ext_svadu ?
@@ -1547,6 +1551,7 @@ static void riscv_cpu_init(Object *obj)
     cpu->cfg.pmu_mask = MAKE_64BIT_MASK(3, 16);
     cpu->cfg.vlenb = 128 >> 3;
     cpu->cfg.elen = 64;
+    cpu->cfg.sdidlen = MMPT_SDIDLEN_MAX;
     cpu->cfg.cbom_blocksize = 64;
     cpu->cfg.cbop_blocksize = 64;
     cpu->cfg.cboz_blocksize = 64;
@@ -2081,6 +2086,42 @@ static const PropertyInfo prop_vlen = {
     .set = prop_vlen_set,
 };
 
+static void prop_sdidlen_set(Object *obj, Visitor *v, const char *name,
+                             void *opaque, Error **errp)
+{
+    RISCVCPU *cpu = RISCV_CPU(obj);
+    uint8_t value;
+
+    if (!visit_type_uint8(v, name, &value, errp)) {
+        return;
+    }
+
+    if (value > MMPT_SDIDLEN_MAX) {
+        error_setg(errp, "smsd-sdidlen must be between 0 and %d",
+                   MMPT_SDIDLEN_MAX);
+        return;
+    }
+
+    cpu_option_add_user_setting(cpu, name);
+    cpu->cfg.sdidlen = value;
+}
+
+static void prop_sdidlen_get(Object *obj, Visitor *v, const char *name,
+                             void *opaque, Error **errp)
+{
+    uint8_t value = RISCV_CPU(obj)->cfg.sdidlen;
+
+    visit_type_uint8(v, name, &value, errp);
+}
+
+static const PropertyInfo prop_sdidlen = {
+    .type = "uint8",
+    .qapi_type = &uint8_type_info,
+    .description = "smsd-sdidlen",
+    .get = prop_sdidlen_get,
+    .set = prop_sdidlen_set,
+};
+
 static void prop_elen_set(Object *obj, Visitor *v, const char *name,
                          void *opaque, Error **errp)
 {
@@ -3084,6 +3125,8 @@ static const Property riscv_cpu_properties[] = {
     {.name = "vlen", .info = &prop_vlen},
     {.name = "elen", .info = &prop_elen},
 
+    {.name = "smsd-sdidlen", .info = &prop_sdidlen},
+
     {.name = "cbom_blocksize", .info = &prop_cbom_blksize},
     {.name = "cbop_blocksize", .info = &prop_cbop_blksize},
     {.name = "cboz_blocksize", .info = &prop_cboz_blksize},
diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index 49a1186bdb..1c54b9f0a0 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -139,6 +139,7 @@ enum {
     TRANSLATE_PMP_FAIL,
     TRANSLATE_G_STAGE_FAIL,
     TRANSLATE_PMA_FAIL,
+    TRANSLATE_MPT_FAIL
 };
 
 /* Extension context status */
@@ -184,6 +185,7 @@ extern RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[];
 
 #if !defined(CONFIG_USER_ONLY)
 #include "tcg/pmp.h"
+#include "riscv_smmpt.h"
 #endif
 
 #define RV_VLEN_MAX 1024
@@ -525,6 +527,11 @@ struct CPUArchState {
     uint64_t rnmip;
     uint64_t rnmi_irqvec;
     uint64_t rnmi_excpvec;
+
+    /* Smsd */
+    uint32_t mptmode;
+    uint32_t sdid;
+    uint64_t mptppn;
 #endif
 
     /* Fields from here on are preserved across CPU reset. */
diff --git a/target/riscv/cpu_bits.h b/target/riscv/cpu_bits.h
index 3579789a1f..09d9428d29 100644
--- a/target/riscv/cpu_bits.h
+++ b/target/riscv/cpu_bits.h
@@ -1199,4 +1199,31 @@ typedef enum CTRType {
 #define MCONTEXT64                         0x0000000000001FFFULL
 #define MCONTEXT32_HCONTEXT                0x0000007F
 #define MCONTEXT64_HCONTEXT                0x0000000000003FFFULL
+
+/* Smsdid */
+#define CSR_MMPT        0x382
+#define CSR_MSDCFG      0x74E
+
+/* Maximal number of implemented SDID bits (SDIDMAX) */
+#define MMPT_SDIDLEN_MAX    6
+
+/*
+ * MMPT register layout for MXLEN=32:
+ * MODE[31:30], 0[29:28], SDID[27:22], PPN[21:0]
+ */
+#define MMPT_MODE_MASK_32   0xC0000000
+#define MMPT_MODE_SHIFT_32  30
+#define MMPT_SDID_MASK_32   0x0FC00000
+#define MMPT_SDID_SHIFT_32  22
+#define MMPT_PPN_MASK_32    0x003FFFFF
+
+/*
+ * MMPT register layout for MXLEN=64:
+ * MODE[63:60], 0[59:58], SDID[57:52], 0[51:44], PPN[43:0]
+ */
+#define MMPT_MODE_MASK_64   0xF000000000000000ULL
+#define MMPT_MODE_SHIFT_64  60
+#define MMPT_SDID_MASK_64   0x03F0000000000000ULL
+#define MMPT_SDID_SHIFT_64  52
+#define MMPT_PPN_MASK_64    0x00000FFFFFFFFFFFULL
 #endif
diff --git a/target/riscv/cpu_cfg_fields.h.inc b/target/riscv/cpu_cfg_fields.h.inc
index 85fc3ad8bb..c89ec2a394 100644
--- a/target/riscv/cpu_cfg_fields.h.inc
+++ b/target/riscv/cpu_cfg_fields.h.inc
@@ -63,6 +63,7 @@ BOOL_FIELD(ext_smpmpmt)
 BOOL_FIELD(ext_svrsw60t59b)
 BOOL_FIELD(ext_svvptc)
 BOOL_FIELD(ext_svukte)
+BOOL_FIELD(ext_smsd)
 BOOL_FIELD(ext_zdinx)
 BOOL_FIELD(ext_zaamo)
 BOOL_FIELD(ext_zacas)
@@ -179,6 +180,7 @@ TYPED_FIELD(uint64_t, mimpid, 0)
 TYPED_FIELD(uint32_t, pmu_mask, 0)
 TYPED_FIELD(uint16_t, vlenb, 0)
 TYPED_FIELD(uint16_t, elen, 0)
+TYPED_FIELD(uint8_t,  sdidlen, 0)
 TYPED_FIELD(uint16_t, cbom_blocksize, 0)
 TYPED_FIELD(uint16_t, cbop_blocksize, 0)
 TYPED_FIELD(uint16_t, cboz_blocksize, 0)
diff --git a/target/riscv/machine.c b/target/riscv/machine.c
index 0de06e9588..ebbd0e5521 100644
--- a/target/riscv/machine.c
+++ b/target/riscv/machine.c
@@ -572,6 +572,26 @@ static const VMStateDescription vmstate_mseccfg = {
     }
 };
 
+static bool smsd_needed(void *opaque)
+{
+    RISCVCPU *cpu = opaque;
+
+    return cpu->cfg.ext_smsd;
+}
+
+static const VMStateDescription vmstate_smsd = {
+    .name = "cpu/smsd",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .needed = smsd_needed,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT32(env.mptmode, RISCVCPU),
+        VMSTATE_UINT32(env.sdid, RISCVCPU),
+        VMSTATE_UINT64(env.mptppn, RISCVCPU),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 const VMStateDescription vmstate_riscv_cpu = {
     .name = "cpu",
     .version_id = 12,
@@ -656,6 +676,7 @@ const VMStateDescription vmstate_riscv_cpu = {
         &vmstate_sstc,
         &vmstate_mseccfg,
         &vmstate_sdext,
+        &vmstate_smsd,
         NULL
     }
 };
diff --git a/target/riscv/riscv_smmpt.h b/target/riscv/riscv_smmpt.h
new file mode 100644
index 0000000000..c15637036e
--- /dev/null
+++ b/target/riscv/riscv_smmpt.h
@@ -0,0 +1,26 @@
+/*
+ * QEMU RISC-V Smmpt (Memory Protection Table)
+ *
+ * Copyright (c) 2024 Alibaba Group. All rights reserved.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef RISCV_SMMPT_H
+#define RISCV_SMMPT_H
+
+#include "cpu.h"
+#include "exec/mmu-access-type.h"
+
+typedef enum {
+    SMMPTBARE = 0,
+    SMMPT34   = 1,
+    SMMPT43   = 2,
+    SMMPT52   = 3,
+    SMMPT64   = 4,
+    SMMPTMAX
+} mpt_mode_t;
+
+bool smmpt_check_access(CPURISCVState *env, hwaddr addr,
+                        int *prot, MMUAccessType access_type);
+#endif
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index af444e3e6f..3f5a371e98 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -824,6 +824,15 @@ static RISCVException rnmi(CPURISCVState *env, int csrno)
 
     return RISCV_EXCP_ILLEGAL_INST;
 }
+
+static RISCVException smsd(CPURISCVState *env, int csrno)
+{
+    if (riscv_cpu_cfg(env)->ext_smsd) {
+        return RISCV_EXCP_NONE;
+    }
+
+    return RISCV_EXCP_ILLEGAL_INST;
+}
 #endif
 
 static RISCVException seed(CPURISCVState *env, int csrno)
@@ -5807,6 +5816,66 @@ static RISCVException write_mnstatus(CPURISCVState *env, int csrno,
     return RISCV_EXCP_NONE;
 }
 
+static RISCVException read_mmpt(CPURISCVState *env, int csrno,
+                                target_ulong *val)
+{
+    if (riscv_cpu_mxl(env) == MXL_RV32) {
+        *val = ((uint32_t)env->mptmode << MMPT_MODE_SHIFT_32) |
+               (env->sdid << MMPT_SDID_SHIFT_32) | env->mptppn;
+    } else {
+        uint64_t mode = env->mptmode;
+
+        if (mode != SMMPTBARE) {
+            mode -= SMMPT43 - SMMPT34;
+        }
+        *val = (mode << MMPT_MODE_SHIFT_64) |
+               ((uint64_t)env->sdid << MMPT_SDID_SHIFT_64) | env->mptppn;
+    }
+    return RISCV_EXCP_NONE;
+}
+
+static RISCVException write_mmpt(CPURISCVState *env, int csrno,
+                                 target_ulong val, uintptr_t ra)
+{
+    uint32_t mode, sdid;
+    uint64_t ppn;
+    uint32_t sdid_mask = (1U << riscv_cpu_cfg(env)->sdidlen) - 1;
+
+    if (riscv_cpu_mxl(env) == MXL_RV32) {
+        mode = (val & MMPT_MODE_MASK_32) >> MMPT_MODE_SHIFT_32;
+        sdid = (val & MMPT_SDID_MASK_32) >> MMPT_SDID_SHIFT_32;
+        ppn = val & MMPT_PPN_MASK_32;
+        if (mode > 1) {
+            mode = SMMPTBARE;
+        }
+    } else {
+        mode = (val & MMPT_MODE_MASK_64) >> MMPT_MODE_SHIFT_64;
+        sdid = (val & MMPT_SDID_MASK_64) >> MMPT_SDID_SHIFT_64;
+        ppn = val & MMPT_PPN_MASK_64;
+        /* Unsupported MODE values are WARL; choose Bare. */
+        if (mode > 3) {
+            mode = SMMPTBARE;
+        } else if (mode != SMMPTBARE) {
+            mode += SMMPT43 - SMMPT34;
+        }
+    }
+    sdid &= sdid_mask;
+    if (mode == SMMPTBARE) {
+        ppn = 0;
+    } else if (mode == SMMPT64) {
+        ppn &= ~7ULL;
+    }
+
+    /* QEMU does not tag cached translations with SDIDs. */
+    if (env->sdid != sdid || env->mptmode != mode || env->mptppn != ppn) {
+        tlb_flush(env_cpu(env));
+    }
+    env->sdid = sdid;
+    env->mptmode = mode;
+    env->mptppn = ppn;
+    return RISCV_EXCP_NONE;
+}
+
 #endif
 
 /* Crypto Extension */
@@ -7014,6 +7083,9 @@ riscv_csr_operations csr_ops[CSR_TABLE_SIZE] = {
                              write_mhpmcounterh                         },
     [CSR_SCOUNTOVF]      = { "scountovf", sscofpmf,  read_scountovf,
                              .min_priv_ver = PRIV_VERSION_1_12_0 },
+    /* Supervisor Domain Identifier and Protection Registers */
+    [CSR_MMPT] =    { "mmpt",   smsd,  read_mmpt,   write_mmpt   },
+    [CSR_MSDCFG] =  { "msdcfg", smsd, read_zero, write_ignore },
 
 #endif /* !CONFIG_USER_ONLY */
 };
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 5834ec1524..98be3d04f1 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -569,6 +569,11 @@ void riscv_cpu_validate_set_extensions(RISCVCPU *cpu, Error **errp)
     CPURISCVState *env = &cpu->env;
     Error *local_err = NULL;
 
+    if (cpu->cfg.ext_smsd && riscv_cpu_mxl(env) == MXL_RV128) {
+        error_setg(errp, "Smsd requires RV32 or RV64");
+        return;
+    }
+
     if (riscv_has_ext(env, RVG)) {
         riscv_cpu_validate_g(cpu);
     }
-- 
2.43.0


