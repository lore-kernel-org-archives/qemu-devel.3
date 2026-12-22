Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C16606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TM5nZv5O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9e-0004o7-Uj; Mon, 21 Dec 2026 19:55:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo93-0004gp-Kj
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:27 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo90-0000vn-IR
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:24 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8e8253e8cc1so133835b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900861; x=1798505661; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LbxyShgHMQ+ehziioViOPzMye5cd3VPO4MCRzPrcm6U=;
 b=TM5nZv5OkOdx9ll7WHfTxyx2Shsfp7eBX2gALWZxnBw1JMpmYwi3gDIjIBCtFno2T5
 z3uXoK1X8q4d8v/YdNll1efjEYdmdYeQgSAhe+w5rXX8xc+K4RjvPFf9gwjmPrWp5Vht
 mRrp7HUeX2KKD5qhXoIgnxbDkl7ChwRqz5SP7I2gRogUDge/8CvKwsP966CGVySEFGeq
 B0K2AzstfdKtvqvPIXgvw0rE92HndFU+ky55RdBa+A08HnnQFsCYYn+8qvVpD2ge8YtY
 d7IvddeaoAE1GiOTAd/4bhS5g9XK74YfU/qgbzcFNn+F1Myxo7gXFSfi2fvebwzhiYKA
 hvRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900861; x=1798505661;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LbxyShgHMQ+ehziioViOPzMye5cd3VPO4MCRzPrcm6U=;
 b=J9NNbYuwuBUcnXxD0OndEgmghbYSiAwpK6oyuKDB8d8L4+/Oib0Q3Kbyngfwd5LhbV
 MgRztbBpo2fkvNgcWmIF/+28v0CxLSz7huPmkfQsUTc6Y0GcWzYTXYO0FrDnX8Nj7+dA
 Z4C+JY6OoorWhAPaGt5mz5UjGP6mKJNgCuz1gsECc4cgYIRIblxhdQtf93PmJHf78IGA
 wxony2cjCD1pjqbk88PYUKuz2ZNJfvG8AXLAuUjGZ0lXhwwFTdNI5Bqb34Sr+aL1dQu1
 5hbunCiH89aNe6iyG2aVYAbGbqEolk19GWEbf+CQIPFlNvQHVjveovPjZ1VUl600sMAN
 AETg==
X-Gm-Message-State: AB4q+uGUVp+i05zS0qd1LCegcvuyHEqtAloxYOWTZZi63VBbo5+mBxn1
 jhzWzJQ6ozKM+TTGrO9x6y6rhED5z/m6PxDH1bdXZ16SDPagQtEUaju2tKFMION+
X-Gm-Gg: AZFdTZfg5Bb4NyuTan7sZ7rSQaTH3yioPDOzWbwVPqxgYmpF0rgYsE7ErlIwzW0uIv3
 w7VmFSaeJ8aES9TwZ7nxQDKtK2xsltchUcjltSm+Ql5laqF15IcboDTzM+TethE/5ubLFGMqLlz
 PQPN+HGYf9256ry3Qx/vg1gGTvAIqASPCEUOXPBtpF17VCrgPVXZJN96WvRuZYRITuSHCUSnmmQ
 naY6HaBUxrInEQOmPUNwd3l75OKA84tXEYhQz8cAKcKBP9hB94vkpgRMQiU2QPqqTRPh1B+Y40J
 Y9uBL3VMOLlVs64Qrd0Ic+2F+0QrgEgaJYdGpas1ZmgJ7S8PhSR18Yaw/ZgTrKHQLgCctppE2Ql
 dBETVn3XtGu2j9YbbiXbkUWXLqW4Mdbch2kPoTPXuUS4z9p5hZe+L6r6fTviUbnVW7rqTVZ3JH2
 Kpw2xxiSA30G+1spdDrnwY8FnB1acMp9q4squalcgHtb/n0s5pKZEBE/W2meBrOIcGMx1PbhOWp
 KyQkBIiAdkNDX24xYPHxrmKh8y2MKIxVbAuqaFJRf3j8+owLxkTaDzkzy6G5ePlvabXB5J9o4T1
 tOoU/ISeljyHCz2JFWEGkmsh121PDhkt1srllk7JM3YrH8PfFqMtXaWSlQMvGDK+oDDRf9FAoz1
 FO+Cb4CBvh024ag==
