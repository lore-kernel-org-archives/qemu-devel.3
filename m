Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B143606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJMfmKLK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKIy-0004UY-II; Thu, 17 Dec 2026 17:50:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeIgt-0000ci-Ep
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:07:23 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeIgh-0006a6-Er
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:06:58 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CBE2D45553;
 Thu, 17 Dec 2026 21:06:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB94B1F000D9;
 Thu, 17 Dec 2026 21:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797541613;
 bh=fqbZdQHmBpefJg84nCrHFQ6P9TnUDXLh0mzNvitKe5k=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=UJMfmKLKPhVvvsRqAjzVPXG2QqiV+6uqy6/ZiWYT3tAkEePmLZGdy9Ixqyv+EldVL
 xZu5W68+f673MJiA8BaCA3MD1P5VYmbgyGLkrUS908Ti9R9w2oKAH/emcloXDLoZ4z
 fxHDGdSujEoM46qVfoZjBt6pJewQV9jtvri4r3O1vmQvmQJw+BBEJgkcRbe/KIGdjt
 w/T9tRNtswg8EUoowWz8Jt8hWO8S79vnb4oKaD5eQgu8/uS3URiXMFFatXcsrkjLrR
 fhRG6xeKiE11ni9rJfuM9uEBCIw5o+OP06KVljRJZHbqNKCoYklgpEvmgsMo9J3eVf
 AdjEKvrlKi+bg==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Keith Monahan <keith@techtravels.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Helge Deller <deller@gmx.de>,
 Richard Henderson <richard.henderson@linaro.org>,
 Mr Lalley <mr_lalley@yahoo.com>,
 "Claude Opus 5.5 (1M context)" <noreply@anthropic.com>
Subject: [PULL 1/7] hw/hppa: Add machine property cpu-mhz for the interval
 timer rate
Date: Thu, 17 Dec 2026 22:06:42 +0100
Message-ID: <20261217210648.5270-2-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217210648.5270-1-deller@kernel.org>
References: <20261217210648.5270-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=sea.source.kernel.org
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

From: Mr Lalley <mr_lalley@yahoo.com>

The interval timer (CR16) of the emulated CPUs runs at a fixed 250 MHz,
and the SeaBIOS-hppa firmware reports the same fixed rate to the OS
(PDC_TOD calibration, PAGE0 mem_10msec, PAT cpu_speed).

Add a machine property "cpu-mhz" (1..4000, default 250) which sets the
rate of CR16 and of the interval timer comparator, and publish it to
the firmware as the 4-byte fw_cfg file /etc/hppa/cpu-mhz, so that the
firmware can report the matching rate.  Firmware which does not know
the file keeps reporting 250 MHz, which is still right at the default.

At the default of 250 MHz the timer computations give exactly the same
values as before.

Signed-off-by: Mr Lalley <mr_lalley@yahoo.com>
Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 hw/hppa/machine.c        | 51 ++++++++++++++++++++++++++++++++++++++++
 target/hppa/cpu.h        |  2 ++
 target/hppa/op_helper.c  | 10 ++++----
 target/hppa/sys_helper.c | 29 ++++++++++++++++-------
 4 files changed, 80 insertions(+), 12 deletions(-)

diff --git a/hw/hppa/machine.c b/hw/hppa/machine.c
index 99380045e2..f1817a1f1a 100644
--- a/hw/hppa/machine.c
+++ b/hw/hppa/machine.c
@@ -35,6 +35,7 @@
 #include "hppa_hardware.h"
 #include "qemu/units.h"
 #include "qapi/error.h"
+#include "qapi/visitor.h"
 #include "net/net.h"
 #include "qemu/log.h"
 
@@ -46,6 +47,7 @@ struct HppaMachineState {
 
     DeviceState *lasi_dev;
     uint64_t memsplit_addr;
+    uint32_t cpu_mhz;
 };
 
 #define MIN_SEABIOS_HPPA_VERSION 26 /* require at least this fw version */
