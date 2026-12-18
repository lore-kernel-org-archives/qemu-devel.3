Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56D4606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmt+6hBM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYdH-0002me-6c; Fri, 18 Dec 2026 09:08:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeYdG-0002kp-4Y
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:08:26 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeYdE-0007wd-AJ
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:08:25 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C20C743FBE;
 Fri, 18 Dec 2026 14:08:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 148031F000DB;
 Fri, 18 Dec 2026 14:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602902;
 bh=ML27cpfdFZTco0TzTA50pkSyRyVNn4+hPYYDC33Wr2Q=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=nmt+6hBM+wrH8HkgZwpL1fWJlXj87Hi6GQuLMkoq8Xt4UqWPCyv+MmCD5ymPc9QFV
 EYm+Eunn2q/msgeCbfohJV8TSqDDrIp4Z9mChNbAnjOBr8RVT5UdmkjbtmIbb3TN6d
 Tmx8a+tQw3THJgyRUid5AvV/YyCB83v7/JAIefDc9Pjr4bnIDnNKZHeqDpj8pSpmYM
 4mAXrTGcOGHf9p8FJjW1/+qOpg5mz9/mk5lX2pN3cAsMf2DC6rd1uOHsjRHeJLcKmQ
 tg5sbboyeQ0iGhRYTk8Mg6Bcc4JBXdp8ohvfWTtOErSFS38Q0VTMynpvRF0Ihfe9jB
 S3bN+zXSRZ43w==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Mr Lalley <mr_lalley@yahoo.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Helge Deller <deller@gmx.de>,
 BALATON Zoltan <balaton@eik.bme.hu>, Keith Monahan <keith@techtravels.org>
Subject: [PULL v2 2/7] hw/hppa: Use realistic CPU MHz speed per machine
Date: Fri, 18 Dec 2026 15:08:10 +0100
Message-ID: <20261218140815.17593-3-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218140815.17593-1-deller@kernel.org>
References: <20261218140815.17593-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

Up until now we always "emulated" a 250 MHz CPU on each of the machines.  But
the real machines had various speeds, so adjust the virtual MHz of our emulated
machines to something more realistic.

Signed-off-by: Helge Deller <deller@gmx.de>
---
 hw/hppa/machine.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/hw/hppa/machine.c b/hw/hppa/machine.c
index f1817a1f1a..b4c2435af2 100644
--- a/hw/hppa/machine.c
+++ b/hw/hppa/machine.c
@@ -639,6 +639,7 @@ static void machine_HP_715_init(MachineState *machine)
     /* Create CPUs and RAM.  */
     translate = machine_HP_common_init_cpus(machine,
                     machine->smp.cpus <= 2 ? 0xfffbe000 : 0xfffa0000);
+    hpm->cpu_mhz = 64;
 
     if (hppa_is_pa20(&cpu[0]->env)) {
         error_report("The HP 715/64 workstation requires a 32-bit "
@@ -726,6 +727,7 @@ static void machine_HP_B160L_init(MachineState *machine)
 
     /* Create CPUs and RAM.  */
     translate = machine_HP_common_init_cpus(machine, 0xfffa0000);
+    hpm->cpu_mhz = 160;
 
     if (hppa_is_pa20(&cpu[0]->env)) {
         error_report("The HP B160L workstation requires a 32-bit "
@@ -819,11 +821,18 @@ static void machine_HP_C3700_init(MachineState *machine)
     MemoryRegion *addr_space = get_system_memory();
     TranslateFn *translate;
     MachineClass *mc = MACHINE_GET_CLASS(machine);
+    HppaMachineState *hpm = HPPA_COMMON_MACHINE(machine);
     bool is_C3700 = strcmp(mc->name, "C3700") == 0;
 
     /* Create CPUs and RAM.  */
     translate = machine_HP_common_init_cpus(machine, 0xfffa0000);
 
+    if (is_C3700) {
+        hpm->cpu_mhz = 750;
+    } else {
+        hpm->cpu_mhz = 1000;
+    }
+
     if (!hppa_is_pa20(&cpu[0]->env)) {
         error_report("The HP C3000 workstation requires a 64-bit CPU. "
                      "Use '-machine B160L' instead.");
-- 
2.54.0


