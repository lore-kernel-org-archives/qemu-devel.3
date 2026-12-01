Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84D4606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=h5kzIfN/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBOT-0002Am-1Y; Mon, 30 Nov 2026 19:06:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMZ-0000Wo-MC
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:57 -0500
Received: from ci-2006j-snip6-7.eps.apple.com ([2a01:b747:3005:201::64]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMW-00020Z-9x
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:51 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPS id
 A889E1800D74; Tue, 01 Dec 2026 00:04:43 +0000 (UTC)
X-ICL-RepId: 01a22eeb-039b-74b4-94b2-70b11685a3cd
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796083484; x=1827619484;
 bh=qHPG/Z7CtGPkZ73bZMSEi+UGiFaRKI6PQgv9PemCpWY=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=h5kzIfN/WcXPa73v0qNemuTxsyulL9r4YyaV3UGLVx/mIOlPTR6+z+hRwHRB+WBZsGMxUtACl8+E0ewl70bUE5LDOGdIv/r6mrrtsgvOmwjIZFTrVmUDvUr2O+uUUo8wq0u/VeOeDhjXv2HoU4PnKyfuWoJNO1zSCC95nQW43kDlK+ISae8R8Od7AgntJEQWnl4+/dgvuma7o9WuEbMjzQ2ovKsy1njaXiLkB1244QmABwzCKEO8xa76lzitV7n+J50BjUPpUuZsLSF2lE2+zc8UgihgS2nsHWzMNtZAVspHsuW/1sn1Xul6Nb3WRc+vlBC4+Hh6gv3iL7fKJRZDrQ==
mail-alias-created-date: 1752046281608
Received: from localhost.localdomain (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPSA id
 EEF7118004DA; Tue, 01 Dec 2026 00:04:41 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [RFC PATCH 11/11] target/arm: cpu64: add FAT architecture
Date: Tue,  1 Dec 2026 01:04:26 +0100
Message-ID: <20261201000426.84449-12-mohamed@unpredictable.fr>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201000426.84449-1-mohamed@unpredictable.fr>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 09WM8f42-4NU58zI-X2AOWW1MvUarxDj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfX3R/RJZODVYfU
 4lJINFbkYMyXgR9uA4EjaAXPOBQQ5DTrtGPOTuLI1llXbHBAvJylJIyoZKK9Pkqti7A2JRn6nTy
 uA0wEFSSNlagGlpe8eCLvmS+8KcnxmCIucDmIbfRykm3Ds64bLrbEGlUqxvnML0ghUOeYWRnPI8
 ShdnOL0SLH1ivF4kqIx1o1gyUP0ns2m79t81RNojxy/855suri69AmVfIISho/5q+mGD7uO6BHg
 +Qx/1t5LQ1vDNEHyRNNITeUTLEsBd0gz6DMnLK60qKDmsPQfgPIDjFpl98k8o+McqhrbEzkJ7jc
 DOSVnd9vTuTSiIK0pU0DjnvJyhlzROrsR4n2RwCcxRPEr7nUcnIWNYekT+KSIg=
X-Authority-Info-Out: v=2.4 cv=WfOZ+EhX c=1 sm=1 tr=0 ts=6b0e0f1c
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=MUMyTuqJ5fOr1Nv7BSmb:22 a=KKAkSRfTAAAA:8
 a=_qCOzPtV6qs8oDar6REA:9 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 09WM8f42-4NU58zI-X2AOWW1MvUarxDj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfX6MtBNYZMwoRe
 SBT9K5a8jCoCiElNoSzxBwOPnvh0qh+K5DqHG80+JpZW7KDnbcZ8K6BNxJfpWl1j+2mMNEba58/
 ab8vnisf+9xwRxY7GsqURQIY6Zgzotw=
X-JNJ: AAAAAAABYt64J4wAHTqugCBjE4z7z7S6z/9HhVGKcj79Y2rGY2Yyvynj7qDw5rSdPPHMg+
 0+kBpc62Sg3FdY89Tyi240p4DNB3TmcH84m/wgm64QAUWJNNSiSld3PP2UBN8AHJnMpgKC
 q6iUgZpNOS0XCIjFwG2k+0354TVLmw4HFO+i+tY+sgQZhVaFUikSONvlvu0Do/g8RHTUqd
 vlEOWr4vAPeZUjinZaselUHQ+QUjGBXXUoWUmpteGtIplAbPeFobhgK0qT/SuJ69//YFCt
 0dSkMdy4qiBAM8CNiUp8ZrO0r0qFcUVGnxUdMQDyU0HkSqPhWA9vTBQvUbtWbyYpUeaGrt
 u017daHjH0lhHkdSsTx9v39qTtNNks7aqefKo8ybDBznyDRgAu6KMGIjLCHBJyYpbGnFqc
 YzzdbFA8bkYlr9awj8eLLyDjoz7BvmbAYvlBDeC5oxHG7n9CuVj2U2ogBLqv6iljDndUNf
 NwLVYR0UhgcruwzrJP0bFT40fQ1gmeKQrNrGGxn99Xijr42PnKTVi7yH8qOgs2jB+i679h
 wuCKUElQdI+htC7P+cOhzHzcrmaRyYv0kn0Vj/r58YEOxvXhEck2rJMs4B4FaKTWhnHkew
 rpH5rLooNLYYuInnSVLqMGOTWASaRleLPjII8hUsI+4kJhw7e5Q7Z0RPpw+KPcdruZTN2G
 /vi/c7BUB7JaPxhUQ1lR/qsJH1h/tZe7EHVitKsYVZ1E+NKM8fRn/1BnsdvJbhdM8QeSV7
 O0YUJ6znM0Cqi/6sGCECwk/onc1yuvZq3Slf2E6LNPJuThPNgM87jLuDO4+RsQq50kR5Rh
 rw==
Received-SPF: pass client-ip=2a01:b747:3005:201::64;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.ci.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

ARMvFAT contains features that are documented in the XML of Exploration Tools,
but are not in the Arm ARM.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/internals.h |  1 +
 target/arm/tcg/cpu64.c | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/target/arm/internals.h b/target/arm/internals.h
index 033d6d66da..0c770f7ecb 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -1817,6 +1817,7 @@ void aarch64_cpu_pauth_finalize(ARMCPU *cpu, Error **errp);
 void aarch64_cpu_lpa2_finalize(ARMCPU *cpu, Error **errp);
 void aarch64_max_v8_tcg_initfn(Object *obj);
 void aarch64_max_v9_tcg_initfn(Object *obj);
+void aarch64_max_fat_tcg_initfn(Object *obj);
 void aarch64_add_pauth_properties(Object *obj);
 void aarch64_add_sve_properties(Object *obj);
 void aarch64_add_sme_properties(Object *obj);
diff --git a/target/arm/tcg/cpu64.c b/target/arm/tcg/cpu64.c
index e46cdd3167..3c23e63ed9 100644
--- a/target/arm/tcg/cpu64.c
+++ b/target/arm/tcg/cpu64.c
@@ -1536,6 +1536,26 @@ void aarch64_max_v9_tcg_initfn(Object *obj)
                         cpu_max_set_l0gptsz, NULL, NULL);
 }
 
