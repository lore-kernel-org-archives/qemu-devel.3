Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E09EA606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jh+IVdUG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo98-0004h2-UY; Mon, 21 Dec 2026 19:54:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8N-0004cn-Qt
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:53:44 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8L-0006d5-Rc
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:53:43 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8f23caebb97so174848b3a.3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900820; x=1798505620; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S9FMBd4rPaWzffS0aajYju01YtOuWH87xQ3EXx9Gw7Q=;
 b=jh+IVdUGmUeeYEvJy3h89jgX7JdOhq95JcMVmEUom9pY9Ay7xkH2Xba8SuqWQiVyxn
 1hWEJI2fHDISVfRZThjbDZQ6ZxMR7PZEwSNiG5h1SpZKZOc97zOL5NJg0JqjvvfcOYje
 21T+bpRxUiJqpNR805uJ8ngXSWLiEnmW62O0Fg5tL1XJvwQRY/0l7WSz3sTxUanoKD98
 6MJ6djuR9qbOv+uX/fdkeKwOCFICqEwk6yY0TgZqnaEQ+6WS7p3ETAfWOwqU2gtkA2ZD
 b+86aAvX50C/ztvW6Lui1Eney/BZ3slBQcfHyAYVTKM5twy4QmC0+QRW9IDMnv3Cpanf
 fHDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900820; x=1798505620;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=S9FMBd4rPaWzffS0aajYju01YtOuWH87xQ3EXx9Gw7Q=;
 b=lSow029rgVlQO3NbggNHMXYhkkkn3p0XxP4GSA1DHbqbrFS9Q9Mpylmm+22eYNJl0Q
 9UONVxbuk4ijor5vNt22eVdk4afD+/OxtEsnZxyH3tUwmwOGX9Ef7h1214f2hvJ/5ix3
 7s++x/vR8g6Z4B7m26AvnTr0t5IR2Z+DNgWo4eb1WG3I+5CxxQfHCJJff2qCW8wCjR/G
 0iQ8apZjlgtl/Ufv1SC1WjY4iIHXhvCyo6Xlx7V3Ey+uY0GtM9/HZ6sndZd6ykJcp0r6
 6VDNPt/xcqX6whOq8ikGpOELBQo14FC3vLSldZOvpAjOsDY+QDWbJ7fvpBzuNKmAy3R9
 kykg==
X-Gm-Message-State: AB4q+uG76jXoBT13ShpzHctjShhnT4x8O9yCz5P3KvrJyPHoBdX+RnUP
 gUycBXU8zwfsFB1u6ITwLnANTktLIPa600idjbL8gXoV3ex4yV3O7UyU2YcdCt48
X-Gm-Gg: AZFdTZeNlek+CR8ZTDOvyUUPoZlOsghBi3wO8BZ0olpdnhB98Nbt8NAJCPkwUWa2xpf
 APwIten8wtS647ghy2PFlmgkADg2I1CxVbqAAECsGHa6QicQYErg6T0fDIKc+xRpuSitFIxAidh
 2iKK50sjGurbCZSEgekyu3WWCc7Ln9cQ9ZERHWyFftB0yUVJliOUMAlzF821gvOpMak7CQ3zy7E
 VZFh7Adf1Xg0a+tHY+8bS3FHTpXpf57k2EicvwWMnOtBLPdEP0r+O9NFjLv+4JAPU3yGDg3hh4D
 /C2BJ90dKnNgTIOYODGDWYp5mL47Gw8bJP22s8E+QKz1RUzV/sRnbLA07L2j3DBBZbnrocod90v
 H/eYBdvduxJxmdZJMMWbL9A4DqriUaunmXEUTBWJ1AhEx/vjMriof5bLMDn+uAyGjdEzleMby26
 TH+dDDfx1N5A0rNIinzdNNmBGE+94cTvUm3RrGdmbu+UgCJNldVkZrs9yfafrW8DGqHtY/kC1br
 iUnf22TeymGx2Gcdphh1Pluf57OjDFF7f6hgtSamkoBENiupmiST22t7PFYJ9bPMzIZwLd1Yn4n
 tGeuW5UWt4kbmonYQAgyhckFkRlS6KWStG4A+3whKMhHDiH3TFfK3CSaOTlJ5n/VjrFH
