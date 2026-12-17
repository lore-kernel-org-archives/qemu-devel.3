Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B45606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ya4/TPzj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe2Xq-000202-9l; Wed, 16 Dec 2026 22:52:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xe2Xo-0001zT-3q
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:52:40 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xe2Xl-0001ai-Ac
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:52:39 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so206431b3a.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797479555; x=1798084355; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rv6gvB869cKgG4HRZ4ZpKR6m0KtkDQh2bMrtOQCTZow=;
 b=Ya4/TPzj0fOyv7St5oS9qzhmvNrq7FWleH1DBA5SY8YtjC2H+eSVGTw+Jw5Br7xx8X
 y0Umk54hC9/rru+mJe0LKa+YGxG2qngUeA21d8BDi19QEIen9mu78Vv+XPcpPxgHkPAG
 calejWrk+OXUji+4z4Userfd+bVa+ogjO3lzo0lZqwKKcpqb1zACwjJ6k7YvggUyJPbW
 8C/6Vpm1mj66XFnX5AYwk0rTJgpurfyIbsAHXseTf28FQDwdOWqin4nULyDo2wWahe9c
 rh4rwQggtZtc6UM2a6/ZS4U9TQcAl0LJVhXwpGEal6lSj5HJTWDFs17NfEm2skj/9ZwV
 kEjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797479555; x=1798084355;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=rv6gvB869cKgG4HRZ4ZpKR6m0KtkDQh2bMrtOQCTZow=;
 b=ZtnfL+9r2RyQUsAfmnTL5zyol2Cr+RVEXn+W+Pw6Q4g96bEpOGO4PbJfp9swpnjPGl
 3ra2BfkHaz05FuxpbBt6L2VSG2JVLEOYjLJeD2r58WcWOrPI5Sd+ff9Yc4KNPoeN90Mi
 rXvYbIxct6vttH/mque8XcIsQ2sgbYkJ3/AedUro7TpHpbArgN7/L45TFnuY2YuA0mWH
 vw4AxJW8pobd6DWUQbNvcF3pmi66hn507hx2uvvCTP+5a9KeXvFOwYW5hwN2Fr7bzrMq
 h12eksvjf7Sm4pDB0cjRFqCkf1gr7VNHBpypvURsa5e2iA8yQiBWAKftDm26pT80965u
 7ARQ==
X-Gm-Message-State: AB4q+uHiW1b8IorhfyBTirdrIelqnjQFg8ap6iX7EDb4AGf8eqfc2qrc
 SVsLbYqe21jyUIvUGRdEOvA68MyHDaknco67aHziG4lZk+Gg0AZ49FjR
X-Gm-Gg: AZFdTZd/vDGyC26HzRYy4vfQJeoi0tgFEfCu4i+B/YRR7gavcY6j5TkGV1yLVhYaY5B
 Ebgf+HALlk+WpFJZDx8NypyguG/FvSEHjpss0ouDFE+8L6pWL0UHmqgHQkD/2vv+kPKRP+cvm5l
 VM2WZnP4fzyqLmU8radBa2LVAtF/xqKiv0OC5qTPjn8iToZBfslBNSWkDgWsiFZiON/LxddzvO1
 kQFwpzyW0sOvCv8BUUuA6cdQyarrbeZ+ihLNCG669y4ufp9yt5FbZTODKGeHtwCD5ufbF9McZc4
 XQT9ZWUfXfi+3hOJWo7a0n0drSVXzwuqz155p//dQzXpo6doTSokDJrN/O4JU2+lGnyjuGzCvXf
 BiL2NGahhCC483T6cTrd7YeGyi8cNqtcyJojNqpofxqCkeYYeXDg+MmEE/VlBoC4lCg0s04Zure
 70iSesAGdTgj0TIKkB0gqJH7YZBkevZ7g/ei40h+kSD8VMwtXrMozazBG9KLJIqqUkREITnv9Sy
 CXIATq906ZHFhrLvRkN4HVnokINR7jloCa0ZmLJoEPVFC/DgL9FsK7ddBYZew1f5WFka4p08m2P
 oQMD3xl7I4MNXMsw2dDSW9CGgr/DVipwRyUgf0YHooMIlbqMaw==
