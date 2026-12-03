Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D21D606A691
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HsHhvzOV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ5Z7-0004sI-F4; Thu, 03 Dec 2026 07:05:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ5Z2-0004rR-M9
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:05:29 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ5Z0-0001xh-SC
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:05:28 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so130946805e9.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 04:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796299525; x=1796904325; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/yHeBK7hoNd40SncSU8d0FtdqsAlCEjX14jWxCRaVnw=;
 b=HsHhvzOVn2vZvT2NpOS9SydYmVQSdD8785Xm5doSh9IbcpI8NR67kyMdQKj2pmGjSn
 29llRodhhlgQLIBpy4DpeG5Wi7lzroPwYV8+iRavPH0rZz7eVNkziuMWBqaW5NaZOIk0
 pKYHU9uKhhitcu3qq+VHZkispwO4b0X7KQ5nHuzZdr3xKbU7H2BR6FasF2kdD70MImjX
 3tjJ23UB+Laa+zQuf8JC5ol6mwgyQWrnH22jqd9vUZpDMvORJplw2lLYoBP+6xLpxDqZ
 WuFMIWaWIq8jhP+HT2CHil2Q8rDzNhLhnpQ5CtpITIawqnEQIrAKDQqvy2yn6u2oFQ1w
 /RAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796299525; x=1796904325;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/yHeBK7hoNd40SncSU8d0FtdqsAlCEjX14jWxCRaVnw=;
 b=fBBzzcont+REC9iFd1WxdBYcT6OMUVEDgFigBdJJqteb5YlbOeVSVKpneV0RMRWWZW
 fCc5g3d9egPePu5TOas/ewmX63DxmdPnJqrKy+t1u2g7G9qrASNCVkIHJQFXUz3WPoV2
 1bhuhmD5Mp3LO0G52vaDa9brSNeie/AQEEqiO4VGvcp272QXjij4E3xztMd+c6c5wUCg
 y0y24bobDPKQ/voCuE5NSONP3sfmaoC5wVHFAxhCCHLQ5UvV/jqFq7HiNizpCsg9VQSr
 sP7BTDiwILJyt2ledznGl7TFxUtGqJ6jNqFLVvIMCHrFnhFtwnnA1cQUHlmzjpofIC/L
 zP+g==
X-Forwarded-Encrypted: i=1;
 AL+hErEPhGFRMGZdDoZGSIN7GZ9ADnA2MxERKuAcOWY/2ckM5X9rW3rwN3AfWbxGwq5MKPJPfn0IG1xYd8r+@nongnu.org
X-Gm-Message-State: APuU4Z9F1B4ut5qMX/z75TevZ8TciR/4yIFUUlAtEVgtdiNb8zN9e55f
 H5znnfZquFu2xImBymahu5XzlACrtbCquSieePRxhr1XsWFnMvEOwBAkdcMeebBwrnU=
X-Gm-Gg: AZFdTZeNZjsYJDpk6EzVpuVlalx2yOcvElIqVWsf2uW3LV0Re0o3isW0g1kA9h21KE6
 chmUQRE3SaTY6RKBxDlzlnpKUZyVb2K69rHG8IC78ZKEFIFoBc61D7A0vL4rBRx8ow9RaQGFiSB
 N6sn6azI1OjvU8FrsvZM7oU6DfTVEudRe4YJpenqzE9pHt7ellYcJAnBVAQAdy76WXku1YIrmt5
 q00eY8sYmVE8QyN8Suw0l44tgkG0MqOCbKFSjloNDzwJeMj5JW+rBSo+2hKgrypzlP/TBYRkK1H
 ntDjFbJf0ZFYKGsBqY6i6EhHQWsI21slRk6uHRjUKu+MQ1Hv0gzS1jl5nV+SiltKO/8RlYw6KwE
 tEtvjYg/BJEJoTplgsaf6mL9LfFFjJ0MUbhvkma27YjxxdFFINSSWWdwx5ym7qjOe7uXrLaZO4N
 laJgAwd+0mFrgi1e7lR8Vl1jlSsQzQa6zqS8dkIZf7DnLEpTE+mNOEhVWKyGbXf/05HSmKx7VqX
 rrU2C8UIDrZcxmImQOoHUc+mayx6mii9/EH9cajBxNFgcO7JGKblysw+wj/M4bx+KeBuN7nVkl1
 ylLxX+/9KC4rP/p8HgLAx1c97vDErkTgjn6y/5kxR7myT0s+LY9TKIIoQS6f2LWluNztkDl7OLy
 WoVUpxM0Zxwcsd+MqO1PyBstHsjGQ3lQLNUeu8zh8TdO7AH0iCLwOgYDNkop7aRCg5BRaijfCQ/
 sixHOD0i+HDgKEqkHa9QGwC+lAyLdT7aGabOhZOqMLMBaVQ/kepxb8RVbhYFdqH/BY3yCa