X-Received: by 2002:a05:6a00:148f:b0:8f2:417d:7598 with SMTP id
 d2e1a72fcca58-8f274c0ec1cmr344666b3a.5.1797900820446; 
 Mon, 21 Dec 2026 16:53:40 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.53.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:53:39 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Zephyr Li <fritchleybohrer@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 03/91] target/riscv/kvm: Handle SBI console backend failures
Date: Tue, 22 Dec 2026 10:49:54 +1000
Message-ID: <20261222005122.284896-4-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x436.google.com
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

The serial backend is optional, for example when QEMU is started with
-serial none. The legacy SBI console and DBCN handlers nevertheless
dereference serial_hd(0)->fe without checking whether the chardev or
its frontend exists, causing QEMU to crash on a guest console call.
DBCN also terminates QEMU when an existing backend reports an I/O error.

Resolve the frontend once per SBI exit and check it before use. Discard
legacy output and return -1 for legacy input when no console is available.
Explicitly return zero from legacy console putchar as required by SBI.

For DBCN, return SBI_ERR_DENIED with a zero value when the frontend is
missing, before allocating a buffer or accessing guest memory. Convert
backend I/O errors to SBI_ERR_FAILED instead of exiting QEMU, and do not
copy a failed read into guest memory. Treat an incomplete single-byte
write as a failure too, since that call must write the specified byte.

Preserve successful zero-length reads and writes, partial bulk transfers,
and the unsupported-function response.

Fixes: 4eb471258bd0 ("target/riscv: Handle KVM_EXIT_RISCV_SBI exit")
Fixes: a6b53378f537 ("target/riscv/kvm: implement SBI debug console (DBCN) calls")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4430
Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261109074608.34915-1-fritchleybohrer@gmail.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/kvm/kvm-cpu.c | 53 ++++++++++++++++++++++++++------------
 1 file changed, 36 insertions(+), 17 deletions(-)

diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
index 32f18a1589fe..b3291bb2ae0f 100644
--- a/target/riscv/kvm/kvm-cpu.c
+++ b/target/riscv/kvm/kvm-cpu.c
@@ -1686,7 +1686,8 @@ bool kvm_arch_stop_on_emulation_error(CPUState *cs)
     return true;
 }
 
-static void kvm_riscv_handle_sbi_dbcn(CPUState *cs, struct kvm_run *run)
+static void kvm_riscv_handle_sbi_dbcn(CPUState *cs, struct kvm_run *run,
+                                      CharFrontend *fe)
 {
     const MemTxAttrs attrs = MEMTXATTRS_UNSPECIFIED;
     g_autofree uint8_t *buf = NULL;
@@ -1707,6 +1708,12 @@ static void kvm_riscv_handle_sbi_dbcn(CPUState *cs, struct kvm_run *run)
             break;
         }
 
