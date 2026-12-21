Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6BA606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 02:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=LpR+Pck8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=TTj+yEKn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:Date:Subject:To:in-reply-to:
	references; bh=RC64SF061t94vGlbcVGqyqnH8anp0G1aJjPRoCS01Ek=; b=LpR+Pck83KShj0
	qOKnxfC2BimyaegrhkyLs6CcaFTkexDiziy9QD1KHsLvFSnGru0keJNnoguzUMtATXDVTKpVuXnyc
	r7SnKpZe/fLz5lwMz2dxU0xUJoHPXi2fVwaz47aGicAKm9tixSa30U78JoH8u6DS2oewnn6b/Dxmg
	ziuxLTXoJmpfrOCCiO4Ihjt7QEbUMLlPP7U3DJxAH/YAWL9rwuni5XiGQlH60pPEFQ2BoT0QEmaqJ
	3mcN6g2mneylAKjbRY/bCDmB07VhplDGsoiMj3bEv6Ej+06BdrFjxhQgHmnRUGrV+Fy0GnJaB3NRz
	0Qos3QaOfreeGRDYq3cQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfSmM-0005QR-PN; Sun, 20 Dec 2026 21:05:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <domestos48@mail.ru>)
 id 1xfSmL-0005PY-46; Sun, 20 Dec 2026 21:05:33 -0500
Received: from send218.i.mail.ru ([95.163.59.57])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <domestos48@mail.ru>)
 id 1xfSmI-00018h-4p; Sun, 20 Dec 2026 21:05:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
 To:From:From:Sender:Reply-To:To:Cc:Content-Type:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
 X-Cloud-Ids:Disposition-Notification-To;
 bh=RC64SF061t94vGlbcVGqyqnH8anp0G1aJjPRoCS01Ek=; t=1797818727; x=1797908727; 
 b=TTj+yEKnIPMLZXNfOm/UGLprKga8FICsv0FUoINdC2FoXPEHD4cSZTPy+GWYAyBUU76LpVMzf0H
 xUKp9ovoW3Hr2iTKq3R2nwBhtfdYrMne8iqFOtdGfRTQopeBldNjR/KSDscPk2Y+VEywjMy/shoO8
 liskPcgiaQHcpBXaMvU/BRnMW+bFTepp3X4Fl2uZEUa/7dmAjktm/xr47WyYzoqGYI3mgHN7gTlQz
 4UDwtufeXRf3C2A98PTztnEi+yT3L4CNAeKs6Wd2gFptfuMKbkjte83jZRuIT3/LemOFG6EfPoCMz
 G5KEiftNNt8Dr2+pVZ1zCoxhq0NYRF+BmOJg==;
Received: by exim-smtp-65745dc9c-q95w7 with esmtpa (envelope-from
 <domestos48@mail.ru>)
 id 1xfSmB-000000001LW-2mcw; Mon, 21 Dec 2026 05:05:23 +0300
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com,
 Dmitry Kokorev <domestos48@mail.ru>
