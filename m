Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DAA606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zf02iqoF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7ea-0003Wt-3L; Thu, 03 Dec 2026 09:19:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4i9-0003Nt-9Y
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:10:51 -0500
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4i5-00050i-VW
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:10:47 -0500
Received: by mail-dl1-x1231.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so10225506c88.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796296242; x=1796901042; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/oMLz26+O4qucBDI3IeRGqlxfH0AHB4bCM8n0Sx1y8s=;
 b=Zf02iqoF+sG0S0C0Zn/BPGWgV9oZbTQAxwN2GJMqVr+gvm/kqrkiFvYfiEW/wNh4JM
 Hoj1T/7B4pE/KQdFQoSy7P1Y6rltpbblrsZJ0RH7Z44HD2B4DsgFmUMN3qidgo21lLzo
 onEf42aYu32EhDxI27+YRPnWzywewAgqsoT+srBfFs3e8LjFPq8NFJ0WkrVMV5CH2HxB
 hxqDI413D3TakcnlEAZY4mk89z4gQ7A6CQ/2zqhuY1OS07pmux3XKeLHNyGTybeuBp3i
 bVN6f3mwVOh5PeMSrcAF3YrhOofKukQWYz3wYrW/4/3yJYygeJniOeuY0T3/zZdCYidp
 a6UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296242; x=1796901042;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/oMLz26+O4qucBDI3IeRGqlxfH0AHB4bCM8n0Sx1y8s=;
 b=2wIaH665xl4F/H5YeIQ/Digg/Wc2GnenOL2hjh8njX6GmePCcsdMMGFGfMic+lmtf+
 8734Yu8MPubWxbZ8j4kJes30QvTuC7i1BEGcyUPM/0Cvw2L7RFAo7/VoDT6X6eRGi/Q2
 TRY8r/ByuZGNlDReAFBpXmjuIJRtF7PZmSYBkPDG4VsycteUZj2xhjs5wRyWbjCw9Cn0
 MMTqaoxH28On2ggjP0vPAz2wub4RF/K2osof67ZcSiPFoWpup5qpEOXOfpmJvp2MZ1AO
 Ewuey48dCmKdZHyOxJy/kmgqkhyZVM3Sn+9vdforHVOW0YvlXbSuCLrNralC8XamGOfa
 P/NA==
X-Gm-Message-State: APuU4Z9Cc8DqO5qUrtmHPaSIHUQLyQ2ycwwr6Dms4KYfdev5uZr03pSg
 /4qzzdD0jRR1Qg8Lkc8JQGY8+XCBO6/v1/FKhlWG4StOnIMJykdOjHWrrngQDh5Wn7lCKMsB
X-Gm-Gg: AZFdTZfpXYj/LLW7M4tFea8FjKC8h24D3k/2qUYAyxTTwqXuZukan88EKKluc0aBHsn
 CP3aXOYQ4ZONsx058vhJggez0qAEtw8hNIxu/lkQ2PwXfpVJ0VgyTRdUCwpcwRI8wglWCFg0rLZ
 8M6el8Kc6eqksl/mEzZ+KKEwtdutF7enWGBnSBSMRxJX8fKcjoIitwATjY3MpqQSuO/pR48r608
 twZXz3UcW7/uQpeb1aHZ8o1lBSPM8+6LACRVKRLeMzhgPSpV0B/m72DbzelAe8tBMLnnbPSs44T
 2k2qvMYqWulSPDByx7vJD7wx8z8nZyeI0E6Gxt1E2AK1KqkzKCl3HQ8L6h9CPf7xYfuuvWGrVPO
 VHnXTyoXdsjrSECFA/KGRpz3d6zHdews4X4H8iGsrvCjANXgDRqu8FwxKhumAZpkeJdGzx9QFOH
 Gv8czv6iKvzEgENA0nlmeT+ji+x/kYccAzMg2UpoEkjwu9aOWhiNTalptButIzyPSuDN14Z8rK+
 g3S0jho5VqoFD/zLkfHfFjKqMAvGyjiDdoZQwFGe6etbWwd/Z64tT3UWTD6htx+u9AEPqizl7e5
 6BrnTYO33vEVvPX1uA4IRQMJmauzu9y9Uhzt2J3sb4c3W6RN3MGpKd0fogfriE05vL4fVn9JtvT
 ZEWs=
X-Received: by 2002:a05:7022:ea8a:b0:149:49c:233 with SMTP id
 a92af1059eb24-1b5568bd774mr35974972c88.27.1796296241594; 
 Thu, 03 Dec 2026 03:10:41 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([45.59.186.47])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm160071692c88.14.2026.12.03.03.10.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:10:41 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH] target/arm: ignore issuer TBI on broadcast VA-based TLBI
