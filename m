Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7208F606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bwWd4WsM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZNtq-0005mP-Fd; Fri, 04 Dec 2026 02:40:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZNto-0005lI-Pk
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 02:40:09 -0500
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZNtm-0000Mp-Q5
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 02:40:08 -0500
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so542526f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 23:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796370004; x=1796974804; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=eTW4dkQDeH7jFgcW53t1yudLMGt9HLIX5gxUbIMY4hA=;
 b=bwWd4WsMz7uNLtFAcig52vbqrFepCA1kvAzmB0XvA63XWtAemgeZW+MnjnU/fbJcsY
 3mdsnKnrMPrhEWQt2eWEe+a+wPGGuAO689rW7mlRagycZF6m6bhVxD2LQnN8XK6kvgyq
 RFGudDFG75KLCktEgSW6G2IoY7xi6XF6/1/vWIlSAP2XJAuHtC+U7SML8iHyVtDdvc9a
 4FljZCZi6/GYqWZ0r+1jvsYL6qrW/4xR0W0VGlK+XciHrA0/NW449SzpZA3i7G07EdxH
 pg7p9PfMk5RjZIrh1KvBfX3Zk9jWz7eETmsof5qlp1VSLVYgZuhA37NJUsdPNfZ1WdBx
 9ZyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796370004; x=1796974804;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eTW4dkQDeH7jFgcW53t1yudLMGt9HLIX5gxUbIMY4hA=;
 b=2INgEXAZcQ4YXXOjF45hlDqKHBkyj2kfvvcQW1182SR+t6qKEd5nla48qFV/dGwPQL
 Visjj9J+qyKIMfOeUSuvTZ9rAJhMO9NjByHhqj/qRg33FNxO0FHazRD8tltfl19seuo5
 QGpw0BZsZHZl4FloDKRjFYR5G8sOz+6wPPAeoMurE2nfAFF76n5PYb922piOSVFiteUT
 7EmiK80fSENWqEf5V7gfekJekdJzBEz0wtGhlvxrgdGdcSlVnMeZzE07Fkg3UE3KveOW
 G7pfbdVnb2OcJ/5TkHtm8q2rnBgSUZSCWbA9gdBdGTE8LXVXASfjjTxQUiCtEjci+ztv
 zreg==
X-Forwarded-Encrypted: i=1;
 AL+hErHh+x63Qtgf2EXcMaZGf1jGPjL7RQUrRFdIFAuC73YnuqgBQYodJuzroz9Mbi/pzLBaNM1hImUO7Sv7@nongnu.org
X-Gm-Message-State: APuU4Z+2FKgKOLNwgcRZnUC+Jmx58GgiloK6AZSGywZ9Gk5K1ks/RWQ4
 8OR1N6d5XtwA/E8O0+E9jqihSXFsL3ZsW6QkD3pkRuX5XcjKkVSn9WdZFZKbmApfdQI=
X-Gm-Gg: AZFdTZc2dt97bq3H/5KMVNhMaG/XQQmgsY3t4/3MaSS7xxcy0auYgJeWp61NAgk7MzP
 wM4VuwaeOY+yGutQMJDDaZSX96npaDuJndVskOEUDtxSUq6iqq4bHCd8ulSmtIdO6hQ6fyaVRx+
 XtAY3r6ASn086p2atvcgpfIKFFyOE90uqmTqo6n3QvRIQXsWFGFQ7kOQvNSS0trNfFxnlp3bvC4
 o35WPDTz12FfMMuobUNPMyNvKmz85Q/qFTfd1wdLsGrXh1EYEMvXP3VqhgSSGhe6h4I+zRhq6Yf
 IeAzcInk73J5z/qaEgxAvlOD9mGhDYQAequIrKKyHtxirPlDNdmjyrAfYc9ZktiLcb0GHo0L0wa
 X+SZ6png5grVWDA5As3PIquj/3uhgID4lz7r2FqTBzmyP6RjG9EzFgWqoYQy+P776Hnnx7+m6R8
 aSuLleAhdCGhI8IuCrpM9TOpibcX5ATZ4Jn+tgh4NYhBkwwxfMOv7E2sg9WYRrFexqid0d4cbY6
 l0GpotyZHcmTD8VOzaSledIBVrz12x7WIVqme+xqj63QnYy4rMy9RdQwQfC0aLCF3ScyYoHHLXj
 lF+qHOTzD3KH0BvQOzKLXDaVvy7y3Uj/jA+TuNlSBTfurGtmiAUVzRL5DzZs4YufoVVgnj65Sev
 keHejSocH3LjLRsj4QbxQ9r5dZN/I8tikvJSgK8hUSB9mnudhEgB/QPZ6UB5Lx6qAH72ZjOvD7j
 oOrTzkZktIpfizqCInmetsyS2wIbH0h0RIrRUtRY29cygag0zlQM8WNcW9ADJ2CB8IwL6N
