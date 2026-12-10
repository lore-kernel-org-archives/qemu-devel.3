Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AF4606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=wei_zhang@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=RXYL/lhV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbe2s-00081m-VC; Thu, 10 Dec 2026 08:18:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wei_zhang@gmx.com>) id 1xbaJQ-0002jl-MH
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:19:40 -0500
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wei_zhang@gmx.com>) id 1xbaJO-00048Z-0j
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:19:40 -0500
DKIM2-Signature: i=1; m=1; t=1796894376; mf=PHdlaV96aGFuZ0BnbXguY29tPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.com;
 s=s31663417:rsa-sha256:ZE9EoP4AkROXpF0HDJqqXAsl4lmZ
 ho2IJSaMcxeRxhzxQaLzUJ2kP8FZQMc24pbip0XaUR896CZzzlxuiQ3Db1rzrRKvfdjaWU9FUnZ
 Mr0rL8ZEa9L4t6BmSdDT3Tu4+1tW6lDgNvy0sSWHrdmH2UD+ifr/B95u5D2vRfjUCyaN89u1z2x
 3R21ZxNXJRNs9B/n134A6o7kZF6cI1SVTAGYhz4fkc/xSiugLUE/yP0ePwdQ003Xe5ERjQDhWl2
 I4atohG0y9I5b5PP/seodfrSpBHKU2eo3WZdwLUbkZC99QTHvyDwtUW43Ski3adKmcIktHXFKr/
 tCBlRkLwsvCgsA==;
Message-Instance: m=1; h=sha256: zFWeOIf0moQG5Qprce1wNUa9rb4zMO/qDuTFX8FeQTI=:
 IOmRmHS/kt/hmokIXxrY1+et9E+O6B87eEz7w9rhvBM=, sha512:
 VJPZrakqPcb6AYVRt90mWrgdM4VXQBiuXQZcv2z+6XEvQywFkbyi2yeoqwAfsdcavGJ1NYFOocBZ0nmAhi+Bwg==:
 jwijcmHoW6znnU7EBQM641VG21xQSpvOZa13zrO63LPq8CWVpk+1ROlZfQ9mlxYGcAc9EAVJA19/I712LNb5hw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
 s=s31663417; t=1796894369; x=1797499169; i=wei_zhang@gmx.com;
 bh=lYfmil83XXmNN0LAZNZkD8mRIotnMVkwrzvcW3NMdKE=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
 Content-Type:Content-Transfer-Encoding:MIME-Version:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=RXYL/lhVTlOHhzSSR/T1bpn3PTwJzOtmpiZ5M9EpuCBWYz5Uz9zXTVc/ihOcsGGt
 WW0L/oyD8pAI8xKF75FNi1u8e8WGK1JlHoJZYAir87CVfZPFQrljo5FrEtzB3bhIX
 429SmKavwKvOJ0RfhGgoSc5qwapWYrF5c4gNV3MFme0lJguTRzoMsjOKxG3BqITHt
 98EvtJTo8lV7Dlc4j36kmgVbR6F+cTPG88LPv/RvvSovNujhSXyJbnXmIO0GDZren
 X+DDIRq4nftwJ30Rab2DEzdElMxlytwQ3PMX4pAhH6tNKT5HbtfvTFFX1LYVzAhc8
 X/urA37i1Kvi4NpnJQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MOzSu-1xncUO0kqC-00IrpT; Thu, 10
 Dec 2026 10:19:29 +0100
From: Wei Zhang <wei_zhang@gmx.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org
Subject: [PATCH RESEND] target/arm: Cancel PMU timer and deassert
 pmu_interrupt on CPU reset
Date: Thu, 10 Dec 2026 09:18:40 +0000
Message-ID: <20261210091840.5123-1-wei_zhang@gmx.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:29/sRCyJ+X+krT9zQJI1Wf1gErPO4N98q1FKKmafrrp7c9n64jW
 NAU5Bz9so1bOtW3lGYbRzX1gmnBSa8uCflUuvZCXYXMQxD4xYmA12IOMNzOcHaOOanYBmQ9
 pRrOtDn2r8DlXnY0zYj2nf60N7RN6R1Y//ntsXq4a3bv199nSEjRrsrBMvbtTbQSmV49BhU
 CV+nB5SfZqxgWOHD54f2w==