Date: Thu,  3 Dec 2026 19:10:37 +0800
Message-ID: <20261203111037.3402046-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1231;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x1231.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 09:19:14 -0500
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tlbi_aa64_va_is_write() masked the invalidation page address using the
issuing PE's TCR_ELx.TBI settings, missing tagged TLB entries cached on
remote PEs with TBI enabled. Pass synchronized address bits [55:12] without
issuer TBI stripping per Arm DDI 0487 §C5.5.2 and §D8.17.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5091
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 target/arm/tcg/tlb-insns.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/target/arm/tcg/tlb-insns.c b/target/arm/tcg/tlb-insns.c
index b24eb57..27ad3d2 100644
--- a/target/arm/tcg/tlb-insns.c
+++ b/target/arm/tcg/tlb-insns.c
@@ -437,9 +437,12 @@ static void tlbi_aa64_vae1is_write(CPUARMState *env, const ARMCPRegInfo *ri,
     CPUState *cs = env_cpu(env);
     int mask = vae1_tlbmask(env);
     uint64_t pageaddr = sextract64(value << 12, 0, 56);
-    int bits = vae1_tlbbits(env, pageaddr);
 
-    tlb_flush_page_bits_by_mmuidx_all_cpus_synced(cs, pageaddr, mask, bits);
+    /*
+     * Remote PEs in the shareability domain may have TBI enabled even when
+     * the issuing PE does not, so match on the low 56 VA bits.
+     */
+    tlb_flush_page_bits_by_mmuidx_all_cpus_synced(cs, pageaddr, mask, 56);
 }
 
 static void tlbi_aa64_vae1_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -454,11 +457,11 @@ static void tlbi_aa64_vae1_write(CPUARMState *env, const ARMCPRegInfo *ri,
     CPUState *cs = env_cpu(env);
     int mask = vae1_tlbmask(env);
     uint64_t pageaddr = sextract64(value << 12, 0, 56);
-    int bits = vae1_tlbbits(env, pageaddr);
 
     if (tlb_force_broadcast(env)) {
-        tlb_flush_page_bits_by_mmuidx_all_cpus_synced(cs, pageaddr, mask, bits);
+        tlb_flush_page_bits_by_mmuidx_all_cpus_synced(cs, pageaddr, mask, 56);
     } else {
+        int bits = vae1_tlbbits(env, pageaddr);
         tlb_flush_page_bits_by_mmuidx(cs, pageaddr, mask, bits);
     }
 }
@@ -469,9 +472,8 @@ static void tlbi_aa64_vae2is_write(CPUARMState *env, const ARMCPRegInfo *ri,
     CPUState *cs = env_cpu(env);
     int mask = vae2_tlbmask(env);
     uint64_t pageaddr = sextract64(value << 12, 0, 56);
-    int bits = vae2_tlbbits(env, pageaddr);
 
-    tlb_flush_page_bits_by_mmuidx_all_cpus_synced(cs, pageaddr, mask, bits);
+    tlb_flush_page_bits_by_mmuidx_all_cpus_synced(cs, pageaddr, mask, 56);
 }
 
 static void tlbi_aa64_vae3is_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -479,10 +481,9 @@ static void tlbi_aa64_vae3is_write(CPUARMState *env, const ARMCPRegInfo *ri,
 {
     CPUState *cs = env_cpu(env);
     uint64_t pageaddr = sextract64(value << 12, 0, 56);
-    int bits = tlbbits_for_regime(env, ARMMMUIdx_E3, pageaddr);
 
     tlb_flush_page_bits_by_mmuidx_all_cpus_synced(cs, pageaddr,
-                                                  vae3_tlbmask(), bits);
+                                                  vae3_tlbmask(), 56);
 }
 
 static int ipas2e1_tlbmask(CPUARMState *env, int64_t value)
@@ -893,15 +894,15 @@ static void do_rvae_write(CPUARMState *env, uint64_t value,
     int bits;
 
     range = tlbi_aa64_get_range(env, one_idx, value);
-    bits = tlbbits_for_regime(env, one_idx, range.base);
 
     if (synced) {
         tlb_flush_range_by_mmuidx_all_cpus_synced(env_cpu(env),
                                                   range.base,
                                                   range.length,
                                                   idxmap,
-                                                  bits);
+                                                  56);
     } else {
+        bits = tlbbits_for_regime(env, one_idx, range.base);
         tlb_flush_range_by_mmuidx(env_cpu(env), range.base,
                                   range.length, idxmap, bits);
     }
-- 
2.43.0


