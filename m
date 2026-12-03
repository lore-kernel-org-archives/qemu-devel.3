Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C6E606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xZ/p+b3S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4lW-0000ac-Lv; Thu, 03 Dec 2026 06:14:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jB-0003oK-No
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:54 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j9-00005S-Qk
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:53 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so8185427f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296310; x=1796901110; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ebgtkVVREpx23T06AsYiyxv6nO1IGEfgBygQKvbn92c=;
 b=xZ/p+b3S8cn6DcOJXvRAIisgBzAW0Rftw2/xdjW2hbXDXCBiHUPWewjAKFGsWyHp8f
 83Fg85I4LUwRmGjSMAJ2FCHTA4XKkZGJPoDqci6uyhOuQ39Nj0THVaNnaTuR3PUscEbS
 6PZqmtbnGqjVW/aB5ZBo7fzNM69X2P5iQLWxDVZSlWaABXaxUU2dfXnmiNhw1VmEFJpw
 uVJmgwzrX/GaxDAuw1bEbbg9YYh46lTK+P1a+8OOzR2dQb/ECskeS6v9F366edGG9LrX
 FWTdLdXMl/DQ3Sibcwr9aTvyYjtAz1gJI3BNRN8Nomr1niKh+o79L0JwRANGfNvKVN6D
 wkig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296310; x=1796901110;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ebgtkVVREpx23T06AsYiyxv6nO1IGEfgBygQKvbn92c=;
 b=OokCSEEdo79NILkxWqpNMYZJ/dUecJnJmIFISXOqnD6qElrVBX3QmNMCryq2R3pgTV
 g1HtpcC+Lyes2cSOoeZN7rLv+DknajdKdl3kjXIh+bI6vLT1lAjq9PkYgn8x/7+RbLYa
 swZCDF86y2QmUOJAQ8WEGEAQOLk1xOiAx/ziq+qbhUzqpn6RxjPwTPOLrlYJasTeYMhu
 ovKnlRjY0ePbXcB9J7EykVZ0iv8m7axRrMhcXD4lDYStEbSlGxIOJ48jYCfkQUx2oUhV
 hmD56LrN4UwJ9/SCQbRKS23rucoIafVW3RfqfWW7FHv2xWMDfqA0PAn32bVntZoFRsmT
 CeYg==
X-Forwarded-Encrypted: i=1;
 AL+hErE96lZtYVZD/aTzOAF19tQDQLlM6ltVvhuGZUUSzjGggjYfJp/Q+KzGJrjbGKyO58XTK+GJwBrKF3eZ@nongnu.org
X-Gm-Message-State: APuU4Z/bRWlp1dhKVAie2MYgHfsuVmLhE0FVj1bGZTmA2d9sb36y5C1X
 zkoQMSdjh9alVhCwVOHQuB27r9epDqj+9pHCEiQhLDlShK92J7SMHmxVRIo0HvnELGM=
X-Gm-Gg: AZFdTZcF8lCxXoLMhYi8DBTdgkJhE+bESD8GrnwgRT5bY+YUUlZMjbnd0G7YQ/PjUqM
 SdZ0O59dSsyyPZVToOsN3ricNITNR0YMdK9WLC6VICIUk3BKKY62TEmwDaS7ruv/lWlFYAXmoB0
 hfm9qwOvq8yV5+7ZwqbDUwprjJKzOJLqh3ApY+nsHl1jD2aJtkFSQVxHjWgnKuOeiF4eB5VXdb+
 V4vumxiLzDuVHArq1TAZ5kt+xxIMIh2vfdN4OFVyWLZYx3TpPsY68Cr7lv1gaSAdHoRl3kwy7of
 p79IMI9c7pkWU0y8xTI11hegj0HG1A7yMIjJwYkeGuvRuq9QzMtRcBF8cQi3WUL7LJQoqLGvZl0
 qlXS9j2Lr2/TxXJ2+eR2lyHfk1IkC87jpOW+IOpGcsNlpJecHjsfZeVueRhvMtNZJB5/Zogd3cg
 fqhsZoJOzGaAK0ryWmtNwdwIZanm+YIqoJcE6bz3V1OGXSR/azkiGmSucGO4VbeWeOlNn9m9z5q
 gf+KL3rTR/q63lRlHh2xM5Fdl5bhba6dXfT0UtsiODuJnEofzs19r6a2TNvvpotTPCx8o7rYcgG
 1KgO089CnKMNKy3Qg3S88cBddq67vv09fTJU5g7wovW5u0KK6J0ju+7y7mWM0DQiRIyEnvPy+yN
 zSCCV/2qOxqN1T5Y5EllKm/Qms8JagMKOoA==
