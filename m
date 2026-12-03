Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D6A606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LmmJVwPH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kV-0006lU-Nt; Thu, 03 Dec 2026 06:13:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j6-0003kc-PO
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:49 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j4-000896-70
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:48 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so8010470f8f.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296304; x=1796901104; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5UqFdgxU8C+Ffn5CNAxe3UJDX/OgImbxbihv4eUZmd8=;
 b=LmmJVwPHYa8u3FqHLU6SW6QTFLpnM6xk7bCwre3ptkQN2/cXOD2/7LXuTpUmYgfMnC
 swce5qMfKjVoGe+EONxayKYK+oTRlATbwNH5cRltc6fFyUWm4USHmphAof2ap9pG0zDl
 DGtdKkN2iLxJIQV5zn9YztsUI+909AL/fJMzm2tXWowRrdx7MhTOZiFVdrCwIUMKdL0j
 hTC74bZDK0lWx5CmVPyK2T5QsjnpHLNpq39kGQd9tsGWL6YoVlY16YGi2PPerBMoUdOK
 8OXD2T+7PFjSQB53UkM/zkckIn4zhq7K4P406fLQ3x4y+/VtOUdDy6Uc6SEpnj2KpZuw
 YZlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296304; x=1796901104;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5UqFdgxU8C+Ffn5CNAxe3UJDX/OgImbxbihv4eUZmd8=;
 b=MadA6kfEgYEqak1wUWGym+SjZZ7QH4FifkU6dSxahUVWNzYaprYSxXMoyx9BjFRto8
 rLMMjHYrUE0GHOU8avpGb/VP754qybMrsfe8vDi2+fDwRzwpB8DQYAwNTfiYDhYPcsMs
 tMI/Lv8LFTt3w6cZkS5Lb2ieZTZe2tMaVKjLW2zFBcZqF6hz9rWa1ktiydL/eHsgBtNZ
 OEZEEsoZAd2Rd5F3VEwhnDEewqytPkdW279tU6G2fouVAA7u1WbBWirTJ3S1l/haF2GM
 hD4e/fyX0R6tPXWUl3jT2l21PEugs0Pr+4PklA+Uvh6a9+W5VF8tx+3rAWe8ftn3IO6t
 pGdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEpDR2msxT2t/3wa/ruvPK+LNR89mJ33xUyYGQQShTihgbvuoRsnPGeujmDk38CK9w0JLlNvN7gEONh@nongnu.org
X-Gm-Message-State: APuU4Z/IpwPgqI3My82BfdvZs9N0dMIdiczg1GSw9J37ts4n7Z5aGrMs
 wzvDlGO6/FAFYpfKvV4xTHFg+5aFPMW2dmbx9UPK2tJuxhdXz2VBz+jFhHgfnHmuk9c=
X-Gm-Gg: AZFdTZc8/oc0ppjwL8rAXZnxZyOTQmwqRT5YRn4pXIWepaZuRBOrkWdhcR/7ueZY3i+
 i7PvriRYFzFG4y11yiRokB4u5NWLBCKOgOWTgh7eRbmyyiir2ql6EPjD4KHah9cfwnGnKoDY2ZX
 qYogtK1vD95rGmiYgYZp6lGR04RbCf1ZkoFviDS+4CK7FO/n/JmHXG4v5GE9/arN4/wSDNqlqov
 t42vqbIdP4jzBJ8ICLUczQwFBPn3KdmMLhkYr9HHOcpssPPhWwYBKY1YPFAdPmfyPwbe1yWSuUK
 HrkRC9P8TodxaQfevwSZho2vIp3o9Sx6RF8I2GHxcpslpSjOtrJNj89tYxs2M3zsDRboi2P0vYP
 6WeTEwypiuYZj+9zUkZ+sc4o4ciTPJODjs60aECy+gpHlT9MqsE1nZW6R1J3ODoItnkRjk3YCl5
 spL568E14Ij2tbdpy2To/Ruxt2OsVWrTDhMakukuRUpIMIoR+cxNyl1VIO+UQU7dKkyReeG2ijy
 HB0rOYUrzmyBitdKjdO7Ni5dUED8RNoHwt2TfE6Y5v2BYTh6W4R+UNohs+WEEnP6bd7PRjRlOXx
 Y9KJpjoNAtl7Y01iVyhgQohDTCE0cbDGULnHI3yaGCuUgrdYNuIr7JuaYSAJc6VmzZ0gjDFUKsq
 osRbAFkhS5qcV2A/q/nxDvLlTUm1d//zSw5s=
X-Received: by 2002:a05:6000:4028:b0:4a6:bc53:246c with SMTP id
 ffacd0b85a97d-4abb3956374mr84690916f8f.42.1796296303810; 
 Thu, 03 Dec 2026 03:11:43 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:42 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 23/77] target/arm: GICv5 cpuif: Add virtual support to
 IRS/cpuif HPPI APIs
Date: Thu,  3 Dec 2026 11:10:24 +0000
Message-ID: <20261203111118.1380524-24-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x433.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The APIs between the IRS and the cpuif for the IRS to tell the CPU
that it has a new HPPI candidate and for the CPU to ask the IRS what
its current HPPI candidate is do not currently allow for
virtualization.  Extend them to allow the IRS to tell the CPU about
the candidate virtual HPPI and for the CPU to ask about the candidate
virtual HPPI, using an extra 'virtual' parameter.

