Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E7B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fr4b/m5p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9W-0004mN-0B; Mon, 21 Dec 2026 19:54:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo99-0004hM-1M
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:31 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo97-0000wC-3V
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:30 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8dfd7870927so173056b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900868; x=1798505668; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=clkaXfuHdQDu8F/jpY1qxOl8erBBxFzTU3oVu+kGR80=;
 b=Fr4b/m5pA4v6DFiZK4RsJvZLxTZsT7sOoNbuVeZo3BdJ5B0YKX0ieZZryI5wa8sZ9F
 xy7FKEC6tJK5zfHQVxvBhhqfFyrnWOfTa+j4k+9qKS2eKH1BPfqKp1SO0mR1ugPQeVgr
 bYXST1zXjoxW2IftGP7ZEVg5SAanzv8TFW5N5k8EO3f+cVBQqcNMNegwXHVv1kgjuMId
 Bk50zTiBOdBMe731KjEgC8rZngy7ZZ9m/M+db69esYBkYvksld9DKp0/JitTeVdMUbWz
 iQPUvP7DK7dhEO1HOu7369tu53u1oT2ni+E+H7+ZUF3HwnO/gfG1gwFkQ+NnDWztI43U
 XQSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900868; x=1798505668;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=clkaXfuHdQDu8F/jpY1qxOl8erBBxFzTU3oVu+kGR80=;
 b=D5oV4pCI3501buj3xz1DG15FdEnkvuKb7caARvi1bVTy8WVxXJtHWQwUtnVvrA6/Pb
 RatYusnLCatrISmBFP8PgXgBRv7ECI/8JBaXf5751nEcbWIR11kXFFG/pQDMTgnlbcw4
 EUjIAEVtjFXigwZ4BircLI/oytYkF0YXLHawMWvUVrhNXY70BjkOkAQnP5XKQenXNDD9
 d/zryNVaI6GLUVRRvf9W+Xo0gBQaRy4eUYiWbh0TdwDiBY6ikKEgcJDAZtZvPZStNyoU
 7Y3pfUOkJVzyrI7joVA8yjIBfkR7TxNs8pk0vpU5vMrp0NNcSr4PY3I37vPSEok3k6u0
 F2hw==
X-Gm-Message-State: AB4q+uEskI1mh35BXN0L/FosrWRqThU9nF30U3GXPnUPM/vj9y2CaotX
 mhyo7zE6XXiXeR9/oAYPi4RZKZmEn9h1ggcSB3WJmY7opjGSFSsKTssok83gir/Q
X-Gm-Gg: AZFdTZdHeu8NK6b0fTdWZVq3zdR6QjQwoznDMfT9mnH2ZMoSukD9Mc1eEeo3IHZWFv2
 /aj6RYhdaXRqmOLtVs0URO433fgoHM+eDAlPp7zU3I89c4iGSinFmzm7RhB344H/KpQTqkS+xxN
 lB99TOKD9rsDGzwvTUtYhsiN0Kgjx/besL3oPpdFXQ6q+FXEvuiEAdv2jh7aMZNfeJzqvUkBST7
 ePDvfJd0V68kTiDo/UTxMS72unjLeFZgVY+6iMudu8y2w5bGPbv4fhDo5Euo02MteeiwCqE0h4i
 LzfXXkfEiuSljqs1T1b7HqlfApfcNujlBpNqc25oBmu0I6PnNT/IWv1kk9T4sqWu2OW+kUUxlmq
 34Oa1e69l3pFZP2LpQfM7mSpSG5+f5dmhd1zHserpsTck6VOn3flEavD4pyv76MEVKucuYm+nlW
 Gra6opUCPNEETaUGYF4M3jlDft5Dd/RAmswLNh1PLvFXC/jTWdHCR0H42zpklYmjqx84IkEoKoJ
 loGUcPOk+RRbMOrFKHCBZfG0RWongHOniLL9rO/9+rrFqx81goUSJeO19cnPRgfkY20lxlm93+6
 aYM7PN2Ab/HYp+zCxk760kG2/pUa+3e75FW+aVZYcl8UPoIDF6YCovkih9MmbU+AHYRX
X-Received: by 2002:a05:6a00:94d6:b0:8b1:3137:d78b with SMTP id
 d2e1a72fcca58-8f274e22ff8mr341606b3a.48.1797900867585; 
 Mon, 21 Dec 2026 16:54:27 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:26 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Xuemei Liu <liu.xuemei1@zte.com.cn>,
 Wang Yechao <wang.yechao255@zte.com.cn>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Nutty Liu <nutty.liu@hotmail.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 18/91] target/riscv/kvm: create kvm_riscv_aia_access_reg
Date: Tue, 22 Dec 2026 10:50:09 +1000
Message-ID: <20261222005122.284896-19-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x435.google.com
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

From: Xuemei Liu <liu.xuemei1@zte.com.cn>

Create common function kvm_riscv_aia_access_reg to access APLIC
and IMSIC regs

Signed-off-by: Xuemei Liu <liu.xuemei1@zte.com.cn>
Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Message-ID: <20261026024048.630015-2-wang.yechao255@zte.com.cn>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/kvm/kvm_riscv.h | 1 +
 target/riscv/kvm/kvm-cpu.c   | 7 ++++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/target/riscv/kvm/kvm_riscv.h b/target/riscv/kvm/kvm_riscv.h
index 87e1a9fd0d6f..08981ca2a463 100644
--- a/target/riscv/kvm/kvm_riscv.h
+++ b/target/riscv/kvm/kvm_riscv.h
@@ -31,6 +31,7 @@ void kvm_riscv_reset_vcpu(RISCVCPU *cpu);
  * @level: %0 to clear the interrupt, non-zero to set it.
  */
 void kvm_riscv_set_irq(RISCVCPU *cpu, int irq, int level);
+void kvm_riscv_aia_access_reg(int group, uint64_t addr, void *val, bool write);
 void kvm_riscv_aia_create(const RISCVAIASocket *sockets,
                           uint32_t socket_count, uint64_t group_shift,
                           uint64_t aia_irq_num, uint64_t aia_msi_num,
diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
index a17c618bd532..5de996e7b152 100644
--- a/target/riscv/kvm/kvm-cpu.c
+++ b/target/riscv/kvm/kvm-cpu.c
@@ -60,6 +60,7 @@ void riscv_kvm_aplic_request(void *opaque, int irq, int level)
 
 static bool cap_has_mp_state;
 static bool mp_state_reset;
+static int aia_fd = -1;
 
 #define KVM_RISCV_REG_ID_U32(type, idx) (KVM_REG_RISCV | KVM_REG_SIZE_U32 | \
                                          type | idx)
@@ -2071,6 +2072,11 @@ void kvm_arch_accel_class_init(ObjectClass *oc)
                                     "auto");
 }
 
+void kvm_riscv_aia_access_reg(int group, uint64_t addr, void *val, bool write)
+{
+    kvm_device_access(aia_fd, group, addr, val, write, &error_abort);
+}
+
 void kvm_riscv_aia_create(const RISCVAIASocket *sockets,
                           uint32_t socket_count, uint64_t group_shift,
                           uint64_t aia_irq_num, uint64_t aia_msi_num,
@@ -2078,7 +2084,6 @@ void kvm_riscv_aia_create(const RISCVAIASocket *sockets,
                           uint64_t guest_num)
 {
     int ret, i;
-    int aia_fd = -1;
     uint64_t default_aia_mode;
     uint64_t max_hart_per_socket = 0;
     uint64_t socket, base_hart, hart_count, socket_imsic_base, imsic_addr;
-- 
2.56.1


