Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E333C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ent0SAbg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9L-0004j0-LA; Mon, 21 Dec 2026 19:54:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8m-0004eZ-K3
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:15 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8i-0008W5-Cd
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:06 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8e1cd45e26dso183733b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900842; x=1798505642; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MPyCy30Od3CKcK6rysEpB4+TdkN4vvH7FA+lCqYe/sw=;
 b=Ent0SAbgRyJIgC4oPfreP/AeQ0b4WgGKxl/3AO6czyIo/Z1OSTGAgwKiuX07yK4CVh
 hgzojvUoyRhPVaPblvyVsG355l4KA26DYKLZI1qysMCk7zKb1bH/T7YXLObYNv9So3Nd
 pQltXeasqdWNDJusOqZiXY0vOEL/1aoRTma0rVg4XlirO0rLOkwfx0WNX0ZfRfDV9GN7
 vGkqIf2C9YDjiWFjm9SpmUEaslMr9EGIvFZ0mbooY65rzZDr7rMKD3F+L77gI6odeLmh
 u666n5if4tmRoeq63gpvs9ac1CPIovl4otNEqIB9Giy5xBFVDhRoErQcXa8lIVWD0gR8
 3byg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900842; x=1798505642;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MPyCy30Od3CKcK6rysEpB4+TdkN4vvH7FA+lCqYe/sw=;
 b=V72oSNDEicj1vt0H0UMI+/k5EKd2ygZ+kAmCym9GA/LGW0HwUSv0zimWaF2RYbkJN9
 1q7ovrxq3iRgEoCfAyHEBhGXw8pBALrrsEkM5oV+mtTIFlHdLHLc409r2LGRs0R/oZ2J
 amDPMR6OdMmVUYfEcfFBovvlT6VwBOW0AVP5zbnUrvsfCs+YR+Te/C8I2S2FuQpi6Wzf
 Gv2LOPchPN0hWriRvoORg+WUrMTgpU5DBVDpyNH97SmCNJCcenTXP3IvQ1sgAJk13qpD
 6gEmbeP52cjKIapfofWH8Rsz7T5AQeBPhJI5eBRWOLIU4yRUKZQ8P69lpvJiOqRPUFTa
 pjwA==
X-Gm-Message-State: AB4q+uGr7Ove6gqbXIXDQQ30dX0zrjtuHD4aAlR8g5vMWR0O+i1U9gDN
 P8uvBR+7kUV47/n7l62+tRQh3RL/XO4T8pcy+FbFrpgW0y2a968B5hg+eLJ9TcTY
X-Gm-Gg: AZFdTZe9KGLW+TR4fkX5eN57693A8kdx+e+ms7IwTQdK4LUHTJ+WpGXxIQ7AJphZk9Y
 ujTs+QSLvaqrDOMZunCZcH6KLGZT2hG0HdUSVDlYF19SMjc77vGvTNLLZlRLm//6ncAldece5Pf
 NEK/wD6pP1QhEDV63jBuHAI+Rqixu6KdIHM4Azw4QJvE2DZi5pY5QTMInkMeknLS3OIK3GUFryY
 DVhsD8LANq0eQNr2KbV6AyKtBLzjIi4kyFbeGGdqZsGE9dJQD+iyb+0R3Bw8xXtKo54SLmdZ1Sc
 1Yy8pusg/1BgTuZU2T4gG/sO6an9Wui4hfTH8UDveG6T7umLrDlCNiRNiUWhYmzICehYhZgauV3
 G7J2W+TfmmwJV58WHchMEZiQUbPrktyP0dNgUWXlWI1EVEsEEdQSZKbm42rRKWHWFPDJTT1IINg
 pzLGCYHV7YmyiT6YgKjjfddwiGYdbpvYJpOKd/JGPtc+lD0wd1nUIwSCK+RM5K2kzITu5tYUTfN
 uFn7FUsUnuOmUEQ/oFy2IdW8kCFQnLd09++idDJ/sWfDpvDyEroKJ1gAqyLlAmgZGGwI5Wg/UvK
 wAHbG78WsrIycM6lk+ME5FQxs1Gn5m+oYSUs2gBEJP1Hg1VgGV0fIv7Cfmc0NtrVzDC9
X-Received: by 2002:a05:6a00:3d55:b0:878:34d7:697b with SMTP id
 d2e1a72fcca58-8f274d92650mr301642b3a.41.1797900842316; 
 Mon, 21 Dec 2026 16:54:02 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.53.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:01 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Wang Yechao <wang.yechao255@zte.com.cn>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 10/91] target/riscv/kvm: Detect SBI STA extension support
Date: Tue, 22 Dec 2026 10:50:01 +1000
Message-ID: <20261222005122.284896-11-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x429.google.com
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

From: Wang Yechao <wang.yechao255@zte.com.cn>

Probe for the SBI STA extension by searching for a one-reg id built
from KVM_REG_RISCV_SBI_EXT and KVM_RISCV_SBI_EXT_STA in the register
list returned by KVM, following the existing SBI DBCN pattern, and
record the result in kvm_sbi_sta.supported.

This patch only adds capability detection; nothing consumes
kvm_sbi_sta.supported yet. The register synchronization that uses it
is added by a subsequent patch.

Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Message-ID: <20261022022535.437892-2-wang.yechao255@zte.com.cn>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/kvm/kvm-cpu.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
index b3291bb2ae0f..01642c6b49ce 100644
--- a/target/riscv/kvm/kvm-cpu.c
+++ b/target/riscv/kvm/kvm-cpu.c
@@ -475,6 +475,12 @@ static KVMCPUConfig kvm_sbi_dbcn = {
                   KVM_REG_RISCV_SBI_EXT | KVM_RISCV_SBI_EXT_DBCN
 };
 
+static KVMCPUConfig kvm_sbi_sta = {
+    .name = "sbi_sta",
+    .kvm_reg_id = KVM_REG_RISCV | KVM_REG_SIZE_U64 |
+                  KVM_REG_RISCV_SBI_EXT | KVM_RISCV_SBI_EXT_STA
+};
+
 static void kvm_riscv_update_cpu_cfg_isa_ext(RISCVCPU *cpu, CPUState *cs)
 {
     uint64_t id, reg;
@@ -1235,6 +1241,19 @@ static void kvm_riscv_check_sbi_dbcn_support(RISCVCPU *cpu,
     }
 }
 
+static void kvm_riscv_check_sbi_sta_support(RISCVCPU *cpu,
+                                            struct kvm_reg_list *reglist)
+{
+    struct kvm_reg_list *reg_search;
+
+    reg_search = bsearch(&kvm_sbi_sta.kvm_reg_id, reglist->reg, reglist->n,
+                         sizeof(uint64_t), uint64_cmp);
+
+    if (reg_search) {
+        kvm_sbi_sta.supported = true;
+    }
+}
+
 static void kvm_riscv_read_vlenb(RISCVCPU *cpu, KVMScratchCPU *kvmcpu,
                                  struct kvm_reg_list *reglist)
 {
@@ -1367,6 +1386,7 @@ static void kvm_riscv_init_cfg(RISCVCPU *cpu, KVMScratchCPU *kvmcpu)
     }
 
     kvm_riscv_check_sbi_dbcn_support(cpu, reglist);
+    kvm_riscv_check_sbi_sta_support(cpu, reglist);
     kvm_riscv_read_csr_cfg(reglist);
 }
 
-- 
2.56.1


