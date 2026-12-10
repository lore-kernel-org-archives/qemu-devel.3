Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F322606A32F
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dya0BgCP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbe2z-0008I6-Mp; Thu, 10 Dec 2026 08:18:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xbak9-0007YZ-AC
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:47:17 -0500
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xbak7-0007zB-8d
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:47:17 -0500
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1b5d60183f9so2764443c88.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 01:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796896034; x=1797500834; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FhbNi0dIz9BpfshI3WHTEECN1OpYkRFG53B9B4koV/g=;
 b=dya0BgCPMhfvra7OuaAjKWLMt8NE1NDoMjOwKYgaMkQ3UmasqECCfV95aLjcOgFLp8
 fy3Af5lOoD0qXItMhrCNlhYU+TAa6qJQrvfoSmFWfemZXI73auWuM/e3d0fa9/1WByIp
 /EwXQKtuDAMR6HdPCFZC04D4jOZ143zQxoS+/KcauhMYWYx0bUJnGkeN8YSixPQrH0IG
 XccOXaWiexNv0eFkuUB7Cgbsw9hy//P6Be0pfjHiLKMD/+iqBzozm79lx8AY9Ygb3MCe
 lVV8vowmLrru24/6AnzPy+7OmnoykhyOUCNPsKBdyftBX6/6tnJOVHJj93x6++0rGeHN
 i0kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796896034; x=1797500834;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FhbNi0dIz9BpfshI3WHTEECN1OpYkRFG53B9B4koV/g=;
 b=0Xi/ZxPW3NsBFGV1ECUVNb94D27adqKJ25mzsOuRupkXQcTufrwz0B8PPzXQM1EgSQ
 yoINXoKKc2RZOXmwzU2rrtcpTVEg9SSV6+v0enqYgnB4Glu8oRb+i7cEU8apdR3ntqT8
 ylxVr6aao8yocyuPhVbDeL6F5E9FBHho2tGVAXQKWIg045LFOhVKJXvytduPBVwLybI1
 cnwmhavx2s+KBcqKR0f+8tryNgxw0Rj61/1buMfBgiQLW741KbRqxZPcy7V6FdCGEm+S
 owrpw4zjZ7BdUIxiV8kK3jlLXKwL6TfaaEidPFl+f14/5sXo4fBoCZdQretcGBrdXctr
 a42g==
X-Gm-Message-State: APuU4Z9C+c1AifqeLnxe8XULba1ChqrNYfhtvIIt0ktkgoPAU7iYJIju
 lnIWUaWm1dO7DsFIxDvjUwmAjQ/tcdwSVsf+RAqVF21DyrMAeZCTAYR5FQebCGej
X-Gm-Gg: AZFdTZeOAEbSOSWcO62OYpIbh00n8nmQDvMttdDVW/1+5UawPDOtGYYlceKIf718Igd
 iunn/OR5JaAQgySNlIvaIdXTxyjLwWrx/RZ6j9fxEs0g3KyeH9D/UdOJ+5eY+4ui5F0/In3fYfs
 YZdtKAvIrbgVQkWQKcSbUWrXXSbXXgA4RpimSogclKBcJ8iuT09MXlqK4hlPc7fy1YWdGm+jr4E
 BOsfvTLRCaTm9YFc1TF5h1eo+Ahzz0PWpsFmMYPrQfWBe4xcuV6DmBKEICUAFvFY+QJts1mej/X
 nurCyaKMfdTnXC5Cpq27SgaCmSbp2YqRtxjRS37Eh34VY0MIMM+B4+wfNifdbTl0eemhvJI5LIl
 mZabJBhxsooOPR6KqYtyS9LZge9z/I2sbB+BCOLgGv6tzpk6/cyGP8GDUkm/kRSeCkyWqdjqz2+
 wyzOMP6BhGjUZxuZlVjo3fXAxJOAWajEIm9wRO/0ht7yE9oX5dGluIfZQReDil7vbGjXWFjupjU
 WD9aJ+BHtF+4/2up/dBbPaUR7pWhjGPZSNkrKIjasngtwIdYb8NLWEaCKuhiTMN325V8QHef1oZ
 orpAChPUpN4msmsgttpL9WnWEpJZ1UM=
X-Received: by 2002:a05:7022:b051:10b0:15c:1679:1cc7 with SMTP id
 a92af1059eb24-1b5fe8d0278mr4947516c88.37.1796896033397; 
 Thu, 10 Dec 2026 01:47:13 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe66a2d8sm16667477c88.7.2026.12.10.01.47.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:47:13 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org
Subject: [PATCH RESEND] target/arm: Update generic timer IRQ state in
 gt_timer_reset()
Date: Thu, 10 Dec 2026 09:47:10 +0000
Message-ID: <20261210094710.5122-1-q1969730106@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::122d;
 envelope-from=q1969730106@gmail.com; helo=mail-dl1-x122d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a CPU is warm-reset via PSCI CPU_OFF followed by CPU_ON while a
generic timer interrupt output is asserted, arm_cpu_reset_hold() zeroes
c14_timer[timeridx].ctl and invokes gt_timer_reset(), which cancels the
QEMU timer without updating the external GIC / GICv5 PPI line. Because
the GIC Redistributor is not reset on a single-PE warm reset, the
level-sensitive timer PPI remains asserted and pending with
CNTP_CTL_EL0.ENABLE == 0.

Call gt_update_irq() under tcg_enabled() in gt_timer_reset() so the
timer interrupt line reflects the cleared control register.

Fixes: 55d284af8e31 ("target-arm: Implement the generic timer")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5122
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
Note: Resending from Gmail because earlier attempts from 126.com timed
out against nongnu.org and never reached qemu-devel/qemu-arm.
Omitting direct maintainer Cc to avoid duplicate noise.

 target/arm/helper.c |    3 +++
 1 file changed, 3 insertions(+)

diff --git a/target/arm/helper.c b/target/arm/helper.c
index 7ac21108..11a413ff 100644
--- a/target/arm/helper.c
+++ b/target/arm/helper.c
@@ -1731,6 +1731,9 @@ static void gt_timer_reset(CPUARMState *env, const ARMCPRegInfo *ri,
     ARMCPU *cpu = env_archcpu(env);
 
     timer_del(cpu->gt_timer[timeridx]);
+    if (tcg_enabled()) {
+        gt_update_irq(cpu, timeridx);
+    }
 }
 
 static uint64_t gt_cnt_read(CPUARMState *env, const ARMCPRegInfo *ri)

