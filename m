Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C81A606A32F
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SJr05Qdw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ5Rh-0001rD-6W; Thu, 03 Dec 2026 06:57:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ5Rf-0001qu-Hx
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:57:51 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ5Rd-0000CU-RP
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:57:51 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so128882815e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796299068; x=1796903868; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XF4laJK0qHFEnofhprU8Nb1krsOdTolzxwVJ3jLlIxo=;
 b=SJr05Qdw2pPyA1mLsQjAY/rWkMPDvtKGiphaLFFZF4R5YP1OZYTEmlJ14HflirXDng
 LVIt3ugRKjRDh8uI+6lvEQvRUDRnwsaCRxpHXCgBmu88i9H4oGL8BOCbWVK33cuA6gp5
 GLmYr1wz0QyhAS0bivHX9olVz8zVFaAq2USANP+D3U3KcEBQG3fGlkzJMaYqUpfbGb2q
 mMQXG+5eBLzkvepbAEcuuUD0wI+lEwPDlD5p8Y5W0qq3yp2ICeZMFgrM/Y7eHcUCCGH3
 XnGFHNqtdgFferRk9ylBloiBUsIsnQ3unERva3pZt//QCGzoB2OWFSbBdZyggYHkZ+ac
 cW3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796299068; x=1796903868;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XF4laJK0qHFEnofhprU8Nb1krsOdTolzxwVJ3jLlIxo=;
 b=BRdtZVLghPslptLDt16HrN61xlcK0aD4F8OiWQZWdz+JBqODskIOfBXUD6sd1At42J
 kI9c9qG8ypLtTFv+wuc8/qGS+2KsW6ZbbLztGIEftrUNgP1M3StCk+L15doGbirx4oxF
 TtPEIgDoWFnPUr8M58XxH/2NxJsV8TzrKkWzpjNOwoNrRNODGFNcNfq3Hhby2SkMuKfq
 NlLwfACPxIIEpMLXC6gxLGrpQJWcPvpgnuK3snQw9X2zgvD3b9HIeDK5Dmh73GUmtV9Z
 KmBCLqXAXeDsYOQpe6hIyjrgqHYe8WcGsfzhP1fzbzpdGhqhHe8lQDLiCwrTTOEjr+QG
 pGTg==
X-Gm-Message-State: APuU4Z9xIC4yRvu8A92kQ9qD5ENWz1OglJgtEVBvL91IqeiUUaiJxQHu
 vUqIgDUdJ3Z8onaoMN5QZjXVzYIszaLksFcKal0OcuPWGY4zraQmn4r6oaWdXxC+QX4rbsOwEtq
 g6TL0T18=
