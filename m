Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D47D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MU1VQac8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9K-0004il-0O; Mon, 21 Dec 2026 19:54:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8p-0004eq-U8
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:19 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8o-0000bz-08
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:11 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8dc85e3adb1so115962b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900849; x=1798505649; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PKtUjTLCa84sMRv1Lcr2XefzuQ98/RA9e9ocA9tRwe8=;
 b=MU1VQac8pWJdutqLDhZy/2kpBfjJNh3Vl1oAuHKP2wDsCIChpgqEKcl908asAtYNAD
 1zwrKwjR6GNoqbM76Q96/Y2fwAKRIhanRhTeVSZl2YMq/U6CFe4ZXNr5DRMePxmpZczC
 OJhJx+cy3+ryC1++gOTwwTSaRd+/rV9rj182iimCI34ZB6D63408Fjr0UY/9hvDnMQ11
 Ub5wb1IiraGjziW/MzlSLCsQeBUIaedjyev7lj3mtrDbzhQZl0Ty0fEbNUQxzAAa2fCT
 UNSj56XKh6h7OoV9kzeL/kLZyw9yu5cqNb12nqpFU7GkGecd1gQBE6MKUXVXsysIUWub
 LNqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900849; x=1798505649;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PKtUjTLCa84sMRv1Lcr2XefzuQ98/RA9e9ocA9tRwe8=;
 b=LyOPkJ6ZWX+5xQG6M/j7L622JCCTWNTHSbkdK/woJpzL2MCA8lz9PAtLazHSaSaQ3w
 O/DUMalY2Xmp3fJXnO6ZRKTF9b1tIF5DAJSkaCKDytg13eXFXKiCaL+K+hK/fKfbaVrF
 BeN18ODmKcVceQ/Z57flPKBSg0fmW5+iGv/Ya01JYfEtr9YrsXdwyTWW3GGwLYPXEiN7
 Lb2leNbQ1B36mYBnO4oIz84l+ShXTVbY5Wf1AlEe3ltz0aYsrHG4JUxZQW4/J6DZORvF
 TcIOgQ0yoZ82kIokrNKrhbiilWkp/RRfeDo25BRu8HuIAgZtKbOtqcZD/C2HE0q0C6HI
 zKAg==
X-Gm-Message-State: AB4q+uG6vysP3P6qucgWl+474G/OIYN76Gmv8556r5bjeeSxV+hntegb
 NC/ycZQgR6vW+lq9aOz32i3ny2h2Hr/nMmh3p4EtAC/2QIdAtrguhH+8dgqpOVaO
X-Gm-Gg: AZFdTZffZJhvWKSUrtcZ4ILutvHcxeBoZgI6WTBGmG6Dr+1MGcSo9cPZUcuSZYqMZWK
 cgb7eKi8dXGPmHwRnMMKvk96AxF8T36a50lBGPhJ+zOV4E7HFQHSpIf9BTAPIziucSvmOyj4qtW
 4HN8uSLqbiHOVtVd3f6ORyV2FrBdGNi3tD9bgBh0gJ+WqKN3UecN7Q1B52RJPDGw9g6d/RJAK6m
 T2Xtp4cfYp/ydzeUS+HP7U1oz2T0/qvHe/U8wO3HQK09GmqhUndMWkUef3SjMubXiSC8PIB6UKZ
 /mbG1ay7oEiIoYXq9rTS30ZqdbPeE/YxhbOe5BJUNQeMiyBacx6SW9yU7NQiovqoZsTqxhOvuW3
 JLz8K1cgz2QCBLxy/zf8kFmGToR2O5FSJXfcP/tetIY+UysWLRFL5p9eFFEEIHdubY6GEfON0qC
 77qzGyA+j6+jp5Po0VWyTQaxQFRIAT72i5ddZtLRBPwwkzbgDD7dPJtfWHNAhSPBtFI6CSl41kN
 4BkEoNVlEmv1EC9HEPhXz8CpGQevufyvfgA9ev+QrHZUjvIschA/i3Xj3ggiTDFtw4MmPhfzm9p
 bXLJ1fc7QAr9fovIJCRqdUB24a3QqdwAzFYsQZtNTLXbjtqw+E5QIvbvmrMs3f4SoSV6
