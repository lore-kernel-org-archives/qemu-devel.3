Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4874606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:46:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=npGKrfPI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdvsQ-0007vr-St; Wed, 16 Dec 2026 15:45:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdvsJ-0007v8-Ez
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 15:45:23 -0500
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdvsH-0001HW-3h
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 15:45:23 -0500
Received: by mail-qv1-xf2b.google.com with SMTP id
 6a1803df08f44-921d59aa5d2so17032366d6.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 12:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797453920; x=1798058720; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r2g1rdoAl5S2ihlq+RHRAN34f76f4e0PTea3m6g3TWc=;
 b=npGKrfPIrmPHyFFjY65PAC9L7YuDZkmlBEcRILA7MA8a4YZV0YgSPlA3lK/IOv8XJg
 rMn1jZsZYx9FAbkx5ef4F6b2BGpsW/D6UtnUFWlYq7m8BwqqPTtwV1VooTox1Lr8FmVE
 SZsP58DFKNSvG2KX2GiUXlGmrVwwgtEwrtXOFmOAzC6qKRZ6tg74bAvYuK+SfWLNENcs
 FCnsWfmgRBlJzrQXUMId5Gqh/4s1ycDiGUgDTYrsoyd4BVEpRCy1XNijQAlRtQ241bvD
 wKTHNk+XVcltMokj+dSEonKBNSACzxL5MmHme3EsRkjdpCUWkiX9nT2eSbH1YFlj/X6g
 D08g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797453920; x=1798058720;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r2g1rdoAl5S2ihlq+RHRAN34f76f4e0PTea3m6g3TWc=;
 b=fWIppGM1L+Pty/LG7dkAZMNs6tlrQHNkq3qHPg1NAIXCGr3FXCdQN9qAlQiAuJQ1A/
 28bZ+h0bthr3RSVPAH320t0YOhxMZ2Wo1SHlpHyn35TovRiN1XysDEie5OYGHZ0Oicy1
 kKz6xMhJlsPg1+DAa9MaJFcQPbz5DwWKLXwIkdXrYm9U/XLpu4te1NdZUlFd+V71dOtB
 0dmiCXyeH6YHPwoxNlG9oGaVW8oh5unIkaFHTbEqu0tJ/Dutx5UNEgTZzDmbi+GSeVlC
 hxMwXhN7hVcQzOEtmAvG931EmplTAzy2Lmr7bOJuRLZyU11nSVRfjp7nQE8eLR+9X7Jq
 +sXA==
X-Gm-Message-State: AB4q+uEB3cGqseWAmNn9zhFLJnY2DTqwJIC37GV5uqh440Lk5KJF5g8I
 JV8kiF6g5260K365ATBg40vL7PE88/KtO/RqSvvQyN+EVPD1z07Sih7N8w/BvsXvz/M=
X-Gm-Gg: AZFdTZei1yrvW/NzCXiP2y2g1qeZ7dWxnTGEWlI6ZJcI6Q7Krf9fb96ZyihzG/z8VP1
 d6EtkLGzZjjn91DX4pBIqzi7HP1vnI7oFJ8NIVjRDPceflTv441cULWiEGvn+tvTwuUeZYIGrV1
 nR70VSuirCu1Ib/H/9tlfvNqg40R+uACVv7i0DB4LhYrbD+k+TCEBCjorcGVf2jiAov0L95dB1z
 +rpABCS4Y3h2Ja36bNB7x5XQz6dlVzHJpx08UH3T0VjxP2h7ii5NWUPdfE0f7NmDPIaCVfettnb
 MGusHQ/Ovy0ZW/VzpTHIV2Obyob5d5qTKRtdk6osPuHbD2VDtN9LnnpP5D8pcCUbYtT01DkHaYv
 3fdJEc8lK4KC8MNeg3aF93WhNHfEo3GRZgNk2rezr9bqh4BFFmonakP9h4AumfEMfANtBrUT3xJ
 lcfgcBdiQ4kdZt7y0SbK0TJB0dI6jHW8i17t/t618rRU9vhQ80cQEp2hKQ3+fSdY4G+BxOM+BmI
 8pvsEXR0VdAn6LYLGod4uBnvxZAhtC2LEgu2C/L66mLFHr9xDrcpYYXzfJ/m7+qSk68q3pTQdcP
 BuebUAY9KitzThu0YCeLMe+B08PySOWua0bvWN6t3KN6TI2YItyovQIGKtsN+8w5v0uv7CgN2ft
 IacfxMrimoIxwLvMTYPs=
