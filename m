Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28280606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbTix1fJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKJR-0008VX-Rg; Thu, 17 Dec 2026 17:51:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeIh3-0000da-41
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:07:23 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeIgn-0006p6-ER
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:07:09 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0A10260D5B;
 Thu, 17 Dec 2026 21:06:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AA4E1F000D9;
 Thu, 17 Dec 2026 21:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797541615;
 bh=ML27cpfdFZTco0TzTA50pkSyRyVNn4+hPYYDC33Wr2Q=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=DbTix1fJbceN0lp0WPHtahhokmUAmb+VLD2qn5J7QuDQTNOvdGcRzPggdsvrQzElm
 G8QGzjuop9TzpkDrb8ZChys4+tVEDk/O8IU5sZoY47e7zN4RLAuMo0u4/7y43ThrJT
 nLyvKgB3oeuoy7PEhnXM9S2J/RjTKDLhzeHhKjEAZbf/3EXnB70rgsYnRjopBwKJf5
 gXXF80klXHNOQF/ma5tnJ+QXn35oH/Pp1VXZMc6sQ1XJBy58bveeh7ZmbywXVIrg7X
 CZyZYfvU86TrmNxV9+ePZhCp1u94YBjCiSsuQsHBgUeGGVDEJPcWvoWhpUpMl/5b9p
 9UANtRx+/KW0w==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Keith Monahan <keith@techtravels.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Helge Deller <deller@gmx.de>,
 Richard Henderson <richard.henderson@linaro.org>,
 Mr Lalley <mr_lalley@yahoo.com>
Subject: [PULL 2/7] hw/hppa: Use realistic CPU MHz speed per machine
Date: Thu, 17 Dec 2026 22:06:43 +0100
Message-ID: <20261217210648.5270-3-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210648.5270-1-deller@kernel.org>
References: <20261217210648.5270-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -53
X-Spam_score: -5.4
X-Spam_bar: -----
X-Spam_report: (-5.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


