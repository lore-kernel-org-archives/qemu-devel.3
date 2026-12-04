Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD89606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 21:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKPgfC8f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZao3-0001za-OX; Fri, 04 Dec 2026 16:27:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nicksampanis@gmail.com>)
 id 1xZanx-0001ym-2D
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 16:27:00 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nicksampanis@gmail.com>)
 id 1xZans-0006aN-Eq
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 16:26:54 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so11471655e9.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 13:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796419610; x=1797024410; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fqK/c8zS5vcHVNGcKE+cDcMyww9iQ/1flXsToziBgTg=;
 b=wKPgfC8fn5gignQ1xd3NPK1Us+/Attef3fQ/IEnOT7khcADizTCGYoZzSje7pmMXT+
 L6CSaLxe+3crwECRXgh85hLmQXxA5Xrtj1yKUsXnv90eOqAznhaYulCjHWdK920mqXwJ
 t5ZnjDmJmJ32QsqIliG2GgQk/y2ntz207IpA81JzS+bYA02MdAjpz3WQ4FRQp1fkLNUz
 yU+WbTI74Om1XzWTIABpe2hfW5v4w1z4baDrhohRrkdf83Yj70dE1feLD4Qb2kySWw9u
 S85MyrjOYaw+ISvklIa2KQljzekfW3OjNubPADIeIO6Vj24TJsnxwvzVL/xhY2abWout
 uc8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796419610; x=1797024410;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fqK/c8zS5vcHVNGcKE+cDcMyww9iQ/1flXsToziBgTg=;
 b=g+qIaYn/s2mhHd0sRIc52fHRGZVI4zfARqbDU44BY7aE+Per+3WCCu5tYmzia2DlvM
 csMvPMlEXzsfNlk67aFaLDlY5Qnpx7z70UofgxwAYnaPGrEcUOQBYPdmsGwZMS+YC2wD
 S9ewfBDpWLev2RE9rz/bJHZZp1pdg/qWrunCQ/0X+H0J2JzQ5WvfPFdw4TWjFibnUF7/
 QPCILHpmj7VBtbwLNaq0soKRAOMiImk3cVfhM1DSqUvOgQ6GiXOCk94+DMWuBC2EkvWl
 tO2VWJcwRDxwF2NQXI6KT2e8V0qU71HRe5apuP6NMSS16ILq0oGKtmFadOyRCv+ckg3S
 bKjQ==
X-Gm-Message-State: APuU4Z9CqXPxc8WjNLSDZLO89TWE13SCwKyxabOqU/xN31is01L33kcH
 5AItB744zBOehYpBDyWM7+/XaLlYm2OP9HzjXOwgdzOP3MI8TrBlQWe6YGyR2AKN/Mo=
X-Gm-Gg: AZFdTZdDwofUcosNrsYE/RHKMlu7nory2B2x6SzDn4FNoIcHKsJ5EjxifDILBmz0kk8
 BkdMUDob1VOsCCT8DFhDQ7/e/Aq/+ehMqA8PvedSmGUMdUGWCMHRDQSqrnvaGpj+QCRunI8dAe7
 AWTkBNP7knwE4NFN5a4e4xfkYfHkg8Z726h1XWhcHdh5uJq2qpvsS/qTgMIyilK+oUfo0iUb9AX
 s6pAPPlRxSo1EkWr8ICw6aO0pNns2jeHyZkns573sYJ1rRmNA/UNlBlmkED3bBSd7FJu8qCGzy4
 xgCBW7s7RSeJ39uWVRhTnqUy61jgzmlzFJtykJdnxWlDyj6hCXW52gaWkCCBQUea4Kh2mzrOAs5
 0oHk3djzXLV965xAF0bYhPsWfrG+Pc7nEGyvIPirYyW8/ybww2to7lRSRilcayvl8EmTu69jjco
 IS8mEg9WvSTo5ZjpwGAmj1QjfCL1AQfKJrrXicv7p5tmNUHTi2sjJrpT093rUuXOhEqL9mmzeE9
 pvMoL3vlmkctfLurdrjgE5nxGPuaSCKo/1hSUtZ3ESF9eIT+WZ7VT4H1Ce+3bzfGXJ1PNamyZ4G
 nXWfhI4MPIJrQIpJIblkLqgfTjbbftqAar08aG6IzwXfa31AXnC23flW+DJ/wkM9cIs1KvjOFEp
 GIfih
X-Received: by 2002:a05:600c:1d05:b0:4bb:6823:3d3c with SMTP id
 5b1f17b1804b1-4bbeb8d2315mr65154915e9.20.1796419610359; 
 Fri, 04 Dec 2026 13:26:50 -0800 (PST)
