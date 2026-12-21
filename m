Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAB9606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DdGZ/KPR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVUu-0002Zw-HM; Sun, 20 Dec 2026 23:59:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVUH-0001uR-PJ
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:59:08 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVUF-0003c3-Up
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:59:05 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-3282db206d3so9802854eec.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829143; x=1798433943; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7em7JypRbyVYKi8sTvenjYuwgySZvDLhwG2SUN0Ojh0=;
 b=DdGZ/KPR3ZwxnQvQRyYuzBLXM/Yj/6nGVmoEFpoWMAh/Ec3zkHbXPEQLVNJqpmA6wr
 TTjMnU1fZRApI0DERMAx4HmiJ1P7Oy+X2ruEqdrEQxP5avOaTv8bT+HUF3wh8jXrDtiE
 M81bxDWgMPvw5+yhhZjDAd7gHJI89KoYCV24qp6yMmoiZEMlylED2DVR+oxdVahj5YIR
 BjW2olAX98ZLy+XtG+BMU0gW5uZqizMXSKrMeIAzLfY9ncU3eRq+bxR+eXpqJ6L8z+4b
 R/nr7PaYw9ljFzUmdbTy8zF7haCbi5HfGhrYP7aVHyykmrxNhGiqLWa01VG8nci6z8bM
 W/oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829143; x=1798433943;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7em7JypRbyVYKi8sTvenjYuwgySZvDLhwG2SUN0Ojh0=;
 b=UpcVGfTtDM8/aF0aOOb/3Ysy/qwhnogksbwXZ6h8wvsepODiin2gYvWOFvUwvsI3go
 RDgB1KVFUMXvKS7TfbAvKZojMf3sK75aqE/P4jcr7C/kVkAxebMKGH9dBbNDURrU9qDk
 Ad4FXo/IWlN/z0K+ZSvl7UkJRqDPWS3DHI0NUGhPsvQb9po6NOYbpABVSpHG47RSld5M
 qenVZ8yNoSvEbISEuRSRBni3N8snsmpO3IWjcZp1cyzlfTeYcH8fRNSxPPq9Ah7fWu6B
 sFxbk5f4npbdS+U3Dh48PS7tUC/JwfZ08tkdH93CfP/kGh7/+BG2kxRm2Axdwvhr+PxE
 6Stw==
X-Gm-Message-State: AB4q+uF4AgZLdoMO4ytUYNxIkxk1gVKJTXQrzZIWjzb6Wmxn65rdB8e2
 ORw2p+04SjD99IbTrCl61Z3TQ969mK2A+oj6bFGELVDysH/A0q4pf1O3rUwod6qJuC08KA3bKya
 bFwxbHQ8=
X-Gm-Gg: AZFdTZd6C5g+Y053Iz5FholMe9vVUjtSfQhdqd8iaiB62C98p99b55jEwrcXqYHu3f1
 FFkoYf9qyLuta2PAiNTiwcYIpAd9oy81cNKoY8PEnk7s7bPuE/+bcZwUT2jjZYmITJXK7WD0hTS
 6a534sji0DnSkEbAmQSL14IfW4uq6130qEFT0JBTH5njJOLdpiq/31/4ZJnTqXBSn1s92dx2LEG
 E3lZHQohsZBtjU5RmOIBh6LWhsmYh2magIycGnIs8G3/72jxrGG79dWira+tHp+GrkPWK6pRAK6
 RlhooMCCWeLHWVjlhuErEgTz7299OOkNmZUPjLS90NHyqbg24PvLFL2UcHT3CENF4mtX5GmMouy
 bzLvAutIb2XL2zvHwZRxco6MrMVUoi6aAOEu6J0NH+oW91Hvhny0NIAo/HhKGN8JZyNY1xK3v2c
 ILPcZ9Hg3OH+z53OEcrKVzmbERgjQ8EhyKPYkNcwg//ggfV8NHHfdQ0abj2FzAO1CEgZIJV8Ws1
 NL7qud1zG/XNXzBUmJiosUH3oxE16e3umnU+R+gkrhFzHdD5EDrac2+pf+Wl98CyHEakupW6gkn
 5Fv6pJ+/WAyiePIDBYPbihrhHp0r75eXj9kRxs7gop/n+8ofC03hRp/w5hHNY694GX8Hyz8J
X-Received: by 2002:a05:7301:1f10:b0:377:678:2309 with SMTP id
 5a478bee46e88-38a9a371bf4mr8127297eec.15.1797829142378; 
 Sun, 20 Dec 2026 20:59:02 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:59:02 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>
