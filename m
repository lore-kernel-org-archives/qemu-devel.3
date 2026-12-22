Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 598EE606A686
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rpql6EYM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9A-0004hS-NH; Mon, 21 Dec 2026 19:54:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8L-0004cY-8w
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:53:42 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8J-0006Nq-FZ
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:53:41 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8e1cd45e26dso183613b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900818; x=1798505618; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vghN8RE+cR4Z1w7HBKaA92nmjatTQdgQNOqQo69b65k=;
 b=rpql6EYM6zGW8SK6zwDt5aLaut1TTPpoulEeny7ehdaqVd/vIV+MRzFbjLFGi593mc
 weJxI6lFcxTjm8vE4hL+b99G4S8+/LjK0CwbP8GVhPie6Zj/cXiiy4eIxr7mW+vFfG/a
 yENk+OG5lVTE0n/N+u2DX8seN33c32RjpKdLWacAyl6ZIl8PzfbqcMgrW6kP5DpgAy8X
 F1m4hWRVqfhyGfj+O7PD/Xo0qlF7ZsM7PWWCtgZgXoVfdkbtSmUYH6nwNEKb3Ka13taq
 PfR9rX/I4qJFG+LFAfjl3JxOLRE2KpNEjzGVHrB6n5j1vjmh2kWgBcDvLIt1caszy4nX
 +Zfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900818; x=1798505618;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vghN8RE+cR4Z1w7HBKaA92nmjatTQdgQNOqQo69b65k=;
 b=QNCMDWCAA4L1WNPqN/kvjgxlY1SzXWtDumcV1MYgVACK+wE/KCtKHE07NbYQdi+Kt5
 jOEPX/lTllC07WoHo/Jw00vrDy+ZHESxU6A8shXGMpmjpMiSTzyoy+CCDFB3M8ZMOo6L
 kg1K9CuYJxYlIAOJp0zvbBGW74I9VCNNKnG2QU1LXLVdFq1Rz2Aw/GTKnUYUSyns8Ck3
 /BlzJBxB0ncJ/aDFU8gEloF+hjLKea8V1uRTvtfg+4v06M/A8T/w8bX7fTEn/25YJCC1
 jaTyvDsKj6zTeXg9uWLcO4/kOz7xvdSTBTjtMLMyXFA5nej0zz1kcMGVNqq4F/cmSkdA
 F+yw==
X-Gm-Message-State: AB4q+uH/CZ4TLntEgWkMN5l6tokyvXFDvufWzrERyK4UvymGLmG8FYMj
 /eQibbkoFFxf9Z/wfdP/cdtgqQICEoWc5ythO+8EmKJbMP89NMisjBz6dSLk0jQH
X-Gm-Gg: AZFdTZdKUMKzJSAtKfJ6Hn2L4BWnD4HHl2W4eoSWYkiYnjrr1WQCRACPUCL8qR7GKtM
 h/zMCVj8BQHJPxi9qtb7/QbieUz5wwDDoiYM5Zn+lgica+52T49Z4NcLyuBOPcZMZyBmaGhxxsO
 n9d2493CjytNvMJ12KJRFeiFp+gS8XLLPyKLfUBOPOvIlUsWQUP6uP4VRWITl0quTfzXH/u1iia
 2qqKEwH2SLqrc1CndppC33un3XEywMUmGUNocROmwznVtYBy0auRRaHJ/9Fsqlc4aRMoq4W5JmF
 AhgtjcjfoaiG0HngiAMrJIZz5rzO5kuGEqicuPfSr2zELVPA52jdx0MBbQplck2VfEdkSo1POOl
 oET+yaLYPGGyuzMfKBvB3QCdYcMIbKQXygWhS0tKYYqllRHeEEnIRg6B7UYChhYmRXRC81ZJSkq
 g0xRJSNhoRV+XzC4yavmVfBNB/WFzExKYfKSZoD/UAkpiuLxZ42qiF3HJQn61QpTglY37pjRPBM
 C6ZxATAoAqHnvN6+yJXDpmBiRhH81nYU4BHF9/Pum/8IQ3aWMenhYdltaJ//1yySSqTTTF2/gEe
 R6bgMZN2fCk6aHYYtY3CGhrNLsPtnvKk8lZm2+80OOGD72DHWK2cAhfdVBD4DkSzniYS
X-Received: by 2002:a05:6a00:178b:b0:8dd:171c:77b9 with SMTP id
 d2e1a72fcca58-8f274dbb0fcmr329805b3a.45.1797900817555; 
 Mon, 21 Dec 2026 16:53:37 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.53.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:53:37 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: WX Chen <wxchen0913@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 02/91] target/riscv: Use gen_goto_tb() for vsetivli exits
Date: Tue, 22 Dec 2026 10:49:53 +1000
Message-ID: <20261222005122.284896-3-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x432.google.com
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

From: WX Chen <wxchen0913@gmail.com>

This change adjusts the translation exit of `vsetivli`. While preserving
the existing helper, state update flow, and TB boundaries, it uses the
generic `gen_goto_tb()` path to reduce the overhead of repeated successor-TB
lookups.

`vsetivli` is used to set the vector length and type, and both its AVL and
vtype encodings are provided by immediates. Given the CPU configuration and
the source TB execution context, after this instruction completes normally,
the vector state changes relevant to subsequent translation are
deterministic. Therefore, this exit is eligible for direct TB linking.

Measured on an AMD Ryzen AI 9 H 365 (x86-64) host, using qemu-riscv64
with -cpu rv64,v=true,vlen=128,elen=64. A RISC-V GCC 14.2.0 cc1 built for
rv64gcv compiles the packages with -O2 -g0 -march=rv64gcv -mabi=lp64d.
Only cc1 runs under emulation; make, the compiler driver, assembler and
linker run on the host.

Each variant is warmed up once, followed by three paired clean builds in
AB/BA/AB order, using -j1 and fixed host CPU affinity (CPU 7). Median build
wall times are:

                  Before (s)    After (s)    Wall time reduction
  LZ4 1.10.0         125.017      123.060                  1.57%
  zlib 1.3.1          71.062       70.310                  1.06%

In a separate untimed test, a loop executes two vsetivli instructions per
iteration for 37 iterations. Host-side GDB entry breakpoints show that
helper_lookup_tb_ptr() entries at the two successor PCs fall from 74 to 0.
The guest still executes 74 vsetivli instructions. Initial TB dispatch and
link establishment still occur through the normal dispatcher.

Signed-off-by: WX Chen <wxchen0913@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Reviewed-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Message-ID: <20261104-research-vsetivli-direct-chain-20261103-v1-1-ace12cf5280a@gmail.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/insn_trans/trans_rvv.c.inc | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/target/riscv/tcg/insn_trans/trans_rvv.c.inc b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
index 7e1295f33e7d..a1807cc911c8 100644
--- a/target/riscv/tcg/insn_trans/trans_rvv.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvv.c.inc
@@ -234,8 +234,7 @@ static bool do_vsetivli(DisasContext *s, int rd, TCGv s1, TCGv s2)
     gen_helper_vsetvl(dst, tcg_env, s1, s2, tcg_constant_tl(0));
     gen_set_gpr(s, rd, dst);
     finalize_rvv_inst(s);
-    gen_update_pc(s, s->cur_insn_len);
-    lookup_and_goto_ptr(s);
+    gen_goto_tb(s, 0, s->cur_insn_len);
     s->base.is_jmp = DISAS_NORETURN;
 
     return true;
-- 
2.56.1


