Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA24D606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=xgX4g2J0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSr-0007yC-8A; Wed, 16 Dec 2026 02:30:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjSB-00075q-Bd; Wed, 16 Dec 2026 02:29:36 -0500
Received: from canpmsgout04.his.huawei.com ([113.46.200.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS5-0004AH-Uq; Wed, 16 Dec 2026 02:29:35 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=7QwyRNw5Kg3V7dp8ISLstR/KKxb6a8uYsS/JfERmzSo=;
 b=xgX4g2J0xprG7uvIwA7pBcxqU3E1H1B177sic+Omyw9SWMXkNL+gfWhgzpMduym/ulorsWFZ5
 hKGtp/9gUXKX/U118gr1F4D8ZIhzY70qAwp6fB7E8ij9S/+k0H0PDsnLyhPmu16/xqz9OsGHWnb
 e/UXGgpUDhDTWR2J+ISvNSE=
Received: from mail.maildlp.com (unknown [172.19.162.223])
 by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jq59Q3vxDz1prKs;
 Wed, 16 Dec 2026 15:27:54 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id CFFD140577;
 Wed, 16 Dec 2026 15:29:26 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:26 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 28/31] hw/arm/mpam: Add ECR/ESR as MSC-global registers
Date: Wed, 16 Dec 2026 15:29:14 +0800
Message-ID: <20261216072917.1129052-29-ruanjinjie@huawei.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MPAMF_ECR and MPAMF_ESR are single per-MSC registers (IHI 0099
4.3), independent of the RIS selection.  Add them at MSC level:
ECR writes store masked, ESR writes deposit into either half, and
the extended ESR upper half (guarded on MPAMF_IDR.EXT) is readable.
Error recording semantics and the interrupt outputs arrive with the
error reporting patches.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/arm/mpam.c | 72 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index 30f032cfe0..5ac96db47c 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -214,6 +214,10 @@ REG64(MPAMF_ESR, 0x00f8)
     FIELD(MPAMF_ESR, ERRCODE, 24, 4)
     FIELD(MPAMF_ESR, OVRWR, 31, 1)
     FIELD(MPAMF_ESR, RIS, 32, 4)
+#define MPAMF_ESR_WRITE_MASK ( \
+    R_MPAMF_ESR_PARTID_MON_MASK | R_MPAMF_ESR_PMG_MASK | \
+    R_MPAMF_ESR_ERRCODE_MASK | R_MPAMF_ESR_OVRWR_MASK | \
+    R_MPAMF_ESR_RIS_MASK)
 
 REG32(MPAMCFG_PART_SEL, 0x0100)
     FIELD(MPAMCFG_PART_SEL, PARTID_SEL, 0, 16)
@@ -392,6 +396,14 @@ typedef struct MPAMMSCState {
     uint32_t num_csu_mon;
     uint64_t csu_capacity;
 
+    /*
+     * MPAMF_ECR / MPAMF_ESR are single per-MSC registers (IHI 0099 4.3),
+     * independent of the RIS selection.  The 64-bit ESR records the RIS
+     * the error was detected against in its top half.
+     */
+    uint32_t ecr;
+    uint64_t esr;
+
     /*
      * Wired-interrupt GSIVs the board assigned (INTID = SPI + 32).  Zero
      * means "no wired interrupt"; the ACPI MPAM table reports them as-is.
@@ -895,6 +907,27 @@ static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
             return mpamf->err_msi_attr;
         }
         g_assert_not_reached();
+    case A_MPAMF_ECR:
+        if (!FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_ESR)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected read of ECR with no ESR support\n");
+            return 0;
+        }
+        return s->ecr;
+    case A_MPAMF_ESR:
+        if (!FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_ESR)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected read of ESR with no ESR support\n");
+            return 0;
+        }
+        return (uint32_t)s->esr;
+    case A_MPAMF_ESR + 0x4:
+        if (!FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_ESR) ||
+            !FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_EXTD_ESR)) {
+            qemu_log_mask(LOG_UNIMP, "MPAM: Unexpected read of extended ESR\n");
+            return 0;
+        }
+        return extract64(s->esr, 32, 32);
     case A_MPAMCFG_PART_SEL:
         return mpamf->cfg_part_sel;
     case A_MPAMCFG_INTPARTID: {
@@ -1369,6 +1402,43 @@ static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
          * ignored and the snapshot stays permanently ready (NRDY == 0).
          */
         return;
+    case A_MPAMF_ECR:
+        if (!FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_ESR)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to ECR with no ESR support\n");
+            return;
+        }
+        if (value & ~MPAMF_ECR_WRITE_MASK) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to ECR Mask=%x Value=%lx\n",
+                          MPAMF_ECR_WRITE_MASK, value);
+        }
+        s->ecr = value & MPAMF_ECR_WRITE_MASK;
+        return;
+    case A_MPAMF_ESR:
+        /*
+         * Software clears an error by writing ERRCODE as zero; writing a
+         * non-zero ERRCODE activates the level error interrupt (8.2).
+         * Bits [30:28] are reserved.
+         */
+        if (!FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_ESR)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to ESR with no ESR support\n");
+            return;
+        }
+        s->esr = deposit64(s->esr, 0, 32, value & MPAMF_ESR_WRITE_MASK);
+        return;
+    case A_MPAMF_ESR + 0x4:
+        if (!FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_ESR) ||
+            !FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_EXTD_ESR)) {
+            qemu_log_mask(LOG_UNIMP,
+                          "MPAM: Unexpected write to extended ESR\n");
+            return;
+        }
+        /* Bits [63:36] are reserved; [35:32] hold RIS. */
+        s->esr = deposit64(s->esr, 32, 32,
+                           value & (MPAMF_ESR_WRITE_MASK >> 32));
+        return;
     default:
         qemu_log_mask(LOG_UNIMP,
                       "MPAM: Write to unexpected register Addr %lx Value=%lx\n",
@@ -1406,6 +1476,8 @@ static void mpam_msc_state_init(MPAMMSCState *s)
     s->part_sel = 0;
     s->internal_part_sel = false;
     s->mon_sel = 0;
+    s->ecr = 0;
+    s->esr = 0;
 
     for (int i = 0; i < s->num_ris; i++) {
         uint32_t cmax_wd, cassoc_wd, cmax_mask, cassoc_mask;
-- 
2.34.1


