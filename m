Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54FB606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=opyQqHMX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeIdj-0007Bm-7O; Thu, 17 Dec 2026 16:03:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEKW-0006l8-2Y; Thu, 17 Dec 2026 11:27:51 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEK8-00088B-2x; Thu, 17 Dec 2026 11:27:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523015; bh=Wq+sgpVut+TLt/rfu8EaJ/bZ/ZHW25wmiWowZLy9G8o=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=opyQqHMXtGm+ShmIF9iQg2IzFThhUw/RdKPaGIuyx1emx2lPLMhuq8JgqDI3PWQnh
 wpq6pY6uOoEISHqoBgisiIvhPXBPdD0f81GJtXv9Atqa07hFDkWu6PzI0Tm3RO9MWK
 liFmWR1/JKlixNzjviRq3HH+FGMxvzH1HF9GIBuChzU88e+08ESmj5N2UPU/9bxi0g
 VtDWoo8p5nKR5mfeix1PChopQB3433Z0VDitz3VPcdeAO+ydbeGCxakbAhyjHhtsn9
 rM3fau3ATuIjjH72HAW6YFlAjSjYa38n8uCWWHqtHtU7VAVmVEnbm2dF7fxXqSuK6m
 4cwQcKYppDZXg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 194611F0AA5;
 Thu, 17 Dec 2026 18:56:55 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 170FB47BD4D;
 Thu, 17 Dec 2026 18:56:55 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 112DEF02B4; Thu, 17 Dec 2026 18:56:55 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, David Woodhouse <dwmw@amazon.co.uk>,
 Paul Durrant <paul@xen.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 18/56] i386/xen: Free Xen vCPU timers when a vCPU is
 destroyed
Date: Thu, 17 Dec 2026 18:55:12 +0300
Message-ID: <20261217155557.2570656-18-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Woodhouse <dwmw@amazon.co.uk>

kvm_xen_init_vcpu() allocates the per-vCPU timers with the CPUState as
callback opaque, and nothing freed them on vCPU destruction. So a guest
could arm the periodic timer for a vCPU (VCPUOP_set_periodic_timer
always reaches QEMU; the kernel doesn't handle it) and eject that vCPU
via ACPI hotplug, leaving the armed timer pointing at a freed X86CPU.

Free both timers in kvm_xen_destroy_vcpu(), called from
kvm_arch_destroy_vcpu(). That runs under the BQL, as do the timer
callbacks, so it cannot race an in-flight callback. It *can* race a
timer hypercall from another vCPU — hypercalls don't take the BQL,
which is why xen_timers_lock exists — so clear the pointers under that
lock and have the periodic timer paths return -ENOENT when the timer is
gone, as for a nonexistent vCPU. The singleshot ops act only on the
calling vCPU, so cannot race its destruction.

Also move the timer_del() in do_set_periodic_timer() inside the lock,
where it should have been all along.

Fixes: CVE-2026-123069
Fixes: b746a779264f ("i386/xen: handle PV timer hypercalls")
Reported-by: MyeonghunPak <https://gitlab.com/mhun512>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4098
Reviewed-by: Paul Durrant <paul@xen.org>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
(cherry picked from commit ae7b83833c50d2e6065c9c88a225e40ef8a9a483)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 6c852299718..bde93e833c8 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -2552,6 +2552,12 @@ int kvm_arch_destroy_vcpu(CPUState *cs)
     X86CPU *cpu = X86_CPU(cs);
     CPUX86State *env = &cpu->env;
 
+#ifdef CONFIG_XEN_EMU
+    if (cs->kvm_state->xen_version) {
+        kvm_xen_destroy_vcpu(cs);
+    }
+#endif
+
     g_free(env->xsave_buf);
 
     g_free(cpu->kvm_msr_buf);
diff --git a/target/i386/kvm/xen-emu.c b/target/i386/kvm/xen-emu.c
index 7337561b159..67d1379e024 100644
--- a/target/i386/kvm/xen-emu.c
+++ b/target/i386/kvm/xen-emu.c
@@ -276,6 +276,28 @@ int kvm_xen_init_vcpu(CPUState *cs)
     return 0;
 }
 
+void kvm_xen_destroy_vcpu(CPUState *cs)
+{
+    CPUX86State *env = &X86_CPU(cs)->env;
+
+    /*
+     * This runs on the vCPU's own thread with the BQL held, and the
+     * timer callbacks run from the main loop thread also with the BQL
+     * held, so freeing the timers cannot race against an in-flight
+     * callback. It *can* race against a Xen hypercall from another
+     * vCPU targeting this one (hypercalls are handled without the
+     * BQL), so clear the pointers under xen_timers_lock to let those
+     * paths observe the vCPU's demise.
+     */
+    QEMU_LOCK_GUARD(&env->xen_timers_lock);
+
+    timer_free(env->xen_singleshot_timer);
+    env->xen_singleshot_timer = NULL;
+
+    timer_free(env->xen_periodic_timer);
+    env->xen_periodic_timer = NULL;
+}
+
 uint32_t kvm_xen_get_caps(void)
 {
     return kvm_state->xen_caps;
@@ -1079,10 +1101,15 @@ static int do_set_periodic_timer(CPUState *target, uint64_t period_ns)
     CPUX86State *tenv = &X86_CPU(target)->env;
     int64_t qemu_now;
 
-    timer_del(tenv->xen_periodic_timer);
-
     qemu_mutex_lock(&tenv->xen_timers_lock);
 
+    if (!tenv->xen_periodic_timer) {
+        qemu_mutex_unlock(&tenv->xen_timers_lock);
+        return -ENOENT;
+    }
+
+    timer_del(tenv->xen_periodic_timer);
+
     qemu_now = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
     timer_mod_ns(tenv->xen_periodic_timer, qemu_now + period_ns);
     tenv->xen_periodic_timer_period = period_ns;
@@ -1120,6 +1147,11 @@ static int vcpuop_stop_periodic_timer(CPUState *target)
 
     qemu_mutex_lock(&tenv->xen_timers_lock);
 
+    if (!tenv->xen_periodic_timer) {
+        qemu_mutex_unlock(&tenv->xen_timers_lock);
+        return -ENOENT;
+    }
+
     timer_del(tenv->xen_periodic_timer);
     tenv->xen_periodic_timer_period = 0;
 
diff --git a/target/i386/kvm/xen-emu.h b/target/i386/kvm/xen-emu.h
index fe85e0b1958..467b9f088ae 100644
--- a/target/i386/kvm/xen-emu.h
+++ b/target/i386/kvm/xen-emu.h
@@ -25,6 +25,7 @@
 
 int kvm_xen_init(KVMState *s, uint32_t hypercall_msr);
 int kvm_xen_init_vcpu(CPUState *cs);
+void kvm_xen_destroy_vcpu(CPUState *cs);
 int kvm_xen_handle_exit(X86CPU *cpu, struct kvm_xen_exit *exit);
 int kvm_put_xen_state(CPUState *cs);
 int kvm_get_xen_state(CPUState *cs);
-- 
2.47.3


