Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA8E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SK645tL7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBE-00021L-SY; Mon, 21 Dec 2026 19:56:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAp-0007vv-PK
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:15 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAn-0004Wd-J2
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:15 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8c4cc85a315so188727b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900968; x=1798505768; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GFVjX6nsvFsBGgKNQz9GWnb5cGMwRzyqjpfklG1t+rM=;
 b=SK645tL7GkZPfmM/lfYawUh/0TBa2BFaGz8e/SLPXlBPs1eXAxz5L9NHhboPH+t8sR
 GUEg4DtgGbseGi86DPiKcddqWL0rMVdVpeT+2sZiNsl5z5jDMpMhVDDBaShRBPdSr9eW
 QFSGmS/vjtFeCEKlzp8Q24fXLg6W/fAlwkSkAWi8QAs1Y8q3pe6kKTMo8pwvuV/DsVAc
 q2V5yFYMycGdtTAmZdA8lPrOv/cN5eYC5gEOEi2fvLuKpDug4VMOD4SGVlhueIo8gn50
 oqvbt3Z1NoOSubI1SgL3YusLHZ1GSvgaDGJ/fXT76WMsQopZeDdfAGLah23l3i4DCAcx
 2cdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900968; x=1798505768;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GFVjX6nsvFsBGgKNQz9GWnb5cGMwRzyqjpfklG1t+rM=;
 b=zMkEskuXUY5hJSMNOjNKC6KRA90jqIYxQLCyA3i3T2tDUR1Agr0t6f0r5ioqWD4Y9i
 pexVUYh5mDHIVaqpJmsqhWrj6LW+1w5BIcqS3WdZ0H9DjWxxbPObrvVVKOz0S2jNe9cz
 vSI89Qznym73vwoF04JeYdo5+CW5med9cMxp7Ikhnn60w/vI9saTFRfDG7a8050RVF44
 wicjv2xjvtcRm4H62+O78bogvRBVkOvscreAEp8szkxIHwVshHCXX0je0mS+ETF94Pql
 h48MUq+UtD6apXqeVsXDXFyo3/Aw2sOy03aWOia0JOSAHiFIrWgX3MLTILctUuh3QxHl
 pr8g==
X-Gm-Message-State: AB4q+uFLqJQ+7KqOce32/TOqMchen0QXa/yKaCCAAerOTj5BuWVjI73I
 6+NftdNgq1QVoCLtP2x7Bj/IGmIFKWYR5vjkQCfLcdqKo0H601ribGrzEKqKbhLL
X-Gm-Gg: AZFdTZdBN31tZ7eZkfOBLyJWpNnOcpxKZkFD/zGkBdOpl530TOu0YXJGCS9Y/SDuRMk
 BKoHOZSMmLoSfmEPjG3r9K9tsYy+R+dZDXCMuVED4Lxo6DEI3weS+2P1iW9fLupvbebGNvq0lYE
 BD0eS/k4qd0dR5+IN4NXp2rCQCLDqa1f6af4YU6f006GH8hBzHP0xZtnl+qd+9DEP6hsOjn92We
 YK87cOxrtgAtwLanKAsVX0J1jw/Uk+3PYZ5yG2hn9I4mcSR05sHJCsFKCQv5ON/9AgtFFBN4liH
 oLsipC8e0gPesQ2pgXLxSmi//dAiR2w1zDm/5TS6pupIl9VnX6g0mJ6qtQ+um3iVI82KAPdtRA3
 bNDVtZL81w9BmtePrCZtTqa4CLzBTLzYFp6ybsdDF8jODUsgVkjO60Zh0llfXNYSa4N2VbnT7CP
 0pyVcZOUhZOMIFadBbJrGhn0Za7vXVL4ZXRaG1AHWwgCXnJxaQLn7WnsMJN7tA9+F490f6xhri3
 aUKBv4CgDORS62McAm7OMq63J6q9S70lzkCajAbPQmFTVV5iK/hljRBlXjS5My441HzYMGiLmUF
 xw9EujbTaL0ZNV8x7YVuxZP4nVVozt/KhPTnJDj2W7GKBM2WiqM/cINfAkDSA2ZR+lBa
X-Received: by 2002:a05:6a00:2190:b0:89e:37b0:d1bc with SMTP id
 d2e1a72fcca58-8f274e02541mr332666b3a.28.1797900968238; 
 Mon, 21 Dec 2026 16:56:08 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:07 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 54/91] target/riscv: do not clear mstatush after mstatus write