Subject: [PATCH v2] hw/riscv: fix IOTINVAL.GVMA for nested translation
Date: Mon, 21 Dec 2026 05:05:01 +0300
Message-ID: <20261221020501.25281-1-domestos48@mail.ru>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Authentication-Results: exim-smtp-65745dc9c-q95w7;
 auth=pass smtp.auth=domestos48@mail.ru
 smtp.mailfrom=domestos48@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD93DAE91CE2E8A044811959477F8FF4E0B6BAC88A8731FBFBD182A05F538085040B6F431B812F3DFE33DE06ABAFEAF67050E6C2C08EFAFBF108AAE0A5BE3E8F68B9799EF890AE2F8A9
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7A9D436FF183A167CEA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB55337566BF43E21A21DC4A352C75F0FFB190EEB91F34E2E0EE0B5D9282798ED55638BB0D8EEF46B7454FC60B9742502CCDD46D0D4E7D9683544204AFF6B57BC7E64490611E7FA7ABCAF51C92176DF2183F8FC7C0F75B7380DB97F9D88941B15DA834481F9449624AB7ADAF37BA3038C0950A5D36D5E8D9A59859A8B66E22809C8288D2D976E601842F6C81A1F004C906525384303E02D724532EE2C3F43C7A68FF6260569E8FC8737B5C2249D082881546D93491E827F84554CEF50127C277FBC8AE2E8BA83251EDC214901ED5E8D9A59859A8B61BF66EBC6EB0FB8F089D37D7C0E48F6C5571747095F342E88FB05168BE4CE3AF
X-C1DE0DAB: 0D63561A33F958A5874BF50DD52FB7715002B1117B3ED69678B1482263B30D9930E4A65F242F5898C21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFD424B6AA9142E4BBCB2D1C9E48B6DC60AE2A7E19323554B122E763F503762DF50573CEAB242C2BA224EAF44D9B582CE87C8A4C02DF684249CC203C45FEA855C8F
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D6590743E7CDEEFA317737E6FFC1939B92BD1D7AEBD66933D3A908F24E2E343D96CDA47177D17A24B015B8341EE9D5BE9A0A664D7A6542D41C412DAC478AB2CDD3307BF85E2A2F88DF7B52EE4E5D9E54FDA4F44A2BDFCEC9DBD804ABF6830182CDC9636A84B7A5BCCA8D5811D22EBD454E4C3FCF178C6DD14203
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4ZrlAo0bq3TDyw5v+G6YiroYwD89SVE405rU=
X-Mailru-Sender: 602CF187C2830F51D0A6BEE419B7441B7B68DC628437937EBCF21BD12D43251C63E76812204685561D109F3A163A0F98A380E1AB6F18EF3C36773246895E55FA9D3C0FC19ADF43C995A95F68073296690E1AB2D99AE2B533153A224C10D7E649D17C839FB7CE59BD3DDE9B364B0DF289AE208404248635DF
X-Mras: Ok
Received-SPF: pass client-ip=95.163.59.57; envelope-from=domestos48@mail.ru;
 helo=send218.i.mail.ru
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
Reply-to:  Dmitry Kokorev <domestos48@mail.ru>
From:  Dmitry Kokorev via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The IOTINVAL.GVMA command with GV=1 and AV=1 expects a Guest Physical
Address to invalidate cache entries. But the IOATC cache only stores
IOVA and the final physical address, not the GPA in between. So when
QEMU tries to match the GPA from the command, it compares it against
IOVA in the cache, which never matches. The cache entry stays valid,
and DMA keeps using the old physical address even after the guest
updates its G-stage page tables. This is issue #3574.

To resolve this, flush all IOATC entries assoc
---
Changes in v2:
 - Removed the gpa field from RISCVIOMMUEntry and reverted unrelated
   translation helper modifications.
 - Invalidated all GSCID entries for GVMA, ignoring the AV flag.
 - Added qtest for VS-stage remapping.iated with the GSCID
whenever the GV flag is set, irrespective of AV, to guarantee the
removal of obsolete nested translations.

Add qtest to validate G-stage and VS-stage remapping operations.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3574
Signed-off-by: Dmitry Kokorev <domestos48@mail.ru>
---
Changes in v2:
 - Removed the gpa field from RISCVIOMMUEntry and reverted unrelated
   translation helper modifications.
 - Invalidated all GSCID entries for GVMA, ignoring the AV flag.
 - Added qtest for VS-stage remapping.
---
 hw/riscv/riscv-iommu.c         |   4 +-
 tests/qtest/iommu-riscv-test.c | 178 +++++++++++++++++++++++++++++++++
 2 files changed, 179 insertions(+), 3 deletions(-)

diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
index 0e6970773a..7cd4577bdb 100644
--- a/hw/riscv/riscv-iommu.c
+++ b/hw/riscv/riscv-iommu.c
@@ -2012,7 +2012,6 @@ static void riscv_iommu_process_cq_tail(RISCVIOMMUState *s)
                              RISCV_IOMMU_CMD_IOTINVAL_OPCODE):
         {
             bool gv = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_GV);
-            bool av = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_AV);
             bool pscv = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_PSCV);
             uint32_t gscid = get_field(cmd.dword0,
                                        RISCV_IOMMU_CMD_IOTINVAL_GSCID);
@@ -2028,8 +2027,7 @@ static void riscv_iommu_process_cq_tail(RISCVIOMMUState *s)
             iot_func = riscv_iommu_iot_inval_all;
 
             if (gv) {
-                iot_func = (av) ? riscv_iommu_iot_inval_gscid_iova :
-                              riscv_iommu_iot_inval_gscid;
+                iot_func = riscv_iommu_iot_inval_gscid;
             }
 
             riscv_iommu_iot_inval(
diff --git a/tests/qtest/iommu-riscv-test.c b/tests/qtest/iommu-riscv-test.c
index 1cd753c4f2..dd106e0c92 100644
--- a/tests/qtest/iommu-riscv-test.c
+++ b/tests/qtest/iommu-riscv-test.c
@@ -14,6 +14,7 @@
 #include "hw/pci/pci_regs.h"
 #include "hw/misc/iommu-testdev.h"
 #include "hw/riscv/riscv-iommu-bits.h"
+#include "libqos/qos-iommu-testdev.h"
 #include "libqos/qos-riscv-iommu.h"
 #include "libqos/riscv-iommu.h"
 
@@ -328,6 +329,177 @@ static void test_riscv_iommu_nested(void)
     run_riscv_iommu_translation(&cfg);
 }
 
