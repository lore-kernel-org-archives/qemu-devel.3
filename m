Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1323606A33D
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iMtjR6Zg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYO5b-000258-Bj; Tue, 01 Dec 2026 08:40:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYO5Y-00023v-0x
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:40:08 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYO5V-0008Vf-9H
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:40:07 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so6860366f8f.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796132402; x=1796737202; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sMa5T71GtDiCrvPsQaRqHzsaK7sGHT9kkgXp3tAjyD8=;
 b=iMtjR6ZgEQ73wjBZCaDni5vjLV7AGXH27m7sYR7gxCLYpWBIkm0K57yPIBaQ3vNqSo
 YZMLxdhUDj3gldjXmTk05LW9LR9YOQzq47Xel3v6dX7UiZ9meoB8VnpBBWV71ErSZvKQ
 to8CLqSXNyjb/kw7lWPnOS0DxTWl2GPzsqXueZSntSvWBX0pJq4lcr2xjrdpNZehccPx
 PPpF8mioEZXIv4PHmTUvojMHVk921cPT4BgcWC/gc6myRG6+qV+AbFoRlUHGfTQ4C4vM
 ayezl96tZtK714ejOo/h+acfrawsqXvboecsLYZ0riVMwBZbL9hFDgXorg1tVTwgijMr
 CEkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132402; x=1796737202;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sMa5T71GtDiCrvPsQaRqHzsaK7sGHT9kkgXp3tAjyD8=;
 b=OlVqisWtwHDCcIDG4NMAsHnAgSD5DWtLOSKapkpKtzTEcr1y+NCcoSK24FEchzUSHL
 QsH8ONIAIsZlT+OJKqyCwNj56NP2YZ5RK3cWtTS5Bv+fH9ksmMq/sxop+SNmA6JG40sq
 4c0A+Cgz3EbtvleXwwsa6MGaVU5TmO4YB+5gcjOsEOpsaDpvtGFfBNxIfgfqpOfdcYMo
 LBzOgVTKwufiuhZmHT715G9I3nv8zXJYAz6viBeZYrXTnU8jaTmBZ6rHqVJVmeKVu/l4
 EUsUx3izylXScytg6ZfUMfejFTmFCjKJ7N7QOWIVNpJcn+CcnUJUxaEFkP/TkLFCEI5Z
 591Q==
X-Gm-Message-State: APuU4Z87lssTByZp0COfa4HgmmLkKq5EvZ/Ha4nmxJNZDVm5Be1hHFyo
 aude2vyzV8ALM1mWZYjUhn7+mSuwIzcqVHiNs6LuiJjOnRy1fVb+a9H6GJvwY/V+o80BP7HRgdK
 Zb4ht
X-Gm-Gg: AZFdTZf1IX2896qHeDr2KgYRPMw4aBpKFuusUOU83O5HJrdHXFpKEpn1CiaOzTsl1pg
 nF3bMkHYci3unEpygnTCTuX94axizyiE03GsG+mswToCjD/A89lslmsXXo84LLiaUXg2d0WHjPQ
 Guu7tp2sKWFcOiKGJ5bgZLxT94uU53zhQzpLOtXOUQ0UazAjGYXgJLL1tNP34kPZzxAuXjGSIMx
 enNexRZ90zswJir2zQrEg6EVE98g7fYLfjkssyQzX/hH6zjV+1gEZny3sfOpdOkHphfVbzp738Q
 wPfN1Xgr50CqVX3SAkxIR6DPeMGD/GScacry/jYHWRCxaRMN5dEciIYpzbzRY7+npqLY2XuuGNN
 tTRSvTL5WpXWjjn8aJ1tqblILgDVs+R6t2aUzxN5hCUWIDrscB/erb+uoxGSJ2ydMx4OkWUqszU
 UiMIk6pYGS1NhSNxSyhNKRHJtiG/NN0xypY3izeNTrVcTMlMsbb3YQimIgPeN3FmQI/eC6DNe+r
 VeofugrZRhN1l7fVvmAktqTOoOfeDiUvwtLAPYuPAGSLydhbzwI/VnX/W91SkRFXxmum39Ynpux
 UqN5BytQ3RHv7yhFOITGaNZA+dyUfMMqFRFYhBL+gd0NEeEBC1iFKKyMd08z9HOZk1VXIM0tLT6
 B8FumwORKng9rrqvmGdImRqk+JLVXSIXgtA==
