Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F53606A6B0
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHPg97Fq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAb-0006Y6-65; Mon, 21 Dec 2026 19:56:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9o-0005Bz-Oh
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:14 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9m-0004ZW-Fl
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:12 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so205923b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900909; x=1798505709; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z87ICEsN67GxZY6ylQ+3ZxOnpijEPrgaSOb+JSXwmB8=;
 b=WHPg97FqUzYrZ24WWxp8Ne4gmsgt7+dPQgjnzlhN++NSgbG3FvyqN4lRS5F7iy7raz
 DJrfs8gDj/ZGFdXZwkNQN4FQPO6LLBNIMTzb6qVrNKTQ1vxLvos6vBUq7b82fJ15mrAg
 NmWFaDINMfCxreEQ45oYLh4HUyVmU0Mxrvtg9os5sFxlba3KT997a31iIgx8BY8932ak
 3WlXtSQyux3JP57rrNjFCx4LHKa3H0plIEwjx9EHCxB4vA0v/kGuzqxpEKGmGyD8DuLY
 +ecfmQUIibTQmkdlhaTENEyUhZ0i+TsRk9/3s8wzmzhD+KsH6KhcUXyo4A1tEmn+L2/I
 Svkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900909; x=1798505709;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=z87ICEsN67GxZY6ylQ+3ZxOnpijEPrgaSOb+JSXwmB8=;
 b=KuNM7ftXuXS6TI4t9tGCAcWpEXtLorcBr0qKVRcbLCcv7cZwZQtLvV/pwmyxUkA7Y4
 PWtXnAG8nP2kBuFmEdi33BUTOLTtk7fuP1BII5fsxFtt4tOO30O60eKA8l4RnlmCJIgq
 ovBAeSL+jqyGMsnls4HWb9X3f2u7Y1NKN14RXfNK6iVeRVS0InyhUtJtnXuhhSkNCa/u
 OibA+3oRBrjCm3UTUQhXjlOyFw7bl9MD8qZvSGZ54wQzd3RUzn60SmRHNY2nmtT+aVPZ
 hnt5kX810noiw+FTrvRDVluunBfCY9RIZKWjZ9tqi5sAZaGiPu1IPHe8uajMDyOle5qr
 SIUg==
X-Gm-Message-State: AB4q+uEBaAkh49rD+CxOTTf/FAo3eXXEInGwuRCwjaQA4ej/KDCJfiwo
 v9D8krSv9By6uKKYeofyhU4bzS+NdtWsJm3UX1Ijky/8NF9yRx5PTomd6BmVT9w+
X-Gm-Gg: AZFdTZfOTRH3ZQBafGX3pdeBJlO9tl2YaPGFlsPX0T1joyrke+QqWYa0YiJWb+QZn2j
 7hRF3/rWNF1HM7bxL+Ff24bY85T8P0k9yZzOfhtUx0yUDAm+IezrIcDDSBnYBx3uczR5/kUxEuQ
 uLbLq3FZ0oBhN2Wrm1QNt3iyM3E8gyIc0UxIHHGG+vgpdWb9NiB1A/TD00/HsEpSWjK6jBIO4/b
 r3rZL1Vh5oMBYfILOGPfU00liFfUQ256DNEml6ET1ka4PQTgXiFfqoULc4TyLcW+f85Ru8NU05S
 BDgm2NrhoYiP3mk3cckz245wsH6ZI0gjelB8UWPOrDHNQ1mfKcoGaMGs3h5X4L/+95oBMFrxj6K
 +tM335hgT+b3QwHGWziElzcu+Vxmp6vUfKLE8LM/KMAIDHZJLQmshl1ZKCjat2KgjAOPvXQmUC0
 5IwFAEC2YZdTELX6+IdBqdXhzi0UxYo6oKQkB4veSbSpxOeLOQgWb8hgTw9DUCwh0BM9pJns6lR
 +hX4u1kgchKyz/4FLGHZsw/iY0zg5TqwQLK2EVIrBE4Fj3R3ZNS85vWJl5yYMYZfUhlbNAf8asi
 WnG9qdJa/crAM87eRX6KVkBpm5J+vClO5nSZlJyQq1APybZUB/Wif/jTskrYIsAU+j0b
X-Received: by 2002:a17:90b:48c7:b0:3b9:47e8:159a with SMTP id
 98e67ed59e1d1-3bbbb48d814mr387121a91.20.1797900908877; 
 Mon, 21 Dec 2026 16:55:08 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:08 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 32/91] hw/riscv/server_platform_ref: fix UART baud rate