X-Received: by 2002:a05:6000:3c5:b0:491:6a7:b4ac with SMTP id
 ffacd0b85a97d-4d1ec7292dcmr1921817f8f.56.1796370004314; 
 Thu, 03 Dec 2026 23:40:04 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d2f5494205sm395795f8f.6.2026.12.03.23.40.03
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 23:40:04 -0800 (PST)
Date: Fri, 04 Dec 2026 09:32:29 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 15/77] target/arm: GICv5 cpuif: Implement ICV_CR0_EL1
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-16-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-16-peter.maydell@linaro.org>
Message-ID: <tpifyr.hqpbezwvo5tf@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x432.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>Implement the redirection of the ICC_CR0_EL1 encoding to the
>hypervisor guest's view ICV_CR0_EL1.  This has only one bit in it,
>the enable (EN) bit, which is stored in ICH_VMCR_EL2.EN at the
>same bit location (0).
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> target/arm/tcg/gicv5-cpuif.c | 41 +++++++++++++++++++++++++-----------
> 1 file changed, 29 insertions(+), 12 deletions(-)
>
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index ef37e33fded..67ffd259595 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -67,6 +67,9 @@ FIELD(ICC_HPPIR_EL1, ID, 0, 24)
> FIELD(ICC_HPPIR_EL1, TYPE, 29, 3)
> FIELD(ICC_HPPIR_EL1, HPPIV, 32, 1)
> 
>+FIELD(ICH_VMCR_EL2, EN, 0, 1)
>+FIELD(ICH_VMCR_EL2, VPMR, 27, 5)
>+
> /*
>  * We implement 24 bits of interrupt ID, the mandated 5 bits of priority,
>  * and no legacy GICv3.3 vcpu interface (yet)
>@@ -564,24 +567,38 @@ static void gic_icc_apr_el1_reset(CPUARMState *env, const ARMCPRegInfo *ri)
> /* ICC_CR0_EL1 is also banked */
> static uint64_t gic_icc_cr0_el1_read(CPUARMState *env, const ARMCPRegInfo *ri)
> {
>-    GICv5Domain domain = gicv5_logical_domain(env);
>-    return env->gicv5_cpuif.icc_cr0[domain];
>+    if (gicv5_icv_access(env)) {
>+        /* ICV_CR0_EL1 has only an EN bit, stored in ICH_VMCR_EL2.EN */
>+        return FIELD_EX64(env->gicv5_cpuif.ich_vmcr_el2, ICH_VMCR_EL2, EN);
>+    } else {
>+        GICv5Domain domain = gicv5_logical_domain(env);
>+        return env->gicv5_cpuif.icc_cr0[domain];
>+    }
> }
> 
> static void gic_icc_cr0_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
>                                   uint64_t value)
> {
>-    /*
>-     * For our implementation the link to the IRI is always connected,
>-     * so LINK and LINK_IDLE are always 1. Without EL3, PID and IPPT
>-     * are RAZ/WI, so the only writeable bit is the main enable bit EN.
>-     */
>-    GICv5Domain domain = gicv5_logical_domain(env);
>-    value &= R_ICC_CR0_EN_MASK;
>-    value |= R_ICC_CR0_LINK_MASK | R_ICC_CR0_LINK_IDLE_MASK;
>+    if (gicv5_icv_access(env)) {
>+        /* Only the EN bit is writeable, and it lives in ICH_VMCR_EL2 */
>+        uint64_t vmcr = env->gicv5_cpuif.ich_vmcr_el2;
> 
>-    env->gicv5_cpuif.icc_cr0[domain] = value;
>-    gicv5_update_irq_fiq(env);
>+        vmcr = FIELD_DP64(vmcr, ICH_VMCR_EL2, EN,
>+                          FIELD_EX64(value, ICC_CR0, EN));
>+        env->gicv5_cpuif.ich_vmcr_el2 = vmcr;

nb It was kind of confusing for review that we add the 
gicv5_update_virq_vfiq() call in a later patch instead of from the 
beginning.

>+    } else {
>+        /*
>+         * For our implementation the link to the IRI is always connected,
>+         * so LINK and LINK_IDLE are always 1. Without EL3, PID and IPPT
>+         * are RAZ/WI, so the only writeable bit is the main enable bit EN.
>+         */
>+        GICv5Domain domain = gicv5_logical_domain(env);
>+        value &= R_ICC_CR0_EN_MASK;
>+        value |= R_ICC_CR0_LINK_MASK | R_ICC_CR0_LINK_IDLE_MASK;
>+
>+        env->gicv5_cpuif.icc_cr0[domain] = value;
>+        gicv5_update_irq_fiq(env);
>+    }
> }
> 
> static void gic_icc_cr0_el1_reset(CPUARMState *env, const ARMCPRegInfo *ri)
>-- 
>2.43.0
>

