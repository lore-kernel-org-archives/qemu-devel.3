Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF0C606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJbIs4Th
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAd-0006jP-0w; Mon, 21 Dec 2026 19:56:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9f-0004uS-8r
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:04 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9c-00031f-9d
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:02 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8e1cd45e26dso184017b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900899; x=1798505699; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B8yrAioyw/V2k1IX9d9Aw9AJpZaSzoEfwdtA8HWH6Qo=;
 b=KJbIs4ThodrdrTd3BI/NwgZhh1uM0dqRrYr6G7U++5FNMO3b9Z0aeJsYI8iIoIonzK
 EOvCMNX9jR4qWd8OucfhQrQEQsothLs8ZBmY9rtmWwg1ejZDOPRXiyisr51OyBa0tV6W
 mP4H2tPIBAJA8RCsCdbaT8thgj1qQ5g6WT6exQj0iHXzYmeQvvONVtxgkZBMRWz3bVli
 EMlRJZJkm0ASs/zO2H/quebpx/fZYc70cQOuTwXFhB3TmQ4NYMbxQkwLsO1GGvJypjR/
 OdMaCGG6POaAUMwM6/QrNnqUicQ+HNM/9CSHvu8af80cNzaX4zBF+GfFlsXyRAOn2+qF
 4c8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900899; x=1798505699;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=B8yrAioyw/V2k1IX9d9Aw9AJpZaSzoEfwdtA8HWH6Qo=;
 b=q0V75ahEJJDoGG2k9YLd36Om12YTlsfyKDF9ThVuV8BeEtS7dYwcIa0Gkjbkg8hY1K
 LLbBUlRzO98vpm5PEL50dsowMyw+Mh0l2VKJz3t0M9gY5HUBRsKTdyL6QU1pB1LcPY7s
 JZyhpnW+VdI/ArReXvf3Zcen60ATZgJi6qGgrv9Kdmr46rEXigzlBoXHVi55xCRBfGIj
 NIaPtqV9/mbDHPMVHLcCRHWHhm4EA8ewMnN0aRh8RizctFbwo5gtJBGoH63O62TB4hrR
 XoNccIODcLKgEYVAT1+49YIAXNZJCIdUrzAW+54jsBcaYnBVc6AP2YWvxnhlzLe0o0ik
 G+SQ==
X-Gm-Message-State: AB4q+uHI0W6BooyDHaolTvn2i0KvE9CfNU5zFs+p7bDGwr9U+R5DhrQD
 1GCV8WXRYtHHo6XL8U5dw9XBBEAidc3cyqVQjS5tG7woi8SdPhub4/WmrKdVwcJU
X-Gm-Gg: AZFdTZcZUewbhTQ3eGJK1eFHLPiDmZfvPAoI1XE0Wc0WEppN6yrAJn5TUNbowXd6kiH
 GVbq1w5ou9HsKV680IZ+mSASgdgkQrG/TFnhAM9JTEInGIj1C3dMc4Y7RtQl95qyCvQpjO1ZHTz
 iwuIG3WR9txjSzwKpJXIavhOKvhng3UAzVKtfNr2WSmr1+aKMRBvUxD0MC8kY0+67dwchDu+M4E
 WrYTBib8oteuCvOs0YVE1gDN7eRj6WLshc+ubbblqWRZalM9fHmTCCeAY8MdZ7HdCGA1W++cxju
 W0Wc38pAjJupbPpSJq0zA9QPa9PYIvsh/IAXR6LRrhT7ux/Q+uHMHnkh2HRF5qraG13FR7NWIzb
 tU0u2o5nuVjvYbhNj2rjP4CGdQv4wRth/peOkhohgArhGMjUDVl6FO51iq/65KXqoJiHcA5bvRy
 GiKUjiowW8IzVAEBSLjoxFPaBzZwffyTB73QuekRJ51lLiUYUR2R6DYsd/HhQv5dirXuqU5KzyO
 zZ6Go+kTQ8UiAn8HDMACfAOXlE3yIvdF3NpEYQFZRxTRP9rsopXa4u8CywDb+iiHHqW2I7GRRTh
 TsXe20Z0KZ6NVOQ+zGUFSLjlpYm2JSRfXRQGgd9Nxho9Vs6iIZe8a//4jOzjTkFfbRvs
X-Received: by 2002:a05:6a00:f89:b0:8e2:6033:bae1 with SMTP id
 d2e1a72fcca58-8f274d7913fmr318829b3a.28.1797900898644; 
 Mon, 21 Dec 2026 16:54:58 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:58 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Zephyr Li <fritchleybohrer@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 28/91] target/riscv: report WRS.NTO opcode in tval on illegal
 instruction
Date: Tue, 22 Dec 2026 10:50:19 +1000
Message-ID: <20261222005122.284896-29-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x433.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zephyr Li <fritchleybohrer@gmail.com>

helper_wrs_nto() may raise an illegal or virtual-instruction exception.
However, trans_wrs_nto() does not save the decoded opcode before calling
the helper. As a result, exception unwinding leaves env->bins stale and
trap handling reports an incorrect value in tval.

Call decode_save_opc() before the helper so the faulting instruction
encoding is restored for trap handling.