X-Received: by 2002:a05:6214:4344:b0:91e:a629:ff9b with SMTP id
 6a1803df08f44-924367dc17bmr58673386d6.52.1797453919776; 
 Wed, 16 Dec 2026 12:45:19 -0800 (PST)
Received: from [192.168.40.230] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243586fee6sm27045136d6.42.2026.12.16.12.45.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:45:19 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Date: Wed, 16 Dec 2026 15:44:25 -0500
Subject: [PATCH v4 3/3] target/riscv: add tlb_flush_page helper, use for
 sfence.vma with vaddr operand
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-riscv_tlb_page_flush-v4-3-4b5ace4c4658@baylibre.com>
References: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
In-Reply-To: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
To: qemu-devel@nongnu.org
Cc: Trevor Gamblin <tgamblin@baylibre.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797453908; l=3033;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=1sjR+Uoi7Zi1h+or1EjPSfCNvZTC/LaaBONQRoNOKmA=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QL14/IBMnEnT8wd0q6OQG3Ja0P1uWIpdHP6Tc9mL0EN5KeCWE9TmTbCBytT9FCc7x0ASqJ0+ykq
 CAqApNRUhYwI=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2b;
 envelope-from=tgamblin@baylibre.com; helo=mail-qv1-xf2b.google.com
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

sfence.vma unconditionally called the tlb_flush helper, regardless of
the rs1 (vaddr) and rs2 (asid) operands, forcing a page-table walk on
the next access. Create a page-level helper counterpart called
tlb_flush_page, and use it whenever rs1 != x0, falling back to
the existing full flush for rs1 == x0. This makes RISC-V behaviour more
similar to ARM's equivalent (tlbi_aa64_vae1_write), which already does
tlb_flush_page_bits_by_mmuidx() instead of a full flush.

Pass get_gpr(ctx, a->rs1, EXT_ZERO) to gen_helper_tlb_flush_page(),
truncating rs1 to the current XLEN (and zero-extending in RV32 mode).
Otherwise, the raw register value can carry garbage above XLEN and never
match the address the TLB entry was actually filled under, so the flush
silently misses and a stale mapping survives. Using get_address() would
apply pointer masking, and the pointer-masking chapter of the privileged
spec[1] states that pointer masking is not applied to SFENCE.*.

[1]: https://docs.riscv.org/reference/isa/v20260120/priv/zpm.html

Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 target/riscv/helper.h                              | 1 +
 target/riscv/tcg/insn_trans/trans_privileged.c.inc | 6 +++++-
 target/riscv/tcg/op_helper.c                       | 6 ++++++
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/target/riscv/helper.h b/target/riscv/helper.h
index 1cffcad580..0fb082dfe0 100644
--- a/target/riscv/helper.h
+++ b/target/riscv/helper.h
@@ -138,6 +138,7 @@ DEF_HELPER_1(ctr_clear, void, env)
 DEF_HELPER_1(wfi, void, env)
 DEF_HELPER_1(wrs_nto, void, env)
 DEF_HELPER_1(tlb_flush, void, env)
+DEF_HELPER_2(tlb_flush_page, void, env, tl)
 DEF_HELPER_1(tlb_flush_all, void, env)
 DEF_HELPER_4(ctr_add_entry, void, env, tl, tl, tl)
 /* Native Debug */
diff --git a/target/riscv/tcg/insn_trans/trans_privileged.c.inc b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
index e22df6fbe7..20f9e99a47 100644
--- a/target/riscv/tcg/insn_trans/trans_privileged.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
@@ -180,7 +180,11 @@ static bool trans_sfence_vma(DisasContext *ctx, arg_sfence_vma *a)
 {
 #ifndef CONFIG_USER_ONLY
     decode_save_opc(ctx, 0);
-    gen_helper_tlb_flush(tcg_env);
+    if (a->rs1 == 0) {
+        gen_helper_tlb_flush(tcg_env);
+    } else {
+        gen_helper_tlb_flush_page(tcg_env, get_gpr(ctx, a->rs1, EXT_ZERO));
+    }
     return true;
 #endif
     return false;
diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index 43192969d4..ba9042c682 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -679,6 +679,12 @@ void HELPER(tlb_flush)(CPURISCVState *env)
     tlb_flush(cs);
 }
 
+void HELPER(tlb_flush_page)(CPURISCVState *env, target_ulong addr)
+{
+    check_sfence_vma(env, GETPC());
+    tlb_flush_page(env_cpu(env), addr);
+}
+
 void HELPER(tlb_flush_all)(CPURISCVState *env)
 {
     CPUState *cs = env_cpu(env);

-- 
2.56.1


