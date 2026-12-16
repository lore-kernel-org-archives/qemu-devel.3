Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98380606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=P30jx0hs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjS5-0006xA-IF; Wed, 16 Dec 2026 02:29:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS2-0006uN-9M; Wed, 16 Dec 2026 02:29:26 -0500
Received: from canpmsgout04.his.huawei.com ([113.46.200.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjRx-0002Q3-27; Wed, 16 Dec 2026 02:29:25 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=WVJoF83FMQvynmWlyfVQLms5qQDWzqTJ7NFb6gwzY5c=;
 b=P30jx0hsXQQeXzzg89CjWC2GDLG+FpTnCZ5YgjopFOz76V9TZCJfjGOzTdJXysk3noVjbxPej
 pmvC4LZUd13L5PorhCyQAGzhxgXH2uVurKJoEfVKYByJGHUpvvgAU8mD2BOqFPCD6jxphaEogmW
 cuvalpktgTMdQjb4OyTze8k=
Received: from mail.maildlp.com (unknown [172.19.163.104])
 by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jq5993k0Jz1prKr;
 Wed, 16 Dec 2026 15:27:41 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id CC8DB4058C;
 Wed, 16 Dec 2026 15:29:13 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:13 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 03/31] target/arm: Add MPAMSM_EL1 register
Date: Wed, 16 Dec 2026 15:28:49 +0800
Message-ID: <20261216072917.1129052-4-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.219;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout04.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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

FEAT_MPAM_SMS's MPAMSM_EL1 was missing.  The MPAM enable path writes
the register unconditionally when SME is present, so enabling MPAM
takes an UNDEFINED instruction.  Register it backed by CPU state like
the other MPAM registers.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
v3:
- Register MPAMSM_EL1 only when both FEAT_SME and FEAT_MPAM are
  present.
v2:
- Drop ARM_CP_ALIAS and mask the RES0 bits on write (Jonathan).
- Only expose MPAMSM_EL1 when FEAT_SME is present; trap access unless
  MPAM2_EL2.EnMPAMSM is set (Jonathan).
---
 target/arm/cpu-features.h |  2 ++
 target/arm/cpu.h          |  1 +
 target/arm/helper.c       | 32 ++++++++++++++++++++++++++++++++
 3 files changed, 35 insertions(+)

diff --git a/target/arm/cpu-features.h b/target/arm/cpu-features.h
index fb8fa600ae..85a720463e 100644
--- a/target/arm/cpu-features.h
+++ b/target/arm/cpu-features.h
@@ -485,6 +485,8 @@ FIELD(MPAM1_EL1, PMG_D, 40, 8)
 FIELD(MPAM1_EL1, PARTID_I, 0, 16)
 FIELD(MPAM1_EL1, PMG_I, 32, 8)
 FIELD(MPAM1_EL1, MPAMEN, 63, 1)
+FIELD(MPAMSM_EL1, PARTID_D, 16, 16)
+FIELD(MPAMSM_EL1, PMG_D, 40, 8)
 
 FIELD(DBGDEVID1, PCSROFFSET, 0, 4)
 
diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index c8b883b1dd..5c66a58986 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -762,6 +762,7 @@ typedef struct CPUArchState {
     uint64_t mpam0_el1;
     uint64_t mpam1_el1;
     uint64_t mpam2_el2;
+    uint64_t mpamsm_el1;
 
     /* Optional fault info across tlb lookup. */
     ARMMMUFaultInfo *tlb_fi;
diff --git a/target/arm/helper.c b/target/arm/helper.c
index 86564dc812..0f6a1ed2a9 100644
--- a/target/arm/helper.c
+++ b/target/arm/helper.c
@@ -6679,6 +6679,35 @@ static void define_mpam_el1_regs(ARMCPU *cpu)
 }
 
 
+#define MPAMSM_EL1_VALID_MASK \
+    (R_MPAMSM_EL1_PARTID_D_MASK | R_MPAMSM_EL1_PMG_D_MASK)
+
+static void mpamsm_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                             uint64_t value)
+{
+    raw_write(env, ri, value & MPAMSM_EL1_VALID_MASK);
+}
+
+static CPAccessResult access_mpamsm(CPUARMState *env,
+                                    const ARMCPRegInfo *ri, bool isread)
+{
+    if (arm_current_el(env) < 2 && arm_is_el2_enabled(env) &&
+        !(env->mpam2_el2 & R_MPAM2_EL2_EnMPAMSM_MASK)) {
+        return CP_ACCESS_TRAP_EL2;
+    }
+    return CP_ACCESS_OK;
+}
+
+static const ARMCPRegInfo mpamsm_el1_reginfo = {
+    .name = "MPAMSM_EL1", .state = ARM_CP_STATE_AA64,
+    .opc0 = 3, .opc1 = 0, .crn = 0xa, .crm = 5, .opc2 = 3,
+    .access = PL1_RW,
+    .accessfn = access_mpamsm,
+    .fieldoffset = offsetof(CPUARMState, mpamsm_el1),
+    .resetvalue = 0,
+    .writefn = mpamsm_el1_write, .raw_writefn = raw_write,
+};
+
 void register_cp_regs_for_features(ARMCPU *cpu)
 {
     /* Register all the coprocessor registers based on feature bits */
@@ -7912,6 +7941,9 @@ void register_cp_regs_for_features(ARMCPU *cpu)
 
     if (cpu_isar_feature(aa64_sme, cpu)) {
         define_arm_cp_regs(cpu, sme_reginfo);
+        if (cpu_isar_feature(aa64_mpam, cpu)) {
+            define_one_arm_cp_reg(cpu, &mpamsm_el1_reginfo);
+        }
     }
     if (cpu_isar_feature(aa64_pauth, cpu)) {
         define_arm_cp_regs(cpu, pauth_reginfo);
-- 
2.34.1