X-Received: by 2002:a17:90b:1d0b:b0:3b7:e5d1:a174 with SMTP id
 98e67ed59e1d1-3b9701cc86bmr353847a91.22.1797479555265; 
 Wed, 16 Dec 2026 19:52:35 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a5d5f4sm60820065ad.38.2026.12.16.19.52.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 19:52:34 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Thu, 17 Dec 2026 11:51:18 +0800
Subject: [PATCH] target/riscv: fix TB chaining after clearing vstart
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-fix-riscv-vl-eq-vlmax-vstart-v1-1-aea06a3c3b55@gmail.com>
X-B4-Tracking: v=1; b=H4sIADVcI2sC/yXM3QrCMAyG4VsZOTawdn/WWxEP0jR1BZ3ajjIYu
 3eDniQ88PHuUCQnKXBpdshSU0mvRWFODfBMy10wBTXY1o7Gmglj2jCnwhXrA+Wj90kb1rJSXpE
 6x2Rd0NeBJt5ZdP/LX29qT0XQZ1p4/ke5HcYhCHVMUcQSu2jEiT37XulNiNPUj3AcX6/0IJ2pA
 AAA
X-Change-ID: 20261217-fix-riscv-vl-eq-vlmax-vstart-a39ca29d39c3
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797479551; l=11183;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=Hc2rh+jBATnt/9zOc/wUJlM9G2DpKG+79jsccywtDYU=;
 b=KI8UJMn0OZ4YY4dz0nTnsk6EOx+xOpMv6oBgo9D2DTu1SBAoKiKbsHw+xYcPuHzisPRSdfQv+
 akPpxDLXzi2Bm986T20mInfA3sAoVmP29ksSmdrJVlRv0bGX/NdSfv7
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=wxchen0913@gmail.com; helo=mail-pf1-x42c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

Currently, the definition of VL_EQ_VLMAX is given as:

    vl_eq_vlmax = (env->vstart == 0) && (vlmax == env->vl) &&
                  (maxsz >= 8);

Consider a program like:

        vsetvli t0, zero, e8, m1, tu, mu   # TB 1
        vmv.v.i v8, 0                      # TB 2
        vmv.v.i v10, -1                    # TB 2
        vsetvli zero, a0, e8, m1, tu, mu   # TB 2, a0_1 = vlmax, a0_2 = 3
        csrwi   vstart, 1                  # TB 3
    TB_A:
        vle8.v  v9, (a1)     # just to clear the vstart
        j       TB_B
    TB_B:
        vadd.vi v10, v8, 1

v8 is initialized to all zeros, and v10 to all 0xff:
v8:   0x0  0x0  0x0 ...... 0x0
v10:  0xff 0xff 0xff ....  0xff

We set vstart = 1 before TB_A. According to the definition of
vl_eq_vlmax, this will make vl_eq_vlmax = false. Hence, the lookup
key for TB_A will be: (other states, vl_eq_vlmax = false).

Then, we execute a vector instruction in TB_A just to clear vstart,
according to the RVV specification.
For the first time running this program (vl = a0_1 = vlmax), after TB_B,
v10 will become:
v10: 0x1 0x1 0x1 ..... 0x1

Since the `j` instruction uses direct chaining, the second time running
this program will directly go to the same full-length TB_B, if we enter
the same TB_A.

We set vl = a0_2 = 3 and again, vstart = 1 the second time.
This will make vl_eq_vlmax = false again. The lookup key after
executing `csrwi vstart, 1` is still (other states, vl_eq_vlmax = false),
and thus enters the same TB_A as the first run, and thus v10 will
finally become:
v10: 0x1 0x1 0x1 ..... 0x1

But the correct v10 should be:
v10: 0x1 0x1 0x1 0xff 0xff .... 0xff