X-Received: by 2002:a05:600c:4f48:b0:4a6:44b:2593 with SMTP id
 5b1f17b1804b1-4bb8893ab9cmr921012595e9.29.1796299525247; 
 Thu, 03 Dec 2026 04:05:25 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bba6a0d65fsm697884375e9.3.2026.12.03.04.05.24
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 04:05:25 -0800 (PST)
Date: Thu, 03 Dec 2026 14:02:49 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 08/77] target/arm: GICv5 cpuif: Implement ICH_VCTLR_EL2
 and ICH_VCMR_EL2
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-9-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-9-peter.maydell@linaro.org>
Message-ID: <tpgxl0.1hkzl5w8ah44f@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x334.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>Implement the ICH_VCTLR_EL2 and ICH_VMCR_EL2 registers, which hold
>hypervisor state for controlling its guest's GICv5 virtual cpu
>interface.
>
>We give these write functions and mark them as ARM_CP_IO even though
>they currently don't do anything special on write, because later on
>we will need changes to fields in these registers to trigger a
>recalculation of whether the VIRQ and VFIQ interrupts are signalled.

+ And also toggle legacy operation for FEAT_GCIE_LEGACY in 
ICH_VCTLR_EL2.

>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> target/arm/cpu.h             |  2 ++
> target/arm/tcg/gicv5-cpuif.c | 28 ++++++++++++++++++++++++++++
> 2 files changed, 30 insertions(+)
>
>diff --git a/target/arm/cpu.h b/target/arm/cpu.h
>index 384c15586eb..5e52d552a8a 100644
>--- a/target/arm/cpu.h
>+++ b/target/arm/cpu.h
>@@ -598,6 +598,8 @@ typedef struct CPUArchState {
>         GICv5PendingIrq ppi_hppi[NUM_GICV5_DOMAINS];
> 
>         uint64_t ich_apr_el2;
>+        uint64_t ich_vctlr_el2;
>+        uint64_t ich_vmcr_el2;
>         uint64_t ich_ppi_active[GICV5_NUM_PPIS / 64];
>         uint64_t ich_ppi_pend[GICV5_NUM_PPIS / 64];
>         uint64_t ich_ppi_enable[GICV5_NUM_PPIS / 64];
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index 233adc42440..1a89f56b94c 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -493,6 +493,18 @@ static void gic_ich_ppi_dvi_write(CPUARMState *env, const ARMCPRegInfo *ri,
>     raw_write(env, ri, value);
> }
> 
>+static void gic_ich_vctlr_write(CPUARMState *env, const ARMCPRegInfo *ri,
>+                                uint64_t value)
>+{
>+    raw_write(env, ri, value);
>+}
>+
>+static void gic_ich_vmcr_write(CPUARMState *env, const ARMCPRegInfo *ri,
>+                               uint64_t value)
>+{
>+    raw_write(env, ri, value);
>+}
>+
> /*
>  * ICC_APR_EL1 is banked and reads/writes as the version for the
>  * current logical interrupt domain.
>@@ -1034,6 +1046,22 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
>         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_active[1]),
>         .writefn = gic_ich_ppi_active_write,
>     },
>+    {   .name = "ICH_VCTLR_EL2", .state = ARM_CP_STATE_AA64,
>+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 11, .opc2 = 4,
>+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
>+        .nv2_redirect_offset = 0xb28,
>+        .accessfn = access_gicv5_ich_reg,
>+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_vctlr_el2),
>+        .writefn = gic_ich_vctlr_write,
>+    },
>+    {   .name = "ICH_VMCR_EL2", .state = ARM_CP_STATE_AA64,
>+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 11, .opc2 = 7,
>+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
>+        .nv2_redirect_offset = 0x4c8,
>+        .accessfn = access_gicv5_ich_reg,
>+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_vmcr_el2),
>+        .writefn = gic_ich_vmcr_write,
>+    },
> };
> 
> void define_gicv5_cpuif_regs(ARMCPU *cpu)
>-- 
>2.43.0
>

