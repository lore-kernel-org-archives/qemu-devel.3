Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A973D606A32F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 17:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Enp2oDgj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZttn-0004KL-98; Sat, 05 Dec 2026 12:50:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nicksampanis@gmail.com>)
 id 1xZtti-0004HW-Ls
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 12:50:11 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nicksampanis@gmail.com>)
 id 1xZttg-0003D8-K3
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 12:50:10 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-491846221ffso1753422f8f.3
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 09:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796493007; x=1797097807; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Zu0tBGZwlQJnK0Z5lqcjUelsWvVd2DOIr+k2vjTJyKk=;
 b=Enp2oDgjtoAFzGLrV2iH/4bf1fTm0xsaB0+nNIfSJLrdPs5UcayauXZBkrOZNWvVIy
 SG2Ol3wm2Z8/S9LU+PppsQo46lINunzPZsnuADR+Jq0HGx4EVsyvbksdbRyUp1f076l/
 KPt1satlqUOpOMHzJj6aOqRO50YuHoxpn8rStOgNyo+DrbWSi+VcJ1abZ1qClZCtZ4q+
 0vwc8lLSF9w7jEUUcr7mAX9OGX8HCNtCTrmt41QWlA3jKc7+rj8U+uKWTcXe0LhBwvl/
 jwKdWGo0gcGSjq69cqgWYOTKnNp3aWoygemHq8Fq+e8QCqvlnzBkvhPCLA9opHDKzkpW
 Bufg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796493007; x=1797097807;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Zu0tBGZwlQJnK0Z5lqcjUelsWvVd2DOIr+k2vjTJyKk=;
 b=GsO62U6i8duJD69F3sHSTS51Ad/QdfTgKt0AH+wgas/loWx+tOBCIfx7O6MTLyB2hH
 6d0DyExQgPMXLnICeV2cqpgBRAKfHbhDttb17x+2x13DHqWmlLRG4ruNsRO44mBN1A5L
 n6ArOS1fc2NQCtFMkj6bkAnHuVrPShsXBNcArpc9+wuzChGgfi1o7Rz40L9Qedhz3ab/
 Pl4UIrVVsfJjhvprQyUyc+qkYml+9w6KzBSoyAbXJdh9Ys9Q3hLdHdNV8V9f0ay6oweL
 Fp4ortMC8Ex3Mq1Icbo1Iwammbzo83M5i+5RQXty7ln+3MOCLlAYA0ccDTmsYs/9erSa
 dQPg==
X-Gm-Message-State: AB4q+uEKU/OtJt1RO88t7rxaUM/tMSINuzFC9D+GE8jfjx+OKMRVSNfp
 IyiIjYq/ASnCL4oom5KiGg760Br5ep9foB4ZiiUwf7L4QyuvzRMX3Z52W5EPGWfdw4QmYg==
X-Gm-Gg: AZFdTZeBEP6S7eOfko9gkk5RH4UzR05uXI534cL7HxYiMbg+b0DfrAv56trj/aK2d6s
 JwS/sNp/WyvdsSamFRaf58iIIZC/ewEJayV33S41aQ3k55PXihh+mrYgjBH8PRiJLViDRQlkQb4
 4MD/3vejlZ0aP5ZF8BeK8QKDbI4waLvC/HXo0YDGvlHEgQSiG5wwGgh8FJXVzwbF9VhoThummCI
 YOH7vYorUAB5e1GPsIg7GVlaBYijWTbGViqbyppeJBhLsPVKASyPMbm8G/yYd0j9OBsD1QL5kaj
 ye8fxP8tsHL9Kk9feoyAmmV64Wq9xrzQqK9O8RoiwPR044Rbpfvts2BrS/5z3ZpvlUkwI8PZcnS
 jI7YzE1YX7suLv3bs5UrElzwfulGxZ10CUaqbQ/SbjjbEGom+gIbdc5qIM4Bfc8hLy3jvI7pj9K
 Ipgu7HDYOozP9C1gaQb0Vn0l/BJYYuTDusWogXUdSsxbk3uydoustLXElTKGHNMtQ4wLUznPJvO
 viuXHCF4GuycJoJgOP3sUjH9l7LzTE1XgQQMLL2SeIV0atA3ni+TObf1fJHOx+/g3v/VLZQy2XJ
 DZRjW/WCjPIoKrIsxS9LCY9q88PGRCpgdR+OS9HUmyRTaR9CcphSFfJUce1r2QU/L4PnYZcb7eH
 Hg8faCA==
X-Received: by 2002:a05:6000:61e:b0:493:d5f0:4e68 with SMTP id
 ffacd0b85a97d-4d1eb403c58mr11027211f8f.36.1796493006612; 
 Sat, 05 Dec 2026 09:50:06 -0800 (PST)