since vl = 3 this time.

This issue can happen on any TB exit that uses direct chaining
(gen_goto_tb()), such as j/jal, conditional branches (both taken and
fall-through), or even straight-line code split by DISAS_TOO_MANY.

Fix this by removing env->vstart == 0 from vl_eq_vlmax, and checking
vstart_eq_zero at the sites that previously assumed vl_eq_vlmax
implied vstart == 0.

AI-used-for: tests
Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 26 +++++++----
 target/riscv/tcg/tcg-cpu.c                  |  3 +-
 tests/tcg/riscv64/meson.build               |  4 ++
 tests/tcg/riscv64/test-rvv-vstart-chain.c   | 71 +++++++++++++++++++++++++++++
 4 files changed, 92 insertions(+), 12 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index 7e1295f33e7d4b7a2ff26cbf428f6b5d9eb682ff..b58006f8ffdac5941a10cdfd6ba5d775ab678b79 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -1318,7 +1318,8 @@ static inline bool
 do_opivv_gvec(DisasContext *s, arg_rmrr *a, GVecGen3Fn *gvec_fn,
               gen_helper_gvec_4_ptr *fn)
 {
-    if (a->vm && s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
+    if (a->vm && s->vl_eq_vlmax && s->vstart_eq_zero &&
+        !(s->vta && s->lmul < 0)) {
         gvec_fn(s->sew, vreg_ofs(s, a->rd),
                 vreg_ofs(s, a->rs2), vreg_ofs(s, a->rs1),
                 MAXSZ(s), MAXSZ(s));
@@ -1403,7 +1404,8 @@ static inline bool
 do_opivx_gvec(DisasContext *s, arg_rmrr *a, GVecGen2sFn *gvec_fn,
               gen_helper_opivx *fn)
 {
-    if (a->vm && s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
+    if (a->vm && s->vl_eq_vlmax && s->vstart_eq_zero &&
+        !(s->vta && s->lmul < 0)) {
         TCGv_i64 src1 = tcg_temp_new_i64();
 
         tcg_gen_ext_tl_i64(src1, get_gpr(s, a->rs1, EXT_SIGN));
@@ -1554,7 +1556,8 @@ static inline bool
 do_opivi_gvec(DisasContext *s, arg_rmrr *a, GVecGen2iFn *gvec_fn,
               gen_helper_opivx *fn, imm_mode_t imm_mode)
 {
-    if (a->vm && s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
+    if (a->vm && s->vl_eq_vlmax && s->vstart_eq_zero &&
+        !(s->vta && s->lmul < 0)) {
         gvec_fn(s->sew, vreg_ofs(s, a->rd), vreg_ofs(s, a->rs2),
                 extract_imm(s, a->rs1, imm_mode), MAXSZ(s), MAXSZ(s));
         finalize_rvv_inst(s);
@@ -1899,7 +1902,8 @@ static inline bool
 do_opivx_gvec_shift(DisasContext *s, arg_rmrr *a, GVecGen2sFn32 *gvec_fn,
                     gen_helper_opivx *fn)
 {
-    if (a->vm && s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
+    if (a->vm && s->vl_eq_vlmax && s->vstart_eq_zero &&
+        !(s->vta && s->lmul < 0)) {
         TCGv_i32 src1 = tcg_temp_new_i32();
 
         tcg_gen_trunc_tl_i32(src1, get_gpr(s, a->rs1, EXT_NONE));
@@ -2150,7 +2154,7 @@ static bool trans_vmv_v_v(DisasContext *s, arg_vmv_v_v *a)
         vext_check_isa_ill(s) &&
         /* vmv.v.v has rs2 = 0 and vm = 1 */
         vext_check_sss(s, a->rd, a->rs1, 0, 1)) {
-        if (s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
+        if (s->vl_eq_vlmax && s->vstart_eq_zero && !(s->vta && s->lmul < 0)) {
             tcg_gen_gvec_mov(s->sew, vreg_ofs(s, a->rd),
                              vreg_ofs(s, a->rs1),
                              MAXSZ(s), MAXSZ(s));
@@ -2184,7 +2188,7 @@ static bool trans_vmv_v_x(DisasContext *s, arg_vmv_v_x *a)
 
         s1 = get_gpr(s, a->rs1, EXT_SIGN);
 
-        if (s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
+        if (s->vl_eq_vlmax && s->vstart_eq_zero && !(s->vta && s->lmul < 0)) {
             if (get_xl(s) == MXL_RV32 && s->sew == MO_64) {
                 TCGv_i64 s1_i64 = tcg_temp_new_i64();
                 tcg_gen_ext_tl_i64(s1_i64, s1);
@@ -2225,7 +2229,7 @@ static bool trans_vmv_v_i(DisasContext *s, arg_vmv_v_i *a)
         /* vmv.v.i has rs2 = 0 and vm = 1 */
         vext_check_ss(s, a->rd, 0, 1)) {
         int64_t simm = sextract64(a->rs1, 0, 5);
-        if (s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
+        if (s->vl_eq_vlmax && s->vstart_eq_zero && !(s->vta && s->lmul < 0)) {
             tcg_gen_gvec_dup_imm(s->sew, vreg_ofs(s, a->rd),
                                  MAXSZ(s), MAXSZ(s), simm);
         } else {
@@ -2927,7 +2931,7 @@ static bool trans_vfmv_v_f(DisasContext *s, arg_vfmv_v_f *a)
 
         TCGv_i64 t1;
 
-        if (s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
+        if (s->vl_eq_vlmax && s->vstart_eq_zero && !(s->vta && s->lmul < 0)) {
             t1 = tcg_temp_new_i64();
             /* NaN-box f[rs1] */
             do_nanbox(s, t1, cpu_fpr[a->rs1]);
@@ -3888,7 +3892,8 @@ static bool trans_vrgather_vx(DisasContext *s, arg_rmrr *a)
         return false;
     }
 
-    if (a->vm && s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
+    if (a->vm && s->vl_eq_vlmax && s->vstart_eq_zero &&
+        !(s->vta && s->lmul < 0)) {
         int vlmax = vext_get_vlmax(s->cfg_ptr->vlenb, s->sew, s->lmul);
         TCGv_i64 dest = tcg_temp_new_i64();
 
@@ -3918,7 +3923,8 @@ static bool trans_vrgather_vi(DisasContext *s, arg_rmrr *a)
         return false;
     }
 
-    if (a->vm && s->vl_eq_vlmax && !(s->vta && s->lmul < 0)) {
+    if (a->vm && s->vl_eq_vlmax && s->vstart_eq_zero &&
+        !(s->vta && s->lmul < 0)) {
         int vlmax = vext_get_vlmax(s->cfg_ptr->vlenb, s->sew, s->lmul);
         if (a->rs1 >= vlmax) {
             tcg_gen_gvec_dup_imm(MO_64, vreg_ofs(s, a->rd),
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index 5834ec1524f1616a8b18a4ce87a46441f8d9a815..e79bb055fb9ad2517e6b706346ecfb8113d0bf61 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -124,8 +124,7 @@ static TCGTBCPUState riscv_get_tb_cpu_state(CPUState *cs)
         uint32_t vsew = FIELD_EX64(env->vtype, VTYPE, VSEW);
         uint32_t vlmax = vext_get_vlmax(cpu->cfg.vlenb, vsew, lmul);
         uint32_t maxsz = vlmax << vsew;
-        bool vl_eq_vlmax = (env->vstart == 0) && (vlmax == env->vl) &&
-                           (maxsz >= 8);
+        bool vl_eq_vlmax = (vlmax == env->vl) && (maxsz >= 8);
         flags = FIELD_DP32(flags, TB_FLAGS, VILL, env->vill);
         flags = FIELD_DP32(flags, TB_FLAGS, SEW, vsew);
         flags = FIELD_DP32(flags, TB_FLAGS, LMUL,
diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
index 68157aceec500b8c76c768c9b3f8eadde3049835..1e7f5ceeba38e185bc3ba4c74cffaf9aa743493b 100644
--- a/tests/tcg/riscv64/meson.build
+++ b/tests/tcg/riscv64/meson.build
@@ -17,6 +17,10 @@ tests += {
     'cflags': ['-nostdlib'],
     'qemu_args': ['-cpu', 'rv64,c=false'],
   },
+  'test-rvv-vstart-chain.c': {
+    'cflags': ['-march=rv64gcv'],
+    'qemu_args': ['-cpu', 'rv64,v=true'],
+  },
 }
 
 if 'qemu-riscv64' in emulators
diff --git a/tests/tcg/riscv64/test-rvv-vstart-chain.c b/tests/tcg/riscv64/test-rvv-vstart-chain.c
new file mode 100644
index 0000000000000000000000000000000000000000..256cedfb941f556318a71aaed47b59bbe2eefb2f
--- /dev/null
+++ b/tests/tcg/riscv64/test-rvv-vstart-chain.c
@@ -0,0 +1,71 @@
+/*
+ * Run the same instruction sequence twice with vstart = 1,
+ * first with vl = VLMAX and then with vl = 3.
+ *
+ * The vle8.v instruction clears vstart before the jump. If both
+ * runs share the same source TB, the second run may follow the
+ * direct link established by the first run and execute a full-length
+ * vadd.vi, incorrectly overwriting the tail elements of v10.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include <assert.h>
+#include <stddef.h>
+#include <stdint.h>
+#include <string.h>
+
+static const uint8_t src[128];
+
+static __attribute__((noinline)) void
+run_once(size_t vl, size_t vlmax, uint8_t *dst)
+{
+    asm volatile(
+        "vsetvli zero, %[vlmax], e8, m1, tu, mu\n\t"
+        "vmv.v.i v8, 0\n\t"
+        "vle8.v v10, (%[dst])\n\t"
+        "vsetvli zero, %[vl], e8, m1, tu, mu\n\t"
+        "csrwi vstart, 1\n\t"
+        ".balign 16\n\t"
+        "vle8.v v9, (%[src])\n\t"
+        "j 1f\n\t"
+        "1:\n\t"
+        "vadd.vi v10, v8, 1\n\t"
+        "vsetvli zero, %[vlmax], e8, m1, tu, mu\n\t"
+        "vse8.v v10, (%[dst])\n\t"
+        :
+        : [vl] "r" (vl),
+          [vlmax] "r" (vlmax),
+          [src] "r" (src),
+          [dst] "r" (dst)
+        : "v8", "v9", "v10", "memory"
+    );
+}
+
+int main(void)
+{
+    uint8_t dst[128];
+    size_t vlmax, i;
+
+    asm volatile("vsetvli %0, zero, e8, m1, tu, mu" : "=r" (vlmax));
+    assert(vlmax >= 8 && vlmax <= sizeof(dst));
+
+    /* Round 1: enter TB_A with vstart = 1, vl = vlmax -> links to full TB_B. */
+    memset(dst, 0xff, vlmax);
+    run_once(vlmax, vlmax, dst);
+    for (i = 0; i < vlmax; i++) {
+        assert(dst[i] == 1);
+    }
+
+    /* Round 2: enter TB_A with vstart = 1, vl = 3 -> must preserve tail. */
+    memset(dst, 0xff, vlmax);
+    run_once(3, vlmax, dst);
+    for (i = 0; i < 3; i++) {
+        assert(dst[i] == 1);
+    }
+    for (i = 3; i < vlmax; i++) {
+        assert(dst[i] == 0xff);
+    }
+
+    return 0;
+}

---
base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
change-id: 20261217-fix-riscv-vl-eq-vlmax-vstart-a39ca29d39c3

Best regards,
-- 
WX Chen <wxchen0913@gmail.com>