Subject: [PULL 14/16] target/alpha: Keep SWCR trap disables after a direct
 FPCR write
Date: Mon, 21 Dec 2026 15:58:15 +1100
Message-ID: <20261221045817.3069207-15-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Turner <mattst88@gmail.com>

Under Linux, an exception on a /S instruction traps for software
completion if its trap disable bit in the FPCR is clear. The kernel
completes the instruction and sends SIGFPE only if the exception is
enabled in the SWCR, which only osf_setsysinfo(SSI_IEEE_FP_CONTROL)
changes.

linux-user takes the trap enables from the FPCR alone, so a program
that writes the FPCR with mt_fpcr and leaves a disable bit clear gets a
SIGFPE that it would not get on Linux. Treat an exception that SWCR
disables as disabled as well.

Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261215-alpha-fpcr-status-s-v7-9-9724d5f78f6c@gmail.com>
---
 target/alpha/helper.c            | 18 +++++++++++++-----
 tests/tcg/alpha/test-underflow.c |  9 +++++++++
 2 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/target/alpha/helper.c b/target/alpha/helper.c
index 6c2a577967..7fcb4ece6a 100644
--- a/target/alpha/helper.c
+++ b/target/alpha/helper.c
@@ -70,6 +70,7 @@ void cpu_alpha_store_fpcr(CPUAlphaState *env, uint64_t val)
     };
 
     uint32_t fpcr = val >> 32;
+    uint32_t disabled = fpcr;
     uint32_t t = 0;
 
     /* Record the raw value before adjusting for linux-user.  */
@@ -91,13 +92,20 @@ void cpu_alpha_store_fpcr(CPUAlphaState *env, uint64_t val)
      * Add FPCR_IOV to fpcr_exc_enable so that it is handled identically.
      */
     t |= CONVERT_BIT(soft_fpcr, FPCR_INVD, FPCR_IOV);
+
+    /*
+     * The kernel completes a trapping /S insn and signals only the
+     * exceptions that SWCR enables. Writing the FPCR directly does not
+     * change SWCR, so an exception it disables stays disabled.
+     */
+    disabled |= soft_fpcr;
 #endif
 
-    t |= CONVERT_BIT(fpcr, FPCR_INED, FPCR_INE);
-    t |= CONVERT_BIT(fpcr, FPCR_UNFD, FPCR_UNF);
-    t |= CONVERT_BIT(fpcr, FPCR_OVFD, FPCR_OVF);
-    t |= CONVERT_BIT(fpcr, FPCR_DZED, FPCR_DZE);
-    t |= CONVERT_BIT(fpcr, FPCR_INVD, FPCR_INV);
+    t |= CONVERT_BIT(disabled, FPCR_INED, FPCR_INE);
+    t |= CONVERT_BIT(disabled, FPCR_UNFD, FPCR_UNF);
+    t |= CONVERT_BIT(disabled, FPCR_OVFD, FPCR_OVF);
+    t |= CONVERT_BIT(disabled, FPCR_DZED, FPCR_DZE);
+    t |= CONVERT_BIT(disabled, FPCR_INVD, FPCR_INV);
 
     env->fpcr_exc_enable = ~t & FPCR_STATUS_MASK;
 
diff --git a/tests/tcg/alpha/test-underflow.c b/tests/tcg/alpha/test-underflow.c
index 6ab4928d24..a65f615117 100644
--- a/tests/tcg/alpha/test-underflow.c
+++ b/tests/tcg/alpha/test-underflow.c
@@ -62,6 +62,7 @@ OP(mult, "mult")
 OP(divt_d, "divt/d")
 OP(mulg, "mulg")
 OP(addt, "addt")
+OP(addt_sui, "addt/sui")
 
 static void check(const char *name, uint64_t r, uint64_t want_r,
                   uint64_t want_exc)
@@ -114,6 +115,14 @@ int main(void)
         failed = 1;
     }
 
+    /*
+     * Clearing INED in the FPCR does not enable the trap: SWCR still
+     * disables it, so the kernel records inexact without a signal.
+     */
+    set_fpcr(FPCR_DYN_NORMAL);
+    r = addt_sui(D_ONE, 0x3c30000000000000ULL);
+    check("addt/sui inexact", r, D_ONE, FPCR_INE);
+
     puts(failed ? "FAILED" : "OK");
     return failed;
 }
-- 
2.53.0