Received: from DESKTOP-ECOGLG7 (ppp079166142084.access.hol.gr. [79.166.142.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad349sm11513443f8f.16.2026.12.05.09.50.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 09:50:05 -0800 (PST)
From: Nick Sampanis <nicksampanis@gmail.com>
X-Google-Original-From: Nick Sampanis <Nicksampanis@gmail.com>
To: qemu-devel@nongnu.org
Cc: Nick Sampanis <Nicksampanis@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH 1/2] target/i386/tcg: raise #GP(0) for non-canonical
 WRFSBASE/WRGSBASE
Date: Sat,  5 Dec 2026 19:49:52 +0200
Message-ID: <20261205174954.1453-2-Nicksampanis@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261205174954.1453-1-Nicksampanis@gmail.com>
References: <20261205174954.1453-1-Nicksampanis@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=nicksampanis@gmail.com; helo=mail-wr1-x435.google.com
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

Per SDM Vol. 3A 4.5 and 4.5.3, WRFSBASE and WRGSBASE raise #GP(0)
if the base value is not paging canonical for the active paging mode
(48-bit with 4-level paging, 57-bit with 5-level paging), and under
4-level paging reject values that are 57-bit canonical without being
48-bit canonical. 32-bit operands do not need a check because a
zero-extended 32-bit value is always canonical. Unlike WRMSR in the
following patch, paging canonicality depends on CR4.LA57 rather than
cpu_x86_virtual_addr_width().

Add x86_is_canonical() in helper-tcg.h using a sign-extend-and-compare
check, and helper_canonical() in int_helper.c to raise #GP(0) using
the width from CR4.LA57 (valid since WRxxBASE is 64-bit mode only).
In gen_WRxxBASE, call helper_canonical() when op[1].ot == MO_64, after
the CR4.FSGSBASE check and before updating the base register.

Signed-off-by: Nick Sampanis <Nicksampanis@gmail.com>
---
 target/i386/helper.h         | 1 +
 target/i386/tcg/emit.c.inc   | 3 +++
 target/i386/tcg/helper-tcg.h | 5 +++++
 target/i386/tcg/int_helper.c | 9 +++++++++
 4 files changed, 18 insertions(+)

diff --git a/target/i386/helper.h b/target/i386/helper.h
index 99cbbacadf..df7e799e75 100644
--- a/target/i386/helper.h
+++ b/target/i386/helper.h
@@ -15,6 +15,7 @@ DEF_HELPER_2(divq_EAX, void, env, tl)
 DEF_HELPER_2(idivq_EAX, void, env, tl)
 #endif
 DEF_HELPER_FLAGS_2(cr4_testbit, TCG_CALL_NO_WG, void, env, i32)
+DEF_HELPER_FLAGS_2(canonical, TCG_CALL_NO_WG, void, env, tl)
 
 DEF_HELPER_FLAGS_2(bndck, TCG_CALL_NO_WG, void, env, i32)
 DEF_HELPER_FLAGS_3(bndldx32, TCG_CALL_NO_WG, i64, env, tl, tl)
diff --git a/target/i386/tcg/emit.c.inc b/target/i386/tcg/emit.c.inc
index ed56edf8a3..79516ed03f 100644
--- a/target/i386/tcg/emit.c.inc
+++ b/target/i386/tcg/emit.c.inc
@@ -4964,6 +4964,9 @@ static void gen_WRxxBASE(DisasContext *s, X86DecodedInsn *decode)
 
     /* Preserve hflags bits by testing CR4 at runtime.  */
     gen_helper_cr4_testbit(tcg_env, tcg_constant_i32(CR4_FSGSBASE_MASK));
+    if (decode->op[1].ot == MO_64) {
+        gen_helper_canonical(tcg_env, s->T0);
+    }
     tcg_gen_mov_tl(base, s->T0);
 }
 
diff --git a/target/i386/tcg/helper-tcg.h b/target/i386/tcg/helper-tcg.h
index 4d543556a9..3913002742 100644
--- a/target/i386/tcg/helper-tcg.h
+++ b/target/i386/tcg/helper-tcg.h
@@ -55,6 +55,11 @@ static inline target_long lshift(target_long x, int n)
     }
 }
 
+static inline bool x86_is_canonical(uint64_t addr, int bits)
+{
+    return sextract64(addr, 0, bits) == (int64_t)addr;
+}
+
 /* translate.c */
 void tcg_x86_init(void);
 void x86_translate_code(CPUState *cs, TranslationBlock *tb,
diff --git a/target/i386/tcg/int_helper.c b/target/i386/tcg/int_helper.c
index 772e6adcc8..34fe1b3d0b 100644
--- a/target/i386/tcg/int_helper.c
+++ b/target/i386/tcg/int_helper.c
@@ -441,6 +441,15 @@ void HELPER(cr4_testbit)(CPUX86State *env, uint32_t bit)
     }
 }
 
+void helper_canonical(CPUX86State *env, target_ulong val)
+{
+    int bits = (env->cr[4] & CR4_LA57_MASK) ? 57 : 48;
+
+    if (unlikely(!x86_is_canonical(val, bits))) {
+        raise_exception_err_ra(env, EXCP0D_GPF, 0, GETPC());
+    }
+}
+
 target_ulong HELPER(rdrand)(CPUX86State *env)
 {
     Error *err = NULL;
-- 
2.51.0.windows.2