UI-OutboundReport: notjunk:1;M01:P0:fQrsRuEIEB8=;xFICMGdB7ZVE2PYUPBwRsS5hLm0
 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
Received-SPF: pass client-ip=212.227.17.22; envelope-from=wei_zhang@gmx.com;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 08:18:42 -0500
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During a per-CPU warm reset (such as PSCI CPU_OFF followed by CPU_ON),
arm_cpu_reset_hold() zeroes c9_pmcr, c9_pminten, and c9_pmovsr, but
leaves cpu->pmu_timer armed and cpu->pmu_interrupt asserted if a PMU
counter overflow was active prior to reset. Because the GIC
Redistributor is not reset across a single-PE warm reset, the
level-sensitive PMU PPI (INTID 23) stays pending after reset with
PMCR_EL0.E =3D=3D 0 and PMOVSSET_EL0 =3D=3D 0.

Introduce arm_pmu_reset() to delete cpu->pmu_timer and update the PMU
IRQ output under tcg_enabled(), and invoke it from arm_cpu_reset_hold().

Fixes: ae2086426d37 ("target/arm: Split out performance monitor regs to cp=
regs-pmu.c")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5123
Signed-off-by: Wei Zhang <wei_zhang@gmx.com>
=2D--
Note: Resending from GMX because earlier attempts from 126.com timed
out against nongnu.org and never reached qemu-devel/qemu-arm.
Omitting direct maintainer Cc to avoid duplicate noise.

 target/arm/cpregs-pmu.c |   13 +++++++++++++
 target/arm/cpu.c        |    3 +++
 target/arm/internals.h  |    4 ++++
 3 files changed, 20 insertions(+)

diff --git a/target/arm/cpregs-pmu.c b/target/arm/cpregs-pmu.c
index 46df6597..69f41503 100644
=2D-- a/target/arm/cpregs-pmu.c
+++ b/target/arm/cpregs-pmu.c
@@ -11,6 +11,7 @@
 #include "cpu-features.h"
 #include "cpregs.h"
 #include "internals.h"
+#include "system/tcg.h"
=20
=20
 #define ARM_CPU_FREQ 1000000000 /* FIXME: 1 GHz, should be configurable *=
/
@@ -438,6 +439,18 @@ static void pmu_update_irq(CPUARMState *env)
 #endif
 }
=20
+#ifndef CONFIG_USER_ONLY
+void arm_pmu_reset(ARMCPU *cpu)
+{
+    if (cpu->pmu_timer) {
+        timer_del(cpu->pmu_timer);
+    }
+    if (tcg_enabled()) {
+        pmu_update_irq(&cpu->env);
+    }
+}
+#endif
+
 static bool pmccntr_clockdiv_enabled(CPUARMState *env)
 {
     /*
diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index 81ec1ce2..bca86149 100644
=2D-- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -670,6 +670,9 @@ static void arm_cpu_reset_hold(Object *obj, ResetType =
type)
     arm_set_ah_fp_behaviours(&env->vfp.fp_status[FPST_AH_F16]);
=20
 #ifndef CONFIG_USER_ONLY
+    if (arm_feature(env, ARM_FEATURE_PMU)) {
+        arm_pmu_reset(cpu);
+    }
     arm_set_cpu_power_state(cpu, cs->start_powered_off ? PSCI_OFF : PSCI_=
ON);
=20
     if (kvm_enabled()) {
diff --git a/target/arm/internals.h b/target/arm/internals.h
index e849e357..4767a7a1 100644
=2D-- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -2089,4 +2089,8 @@ bool arm_cpu_match_cpreg_mig_tolerance(ARMCPU *cpu, =
uint64_t kvmidx,
  */
 void arm_set_cpu_power_state(ARMCPU *cpu, ARMPSCIState state);
=20
+#ifndef CONFIG_USER_ONLY
+void arm_pmu_reset(ARMCPU *cpu);
+#endif
+
 #endif