Date: Tue, 22 Dec 2026 10:50:23 +1000
Message-ID: <20261222005122.284896-33-alistair.francis@wdc.com>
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

From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

The riscv-server 1.0 spec requires an UART with 115200 baud, per rule
"HPER_020" described in [1].

At this moment we're doing two things: the FDT is being created using
the default UART base baud of 230400, and the device itself is being
created using a baud of 399193.  This odd value was inherited from the
RISC-V 'virt' machine when implementing the first interaction of the
riscv-server-ref board.  Linux doesn't seem to care: dmesg reports a
base baud of 230400, a value derived from what we're writing in the DT,
and the serial seems to work fine.

Straight everything up by setting the required base baud of 115200
everywhere applicable.  And for good measure let's also change the boot
test to be sure that userpace is reading the intended serial base baud.

[1] https://docs.riscv.org/reference/server-soc/v1.0/server_soc_requirements.html

Fixes: c2fa4320803b ("hw/riscv: server platform reference machine")
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261112121553.485439-4-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 hw/riscv/server_platform_ref.c              | 8 +++++---
 tests/functional/riscv64/test_server_ref.py | 3 +++
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/hw/riscv/server_platform_ref.c b/hw/riscv/server_platform_ref.c
index 5cb55a43a855..5fa3130a2588 100644
--- a/hw/riscv/server_platform_ref.c
+++ b/hw/riscv/server_platform_ref.c
@@ -68,6 +68,7 @@
 
 #define RVSERVER_PLATFORM_BUS_NUM_IRQS         8
 #define RVSERVER_IOMMU_HPM_COUNTERS            4
+#define RVSERVER_UART_BASE_BAUD                115200
 
 #define TYPE_RISCV_SERVER_REF_MACHINE MACHINE_TYPE_NAME("riscv-server-ref")
 OBJECT_DECLARE_SIMPLE_TYPE(RISCVServerRefMachineState, RISCV_SERVER_REF_MACHINE)
@@ -320,7 +321,7 @@ static void finalize_fdt(RISCVServerRefMachineState *s)
 
     riscv_create_fdt_uart(ms->fdt, &rvserver_ref_memmap[RVSERVER_UART0],
                           RVSERVER_UART0_IRQ, AIA_TYPE_APLIC_IMSIC,
-                          0,
+                          RVSERVER_UART_BASE_BAUD,
                           irq_mmio_phandle);
     name = riscv_fdt_get_uart_nodename(rvserver_ref_memmap[RVSERVER_UART0].base);
     qemu_fdt_setprop_string(ms->fdt, "/chosen", "stdout-path", name);
@@ -618,8 +619,9 @@ static void rvserver_ref_machine_init(MachineState *machine)
                                                     RVSERVER_PLATFORM_BUS_NUM_IRQS);
 
     serial_mm_init(system_memory, memmap[RVSERVER_UART0].base,
-        0, qdev_get_gpio_in(mmio_irqchip, RVSERVER_UART0_IRQ), 399193,
-        serial_hd(0), DEVICE_LITTLE_ENDIAN);
+                   0, qdev_get_gpio_in(mmio_irqchip, RVSERVER_UART0_IRQ),
+                   RVSERVER_UART_BASE_BAUD,
+                   serial_hd(0), DEVICE_LITTLE_ENDIAN);
 
     sysbus_create_simple("goldfish_rtc", memmap[RVSERVER_RTC].base,
         qdev_get_gpio_in(mmio_irqchip, RVSERVER_RTC_IRQ));
diff --git a/tests/functional/riscv64/test_server_ref.py b/tests/functional/riscv64/test_server_ref.py
index ad29094dbe3e..fa7225ccc1b3 100755
--- a/tests/functional/riscv64/test_server_ref.py
+++ b/tests/functional/riscv64/test_server_ref.py
@@ -71,6 +71,9 @@ def do_test_boot_linux_test(self, tpmstate_dir=None):
         wait_for_console_pattern(self, 'Linux version')
         wait_for_console_pattern(self, 'Machine model: RISC-V Server Platform')
 
+        # Check that we have the intended base baud for the serial
+        wait_for_console_pattern(self, 'base_baud = 115200')
+
         # Test e1000e network card functionality
         wait_for_console_pattern(self, 'e1000e')
         wait_for_console_pattern(self, 'Network Connection')
-- 
2.56.1