Date: Tue, 22 Dec 2026 10:50:45 +1000
Message-ID: <20261222005122.284896-55-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42a.google.com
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

From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

For RV32 we have mstatus and mstatush, both 32 bit CSRs, that shares the
same 64 bit container in env->mstatus.  mstatus will read/write the
lower 32 bits of env->mstatus, mstatush will read/write the higher 32
bits of env->mstatus.

We forgot about that in write_mstatus() and, when running in 32 bits,
we're happily setting the write mask with bits that belongs to higher
half of env->mstatus.  The result is that whatever was written there via
mstatush is being cleared.

The solution is to clear the higher half of the mask if we're running 32
bits.

Fixes: 284d697c74ef ("target/riscv: Merge m/vsstatus and m/vsstatush into one uint64_t unit")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4488
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261125132015.229955-12-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/csr.c                  |  9 ++++
 tests/tcg/riscv32/system/meson.build    |  5 +++
 tests/tcg/riscv32/test-mstatush-clear.S | 57 +++++++++++++++++++++++++
 3 files changed, 71 insertions(+)
 create mode 100644 tests/tcg/riscv32/test-mstatush-clear.S

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index 929ee0a2796b..9414f741d5dd 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -2161,6 +2161,15 @@ static RISCVException write_mstatus(CPURISCVState *env, int csrno,
         }
     }
 
+    /*
+     * For 32 bit accesses we're writing just the lower 32 bits of
+     * the env->mstatus container.  The higher bits are written via
+     * write_mstatush().
+     */
+    if (xl == MXL_RV32) {
+        mask &= MAKE_64BIT_MASK(0, 32);
+    }
+
     mstatus = (mstatus & ~mask) | (val & mask);
 
     env->mstatus = mstatus;
diff --git a/tests/tcg/riscv32/system/meson.build b/tests/tcg/riscv32/system/meson.build
index 415a1c212d5a..3217c519518b 100644
--- a/tests/tcg/riscv32/system/meson.build
+++ b/tests/tcg/riscv32/system/meson.build
@@ -27,6 +27,11 @@ tests += {
     'cflags': cflags,
     'qemu_args': ['-cpu', 'max', qemu_args],
   },
+
+  'test-mstatush-clear.S': {
+    'cflags': cflags,
+    'qemu_args': ['-cpu', 'max,smdbltrp=on', qemu_args],
+  },
 }
 
 if 'qemu-system-riscv32' in emulators
diff --git a/tests/tcg/riscv32/test-mstatush-clear.S b/tests/tcg/riscv32/test-mstatush-clear.S
new file mode 100644
index 000000000000..505383270040
--- /dev/null
+++ b/tests/tcg/riscv32/test-mstatush-clear.S
@@ -0,0 +1,57 @@
+/*
+ * Verify that mstatush is not being cleared after writing mstatus
+ * (Gitlab 4488).
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#define MSTATUSH_MDT 0x400
+
+.option norvc
+	.text
+	.global _start
+
+_start:
+	lla	t0, trap
+	csrw	mtvec, t0
+
+	/* Write mstatush.MDT.  */
+	csrr	s0, mstatush
+	li	t0, MSTATUSH_MDT
+	or	t1, s0, t0
+	csrw	mstatush, t1
+
+	/* Check if mstatush.MDT is indeed written.  */
+	csrr	s0, mstatush
+	and	t1, s0, t0
+	bne	t0, t1, _fail
+
+	/* Read mstatus, write the same stuff back to it.  */
+	csrr	t1, mstatus
+	csrw	mstatus, t1
+
+	/*
+	 * Make sure that we didn't clear mstatush.MDT after
+	 * writing mstatus.
+	 */
+	csrr	s0, mstatush
+	and	t1, s0, t0
+	bne	t0, t1, _fail
+
+	j	_pass
+
+trap:
+	j	_fail
+
+_pass:
+	li	t0, 0x100000
+	li	t1, 0x5555	/* FINISHER_PASS */
+	sw	t1, 0(t0)
+	j	.
+
+_fail:
+	li	t0, 0x100000
+	li	t1, 0x13333	/* status = FINISHER_FAIL, code = 1 */
+	sw	t1, 0(t0)
+	j	.
-- 
2.56.1