+static void riscv_iommu_iotinval_gvma(RiscvIommuTestState *state,
+                                      uint64_t gscid, uint64_t gpa)
+{
+    struct riscv_iommu_command iot_inval = { 0 };
+    struct riscv_iommu_command iofence = { 0 };
+
+    uint64_t cq_base = QRIOMMU_SPACE_OFFS + QRIOMMU_CQ_BASE_ADDR;
+    uint32_t cq_mask = QRIOMMU_QUEUE_ENTRIES - 1;
+    uint32_t cqt;
+    uint32_t cqh;
+    uint32_t new_cqt;
+    uint32_t iofence_index;
+
+    gint64 deadline;
+
+    cqt = qtest_readl(state->qts,
+                      state->iommu_base + RISCV_IOMMU_REG_CQT) & cq_mask;
+    cqh = qtest_readl(state->qts,
+                      state->iommu_base + RISCV_IOMMU_REG_CQH) & cq_mask;
+    g_assert_cmpuint(cqh, ==, cqt);
+
+    new_cqt = (cqt + 2) & cq_mask;
+
+    iot_inval.dword0 =
+        RISCV_IOMMU_CMD_IOTINVAL_OPCODE |
+        (RISCV_IOMMU_CMD_IOTINVAL_FUNC_GVMA << 7) |
+        RISCV_IOMMU_CMD_IOTINVAL_AV |
+        RISCV_IOMMU_CMD_IOTINVAL_GV |
+        (gscid << 44);
+    iot_inval.dword1 = (gpa >> 12) << 10;
+
+    qtest_bufwrite(state->qts,
+                   cq_base + (uint64_t)cqt * QRIOMMU_CQ_ENTRY_SIZE,
+                   &iot_inval,
+                   QRIOMMU_CQ_ENTRY_SIZE);
+
+    iofence.dword0 =
+        RISCV_IOMMU_CMD_IOFENCE_OPCODE |
+        RISCV_IOMMU_CMD_IOFENCE_FUNC_C << 7;
+
+    iofence_index = (cqt + 1) & cq_mask;
+
+    qtest_bufwrite(state->qts,
+                   cq_base + iofence_index * QRIOMMU_CQ_ENTRY_SIZE,
+                   &iofence,
+                   QRIOMMU_CQ_ENTRY_SIZE);
+
+    qtest_writel(state->qts, state->iommu_base + RISCV_IOMMU_REG_CQT, new_cqt);
+
+    deadline = g_get_monotonic_time() + 2 * G_TIME_SPAN_SECOND;
+
+    for (; cqh != new_cqt;) {
+        qtest_clock_step(state->qts, 100);
+        g_assert_cmpuint(g_get_monotonic_time(), <, deadline);
+
+        cqh = qtest_readl(state->qts,
+                          state->iommu_base + RISCV_IOMMU_REG_CQH) & cq_mask;
+    }
+}
+
+static void test_riscv_iommu_gvma_nested_g_stage_remap(void)
+{
+    RiscvIommuTestState state = { 0 };
+
+    uint32_t result;
+    uint64_t iova = QRIOMMU_IOVA;
+    uint64_t offset = iova & 0xfff;
+    uint64_t gpa = QRIOMMU_L2_PTE_VAL;
+    uint64_t old_spa = QRIOMMU_SPACE_OFFS + gpa + offset;
+    uint64_t new_spa = QRIOMMU_SPACE_OFFS +
+                       QRIOMMU_L2_PTE_VAL + 0x5000 + offset;
+
+    uint64_t pte_index = (gpa >> 12) & 0x1ff;
+    uint64_t pte_addr = QRIOMMU_SPACE_OFFS + QRIOMMU_G_L1_PTE_VAL +
+        pte_index * sizeof(uint64_t);
+    uint64_t new_pte_val = ((new_spa >> 12) << 10) | QRIOMMU_LEAF_PTE_RW_MASK;
+
+    if (!riscv_iommu_test_setup(&state)) {
+        return;
+    }
+
+    riscv_iommu_check(state.qts, state.iommu_base, QRIOMMU_TM_NESTED);
+
+    result = qriommu_build_translation(
+                       state.qts, QRIOMMU_TM_NESTED,
+                       state.testdev->devfn);
+    g_assert_cmpuint(result, ==, 0);
+
+    qriommu_program_regs(state.qts, state.iommu_base);
+
+    qtest_memset(state.qts, old_spa, 0, DMA_LEN);
+    qtest_memset(state.qts, new_spa, 0, DMA_LEN);
+
+    result = qos_iommu_testdev_trigger_dma(
+            state.testdev, state.testdev_bar,
+            iova, old_spa, DMA_LEN, 0
+    );
+    g_assert_cmpuint(result, ==, 0);
+
+    qtest_writeq(state.qts, pte_addr, new_pte_val);
+
+    riscv_iommu_iotinval_gvma(&state, 0, gpa);
+
+    result = qos_iommu_testdev_trigger_dma(
+            state.testdev, state.testdev_bar,
+            iova, new_spa, DMA_LEN, 0
+    );
+    g_assert_cmpuint(result, ==, 0);
+
+    riscv_iommu_test_teardown(&state);
+}
+
+static void test_riscv_iommu_gvma_nested_vs_stage_remap(void)
+{
+    RiscvIommuTestState state = { 0 };
+
+    uint32_t result;
+    uint64_t iova = QRIOMMU_IOVA;
+    uint64_t offset = iova & 0xfff;
+    uint64_t old_gpa = QRIOMMU_L2_PTE_VAL;
+    uint64_t new_gpa = old_gpa + 0x5000;
+    uint64_t old_spa = QRIOMMU_SPACE_OFFS + old_gpa + offset;
+    uint64_t new_spa = QRIOMMU_SPACE_OFFS + new_gpa + offset;
+
+    uint64_t g_pte_index = (new_gpa >> 12) & 0x1ff;
+    uint64_t g_pte_addr = QRIOMMU_SPACE_OFFS + QRIOMMU_G_L1_PTE_VAL +
+        g_pte_index * sizeof(uint64_t);
+    uint64_t g_pte_val = ((new_spa >> 12) << 10) | QRIOMMU_LEAF_PTE_RW_MASK;
+
+    uint64_t s_pte_index = (iova >> 12) & 0x1ff;
+    uint64_t s_pte_addr = QRIOMMU_SPACE_OFFS + QRIOMMU_L1_PTE_VAL +
+        s_pte_index * sizeof(uint64_t);
+    uint64_t s_pte_val = ((new_gpa >> 12) << 10) | QRIOMMU_LEAF_PTE_RW_MASK;
+
+    if (!riscv_iommu_test_setup(&state)) {
+        return;
+    }
+
+    riscv_iommu_check(state.qts, state.iommu_base, QRIOMMU_TM_NESTED);
+
+    result = qriommu_build_translation(
+                       state.qts, QRIOMMU_TM_NESTED,
+                       state.testdev->devfn);
+    g_assert_cmpuint(result, ==, 0);
+
+    qtest_writeq(state.qts, g_pte_addr, g_pte_val);
+
+    qriommu_program_regs(state.qts, state.iommu_base);
+
+    qtest_memset(state.qts, old_spa, 0, DMA_LEN);
+    qtest_memset(state.qts, new_spa, 0, DMA_LEN);
+
+    result = qos_iommu_testdev_trigger_dma(
+            state.testdev, state.testdev_bar,
+            iova, old_spa, DMA_LEN, 0
+    );
+    g_assert_cmpuint(result, ==, 0);
+
+    qtest_writeq(state.qts, s_pte_addr, s_pte_val);
+
+    riscv_iommu_iotinval_gvma(&state, 0, new_gpa);
+
+    result = qos_iommu_testdev_trigger_dma(
+            state.testdev, state.testdev_bar,
+            iova, new_spa, DMA_LEN, 0
+    );
+    g_assert_cmpuint(result, ==, 0);
+
+    riscv_iommu_test_teardown(&state);
+}
+
 static void riscv_iommu_dbg_map_leaf(QTestState *qts, uint64_t l1_pa,
                                     uint64_t l2_pa, uint64_t va, uint64_t pa,
                                     uint64_t page_size)
@@ -462,6 +634,12 @@ int main(int argc, char **argv)
                    test_riscv_iommu_g_stage_only);
     qtest_add_func("/iommu-testdev/translation/ns-nested",
                    test_riscv_iommu_nested);
+
+    qtest_add_func("/iommu-testdev/invalidation/gvma-nested-g-stage-remap",
+                   test_riscv_iommu_gvma_nested_g_stage_remap);
+    qtest_add_func("/iommu-testdev/invalidation/gvma-nested-vs-stage-remap",
+                   test_riscv_iommu_gvma_nested_vs_stage_remap);
+
     for (unsigned i = 0; i < G_N_ELEMENTS(debug_tests); i++) {
         g_autofree char *path = g_strdup_printf("/iommu-testdev/debug/%s",
                                                debug_tests[i].name);
-- 
2.56.1