+        if (!fe) {
+            run->riscv_sbi.ret[0] = SBI_ERR_DENIED;
+            run->riscv_sbi.ret[1] = 0;
+            break;
+        }
+
         addr = run->riscv_sbi.args[1];
 
         /*
@@ -1720,22 +1727,22 @@ static void kvm_riscv_handle_sbi_dbcn(CPUState *cs, struct kvm_run *run)
         buf = g_malloc0(num_bytes);
 
         if (run->riscv_sbi.function_id == SBI_EXT_DBCN_CONSOLE_READ) {
-            ret = qemu_chr_fe_read_all(serial_hd(0)->fe, buf, num_bytes);
+            ret = qemu_chr_fe_read_all(fe, buf, num_bytes);
             if (ret < 0) {
-                error_report("SBI_EXT_DBCN_CONSOLE_READ: error when "
-                             "reading chardev");
-                exit(1);
+                run->riscv_sbi.ret[0] = SBI_ERR_FAILED;
+                run->riscv_sbi.ret[1] = 0;
+                break;
             }
 
             address_space_write(cs->as, addr, attrs, buf, ret);
         } else {
             address_space_read(cs->as, addr, attrs, buf, num_bytes);
 
-            ret = qemu_chr_fe_write_all(serial_hd(0)->fe, buf, num_bytes);
+            ret = qemu_chr_fe_write_all(fe, buf, num_bytes);
             if (ret < 0) {
-                error_report("SBI_EXT_DBCN_CONSOLE_WRITE: error when "
-                             "writing chardev");
-                exit(1);
+                run->riscv_sbi.ret[0] = SBI_ERR_FAILED;
+                run->riscv_sbi.ret[1] = 0;
+                break;
             }
         }
 
@@ -1743,13 +1750,19 @@ static void kvm_riscv_handle_sbi_dbcn(CPUState *cs, struct kvm_run *run)
         run->riscv_sbi.ret[1] = ret;
         break;
     case SBI_EXT_DBCN_CONSOLE_WRITE_BYTE:
+        if (!fe) {
+            run->riscv_sbi.ret[0] = SBI_ERR_DENIED;
+            run->riscv_sbi.ret[1] = 0;
+            break;
+        }
+
         ch = run->riscv_sbi.args[0];
-        ret = qemu_chr_fe_write_all(serial_hd(0)->fe, &ch, sizeof(ch));
+        ret = qemu_chr_fe_write_all(fe, &ch, sizeof(ch));
 
-        if (ret < 0) {
-            error_report("SBI_EXT_DBCN_CONSOLE_WRITE_BYTE: error when "
-                         "writing chardev");
-            exit(1);
+        if (ret != sizeof(ch)) {
+            run->riscv_sbi.ret[0] = SBI_ERR_FAILED;
+            run->riscv_sbi.ret[1] = 0;
+            break;
         }
 
         run->riscv_sbi.ret[0] = SBI_SUCCESS;
@@ -1762,15 +1775,21 @@ static void kvm_riscv_handle_sbi_dbcn(CPUState *cs, struct kvm_run *run)
 
 static int kvm_riscv_handle_sbi(CPUState *cs, struct kvm_run *run)
 {
+    Chardev *chr = serial_hd(0);
+    CharFrontend *fe = chr ? chr->fe : NULL;
     int ret = 0;
     unsigned char ch;
+
     switch (run->riscv_sbi.extension_id) {
     case SBI_EXT_0_1_CONSOLE_PUTCHAR:
         ch = run->riscv_sbi.args[0];
-        qemu_chr_fe_write(serial_hd(0)->fe, &ch, sizeof(ch));
+        if (fe) {
+            qemu_chr_fe_write(fe, &ch, sizeof(ch));
+        }
+        run->riscv_sbi.ret[0] = 0;
         break;
     case SBI_EXT_0_1_CONSOLE_GETCHAR:
-        ret = qemu_chr_fe_read_all(serial_hd(0)->fe, &ch, sizeof(ch));
+        ret = fe ? qemu_chr_fe_read_all(fe, &ch, sizeof(ch)) : 0;
         if (ret == sizeof(ch)) {
             run->riscv_sbi.ret[0] = ch;
         } else {
@@ -1779,7 +1798,7 @@ static int kvm_riscv_handle_sbi(CPUState *cs, struct kvm_run *run)
         ret = 0;
         break;
     case SBI_EXT_DBCN:
-        kvm_riscv_handle_sbi_dbcn(cs, run);
+        kvm_riscv_handle_sbi_dbcn(cs, run, fe);
         break;
     default:
         qemu_log_mask(LOG_UNIMP,
-- 
2.56.1