+/*
+ * -cpu x-max-fat: an ARMvFAT CPU with as many features enabled as
+ * our emulation supports.
+ *
+ * The FAT version may be reused for other architectures. This is
+ * not a stable target.
+ */
+void aarch64_max_fat_tcg_initfn(Object *obj)
+{
+    ARMCPU *cpu = ARM_CPU(obj);
+    ARMISARegisters *isar = &cpu->isar;
+    uint64_t t;
+
+    aarch64_max_v9_tcg_initfn(obj);
+
+    t = GET_IDREG(isar, ID_AA64PFR1);
+    t = FIELD_DP64(t, ID_AA64PFR1, BT, 2); /* FEAT_BTIE */
+    SET_IDREG(isar, ID_AA64PFR0, t);
+}
+
 static const ARMCPUInfo aarch64_cpus[] = {
     { .name = "cortex-a35",         .initfn = aarch64_a35_initfn },
     { .name = "cortex-a55",         .initfn = aarch64_a55_initfn },
@@ -1552,6 +1572,7 @@ static const ARMCPUInfo aarch64_cpus[] = {
     { .name = "neoverse-v1",        .initfn = aarch64_neoverse_v1_initfn },
     { .name = "neoverse-n2",        .initfn = aarch64_neoverse_n2_initfn },
     { .name = "max-v9",             .initfn = aarch64_max_v9_tcg_initfn },
+    { .name = "x-max-fat",             .initfn = aarch64_max_fat_tcg_initfn },
 };
 
 static void aarch64_cpu_register_types(void)
-- 
2.54.0 (Apple Git-157)