This commit implements the CPU side of this interface, where a new
virtual HPPI candidate makes us reevaluate our VIRQ/VFIQ status.  As
the IRS does not yet implement virtualization, it will always respond
"no interrupt" when asked about the current virtual HPPI candidate.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_stream.h |  6 ++++--
 hw/intc/arm_gicv5.c                | 14 +++++++++++---
 target/arm/tcg/gicv5-cpuif.c       | 11 ++++++++---
 3 files changed, 23 insertions(+), 8 deletions(-)

diff --git a/include/hw/intc/arm_gicv5_stream.h b/include/hw/intc/arm_gicv5_stream.h
index 641f3d0f499..21be859a233 100644
--- a/include/hw/intc/arm_gicv5_stream.h
+++ b/include/hw/intc/arm_gicv5_stream.h
@@ -180,6 +180,7 @@ void gicv5_activate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
  * gicv5_forward_interrupt
  * @cpu: CPU interface to forward interrupt to
  * @domain: domain this interrupt is for
+ * @virtual: true if this is a virtual interrupt for the resident VPE
  *
  * Tell the CPU interface that the highest priority pending interrupt
  * that the IRS has available for it has changed.  This is the
@@ -198,12 +199,13 @@ void gicv5_activate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
  * HPPI info via a function call, so we do not need to pass it across
  * here.
  */
-void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain);
+void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain, bool virtual);
 
 /**
  * gicv5_get_hppi
  * @cs: GIC IRS to query
  * @domain: interrupt domain to act on
+ * @virtual: true to ask for the virtual HPPI for the resident VPE
  * @cpuidx: IRS CPU index of this CPU interface
  *
  * Ask the IRS for the highest priority pending interrupt that it has
@@ -211,7 +213,7 @@ void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain);
  * protocol is the outstanding interrupt sent with a Forward packet.
  */
 GICv5PendingIrq gicv5_get_hppi(GICv5Common *cs, GICv5Domain domain,
-                               uint32_t cpuidx);
+                               bool virtual, uint32_t cpuidx);
 
 /**
  * gicv5_deactivate
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index bbe141da1a3..d853e4126ca 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -495,7 +495,7 @@ static void irs_recalc_hppi(GICv5 *s, GICv5Domain domain, uint32_t iaffid)
      *    the cpuif asks for the current HPPI when it needs it
      *  - the cpuif does not cache the HPPI on its end
      */
-    gicv5_forward_interrupt(cpu, domain);
+    gicv5_forward_interrupt(cpu, domain, false);
 }
 
 static void irs_recalc_hppi_all_cpus(GICv5 *s, GICv5Domain domain)
@@ -526,16 +526,24 @@ static void irs_recall_hppis(GICv5 *s, GICv5Domain domain)
 
     for (int i = 0; i < cs->num_cpus; i++) {
         s->hppi[domain][i] = GICV5_PENDING_IRQ_NONE;
-        gicv5_forward_interrupt(cs->cpus[i], domain);
+        gicv5_forward_interrupt(cs->cpus[i], domain, false);
     }
 }
 
 GICv5PendingIrq gicv5_get_hppi(GICv5Common *cs, GICv5Domain domain,
-                               uint32_t cpuidx)
+                               bool virtual, uint32_t cpuidx)
 {
     GICv5 *s = ARM_GICV5(cs);
 
     assert(cpuidx < cs->num_cpus);
+
+    if (virtual) {
+        /*
+         * Until we implement virtualization there is never
+         * an available virtual HPPI candidate.
+         */
+         return GICV5_PENDING_IRQ_NONE;
+    }
     return s->hppi[domain][cpuidx];
 }
 
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 910d72ff65e..057b03f56c3 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -170,7 +170,7 @@ static GICv5PendingIrq gic_hppi(CPUARMState *env, GICv5Domain domain)
         return GICV5_PENDING_IRQ_NONE;
     }
 
-    irs_hppi = gicv5_get_hppi(gic, domain, env->gicv5.cpuidx);
+    irs_hppi = gicv5_get_hppi(gic, domain, false, env->gicv5.cpuidx);
 
     /*
      * If the best PPI and the best interrupt from the IRS have the
@@ -337,13 +337,18 @@ static void gic_recalc_virt_ppi_hppi(CPUARMState *env)
                                      env->gicv5_cpuif.virt_ppi_hppi.prio);
 }
 
-void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain)
+void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain, bool virtual)
 {
     /*
      * IRS HPPI has changed: recalculate the IRQ/FIQ levels by
      * combining the IRS HPPI with the PPI HPPI.
+     * If this is a virtual interrupt, do similarly for VIRQ/VFIQ.
      */
-    gicv5_update_irq_fiq(&cpu->env);
+    if (virtual) {
+        /* Here we will eventually update the VIRQ/VFIQ state */
+    } else {
+        gicv5_update_irq_fiq(&cpu->env);
+    }
 }
 
 void gicv5_update_ppi_state(CPUARMState *env, int ppi, bool level)
-- 
2.43.0