@@ -206,6 +208,7 @@ static FWCfgState *create_fw_cfg(MachineState *ms, PCIBus *pci_bus,
 {
     FWCfgState *fw_cfg;
     uint64_t val;
+    uint32_t val32;
     const char qemu_version[] = QEMU_VERSION;
     MachineClass *mc = MACHINE_GET_CLASS(ms);
     int btlb_entries = HPPA_BTLB_ENTRIES(&cpu[0]->env);
@@ -237,6 +240,10 @@ static FWCfgState *create_fw_cfg(MachineState *ms, PCIBus *pci_bus,
     fw_cfg_add_file(fw_cfg, "/etc/hppa/memsplit-addr",
                     g_memdup2(&val, sizeof(val)), sizeof(val));
 
+    val32 = cpu_to_le32(hpm->cpu_mhz);
+    fw_cfg_add_file(fw_cfg, "/etc/hppa/cpu-mhz",
+                    g_memdup2(&val32, sizeof(val32)), sizeof(val32));
+
     val = cpu_to_le64(soft_power_reg);
     fw_cfg_add_file(fw_cfg, "/etc/hppa/power-button-addr",
                     g_memdup2(&val, sizeof(val)), sizeof(val));
@@ -302,6 +309,7 @@ static TranslateFn *machine_HP_common_init_cpus(MachineState *machine,
         cpu[i] = HPPA_CPU(cpu_create(machine->cpu_type));
         cpu[i]->env.cpu_hpa = initial_cpu_hpa + i * 0x1000;
     }
+    hppa_set_interval_timer_mhz(HPPA_COMMON_MACHINE(machine)->cpu_mhz);
 
     /* Initialize memory */
     if (hppa_is_pa20(&cpu[0]->env)) {
@@ -957,6 +965,40 @@ static void hppa_nmi(NMIState *ns)
     }
 }
 
+static void hppa_machine_get_cpu_mhz(Object *obj, Visitor *v,
+                                     const char *name, void *opaque,
+                                     Error **errp)
+{
+    HppaMachineState *hpm = HPPA_COMMON_MACHINE(obj);
+
+    visit_type_uint32(v, name, &hpm->cpu_mhz, errp);
+}
+
+static void hppa_machine_set_cpu_mhz(Object *obj, Visitor *v,
+                                     const char *name, void *opaque,
+                                     Error **errp)
+{
+    HppaMachineState *hpm = HPPA_COMMON_MACHINE(obj);
+    uint32_t value;
+
+    if (!visit_type_uint32(v, name, &value, errp)) {
+        return;
+    }
+    /* the firmware computes the rate in Hz with 32-bit arithmetic */
+    if (value < 1 || value > 4000) {
+        error_setg(errp, "cpu-mhz must be between 1 and 4000");
+        return;
+    }
+    hpm->cpu_mhz = value;
+}
+
+static void hppa_machine_common_instance_init(Object *obj)
+{
+    HppaMachineState *hpm = HPPA_COMMON_MACHINE(obj);
+
+    hpm->cpu_mhz = CPU_CLOCK_MHZ;
+}
+
 static void hppa_machine_common_class_init(ObjectClass *oc, const void *data)
 {
     MachineClass *mc = MACHINE_CLASS(oc);
@@ -971,6 +1013,14 @@ static void hppa_machine_common_class_init(ObjectClass *oc, const void *data)
     mc->default_nic = "tulip";
 
     nc->raise_nmi = hppa_nmi;
+
+    object_class_property_add(oc, "cpu-mhz", "uint32",
+                              &uint32_type_info,
+                              hppa_machine_get_cpu_mhz,
+                              hppa_machine_set_cpu_mhz, NULL, NULL);
+    object_class_property_set_description(oc, "cpu-mhz",
+        "Rate of the CPU interval timer (CR16) in MHz, reported to the "
+        "firmware (default 250)");
 }
 
 static void HP_B160L_machine_init_class_init(ObjectClass *oc, const void *data)
@@ -1060,6 +1110,7 @@ static const TypeInfo hppa_machine_types[] = {
         .name           = TYPE_HPPA_COMMON_MACHINE,
         .parent         = TYPE_MACHINE,
         .instance_size  = sizeof(HppaMachineState),
+        .instance_init  = hppa_machine_common_instance_init,
         .class_init     = hppa_machine_common_class_init,
         .abstract       = true,
         .interfaces = (const InterfaceInfo[]) {
diff --git a/target/hppa/cpu.h b/target/hppa/cpu.h
index 842964074a..59f6f010f6 100644
--- a/target/hppa/cpu.h
+++ b/target/hppa/cpu.h
@@ -412,6 +412,8 @@ void hppa_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr,
 extern const MemoryRegionOps hppa_io_eir_ops;
 extern const VMStateDescription vmstate_hppa_cpu;
 void hppa_cpu_alarm_timer(void *);
+void hppa_set_interval_timer_mhz(uint32_t mhz);
+uint64_t hppa_read_interval_timer(void);
 #endif
 G_NORETURN void hppa_dynamic_excp(CPUHPPAState *env, int excp, uintptr_t ra);
 
diff --git a/target/hppa/op_helper.c b/target/hppa/op_helper.c
index ec7f2a48e4..500ee327b3 100644
--- a/target/hppa/op_helper.c
+++ b/target/hppa/op_helper.c
@@ -354,10 +354,12 @@ target_ulong HELPER(read_interval_timer)(void)
        Just pass through the host cpu clock ticks.  */
     return cpu_get_host_ticks();
 #else
-    /* In system mode we have access to a decent high-resolution clock.
-       In order to make OS-level time accounting work with the cr16,
-       present it with a well-timed clock fixed at 250MHz.  */
-    return qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL) >> 2;
+    /*
+     * In system mode we have access to a decent high-resolution clock.
+     * In order to make OS-level time accounting work with the cr16,
+     * present it with a well-timed clock, by default at 250MHz.
+     */
+    return hppa_read_interval_timer();
 #endif
 }
 
diff --git a/target/hppa/sys_helper.c b/target/hppa/sys_helper.c
index 4a8bbf3259..727e867362 100644
--- a/target/hppa/sys_helper.c
+++ b/target/hppa/sys_helper.c
@@ -26,22 +26,35 @@
 #include "system/system.h"
 #include "chardev/char-fe.h"
 
+/* Rate of the interval timer (CR16) in MHz, may be changed by the board. */
+static uint32_t interval_timer_mhz = 250;
+
+void hppa_set_interval_timer_mhz(uint32_t mhz)
+{
+    assert(mhz > 0);
+    interval_timer_mhz = mhz;
+}
+
+uint64_t hppa_read_interval_timer(void)
+{
+    return muldiv64(qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL),
+                    interval_timer_mhz, 1000);
+}
+
 void HELPER(write_interval_timer)(CPUHPPAState *env, target_ulong val)
 {
     HPPACPU *cpu = env_archcpu(env);
     uint64_t current = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
+    uint64_t ticks = muldiv64(current, interval_timer_mhz, 1000);
     uint64_t timeout;
 
-    /*
-     * Even in 64-bit mode, the comparator is always 32-bit.  But the
-     * value we expose to the guest is 1/4 of the speed of the clock,
-     * so moosh in 34 bits.
-     */
-    timeout = deposit64(current, 0, 34, (uint64_t)val << 2);
+    /* Even in 64-bit mode, the comparator is always 32-bit.  */
+    ticks = deposit64(ticks, 0, 32, val);
+    timeout = muldiv64(ticks, 1000, interval_timer_mhz);
 
-    /* If the mooshing puts the clock in the past, advance to next round.  */
+    /* If this puts the timer in the past, advance to next round.  */
     if (timeout < current + 1000) {
-        timeout += 1ULL << 34;
+        timeout = muldiv64(ticks + (1ULL << 32), 1000, interval_timer_mhz);
     }
 
     cpu->env.cr[CR_IT] = timeout;
-- 
2.54.0


