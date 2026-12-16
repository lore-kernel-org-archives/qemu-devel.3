Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9DD606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XwJErDBN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjS6-0006zb-QM; Wed, 16 Dec 2026 02:29:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS2-0006ua-Iz; Wed, 16 Dec 2026 02:29:26 -0500
Received: from canpmsgout05.his.huawei.com ([113.46.200.220])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjRx-0002QF-3S; Wed, 16 Dec 2026 02:29:26 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=9Vc3Hckue59X/B8IfK0HxgPlutLcBfOXAcbT1fDIoj4=;
 b=XwJErDBNfiNpvOuAovn/WEYoRwbrcI53yvZzEWGKp7CprA5/uyDihEv7qHQyU0NWE9vDrRkdo
 Iba+oEBUJo1eavJEkFqXqzWo8rBpG5+qMmna/VSTZXPZwz7kh3m2NJSTk3kiJSQMjq1b6NCmz8c
 RS6XJYa9wyn9ZTLBo41ju5g=
Received: from mail.maildlp.com (unknown [172.19.162.197])
 by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jq5931mpYz12LF8;
 Wed, 16 Dec 2026 15:27:35 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id C81AE40579;
 Wed, 16 Dec 2026 15:29:12 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:12 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 01/31] target/arm: Add the MPAM2_EL2 register
Date: Wed, 16 Dec 2026 15:28:47 +0800
Message-ID: <20261216072917.1129052-2-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.220;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout05.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FEAT_MPAM's EL2 register is missing.  The MPAM enable path
unconditionally clears MPAM2_EL2, so an EL2 owner that enables MPAM takes
an UNDEFINED exception.

Register it as a normal EL2 read/write register backed by CPU state.

The model implements MPAM v1.1 without the MPAM virtualization
option, so:
- MPAMIDR_EL1.HAS_HCR reads 0, MPAMHCR_EL2 and the MPAMVPM<n>_EL2
  registers therefore do not exist, and a direct access to MPAMHCR_EL2
  is UNDEFINED.
- HAS_ALTSP is 0 because the alternative PARTID spaces are not
  modelled, so the ALTSP_* fields are RES0.

MPAMEN resets to 1 because the modelled firmware has enabled MPAM:
no firmware in the virt machine programs it, and the enable path only
probes for MPAM after it finds MPAMEN set.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
v3:
- Move MPAM2_EL2 from v8_idregs[] into a static reginfo next to its
  write function, and register it only when the CPU has FEAT_MPAM.
- Add isar_feature_aa64_mpam() for the FEAT_MPAM check.
v2:
- Drop ARM_CP_ALIAS and give the registers explicit reset values.
- Do not add MPAMHCR_EL2, the model does not implement MPAM
  virtualization, so HAS_HCR is 0 and the register must be UNDEFINED.
- ALTSP_* is RES0 (HAS_ALTSP is 0, MPAM v1.1).
- Reset MPAMEN to 1 to model firmware that has enabled MPAM.
---
 target/arm/cpu-features.h | 15 +++++++++++++++
 target/arm/cpu.h          |  2 ++
 target/arm/helper.c       | 33 +++++++++++++++++++++++++++++++++
 3 files changed, 50 insertions(+)

diff --git a/target/arm/cpu-features.h b/target/arm/cpu-features.h
index b0edec2837..9c53464051 100644
--- a/target/arm/cpu-features.h
+++ b/target/arm/cpu-features.h
@@ -459,6 +459,16 @@ FIELD(DBGDEVID, DOUBLELOCK, 20, 4)
 FIELD(DBGDEVID, AUXREGS, 24, 4)
 FIELD(DBGDEVID, CIDMASK, 28, 4)
 
+FIELD(MPAM2_EL2, MPAMEN, 63, 1)
+FIELD(MPAM2_EL2, TIDR, 58, 1)
+FIELD(MPAM2_EL2, EnMPAMSM, 50, 1)
+FIELD(MPAM2_EL2, TRAPMPAM0EL1, 49, 1)
+FIELD(MPAM2_EL2, TRAPMPAM1EL1, 48, 1)
+FIELD(MPAM2_EL2, PMG_D, 40, 8)
+FIELD(MPAM2_EL2, PMG_I, 32, 8)
+FIELD(MPAM2_EL2, PARTID_D, 16, 16)
+FIELD(MPAM2_EL2, PARTID_I, 0, 16)
+
 FIELD(DBGDEVID1, PCSROFFSET, 0, 4)
 
 FIELD(MVFR0, SIMDREG, 0, 4)