X-Received: by 2002:a05:6000:200e:b0:4aa:76ce:4b9f with SMTP id
 ffacd0b85a97d-4abb6746af3mr83897747f8f.56.1796296310142; 
 Thu, 03 Dec 2026 03:11:50 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:49 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 29/77] target/arm: GICv5 cpuif: Handle virtual interrupts
 for GIC CDEOI
Date: Thu,  3 Dec 2026 11:10:30 +0000
Message-ID: <20261203111118.1380524-30-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42e.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GIC CDEOI does a priority-drop for the current interrupt domain; when
this is the virtual interrupt domain we must update the virtual APR
register rather than a physical one.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 21 ++++++++++++++++-----
 target/arm/tcg/trace-events  |  1 +
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 9fc24c62789..0d03f784cff 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -1221,13 +1221,24 @@ static void gic_cdeoi_write(CPUARMState *env, const ARMCPRegInfo *ri,
      */
     bool virtual;
     GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
-    uint64_t *apr = &env->gicv5_cpuif.icc_apr[domain];
 
-    trace_gicv5_cdeoi(domain);
+    if (virtual) {
+        uint64_t *apr = &env->gicv5_cpuif.ich_apr_el2;
 
-    /* clear lowest bit, doing nothing if already zero */
-    *apr &= *apr - 1;
-    gicv5_update_irq_fiq(env);
+        trace_gicv5_vcdeoi();
+
+        /* clear lowest bit, doing nothing if already zero */
+        *apr &= *apr - 1;
+        gicv5_update_virq_vfiq(env);
+    } else {
+        uint64_t *apr = &env->gicv5_cpuif.icc_apr[domain];
+
+        trace_gicv5_cdeoi(domain);
+
+        /* clear lowest bit, doing nothing if already zero */
+        *apr &= *apr - 1;
+        gicv5_update_irq_fiq(env);
+    }
 }
 
 static void gic_cddi_write(CPUARMState *env, const ARMCPRegInfo *ri,
diff --git a/target/arm/tcg/trace-events b/target/arm/tcg/trace-events
index 75f40c44f26..8e7e4c119db 100644
--- a/target/arm/tcg/trace-events
+++ b/target/arm/tcg/trace-events
@@ -7,6 +7,7 @@ gicv5_recalc_virt_ppi_hppi(uint32_t id, uint8_t prio) "virtual domain new PPI HP
 gicv5_gicr_cdia_fail(int domain, const char *reason) "domain %d CDIA attempt failed: %s"
 gicv5_gicr_cdia(int domain, uint32_t id) "domain %d CDIA acknowledge of interrupt 0x%x"
 gicv5_cdeoi(int domain) "domain %d CDEOI performing priority drop"
+gicv5_vcdeoi(void) "virtual interrupt domain CDEOI performing priority drop"
 gicv5_cddi(int domain, uint32_t id) "domain %d CDDI deactivating interrupt ID 0x%x"
 gicv5_update_irq_fiq(bool irq, bool fiq, bool nmi) "now IRQ %d FIQ %d NMI %d"
 gicv5_update_virq_vfiq(bool virq, bool vinmi) "now VIRQ %d VINMI %d"
-- 
2.43.0