Received: from DESKTOP-ECOGLG7 (ppp079166142084.access.hol.gr. [79.166.142.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ab8sm7469726f8f.20.2026.12.04.13.26.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 13:26:50 -0800 (PST)
From: Nick Sampanis <nicksampanis@gmail.com>
X-Google-Original-From: Nick Sampanis <Nicksampanis@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Nick Sampanis <Nicksampanis@gmail.com>
Subject: [PATCH 2/3] target/i386/tcg: Keep busy TSS type in TR hidden state
Date: Fri,  4 Dec 2026 23:26:39 +0200
Message-ID: <20261204212641.2770-3-Nicksampanis@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261204212641.2770-1-Nicksampanis@gmail.com>
References: <20261204212641.2770-1-Nicksampanis@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=nicksampanis@gmail.com; helo=mail-wm1-x32d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

helper_ltr() loads the TR cache from e2 before setting the busy bit in
the GDT descriptor, so the GDT descriptor gets updated with the busy bit
while the hidden cache keeps an available type. In addition,
switch_tss_ra() explicitly clears DESC_TSS_BUSY_MASK when updating
env->tr.flags, leaving the cache with an available type (1 or 9) across
task switches.

On real hardware, the current task's TSS is busy by definition, so the
hidden TR cache holds a busy TSS type (3 or 11). This mismatch is already
inconsistent within QEMU, because x86_cpu_reset() initializes the TR
type to 11.

I hit this bug trying to implement VMX in QEMU. VM-entry checks require
TR type 3 or 11 (SDM Vol. 3C 29.3.1.2). An invalid type causes VM entry
to fail with exit reason 33.

Update helper_ltr() and switch_tss_ra() to keep the busy bit set in the
hidden TR cache, and update TR type checks in get_ss_esp_from_tss() and
check_io() to accept busy types alongside available types (1, 3, 9, and
11) so state from older QEMU versions with type 9 in TR is still
accepted.

Signed-off-by: Nick Sampanis <Nicksampanis@gmail.com>
---
 target/i386/tcg/seg_helper.c        | 6 +++---
 target/i386/tcg/system/seg_helper.c | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/target/i386/tcg/seg_helper.c b/target/i386/tcg/seg_helper.c
index e960ec0fa8..1a986ce7a9 100644
--- a/target/i386/tcg/seg_helper.c
+++ b/target/i386/tcg/seg_helper.c
@@ -247,7 +247,7 @@ static inline void get_ss_esp_from_tss(CPUX86State *env, uint32_t *ss_ptr,
         cpu_abort(CPU(cpu), "invalid tss");
     }
     type = (env->tr.flags >> DESC_TYPE_SHIFT) & 0xf;
-    if ((type & 7) != 1) {
+    if ((type & 5) != 1) {
         cpu_abort(CPU(cpu), "invalid tss type");
     }
     shift = type >> 3;
@@ -525,7 +525,7 @@ static void switch_tss_ra(CPUX86State *env, int tss_selector,
     env->tr.selector = tss_selector;
     env->tr.base = tss_base;
     env->tr.limit = tss_limit;
-    env->tr.flags = e2 & ~DESC_TSS_BUSY_MASK;
+    env->tr.flags = e2 | DESC_TSS_BUSY_MASK;
 
     if ((type & 8) && (env->cr[0] & CR0_PG_MASK)) {
         cpu_x86_update_cr3(env, new_cr3);
@@ -1399,6 +1399,7 @@ void HELPER(ltr)(CPUX86State *env, int selector)
         if (!(e2 & DESC_P_MASK)) {
             raise_exception_err_ra(env, EXCP0B_NOSEG, selector & 0xfffc, GETPC());
         }
+        e2 |= DESC_TSS_BUSY_MASK;
 #ifdef TARGET_X86_64
         if (env->hflags & HF_LMA_MASK) {
             uint32_t e3, e4;
@@ -1415,7 +1416,6 @@ void HELPER(ltr)(CPUX86State *env, int selector)
         {
             load_seg_cache_raw_dt(&env->tr, e1, e2);
         }
-        e2 |= DESC_TSS_BUSY_MASK;
         cpu_stl_kernel_ra(env, ptr + 4, e2, GETPC());
     }
     env->tr.selector = selector;
diff --git a/target/i386/tcg/system/seg_helper.c b/target/i386/tcg/system/seg_helper.c
index f45906b489..97252a77d8 100644
--- a/target/i386/tcg/system/seg_helper.c
+++ b/target/i386/tcg/system/seg_helper.c
@@ -237,7 +237,7 @@ void HELPER(check_io)(CPUX86State *env, uint32_t addr, uint32_t size)
 
     /* TSS must be a valid 32 bit one */
     if (!(env->tr.flags & DESC_P_MASK) ||
-        ((env->tr.flags >> DESC_TYPE_SHIFT) & 0xf) != 9 ||
+        (((env->tr.flags >> DESC_TYPE_SHIFT) & 0xf) | 2) != 11 ||
         env->tr.limit < 103) {
         goto fail;
     }
-- 
2.51.0.windows.2


