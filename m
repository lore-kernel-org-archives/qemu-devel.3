Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32BE606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 06:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpQ8gQ1J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeoFv-0003P2-LR; Sat, 19 Dec 2026 01:49:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xeoFo-0003OW-3Z
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 01:49:16 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xeoFm-0003H7-GI
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 01:49:15 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f037bc348dso19565885ad.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 22:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797662953; x=1798267753; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hLkLZZzCJMxx7356+XzJ+zV9y6Jf/EmhuYBK6zwQTrk=;
 b=rpQ8gQ1JiuJuM4Uik6fAXzVonsFjXfhmbezter5L/W0ApZEuzemecGVf23EADwOmEN
 GUY1OflorvoBIrQ5rSM2BqRG0twYBTC70uiiSTnlKdwVDyrVWToAHwpyDgPlkvfPGyzN
 YiNo8QxbqXjgOQxzN7xmnJrB9NRgjfR5SefK2Cqtcjw1uhH3jjpgKcPLkAv6c5YXGyC6
 lM8Z8xNYXGnYTF3mFpkwEDlZke8JfMDnMxvx0+B+tURaHmZ4k/e0InxGE7K2Aj2JHoPZ
 rR0GF6DoWr4ohbR1C3Thc0vSenIlZ2HjrYoPWEByaMB3kVVgYIhbd47GSMeQvvvD2Tgl
 5yfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797662953; x=1798267753;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=hLkLZZzCJMxx7356+XzJ+zV9y6Jf/EmhuYBK6zwQTrk=;
 b=J2MjBcTuMTZB8O2O439tn9kvsyGdouCaicDH4pXV5sa8uw2E9+vdmGDoXHSYQQOfnH
 KoQpQBTaBN4GLYxNFTTKkcHB7S3pQm0SIJoXzcvTwttEZCv8FvsCGCKB0MaF3tk4mEDJ
 WSPkOoZVGWc+uXydP+r2RE3SO3JqfjTw/xafFKONqmWhGqmVmmzIJN984gsaTBqCJQfr
 1kuxanQpRnjD8u5ftQ4o78vpbl32TU/jP9fJZnnzUH5j7DDWScrKEK8v7QM1g49SvmQ9
 jZVfWFozg3NMrY4zzRgRhYgqyS2pTWaCh55xRwa1IA7PZaOr5KPOEWgTPQ9/MQ7dtsb1
 aSVg==
X-Gm-Message-State: AB4q+uHyv7LqVU3Zz3DmUWnQT3cICUkTDKEcu6KmzSSQgA0Wu67ni9pQ
 0hwsjzkNTdCgyZ3Lb5bC8JZDS5kg5B2E1ZUn24C3hpMRgP/KsVZXN4+8
X-Gm-Gg: AZFdTZdu4AaXbI24+A5yKCOJ9WPtHsBe3p1kuz9m8tkV37YohS1HT7FmjoR38HBxYFn
 9/yWRg2icDKSq2bYlc+Hh2Ywvd7kwBxYulEv+7vLVFgJztEvMygDtaspKcXN9KXI4RFpLzp8yr7
 aAVn6CFQ34g1sb+yI44xrmQ91AIQFOmuGVv+r4/dpi3vyh4HOfhjy2gfs2EOmg1Tpdcc8B4xNI9
 QO4c517/xGpH/cIMaF8yiH9PvZld/SRqReBqxPT3XU0mmQcV8ZfzJVe5DkBpo13yU+l9tqdSk8f
 xGTMbfcH50IgdN4obFe+9QI9L27YrxkjcFPqCuSdPwgSNm+Y6tNCfC5KSWHe+ZSgn5jE/G2mOiI
 3q8z8tyCxvTNoPEsYYJlii+FBgH65AzO4Ge2O9kzLogrr5v6x0niyqSOUD5562qiqXtBd6qazwu
 W+eeZETul74MfAXykrK4siw/OTx2f0grJHUAw9mkjGU5xUWbUVlLaDhLtg5uxUR/+c9uQ0ARGED
 uVOwsOBOy9UvI4Zf1V8ZWs6DeQta/ZgOcRP/jrEYtFAo55MVtrX3wn7QSbuw0ICFvRExXGZxBVa
 GMqPLMzVPT8BANU+XZNAdgL49EiMZ3qlegvb3POjLh1jkFwx
X-Received: by 2002:a17:902:e849:b0:2f1:9351:eefd with SMTP id
 d9443c01a7336-2f58cfe78ecmr7765325ad.32.1797662952671; 
 Fri, 18 Dec 2026 22:49:12 -0800 (PST)