X-Received: by 2002:a05:6a00:288c:b0:8f2:50bc:d284 with SMTP id
 d2e1a72fcca58-8f274dadf44mr296067b3a.52.1797900848728; 
 Mon, 21 Dec 2026 16:54:08 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:08 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Wang Yechao <wang.yechao255@zte.com.cn>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 12/91] target/riscv: Add SBI STA state to vmstate
Date: Tue, 22 Dec 2026 10:50:03 +1000
Message-ID: <20261222005122.284896-13-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

From: Wang Yechao <wang.yechao255@zte.com.cn>

Save and restore the KVM SBI state as a vmstate subsection, so that
a guest using SBI STA keeps working after live migration. Only the
STA shmem address (shmem_lo and shmem_hi) is saved for now; other
SBI state can be appended to kvm_sbi_state as it is added.

Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Message-ID: <20261022022535.437892-4-wang.yechao255@zte.com.cn>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/kvm/kvm_riscv.h |  1 +
 target/riscv/kvm/kvm-cpu.c   |  5 +++++
 target/riscv/machine.c       | 18 ++++++++++++++++++
 3 files changed, 24 insertions(+)

diff --git a/target/riscv/kvm/kvm_riscv.h b/target/riscv/kvm/kvm_riscv.h
index bad78e28f453..87e1a9fd0d6f 100644
--- a/target/riscv/kvm/kvm_riscv.h
+++ b/target/riscv/kvm/kvm_riscv.h
@@ -38,6 +38,7 @@ void kvm_riscv_aia_create(const RISCVAIASocket *sockets,
                           uint64_t guest_num);
 void riscv_kvm_aplic_request(void *opaque, int irq, int level);
 bool kvm_riscv_has_mp_state(void);
+bool kvm_riscv_has_sbi_sta_state(void);
 int kvm_riscv_check_timer_frequency(RISCVCPU *cpu);
 void riscv_kvm_cpu_finalize_features(RISCVCPU *cpu, Error **errp);
 uint64_t kvm_riscv_get_timebase_frequency(RISCVCPU *cpu);
diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
index 7c9c7f04f756..a17c618bd532 100644
--- a/target/riscv/kvm/kvm-cpu.c
+++ b/target/riscv/kvm/kvm-cpu.c
@@ -1017,6 +1017,11 @@ static int kvm_riscv_put_regs_vector(CPUState *cs)
     return ret;
 }
 
+bool kvm_riscv_has_sbi_sta_state(void)
+{
+     return kvm_sbi_sta.supported;
+}
+
 static int kvm_riscv_get_regs_sbi_sta(CPUState *cs)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
diff --git a/target/riscv/machine.c b/target/riscv/machine.c
index 0de06e958809..9fc699a4826f 100644
--- a/target/riscv/machine.c
+++ b/target/riscv/machine.c
@@ -318,6 +318,23 @@ static const VMStateDescription vmstate_kvm_mp_state = {
         VMSTATE_END_OF_LIST()
     }
 };
+
+static bool kvm_sbi_state_needed(void *opaque)
+{
+    return kvm_enabled() && kvm_riscv_has_sbi_sta_state();
+}
+
+static const VMStateDescription vmstate_kvm_sbi_state = {
+    .name = "cpu/kvm-sbi-state",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .needed = kvm_sbi_state_needed,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT64(env.kvm_sbi_sta.shmem_lo, RISCVCPU),
+        VMSTATE_UINT64(env.kvm_sbi_sta.shmem_hi, RISCVCPU),
+        VMSTATE_END_OF_LIST()
+    }
+};
 #endif
 
 static bool debug_needed(void *opaque)
@@ -645,6 +662,7 @@ const VMStateDescription vmstate_riscv_cpu = {
         &vmstate_kvm_timer_frequency,
         &vmstate_kvmtimer,
         &vmstate_kvm_mp_state,
+        &vmstate_kvm_sbi_state,
 #endif
         &vmstate_envcfg,
         &vmstate_debug,
-- 
2.56.1