X-Received: by 2002:a05:6a00:1704:b0:8e9:3cca:a40e with SMTP id
 d2e1a72fcca58-8f274dfbad9mr326117b3a.48.1797900861043; 
 Mon, 21 Dec 2026 16:54:21 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:20 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Ralf Ramsauer <ralf.ramsauer@oth-regensburg.de>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PULL 16/91] hw/riscv/sifive_u: derive PLIC contexts from the harts
Date: Tue, 22 Dec 2026 10:50:07 +1000
Message-ID: <20261222005122.284896-17-alistair.francis@wdc.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ralf Ramsauer <ralf.ramsauer@oth-regensburg.de>

The PLIC device is created from riscv_plic_hart_config_string(), which
gives a hart a supervisor context only if that hart has supervisor mode.
The device tree instead hardcodes the fu540 topology: no supervisor
context for the management hart, one for every other hart.

Both agree as long as the application harts keep the default CPU type.
The board sets no valid_cpu_types, though, and passes machine->cpu_type
on to the U cluster, so -cpu rv64,s=false,u=false builds a PLIC without
any supervisor context while the device tree still advertises one per
application hart.  Contexts are numbered by their position in
'interrupts-extended', so from the second hart on the numbering drifts
apart, as it does on the virt machine.

Ask the harts instead of assuming, like create_fdt_socket_plic() does.
No change for the default CPU type: the E51 management hart has no RVS,
the U54 application harts have.

Signed-off-by: Ralf Ramsauer <ralf.ramsauer@oth-regensburg.de>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Message-ID: <f5bffbbaf8272e743f184e9f5681ec5931800e23.1792700406.git.ralf@vmexit.de>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 hw/riscv/sifive_u.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/hw/riscv/sifive_u.c b/hw/riscv/sifive_u.c
index b7d5e7b4dac5..8f50c67a14a5 100644
--- a/hw/riscv/sifive_u.c
+++ b/hw/riscv/sifive_u.c
@@ -99,6 +99,7 @@ static void create_fdt(SiFiveUState *s, const MemMapEntry *memmap,
     MachineState *ms = MACHINE(s);
     void *fdt;
     int cpu;
+    RISCVCPU *hart;
     uint32_t *cells, cells_length;
     char *nodename;
     uint32_t plic_phandle, prci_phandle, gpio_phandle, phandle = 1;
@@ -195,18 +196,18 @@ static void create_fdt(SiFiveUState *s, const MemMapEntry *memmap,
     g_free(nodename);
 
     plic_phandle = phandle++;
-    cells_length = ms->smp.cpus * 4 - 2;
-    cells =  g_new0(uint32_t, cells_length);
+    cells = g_new0(uint32_t, ms->smp.cpus * 4 - 2);
+    cells_length = 0;
     for (cpu = 0; cpu < ms->smp.cpus; cpu++) {
         /* cpu 0 is the management hart that does not have S-mode */
-        if (cpu == 0) {
-            cells[0] = cpu_to_be32(intc_phandles[cpu]);
-            cells[1] = cpu_to_be32(IRQ_M_EXT);
-        } else {
-            cells[cpu * 4 - 2] = cpu_to_be32(intc_phandles[cpu]);
-            cells[cpu * 4 - 1] = cpu_to_be32(IRQ_M_EXT);
-            cells[cpu * 4 + 0] = cpu_to_be32(intc_phandles[cpu]);
-            cells[cpu * 4 + 1] = cpu_to_be32(IRQ_S_EXT);
+        hart = cpu ? &s->soc.u_cpus.harts[cpu - 1] : &s->soc.e_cpus.harts[0];
+
+        cells[cells_length++] = cpu_to_be32(intc_phandles[cpu]);
+        cells[cells_length++] = cpu_to_be32(IRQ_M_EXT);
+
+        if (riscv_cpu_has_supervisor_mode(hart)) {
+            cells[cells_length++] = cpu_to_be32(intc_phandles[cpu]);
+            cells[cells_length++] = cpu_to_be32(IRQ_S_EXT);
         }
     }
 
-- 
2.56.1


