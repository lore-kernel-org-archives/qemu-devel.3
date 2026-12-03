Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C932C606A330
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h7pjhMXT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4ll-0001Va-58; Thu, 03 Dec 2026 06:14:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ja-00044x-Ax
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:21 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jT-0000yV-IA
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:17 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so474114f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296325; x=1796901125; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hJPM2YTKv0c09KaGgReQVW+R3sg4xTmv2Ht9XBfua0g=;
 b=h7pjhMXTDiRkcjj1Fw98l4iYHU4ba77UKmmt0zL3eEN0UMQkp04ALzy/tkd8rbByVh
 eXc3ktP7Y6M2+cOcsNn5W8c3qseESHhPc0lKZ9HzA4nUT5nlUTWVjdpDuvOtKZAtnL1A
 71xjDyiCi0FMyZsELCe9fSaYHOb7YriHsPtBfXKTnKNvBygUWO3K6/Hshp5zBLR6mhSa
 iqEaYGCYvyou+0d26tI5sn86rFgtfSnPRzaerTFL8TYTvwv3SmGwnnTHcTLcWXI6UHm7
 IEX4bjyRju4LzZAK7AJbojizQa1UiTXelFnbYC7tvs4cn/kXH1hKTYPSanGZl4rSIyKK
 d6fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296325; x=1796901125;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hJPM2YTKv0c09KaGgReQVW+R3sg4xTmv2Ht9XBfua0g=;
 b=WUdKGORaB2nXcMxuARdoJdtyVz3r8eq3XrjKrKuN39ww2iMKZ4ufFzuRF562d85n98
 Ri9ZEhpoRJ6Jc1pxn7bl8Kv0Ne3KGjBzgIWqzNKUe0aYGpOua5L/AOhUst3aZjdvvFn9
 d3jr1hQnYo5/q8l/CjvAKxx2s11ZXa+fShNRLb8pDAMTo6WnKK5h2/DnVg1jHCjkqtzu
 JXC4K2nnrfD98MitgZQSZ9DKEOeJ0ZrN5Ug+DOQ3ozJ0BtyYTUyRtx9C/4Vo1yb9DWmq
 UG1TgQBgZWc6SAWVebf2qWaFSCa1ga56Yw7vqIdN40SWLmtKtbj/qFEgDqzo+ebZNaI1
 6o6A==
X-Forwarded-Encrypted: i=1;
 AL+hErH0hna22JESAd5F2cNtzjxyLv0IumOhZXWkDBIjjpZ7sVTwlEeFUQk/5b51/cKj4A5kkkuYOVjtAKgx@nongnu.org
X-Gm-Message-State: APuU4Z+DaUlp5TTSjDr/usCxUWkS+TpaK3FVnnSz/LVXfPHW6dsjG3gj
 cJOfzMGrdErO5aaufEDzyRgEEeE4JWa8qaATm0biKW1faf5/ODMRfgVtU3UVo3JteV8=
X-Gm-Gg: AZFdTZdMJfPik3rEP06RQubUHNEXXTRJrglyC8UK2ioC+mJA0E8fRDkG03L9mbSKiAh
 OzbwPQcwjBK6ysQYyiLV1xwm5bGWIInyk2JlqDAyg0MrR15qZ6hRWknfRxFpNO93oiNp29hBqmJ
 2YRr3R2e2piQCKJKPKVPu4+pC+RT6TiSma9u63azP1povUbuyKbgld4yZMkk+Flw3/QxRggNPP0
 ZvqXXxKrUe/IaZUX+sNSwspkP2LLkVI7VfQcKlj1f2mv4PRtAB8lqyU90NNE1RgFQ8yx8vgq6bG
 Nl/CTEQSGXyQBKCwBjGJNEA+6JXBlQsFPWZmZ8aEXvZMR/MCXAHh7G9fP1qANVTtWkm/lYtADfO
 nWSlgJX0X62Otx4jhyu8Hp75Rl3Qw1hWYOk21XULLlGpLu9JgjSriQKKMAcD7fJ5llFDpaDW1sK
 9up1yh+ZPc4gD3QpIkgGuuMp3yDJgbQ0K6ybx7rVhaHHXuEnLCZvsUOkiJvgms3GWcAg/G7uays
 lF8msYdcEncUljTCbulPwKA8CMTooUKWZrFQ/aj/MyZdnA2vdiT2ZdJGqTUVbom2SSJiPsRc6nJ
 FV/nwwioFH+D974B3ieY3XWHAo9gphqlVo08sgp79YmZLdAP++9mPfGyMN5xIg4Upf5KmfMouQ9
 3kynxyRYvtKUe91rCOU6rEAI0hczgBDgwfQ==
X-Received: by 2002:adf:efc3:0:b0:48a:f4d4:e1f3 with SMTP id
 ffacd0b85a97d-4cf45e1aaf3mr2851312f8f.13.1796296324291; 
 Thu, 03 Dec 2026 03:12:04 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:03 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 42/77] hw/intc/arm_gicv5: Ask CPUs whether IRS needs
 virtualization support
Date: Thu,  3 Dec 2026 11:10:43 +0000
Message-ID: <20261203111118.1380524-43-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GICv5 IRS must support virtualization if any CPU in the system
has EL2 (by spec rule R_KDSPG).  Add a has_virt field to the
GICv5Common struct to track this, and automatically set it if any
connected CPU has EL2.

We get the CPU to tell us whether it needs virtualization in the
return value of gicv5_set_gicv5state(); this allows us to maintain
the arm's-length relationship between the IRS and the CPU (and in
particular we don't need to include cpu.h in arm_gicv5_common.c, as
we would if we directly called arm_feature() there).

We could alternatively have provided a has-virtualization QOM
property, but then the board code would need to take care to
explicitly configure the IRS to match the CPUs.