Add a TCG test that delegates the mstatus.TW-triggered illegal-instruction
exception to S-mode and checks scause, sepc and stval.

Fixes: b62e0ce76098 ("target/riscv: Raise exceptions on wrs.nto")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4080
Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Message-ID: <20261106033457.79020-1-fritchleybohrer@gmail.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 .../riscv/tcg/insn_trans/trans_rvzawrs.c.inc  |  2 +
 tests/tcg/riscv64/system/meson.build          |  1 +
 tests/tcg/riscv64/test-zawrs-stval.S          | 87 +++++++++++++++++++
 3 files changed, 90 insertions(+)
 create mode 100644 tests/tcg/riscv64/test-zawrs-stval.S

diff --git a/target/riscv/tcg/insn_trans/trans_rvzawrs.c.inc b/target/riscv/tcg/insn_trans/trans_rvzawrs.c.inc
index 0eef03383889..ecebec0eef14 100644
--- a/target/riscv/tcg/insn_trans/trans_rvzawrs.c.inc
+++ b/target/riscv/tcg/insn_trans/trans_rvzawrs.c.inc
@@ -54,6 +54,8 @@ static bool trans_wrs_nto(DisasContext *ctx, arg_wrs_nto *a)
      * exception, as handled by the wrs.nto helper.
      */
 #ifndef CONFIG_USER_ONLY
+    /* Save the opcode in case the helper raises an exception. */
+    decode_save_opc(ctx, 0);
     gen_helper_wrs_nto(tcg_env);
 #endif
 
diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
index 4c7f7589711b..9ae7b6808650 100644
--- a/tests/tcg/riscv64/system/meson.build
+++ b/tests/tcg/riscv64/system/meson.build
@@ -21,6 +21,7 @@ tests += {
   'interruptedmemory.S': setup + {'plugin_test': {'plugin': 'discons'}},
   'issue1060.S': setup,
   'test-mepc-masking.S': setup,
+  'test-zawrs-stval.S': setup + {'qemu_args': ['-cpu', 'max', qemu_args]},
   'test-crc32.S': setup + {'qemu_args': ['-cpu', 'rv64,xlrbr=true', qemu_args]},
   'test-minstret-ecall.S': setup + {'qemu_args': ['-icount', 'shift=1', qemu_args]},
   'test-minstret-wfi.S': setup + {'qemu_args': ['-icount', 'shift=1', qemu_args]},
diff --git a/tests/tcg/riscv64/test-zawrs-stval.S b/tests/tcg/riscv64/test-zawrs-stval.S
new file mode 100644
index 000000000000..42a9901fa675
--- /dev/null
+++ b/tests/tcg/riscv64/test-zawrs-stval.S
@@ -0,0 +1,87 @@
+/*
+ * Test that WRS.NTO writes the instruction encoding to stval when
+ * mstatus.TW causes an illegal-instruction exception in S-mode.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+	.option	norvc
+
+	.text
+	.global	_start
+_start:
+	/* Unexpected traps to M-mode fail the test. */
+	lla	t0, machine_trap
+	csrw	mtvec, t0
+
+	/* Delegate illegal-instruction exceptions to S-mode. */
+	li	t0, 1 << 2
+	csrs	medeleg, t0
+
+	lla	t0, supervisor_trap
+	csrw	stvec, t0
+
+	/* Give S-mode read, write and execute access to all memory. */
+	li	t0, -1
+	csrw	pmpaddr0, t0
+	li	t0, 0xf
+	csrw	pmpcfg0, t0
+
+	/* Set mstatus.TW and select S-mode for mret. */
+	li	t0, 3 << 11
+	csrc	mstatus, t0
+	li	t0, (1 << 21) | (1 << 11)
+	csrs	mstatus, t0
+
+	lla	t0, supervisor_start
+	csrw	mepc, t0
+	mret
+
+supervisor_start:
+	/* WRS.NTO must trap because mstatus.TW is set. */
+	li	a0, 1
+wrs_nto:
+	.word	0x00d00073
+	j	_exit
+
+machine_trap:
+	li	a0, 2
+	j	_exit
+
+supervisor_trap:
+	li	a0, 3
+
+	csrr	t0, scause
+	li	t1, 2
+	bne	t0, t1, _exit
+
+	csrr	t0, sepc
+	lla	t1, wrs_nto
+	bne	t0, t1, _exit
+
+	csrr	t1, stval
+	lwu	t2, 0(t0)
+	bne	t1, t2, _exit
+	li	t2, 0x00d00073
+	bne	t1, t2, _exit
+
+	li	a0, 0
+
+_exit:
+	lla	a1, semiargs
+	li	t0, 0x20026	/* ADP_Stopped_ApplicationExit */
+	sd	t0, 0(a1)
+	sd	a0, 8(a1)
+	li	a0, 0x20	/* TARGET_SYS_EXIT_EXTENDED */
+
+	/* Semihosting call sequence. */
+	.balign	16
+	slli	zero, zero, 0x1f
+	ebreak
+	srai	zero, zero, 0x7
+	j	.
+
+	.data
+	.balign	16
+semiargs:
+	.space	16
-- 
2.56.1


