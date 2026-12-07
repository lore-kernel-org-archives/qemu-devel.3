Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E27B606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EHLgET4t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaavC-0000lD-PG; Mon, 07 Dec 2026 10:46:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaav0-0000hW-HC
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:22 -0500
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauy-0000f7-43
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:22 -0500
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c55410acdb0so276002866b.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658378; x=1797263178; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KSfaTndc4s52Gpc5qA+S7q+7tZIPFtzP0GwTMs11/Ws=;
 b=EHLgET4t9/oim99s30NTWWBD2uBAGNzmBB5nWTB0sAUyzu/KA37LMzQkyPEzPKy99W
 H2cxvhJh6p4yLWIPX9IOeInUinHtnSXia6yfvFeA3zBfGTp7gOGHHS+YusRE4gqfiOaM
 FdtJWvxpKtLQjb9bwTntBYK2e18qOdivghgWN2IayXWd3C5mUQNY5AeeTfaqcYPtMyCb
 hVxEE+K3c0KX+wuQNMIhas1rKRTAMubdmv6ZluyrXDMLNbmpaQ6jKOQcekEiwG8Q54cH
 EIx0jM+npFPXoROBnHAQkEihSa0ViOxa4uJPFfWP1mo73TBOtrV036yur2bzpj1tZb5P
 exwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658378; x=1797263178;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KSfaTndc4s52Gpc5qA+S7q+7tZIPFtzP0GwTMs11/Ws=;
 b=u34sh3qlNfclFb/tb/lyeXX9kp7+ITHb0OLUx7iJkqXHVGJaHSs07ll0t7A4lpfcS0
 7cDIKPUKgliVImjzdX59jfiBF4cXEKLpUjf1S40MH2tcVAuOfRJutotzcEBaR2ZwsBsY
 upysHVfvSDg/pYaO9CCTqbwT0L4sh+m78kH5ClbKdh0p+Pc6Kvc2JquFeXiPZiXupa/A
 Da+/0ZUuX7FHSEXwFr/ym03y/a7Oylnkka4BAV/AjEax1Aw+zNVBPUJVJcn5AusRqUET
 iMgBVGMOkKaPmRgeZAHrj72VpL63RdTGxreE0aucwRdQjjMLJr79qZwrzL4OILSiXLBO
 FY+g==
X-Gm-Message-State: AB4q+uEmvnpdC7RZAksYNI7BrZ9Q90fbExj6VqA90Kfn3tSnAC2ikUaj
 TOV0yXYKkbmDyjv9WDZcJSufUgK/j1znTpWSS6FuMVrTRhLrqQLhIi6eJ3kSMHCvsSzRO4V0RY2
 aYQazmR4=
X-Gm-Gg: AZFdTZfHGXoGT4A9jmUKjsMNoY8QltOXlVlvoqLvuDUOspjdmp2UCXzh4Log8ljzua2
 9DndwaOluw2F0YcF48mSSg+NGnTxgwzM9MYMpU/NkXsHF4im1pVsGsSR1QbAm137qQOBFbHEhTF
 IeP9ef8fb6n63y8cPeAXYiFnDxrPz8OIx6vTtrpzU4aOORbDCFm1ahXOOl1phiWg+1a5L7U99/j
 F581SWu68oU3GW+dZ+t096MTn3x9JCxNV8VUITJBFjq6SAaLy/YJESg1QLDIJjRVUWO+LwpI+ae
 nQfQLE7BkQJqUFsCju5jrDHhJyLeNikj2eKZZCct0IX4Dp9fUlnaYULirPU+g5VhyqSGHheJTnC
 IxF1GR9+pRxFAbHggvciFAr++HWO3QnfpYusNKQdLh1ePzUR+H78snpWUbWhO8TT3jmdoC8iuTW
 dTnZ5Rx0l/Mdi/BOLgowOeaCivR3xw7cVE10BrBq0T1pw/T2KGlaXnfC7KF5aPLWveiB/yyst1T
 rJJkvYavU84Pby/IcTpxK+00XDixpHzBHZCbVUmRAjZNWH8x4b1vIPIh6k1bLPQqNWrIQkrdHsJ
 0TXUZBrQLRXJT/05EP3YG2SjuwLnNkwb3AiDVJ1BhbN/DNjco7h1ASomlwT/htnUrZe2gf5LWk4
 mYVeoj/3PJqh/GgkMXTnJWjrBYd0mT0xE91Mx3PY9/K6o
X-Received: by 2002:a17:906:c148:b0:c3f:dce3:20c5 with SMTP id
 a640c23a62f3a-c52624d355dmr650233166b.44.1796658378584; 
 Mon, 07 Dec 2026 07:46:18 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.17
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:18 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 10/10] target/arm: cpu64: add FAT architecture
Date: Mon,  7 Dec 2026 16:46:07 +0100
Message-ID: <20261207154607.18329-11-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62d;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x62d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ARMvFAT contains features that are documented in the XML of Exploration Tools,
but are not in the Arm ARM.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 hw/arm/virt.c          |  1 +
 target/arm/internals.h |  1 +
 target/arm/tcg/cpu64.c | 21 +++++++++++++++++++++
 3 files changed, 23 insertions(+)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328..6ac3f7ef86 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4152,6 +4152,7 @@ static GPtrArray *virt_get_valid_cpu_types(const MachineState *ms)
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-v1")));
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-n2")));
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("max-v9")));
+        g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("x-max-fat")));
     }
     if (target_aarch64()) {
         g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a53")));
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
index e46cdd3167..18110c5b48 100644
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
+    SET_IDREG(isar, ID_AA64PFR1, t);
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