(The GICv3 doesn't have an equivalent to this, because in the GICv3
design virtualization is handled entirely by the CPU interface and
software; in GICv5 the IRS has hardware support, to reduce the work
software needs to do.)

None of the code we are about to add in future commits that tests the
has_virt flag will be accessible until we remove the check in virt.c
that prevents creation of a machine with the GICv5 and an EL2 CPU, so
no behaviour will change until we have completed the entire
virtualization support feature and allow the user to select it.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_common.h |  2 ++
 include/hw/intc/arm_gicv5_stream.h | 15 +++++++++++----
 hw/intc/arm_gicv5_common.c         |  9 ++++++++-
 target/arm/cpu.c                   | 17 +++++++++++------
 4 files changed, 32 insertions(+), 11 deletions(-)

diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
index a47f639e84c..d8f6f5d5db9 100644
--- a/include/hw/intc/arm_gicv5_common.h
+++ b/include/hw/intc/arm_gicv5_common.h
@@ -127,6 +127,8 @@ struct GICv5Common {
     uint32_t spi_base;
     uint32_t spi_irs_range;
     uint32_t spi_range;
+
+    bool has_virt;
 };
 
 struct GICv5CommonClass {
diff --git a/include/hw/intc/arm_gicv5_stream.h b/include/hw/intc/arm_gicv5_stream.h
index f6d32c6beca..ea27d6aec0f 100644
--- a/include/hw/intc/arm_gicv5_stream.h
+++ b/include/hw/intc/arm_gicv5_stream.h
@@ -16,6 +16,12 @@
 
 typedef struct GICv5Common GICv5Common;
 
+typedef enum GICv5CPUIFStatus {
+    GICV5_CPUIF_MISSING, /* CPU does not have GICv5 cpuif support */
+    GICV5_CPUIF_PRESENT, /* CPU has GICv5 cpuif */
+    GICV5_CPUIF_NEEDS_VIRT, /* CPU has GICv5, and needs virt support in IRS */
+} GICv5CPUIFStatus;
+
 /**
  * gicv5_set_gicv5state
  * @cpu: CPU object to tell about its IRS
@@ -27,11 +33,12 @@ typedef struct GICv5Common GICv5Common;
  * IRS must call this when it is realized, for each CPU it is
  * connected to.
  *
- * Returns true on success, false if the CPU doesn't implement the
- * GICv5 CPU interface.
+ * The return value indicates whether the CPU has a GICv5 CPU
+ * interface, and if it does whether it needs virtualization support
+ * from the IRS.
  */
-bool gicv5_set_gicv5state(ARMCPU *cpu, GICv5Common *cs, uint32_t iaffid,
-                          uint32_t cpuidx);
+GICv5CPUIFStatus gicv5_set_gicv5state(ARMCPU *cpu, GICv5Common *cs,
+                                      uint32_t iaffid, uint32_t cpuidx);
 
 /*
  * The architected Stream Protocol is asynchronous; commands can be
diff --git a/hw/intc/arm_gicv5_common.c b/hw/intc/arm_gicv5_common.c
index cfadfee4f05..17fd67b5ccd 100644
--- a/hw/intc/arm_gicv5_common.c
+++ b/hw/intc/arm_gicv5_common.c
@@ -176,11 +176,18 @@ static void gicv5_common_realize(DeviceState *dev, Error **errp)
     }
 
     for (int i = 0; i < cs->num_cpus; i++) {
-        if (!gicv5_set_gicv5state(cs->cpus[i], cs, cs->cpu_iaffids[i], i)) {
+        switch (gicv5_set_gicv5state(cs->cpus[i], cs, cs->cpu_iaffids[i], i)) {
+        case GICV5_CPUIF_MISSING:
             error_setg(errp,
                        "CPU %d (IAFFID 0x%x) does not implement GICv5 CPU interface",
                        i, cs->cpu_iaffids[i]);
             return;
+        case GICV5_CPUIF_PRESENT:
+            break;
+        case GICV5_CPUIF_NEEDS_VIRT:
+            /* R_KDSPG: IRS must implement virtualization if any CPU has EL2 */
+            cs->has_virt = true;
+            break;
         }
     }
 
diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index dde03ffdd6f..aba81bfcdb0 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -1215,20 +1215,25 @@ static void arm_cpu_dump_state(CPUState *cs, FILE *f, int flags)
 }
 
 #ifndef CONFIG_USER_ONLY
-bool gicv5_set_gicv5state(ARMCPU *cpu, GICv5Common *cs, uint32_t iaffid,
-                          uint32_t cpuidx)
+GICv5CPUIFStatus gicv5_set_gicv5state(ARMCPU *cpu, GICv5Common *cs,
+                                      uint32_t iaffid, uint32_t cpuidx)
 {
     /*
-     * Set this CPU's gicv5state pointer to point to the GIC that we are
-     * connected to, and record our IAFFID and CPU index.
+     * Set this CPU's gicv5state pointer to point to the GIC that we
+     * are connected to, record our IAFFID and cpuidx, and let the IRS
+     * know if it needs to implement virtualization support.
      */
     if (!cpu_isar_feature(aa64_gcie, cpu)) {
-        return false;
+        return GICV5_CPUIF_MISSING;
     }
     cpu->env.gicv5.gicv5state = cs;
     cpu->env.gicv5.iaffid = iaffid;
     cpu->env.gicv5.cpuidx = cpuidx;
-    return true;
+    if (arm_feature(&cpu->env, ARM_FEATURE_EL2)) {
+        return GICV5_CPUIF_NEEDS_VIRT;
+    } else {
+        return GICV5_CPUIF_PRESENT;
+    }
 }
 #endif
 
-- 
2.43.0


