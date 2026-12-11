Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6469D606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:44:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4eG-00026J-7B; Fri, 11 Dec 2026 12:43:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4eC-00021Q-IM; Fri, 11 Dec 2026 12:43:08 -0500
Received: from bambi.snowrabbit.org ([182.48.54.220])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <zakinko@snowrabbit.org>)
 id 1xc4eA-0008JE-LT; Fri, 11 Dec 2026 12:43:08 -0500
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
 id 958F6C9374; Sat, 12 Dec 2026 02:43:05 +0900 (JST)
Message-ID: <cc570a983858923e8a1f97cc6cbd7a2e3fe7217a.1797010849.git.zakinko@snowrabbit.org>
In-Reply-To: <cover.1797010849.git.zakinko@snowrabbit.org>
References: <cover.1797010849.git.zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Sat, 12 Dec 2026 02:41:10 +0900
Subject: [PATCH 06/10] hw/ppc: Create the HDEC timer only for CPUs with
 LPCR[HDICE]
To: qemu-ppc@nongnu.org
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, zakinko@snowrabbit.org
Received-SPF: pass client-ip=182.48.54.220;
 envelope-from=zakinko@snowrabbit.org; helo=bambi.snowrabbit.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

cpu_ppc_tb_init() creates an HDEC timer for every CPU with hypervisor
state outside a virtual hypervisor.  So far that has meant POWER8 and
later, which have LPCR[HDICE].  The 970 is about to get MSR[HV], and
it enables the HDEC interrupt with HID0[23] (970FX User's Manual
Table 2-7, hdice_en) and reads it as SPR 310, neither of which QEMU
models.  On mac99, the one machine that would give it the timer,
nothing arms it: the 970 has no HDEC SPR to write, and mac99 does not
call cpu_ppc_tb_reset().  Were it armed, the interrupt could not be
delivered, as LPCR[HDICE] cannot be set on the 970.

Create the timer only when LPCR[HDICE] is in the CPU's lpcr_mask, so
that a CPU gets one only if it can take the interrupt.  The POWER5+
and every later server CPU have it.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 hw/ppc/ppc.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/hw/ppc/ppc.c b/hw/ppc/ppc.c
index 6f99b61a28..fd8c371613 100644
--- a/hw/ppc/ppc.c
+++ b/hw/ppc/ppc.c
@@ -1097,6 +1097,7 @@ const VMStateDescription vmstate_ppc_timebase = {
 void cpu_ppc_tb_init(CPUPPCState *env, uint32_t freq)
 {
     PowerPCCPU *cpu = env_archcpu(env);
+    PowerPCCPUClass *pcc = POWERPC_CPU_GET_CLASS(cpu);
     ppc_tb_t *tb_env;
 
     tb_env = g_new0(ppc_tb_t, 1);
@@ -1115,7 +1116,12 @@ void cpu_ppc_tb_init(CPUPPCState *env, uint32_t freq)
     /* Create new timer */
     tb_env->decr_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL,
                                       &cpu_ppc_decr_cb, cpu);
-    if (env->has_hv_mode && !cpu->vhyp) {
+    /*
+     * Only a CPU with LPCR[HDICE] can take an HDEC interrupt.  The 970
+     * has its enable in HID0 and its HDEC as SPR 310, and QEMU models
+     * neither, so it gets no timer.
+     */
+    if (env->has_hv_mode && !cpu->vhyp && (pcc->lpcr_mask & LPCR_HDICE)) {
         tb_env->hdecr_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL,
                                            &cpu_ppc_hdecr_cb, cpu);
     } else {
-- 
2.54.0 (Apple Git-157)