@@ -1178,6 +1188,11 @@ static inline bool isar_feature_aa64_dit(const ARMISARegisters *id)
     return FIELD_EX64_IDREG(id, ID_AA64PFR0, DIT) != 0;
 }
 
+static inline bool isar_feature_aa64_mpam(const ARMISARegisters *id)
+{
+    return FIELD_EX64_IDREG(id, ID_AA64PFR0, MPAM) != 0;
+}
+
 static inline bool isar_feature_aa64_scxtnum(const ARMISARegisters *id)
 {
     int key = FIELD_EX64_IDREG(id, ID_AA64PFR0, CSV2);
diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index b2f393f501..b485ae5150 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -759,6 +759,8 @@ typedef struct CPUArchState {
     struct CPUBreakpoint *cpu_breakpoint[16];
     struct CPUWatchpoint *cpu_watchpoint[16];
 
+    uint64_t mpam2_el2;
+
     /* Optional fault info across tlb lookup. */
     ARMMMUFaultInfo *tlb_fi;
 
diff --git a/target/arm/helper.c b/target/arm/helper.c
index f413b15eb7..b52eaf5da3 100644
--- a/target/arm/helper.c
+++ b/target/arm/helper.c
@@ -6552,6 +6552,35 @@ static const ARMCPRegInfo fgwte3_reginfo[] = {
     },
 };
 
+/*
+ * The emulated PE implements MPAM v1.1 (ID_AA64PFR0_EL1.MPAM == 1 and
+ * ID_AA64PFR1_EL1.MPAM_FRAC == 1).  The alternative PARTID spaces and
+ * MPAM3_EL3 are not implemented (no RME, no EL3 in this model), so
+ * MPAMIDR_EL1 reports HAS_ALTSP and HAS_FORCE_NS as zero and those
+ * fields are RES0.
+ */
+#define MPAM2_EL2_VALID_MASK \
+    (R_MPAM2_EL2_MPAMEN_MASK | \
+     R_MPAM2_EL2_EnMPAMSM_MASK | \
+     R_MPAM2_EL2_TRAPMPAM0EL1_MASK | R_MPAM2_EL2_TRAPMPAM1EL1_MASK | \
+     R_MPAM2_EL2_PMG_D_MASK | R_MPAM2_EL2_PMG_I_MASK | \
+     R_MPAM2_EL2_PARTID_D_MASK | R_MPAM2_EL2_PARTID_I_MASK)
+
+static void mpam2_el2_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                            uint64_t value)
+{
+    raw_write(env, ri, value & MPAM2_EL2_VALID_MASK);
+}
+
+static const ARMCPRegInfo mpam2_el2_reginfo = {
+    .name = "MPAM2_EL2", .state = ARM_CP_STATE_AA64,
+    .opc0 = 3, .opc1 = 4, .crn = 0xa, .crm = 5, .opc2 = 0,
+    .access = PL2_RW,
+    .fieldoffset = offsetof(CPUARMState, mpam2_el2),
+    .resetvalue = R_MPAM2_EL2_MPAMEN_MASK,
+    .writefn = mpam2_el2_write, .raw_writefn = raw_write,
+};
+
 void register_cp_regs_for_features(ARMCPU *cpu)
 {
     /* Register all the coprocessor registers based on feature bits */
@@ -7778,6 +7807,10 @@ void register_cp_regs_for_features(ARMCPU *cpu)
         define_one_arm_cp_reg(cpu, &hcrx_el2_reginfo);
     }
 
+    if (cpu_isar_feature(aa64_mpam, cpu)) {
+        define_one_arm_cp_reg(cpu, &mpam2_el2_reginfo);
+    }
+
     if (cpu_isar_feature(aa64_sme, cpu)) {
         define_arm_cp_regs(cpu, sme_reginfo);
     }
-- 
2.34.1