Received: from [127.0.1.1] ([14.19.74.200]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a19d09asm5661175ad.7.2026.12.18.22.49.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 22:49:12 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Sat, 19 Dec 2026 14:49:05 +0800
Subject: [PATCH] target/riscv: Fix five Bitmanip operations at XLEN=32
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-fix-riscv-bitmanip-xlen-v1-1-e6bedc577b43@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOAoJmsC/x3MQQqDQAyF4atI1g10RhTsVUoXmWmsgZpKIiKId
 2/a5Qfv/Qc4m7DDrTnAeBOXjwbSpYE6kb4Y5RmGfM19ymnAUXY08bphkXUmlQX3NysyDZXase8
 ydRDvxTim//L9ES7kjMVI6/TrzeQrG5znFyT3A6uCAAAA
X-Change-ID: 20261219-fix-riscv-bitmanip-xlen-ea9ca3f652a5
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797662948; l=2837;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=sI3zqN5glhzg40ejALnp967H+FbSh6JOgmzNg4OJlqw=;
 b=oviSBQhpWX1BDpPovgvTcEwcac2DepgVTTd8hAd76ZOuhvkYjYf6Tc2MLVuPMr46ajzeO9yNN
 BP3aoB6somYCre2Bib5ACAwv5q/jQban+JiF7tESHFuV6z7svw6klXj
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x62f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The implementations of clmulh, clmulr, pack, xperm4 and xperm8
incorrectly assume that the runtime XLEN matches TARGET_LONG_BITS.

This can lead to incorrect results when
TARGET_LONG_BITS == 64 && XLEN == 32,
regardless of whether MXLEN is 32 or 64.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/tcg/insn_trans/trans_rvb.c.inc | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvb.c.inc b/target/riscv/tcg/insn_trans/trans_rvb.c.inc
index 82e715c7b7305101db7c3c1df2afd94557787fda..d33d06b148deb0c72dfc8cbe8a47c9dc66765f9c 100644
--- a/target/riscv/tcg/insn_trans/trans_rvb.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvb.c.inc
@@ -481,16 +481,29 @@ static void gen_clmulh(TCGv dst, TCGv src1, TCGv src2)
      tcg_gen_shri_tl(dst, dst, 1);
 }
 
+static void gen_clmulh_w(TCGv dst, TCGv src1, TCGv src2)
+{
+    gen_helper_clmul(dst, src1, src2);
+    tcg_gen_extract_tl(dst, dst, 32, 32);
+}
+
 static bool trans_clmulh(DisasContext *ctx, arg_clmulr *a)
 {
     REQUIRE_EITHER_EXT(ctx, zbc, zbkc);
-    return gen_arith(ctx, a, EXT_NONE, gen_clmulh, NULL);
+    return gen_arith_per_ol(ctx, a, EXT_ZERO, gen_clmulh, gen_clmulh_w, NULL);
+}
+
+static void gen_clmulr_w(TCGv dst, TCGv src1, TCGv src2)
+{
+    gen_helper_clmul(dst, src1, src2);
+    tcg_gen_extract_tl(dst, dst, 31, 32);
 }
 
 static bool trans_clmulr(DisasContext *ctx, arg_clmulh *a)
 {
     REQUIRE_ZBC(ctx);
-    return gen_arith(ctx, a, EXT_NONE, gen_helper_clmulr, NULL);
+    return gen_arith_per_ol(ctx, a, EXT_ZERO, gen_helper_clmulr,
+                            gen_clmulr_w, NULL);
 }
 
 static void gen_pack(TCGv ret, TCGv src1, TCGv src2)
@@ -525,7 +538,7 @@ static bool trans_brev8(DisasContext *ctx, arg_brev8 *a)
 static bool trans_pack(DisasContext *ctx, arg_pack *a)
 {
     REQUIRE_ZBKB(ctx);
-    return gen_arith(ctx, a, EXT_NONE, gen_pack, NULL);
+    return gen_arith_per_ol(ctx, a, EXT_NONE, gen_pack, gen_packw, NULL);
 }
 
 static bool trans_packh(DisasContext *ctx, arg_packh *a)
@@ -558,11 +571,11 @@ static bool trans_zip(DisasContext *ctx, arg_zip *a)
 static bool trans_xperm4(DisasContext *ctx, arg_xperm4 *a)
 {
     REQUIRE_ZBKX(ctx);
-    return gen_arith(ctx, a, EXT_NONE, gen_helper_xperm4, NULL);
+    return gen_arith(ctx, a, EXT_ZERO, gen_helper_xperm4, NULL);
 }
 
 static bool trans_xperm8(DisasContext *ctx, arg_xperm8 *a)
 {
     REQUIRE_ZBKX(ctx);
-    return gen_arith(ctx, a, EXT_NONE, gen_helper_xperm8, NULL);
+    return gen_arith(ctx, a, EXT_ZERO, gen_helper_xperm8, NULL);
 }

---
base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
change-id: 20261219-fix-riscv-bitmanip-xlen-ea9ca3f652a5

Best regards,
-- 
WX Chen <wxchen0913@gmail.com>