X-Received: by 2002:a05:6000:2385:b0:497:9e2a:b1e with SMTP id
 ffacd0b85a97d-4abb36787a4mr73869566f8f.9.1796132402170; 
 Tue, 01 Dec 2026 05:40:02 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4abbd84e661sm66144094f8f.18.2026.12.01.05.40.01
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:40:01 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 1/2] target/arm: set the event register on a failed
 store-exclusive
Date: Tue,  1 Dec 2026 13:39:58 +0000
Message-ID: <20261201133959.1091637-2-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201133959.1091637-1-peter.maydell@linaro.org>
References: <20261201133959.1091637-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Mehnert <frank.mehnert@gmail.com>

Since WFE may sleep on A-profile, a WFE executed outside an exclusive
region halts the vCPU until an event arrives. Lock code commonly
branches back to WFE after a failed store-exclusive, for example:

  1: wfe
     ldaxr  w1, [x0]
     cbnz   w1, 1b
     stxr   w2, w3, [x0]
     cbnz   w2, 1b

The store-exclusive clears exclusive_addr, so the following WFE sleeps.
On hardware, the store by another PE that made the store-exclusive fail
cleared the global monitor of this PE, and clearing the global monitor
sets the Event Register (Arm ARM D1.6.1, R_XRZRK). The WFE then
completes immediately. QEMU does not model this, so with interrupts
masked and no event stream the vCPU sleeps until another PE executes
SEV, which such lock code never does.

Set the Event Register when a store-exclusive fails, in both the
AArch64 and the AArch32 translator. A failure for another reason causes
a spurious wakeup, which the architecture permits.

Cc: qemu-stable@nongnu.org
Fixes: 01b223f895a7 ("target/arm: enable WFE sleeping for A-profile")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4938
Reviewed-by: Alex Bennée <alex.bennee@linaro.org>
Signed-off-by: Frank Mehnert <frank.mehnert@kernkonzept.com>
Message-id: 20261126143258.1056688-2-frank.mehnert@kernkonzept.com
[PMM: expand the comments a bit]
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/translate-a64.c | 11 ++++++++++-
 target/arm/tcg/translate.c     | 11 ++++++++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 14888202bad..d2167d1c280 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -3531,10 +3531,19 @@ static void gen_store_exclusive(DisasContext *s, int rd, int rt, int rt2,
         tcg_gen_setcond_i64(TCG_COND_NE, tmp, tmp, cpu_exclusive_val);
     }
     tcg_gen_mov_i64(cpu_reg(s, rd), tmp);
-    tcg_gen_br(done_label);
+    tcg_gen_brcondi_i64(TCG_COND_EQ, tmp, 0, done_label);
 
     gen_set_label(fail_label);
     tcg_gen_movi_i64(cpu_reg(s, rd), 1);
+    /*
+     * A failing store-exclusive means the global monitor for this CPU
+     * was cleared, which is a transition that sets the event register.
+     * Architecturally the transition and the wakeup event should have
+     * happened when the store by the other CPU occurred; because we
+     * don't model the local or global monitors we do it here, which is
+     * late but good enough for the usual "lock loop with a WFE" idiom.
+     */
+    gen_event_reg();
     gen_set_label(done_label);
     tcg_gen_movi_i64(cpu_exclusive_addr, -1);
 }
diff --git a/target/arm/tcg/translate.c b/target/arm/tcg/translate.c
index 9d80294c9bb..62746a6a822 100644
--- a/target/arm/tcg/translate.c
+++ b/target/arm/tcg/translate.c
@@ -2137,10 +2137,19 @@ static void gen_store_exclusive(DisasContext *s, int rd, int rt, int rt2,
         tcg_gen_setcond_i32(TCG_COND_NE, t0, t0, t2);
     }
     tcg_gen_mov_i32(cpu_R[rd], t0);
-    tcg_gen_br(done_label);
+    tcg_gen_brcondi_i32(TCG_COND_EQ, t0, 0, done_label);
 
     gen_set_label(fail_label);
     tcg_gen_movi_i32(cpu_R[rd], 1);
+    /*
+     * A failing store-exclusive means the global monitor for this CPU
+     * was cleared, which is a transition that sets the event register.
+     * Architecturally the transition and the wakeup event should have
+     * happened when the store by the other CPU occurred; because we
+     * don't model the local or global monitors we do it here, which is
+     * late but good enough for the usual "lock loop with a WFE" idiom.
+     */
+    gen_event_reg();
     gen_set_label(done_label);
     tcg_gen_movi_i64(cpu_exclusive_addr, -1);
 }
-- 
2.43.0