X-Gm-Gg: AZFdTZdvANsscBFv5VEXhxHrewP8lJX190HhWzEOatOkYVd1HNQNqQDAfOuseyI6FU+
 bawxFt5357m/43zqhDrXCIQKMmcSrRIkwJfwYwmCecO2erhxWxS/DF24VlwuB+MIn4fgyI+xh2j
 3SBCWxIV8je8jFDTD6QKrQH7jheFPVg3iytQr4Bzr2QMG6LkhkvSou1EvNFdsk1X721SpDeoFZ2
 ceX7tLkkGdGW7QUoOHBv07jeFLwgzusPRaxYFCTcDMJk76rW9cDyDKTe4aE/XXU1MDpBoJi6r1q
 z0f9asHC5p7a9b0dZN9JqA1d+AVULv2J4IXJsGAs1lqdqfWZYAb6TzFrEZRI9kSOhNi/xJyrlTQ
 5gPLsqa8swCiKhwadjc2P55loGAN+6OQua3bgjrcTUjfKZQDUa+8OnTrZCiHpjpi+xGFeTMBe1x
 RKyo+frnsLXr6sH2sMJwqpPHNPzPpgXfBFikZqX1asE+zyl46biBtLy+BKnIueC8y5UsjSJ/oY+
 k0OjauAtJK7fXSSmhOMXLiv4C3Xro66yhzJ34uukUcfjheRSaNHsXJkvOJA1wroPwUen3mpwAAx
 GLNMMo32B5fo2f3DcSD/pq2UKd8FlX48Dks4xf3Zh2zqRZTR5KgiebUFslVMp7VO0C0s8gp7FiE
 58Ak8zAAakzr1duTWwAE5lvlKUhFD1wDX+978LBiLAtssRlH7eFs3QYVdRIjwUpZnGHqtEf4p2v
 CAHcgq9E+lHJE+X5jcFW67R3h+uisD2CttlgGUS8xE3MdwK8QFXEry0vVIqajxVLPR24On
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id
 5b1f17b1804b1-4bb8882445cmr794203365e9.26.1796299068036; 
 Thu, 03 Dec 2026 03:57:48 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb90655f5asm847876335e9.1.2026.12.03.03.57.47
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 03:57:47 -0800 (PST)
Date: Thu, 03 Dec 2026 13:53:32 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 06/77] target/arm: GICv5 cpuif: Implement
 ICH_PPI_PRIORITYR<n>_EL2
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-7-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-7-peter.maydell@linaro.org>
Message-ID: <tpgx8b.34ijpz9d3c3eb@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x336.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_FILL_THIS_FORM_SHORT=0.01 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>Implement the ICH_PPI_PRIORITYR<n>_EL2 registers, which are the
>hypervisor's interface to its guest's PPI priority register state.
>As with ICC_PPI_PRIORITY<n>_EL1, we define these programmatically to
>avoid listing out 16 near-identical cpreg definitions.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> target/arm/cpu.h             |  1 +
> target/arm/tcg/gicv5-cpuif.c | 21 +++++++++++++++++++++
> 2 files changed, 22 insertions(+)
>
>diff --git a/target/arm/cpu.h b/target/arm/cpu.h
>index fc919deeaa3..3944a2ef104 100644
>--- a/target/arm/cpu.h
>+++ b/target/arm/cpu.h
>@@ -601,6 +601,7 @@ typedef struct CPUArchState {
>         uint64_t ich_ppi_active[GICV5_NUM_PPIS / 64];
>         uint64_t ich_ppi_pend[GICV5_NUM_PPIS / 64];
>         uint64_t ich_ppi_enable[GICV5_NUM_PPIS / 64];
>+        uint64_t ich_ppi_priority[GICV5_NUM_PPIS / 8];
>     } gicv5_cpuif;
> 
>     struct {
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index 2f9da181d58..24065274690 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -481,6 +481,12 @@ static void gic_ich_ppi_active_write(CPUARMState *env, const ARMCPRegInfo *ri,
>     raw_write(env, ri, value);
> }
> 
>+static void gic_ich_ppi_priority_write(CPUARMState *env, const ARMCPRegInfo *ri,
>+                                       uint64_t value)
>+{
>+    raw_write(env, ri, value);
>+}
>+
> /*
>  * ICC_APR_EL1 is banked and reads/writes as the version for the
>  * current logical interrupt domain.
>@@ -1024,5 +1030,20 @@ void define_gicv5_cpuif_regs(ARMCPU *cpu)
>             };
>             define_one_arm_cp_reg(cpu, &ppi_prio);
>         }
>+        /* Similarly for ICH_PPI_PRIORITYR<n>_EL2 */
>+        for (int i = 0; i < 16; i++) {
>+            g_autofree char *name = g_strdup_printf("ICH_PPI_PRIORITYR%d_EL2", i);
>+            ARMCPRegInfo ppi_prio = {
>+                .name = name, .state = ARM_CP_STATE_AA64,
>+                .opc0 = 3, .opc1 = 4, .crn = 12,
>+                .crm = 14 + (i >> 3), .opc2 = i & 7,
>+                .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
>+                .nv2_redirect_offset = 0xb80 + (8 * i),
>+                .accessfn = access_gicv5_ich_reg,
>+                .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_priority[i]),
>+                .writefn = gic_ich_ppi_priority_write,
>+            };
>+            define_one_arm_cp_reg(cpu, &ppi_prio);
>+        }
>     }
> }
>-- 
>2.43.0
>
>

