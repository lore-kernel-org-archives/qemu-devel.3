Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD203606A322
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RXUje3Um
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrAr-0000cB-93; Wed, 16 Dec 2026 10:44:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xdrAn-0000Fs-FH
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:44:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xdrAk-0000ID-Um
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:44:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797435846;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ShdiJD6J0aPgJBnijVXdlsjS49qdVhsFBIq4WheBlB8=;
 b=RXUje3UmlQrIU8hHmNVL6KIPj5B9QgZETdh2VNis5sJRz7CdB0LOuNVXWVOfLu2fIVmVm1
 H9rdfup8Rfujr5W+msfadWuEawEu3y88laCFJa3QxaQ8j0CDQgbZQtnx0FZUKUbiYfjWIh
 s0NcKEeVlEyGlRYOezeXwpowdoTKUjk=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-394-IRwj80pGNaeMeC02Lr9UYQ-1; Wed,
 16 Dec 2026 15:44:00 +0000
X-MC-Unique: IRwj80pGNaeMeC02Lr9UYQ-1
X-Mimecast-MFC-AGG-ID: IRwj80pGNaeMeC02Lr9UYQ_1797435839
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C121A1945CAA; Wed, 16 Dec 2026 15:43:59 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4BEF9195608B; Wed, 16 Dec 2026 15:43:58 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>,
 Yonggang Luo <luoyonggang@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH v3 35/49] include: remove QEMU_ARCH_nnn constants
Date: Wed, 16 Dec 2026 15:42:35 +0000
Message-ID: <20261216154249.1633998-36-berrange@redhat.com>
In-Reply-To: <20261216154249.1633998-1-berrange@redhat.com>
References: <20261216154249.1633998-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The QEMU_ARCH_nnn constants define bits that match one, or more,
of the SYS_EMU_TARGET_nnn enum constants.

The combining of multiple targets into one arch is confusing due
to overlapping naming. eg SYS_EMU_TARGET_ARM covers only 32-bit
ARM, but QEMU_ARCH_ARM covers both 32-bit and 64-bit ARM.

Eliminate all the constants are just provide a "QEMU_ARCH(name)"
macro that converts a single SYS_EMU_TARGET_nnn name into a bit.

For brevity in usage, QEMU_ARCH just takes the bare arch name
ie

     QEMU_ARCH(AARCH64)

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 hmp-commands-info.hx            | 16 +++++++-------
 hmp-commands.hx                 |  6 +++---
 include/qemu/base-arch-defs.h   | 37 +++------------------------------
 include/qemu/target-info.h      |  2 +-
 include/qom/object_interfaces.h |  2 +-
 monitor/monitor-hmp-internal.h  |  2 +-
 qemu-options.hx                 | 34 +++++++++++++++---------------
 system/qdev-monitor.c           | 29 +++++++++++++-------------
 8 files changed, 49 insertions(+), 79 deletions(-)

diff --git a/hmp-commands-info.hx b/hmp-commands-info.hx
index 2695ff04ffc..eb26c08431d 100644
--- a/hmp-commands-info.hx
+++ b/hmp-commands-info.hx
@@ -112,7 +112,7 @@ ERST
         .params     = "[apic-id]",
         .help       = "show local apic state (apic-id: local apic to read, default is which of current CPU)",
         .cmd        = hmp_info_local_apic,
-        .arch_bitmask = QEMU_ARCH_I386,
+        .arch_bitmask = QEMU_ARCH(I386) | QEMU_ARCH(X86_64),
     },
 
 SRST
@@ -192,8 +192,8 @@ ERST
         .params     = "",
         .help       = "show virtual to physical memory mappings",
         .cmd        = hmp_info_tlb,
-        .arch_bitmask = QEMU_ARCH_I386 | QEMU_ARCH_SH4 | QEMU_ARCH_SPARC \
-                        | QEMU_ARCH_PPC | QEMU_ARCH_XTENSA | QEMU_ARCH_M68K,
+        .arch_bitmask = QEMU_ARCH(I386) | QEMU_ARCH(X86_64) | QEMU_ARCH(SH4) | QEMU_ARCH(SH4EB) | QEMU_ARCH(SPARC) | QEMU_ARCH(SPARC64) \
+                        | QEMU_ARCH(PPC) | QEMU_ARCH(PPC64) | QEMU_ARCH(XTENSA) | QEMU_ARCH(XTENSAEB) | QEMU_ARCH(M68K),
     },
 
 SRST
@@ -207,7 +207,7 @@ ERST
         .params     = "",
         .help       = "show the active virtual memory mappings",
         .cmd        = hmp_info_mem,
-        .arch_bitmask = QEMU_ARCH_I386 | QEMU_ARCH_RISCV,
+        .arch_bitmask = QEMU_ARCH(I386) | QEMU_ARCH(X86_64) | QEMU_ARCH(RISCV32) | QEMU_ARCH(RISCV64),
     },
 
 SRST
@@ -712,7 +712,7 @@ ERST
         .params     = "address",
         .help       = "Display the value of a storage key",
         .cmd        = hmp_info_skeys,
-        .arch_bitmask = QEMU_ARCH_S390X,
+        .arch_bitmask = QEMU_ARCH(S390X),
     },
 
 SRST
@@ -726,7 +726,7 @@ ERST
         .params     = "address [count]",
         .help       = "Display the values of the CMMA storage attributes for a range of pages",
         .cmd        = hmp_info_cmma,
-        .arch_bitmask = QEMU_ARCH_S390X,
+        .arch_bitmask = QEMU_ARCH(S390X),
     },
 
 SRST
@@ -809,7 +809,7 @@ ERST
         .params     = "",
         .help       = "show SEV information",
         .cmd        = hmp_info_sev,
-        .arch_bitmask = QEMU_ARCH_I386,
+        .arch_bitmask = QEMU_ARCH(I386) | QEMU_ARCH(X86_64),
     },
 
 SRST
@@ -862,7 +862,7 @@ ERST
         .params     = "",
         .help       = "show intel SGX information",
         .cmd        = hmp_info_sgx,
-        .arch_bitmask = QEMU_ARCH_I386,
+        .arch_bitmask = QEMU_ARCH(I386) | QEMU_ARCH(X86_64),
     },
 
 SRST
diff --git a/hmp-commands.hx b/hmp-commands.hx
index f0b8d8914c9..eb0932c0c17 100644
--- a/hmp-commands.hx
+++ b/hmp-commands.hx
@@ -1149,7 +1149,7 @@ ERST
         .params     = "",
         .help       = "Save guest storage keys into file 'filename'.\n",
         .cmd        = hmp_dump_skeys,
-        .arch_bitmask = QEMU_ARCH_S390X,
+        .arch_bitmask = QEMU_ARCH(S390X),
     },
 
 SRST
@@ -1163,7 +1163,7 @@ ERST
         .params     = "mode",
         .help       = "Enables or disables migration mode\n",
         .cmd        = hmp_migrationmode,
-        .arch_bitmask = QEMU_ARCH_S390X,
+        .arch_bitmask = QEMU_ARCH(S390X),
     },
 
 SRST
@@ -1512,7 +1512,7 @@ ERST
         .params     = "[-b] cpu bank status mcgstatus addr misc",
         .help       = "inject a MCE on the given CPU [and broadcast to other CPUs with -b option]",
         .cmd        = hmp_mce,
-        .arch_bitmask = QEMU_ARCH_I386,
+        .arch_bitmask = QEMU_ARCH(I386) | QEMU_ARCH(X86_64),
     },
 
 SRST
diff --git a/include/qemu/base-arch-defs.h b/include/qemu/base-arch-defs.h
index f2e3bc54203..6faa6afd834 100644
--- a/include/qemu/base-arch-defs.h
+++ b/include/qemu/base-arch-defs.h
@@ -10,46 +10,15 @@
 #include "qapi/qapi-types-machine.h"
 
 #define QEMU_ARCH_BIT(target) (1ULL << (target))
-
-enum {
-    QEMU_ARCH_ALPHA =       QEMU_ARCH_BIT(SYS_EMU_TARGET_ALPHA),
-    QEMU_ARCH_ARM =         QEMU_ARCH_BIT(SYS_EMU_TARGET_ARM) |
-                            QEMU_ARCH_BIT(SYS_EMU_TARGET_AARCH64),
-    QEMU_ARCH_I386 =        QEMU_ARCH_BIT(SYS_EMU_TARGET_I386) |
-                            QEMU_ARCH_BIT(SYS_EMU_TARGET_X86_64),
-    QEMU_ARCH_M68K =        QEMU_ARCH_BIT(SYS_EMU_TARGET_M68K),
-    QEMU_ARCH_MICROBLAZE =  QEMU_ARCH_BIT(SYS_EMU_TARGET_MICROBLAZE),
-    QEMU_ARCH_MIPS =        QEMU_ARCH_BIT(SYS_EMU_TARGET_MIPS) |
-                            QEMU_ARCH_BIT(SYS_EMU_TARGET_MIPSEL) |
-                            QEMU_ARCH_BIT(SYS_EMU_TARGET_MIPS64) |
-                            QEMU_ARCH_BIT(SYS_EMU_TARGET_MIPS64EL),
-    QEMU_ARCH_PPC =         QEMU_ARCH_BIT(SYS_EMU_TARGET_PPC) |
-                            QEMU_ARCH_BIT(SYS_EMU_TARGET_PPC64),
-    QEMU_ARCH_S390X =       QEMU_ARCH_BIT(SYS_EMU_TARGET_S390X),
-    QEMU_ARCH_SH4 =         QEMU_ARCH_BIT(SYS_EMU_TARGET_SH4) |
-                            QEMU_ARCH_BIT(SYS_EMU_TARGET_SH4EB),
-    QEMU_ARCH_SPARC =       QEMU_ARCH_BIT(SYS_EMU_TARGET_SPARC) |
-                            QEMU_ARCH_BIT(SYS_EMU_TARGET_SPARC64),
-    QEMU_ARCH_XTENSA =      QEMU_ARCH_BIT(SYS_EMU_TARGET_XTENSA) |
-                            QEMU_ARCH_BIT(SYS_EMU_TARGET_XTENSAEB),
-    QEMU_ARCH_OR1K =        QEMU_ARCH_BIT(SYS_EMU_TARGET_OR1K),
-    QEMU_ARCH_TRICORE =     QEMU_ARCH_BIT(SYS_EMU_TARGET_TRICORE),
-    QEMU_ARCH_HPPA =        QEMU_ARCH_BIT(SYS_EMU_TARGET_HPPA),
-    QEMU_ARCH_RISCV =       QEMU_ARCH_BIT(SYS_EMU_TARGET_RISCV32) |
-                            QEMU_ARCH_BIT(SYS_EMU_TARGET_RISCV64),
-    QEMU_ARCH_RX =          QEMU_ARCH_BIT(SYS_EMU_TARGET_RX),
-    QEMU_ARCH_AVR =         QEMU_ARCH_BIT(SYS_EMU_TARGET_AVR),
-    QEMU_ARCH_HEXAGON =     QEMU_ARCH_BIT(SYS_EMU_TARGET_HEXAGON),
-    QEMU_ARCH_LOONGARCH =   QEMU_ARCH_BIT(SYS_EMU_TARGET_LOONGARCH64),
-    QEMU_ARCH_ALL =         QEMU_ARCH_BIT(SYS_EMU_TARGET__MAX) - 1,
-};
+#define QEMU_ARCH(name) QEMU_ARCH_BIT(SYS_EMU_TARGET_ ## name)
+#define QEMU_ARCH_ALL (QEMU_ARCH_BIT(SYS_EMU_TARGET__MAX) - 1)
 
 /* Keep target-specific masks within qemu_opt_set_number()'s int64_t range. */
 QEMU_BUILD_BUG_ON(SYS_EMU_TARGET__MAX > 63);
 
 /**
  * qemu_arch_available:
- * @arch_bitmask: bitmask of QEMU_ARCH_* constants
+ * @arch_bitmask: bitmask of QEMU_ARCH(...) constants
  *
  * Return whether the current target architecture is contained in @arch_bitmask
  */
diff --git a/include/qemu/target-info.h b/include/qemu/target-info.h
index 5673d10ebae..3943f92810b 100644
--- a/include/qemu/target-info.h
+++ b/include/qemu/target-info.h
@@ -137,7 +137,7 @@ bool target_riscv64(void);
 /**
  * target_mask_selected:
  *
- * Returns the QEMU_ARCH_* mask of the selected target. System mode
+ * Returns the QEMU_ARCH(...) mask of the selected target. System mode
  * returns QEMU_ARCH_ALL until a target is selected. User mode returns
  * that target's bit. Tools return 0.
  */
diff --git a/include/qom/object_interfaces.h b/include/qom/object_interfaces.h
index d888aca7bb9..3d539d963ff 100644
--- a/include/qom/object_interfaces.h
+++ b/include/qom/object_interfaces.h
@@ -204,7 +204,7 @@ struct TargetSpecificClass {
 
     /*
      * Leave as 0 to indicate no target specific creation restrictions,
-     * or set to a bitmask of QEMU_ARCH_nnn constants to limit what
+     * or set to a bitmask of QEMU_ARCH(...) values to limit what
      * targets it can be created under.
      */
     uint64_t targets;
diff --git a/monitor/monitor-hmp-internal.h b/monitor/monitor-hmp-internal.h
index b61d2717076..821d2470712 100644
--- a/monitor/monitor-hmp-internal.h
+++ b/monitor/monitor-hmp-internal.h
@@ -65,7 +65,7 @@ typedef struct HMPCommand {
     /* Keep non-pointer data at the end to minimize holes. */
 
     /**
-     * @arch_bitmask: bitmask of QEMU_ARCH_* constants
+     * @arch_bitmask: bitmask of QEMU_ARCH(...) values
      *     Allow to restrict the command for a particular set of
      *     target architectures.
      */
diff --git a/qemu-options.hx b/qemu-options.hx
index 5fe9d73eaa3..13ed791c494 100644
--- a/qemu-options.hx
+++ b/qemu-options.hx
@@ -2616,7 +2616,7 @@ ERST
 
 DEF("g", HAS_ARG, QEMU_OPTION_g ,
     "-g WxH[xDEPTH]  Set the initial graphical resolution and depth\n",
-    QEMU_ARCH_PPC | QEMU_ARCH_SPARC | QEMU_ARCH_M68K)
+    QEMU_ARCH(PPC) | QEMU_ARCH(PPC64) | QEMU_ARCH(SPARC) | QEMU_ARCH(SPARC64) | QEMU_ARCH(M68K))
 SRST
 ``-g`` *width*\ ``x``\ *height*\ ``[x``\ *depth*\ ``]``
     Set the initial graphical resolution and depth (PPC, SPARC only).
@@ -2812,13 +2812,13 @@ SRST
         control requests.
 ERST
 
-ARCHHEADING(, QEMU_ARCH_I386)
+ARCHHEADING(, QEMU_ARCH(I386) | QEMU_ARCH(X86_64))
 
-ARCHHEADING(i386 target only:, QEMU_ARCH_I386)
+ARCHHEADING(i386 target only:, QEMU_ARCH(I386) | QEMU_ARCH(X86_64))
 
 DEF("win2k-hack", 0, QEMU_OPTION_win2k_hack,
     "-win2k-hack     use it when installing Windows 2000 to avoid a disk full bug\n",
-    QEMU_ARCH_I386)
+    QEMU_ARCH(I386) | QEMU_ARCH(X86_64))
 SRST
 ``-win2k-hack``
     Use it when installing Windows 2000 to avoid a disk full bug. After
@@ -2829,7 +2829,7 @@ ERST
 
 DEF("no-fd-bootchk", 0, QEMU_OPTION_no_fd_bootchk,
     "-no-fd-bootchk  disable boot signature checking for floppy disks\n",
-    QEMU_ARCH_I386)
+    QEMU_ARCH(I386) | QEMU_ARCH(X86_64))
 SRST
 ``-no-fd-bootchk``
     Disable boot signature checking for floppy disks in BIOS. May be
@@ -2838,7 +2838,7 @@ ERST
 
 DEF("acpitable", HAS_ARG, QEMU_OPTION_acpitable,
     "-acpitable [sig=str][,rev=n][,oem_id=str][,oem_table_id=str][,oem_rev=n][,asl_compiler_id=str][,asl_compiler_rev=n][,{data|file}=file1[:file2]...]\n"
-    "                ACPI table description\n", QEMU_ARCH_I386)
+    "                ACPI table description\n", QEMU_ARCH(I386) | QEMU_ARCH(X86_64))
 SRST
 ``-acpitable [sig=str][,rev=n][,oem_id=str][,oem_table_id=str][,oem_rev=n] [,asl_compiler_id=str][,asl_compiler_rev=n][,data=file1[:file2]...]``
     Add ACPI table with specified header fields and context from
@@ -2880,7 +2880,7 @@ DEF("smbios", HAS_ARG, QEMU_OPTION_smbios,
     "                specify SMBIOS type 17 fields\n"
     "-smbios type=41[,designation=str][,kind=str][,instance=%d][,pcidev=str]\n"
     "                specify SMBIOS type 41 fields\n",
-    QEMU_ARCH_I386 | QEMU_ARCH_ARM | QEMU_ARCH_LOONGARCH | QEMU_ARCH_RISCV)
+    QEMU_ARCH(I386) | QEMU_ARCH(X86_64) | QEMU_ARCH(ARM) | QEMU_ARCH(AARCH64) | QEMU_ARCH(LOONGARCH64) | QEMU_ARCH(RISCV32) | QEMU_ARCH(RISCV64))
 SRST
 ``-smbios file=binary``
     Load SMBIOS entry from binary file.
@@ -5223,8 +5223,8 @@ ERST
 
 DEF("enable-kvm", 0, QEMU_OPTION_enable_kvm, \
     "-enable-kvm     enable KVM full virtualization support\n",
-    QEMU_ARCH_ARM | QEMU_ARCH_I386 | QEMU_ARCH_PPC |
-    QEMU_ARCH_RISCV | QEMU_ARCH_S390X)
+    QEMU_ARCH(ARM) | QEMU_ARCH(AARCH64) | QEMU_ARCH(I386) | QEMU_ARCH(X86_64) | QEMU_ARCH(PPC) | QEMU_ARCH(PPC64) |
+    QEMU_ARCH(RISCV32) | QEMU_ARCH(RISCV64) | QEMU_ARCH(S390X))
 SRST
 ``-enable-kvm``
     Enable KVM full virtualization support. This option is only
@@ -5233,16 +5233,16 @@ ERST
 
 DEF("xen-domid", HAS_ARG, QEMU_OPTION_xen_domid,
     "-xen-domid id   specify xen guest domain id\n",
-    QEMU_ARCH_ARM | QEMU_ARCH_I386)
+    QEMU_ARCH(ARM) | QEMU_ARCH(AARCH64) | QEMU_ARCH(I386) | QEMU_ARCH(X86_64))
 DEF("xen-attach", 0, QEMU_OPTION_xen_attach,
     "-xen-attach     attach to existing xen domain\n"
     "                libxl will use this when starting QEMU\n",
-    QEMU_ARCH_ARM | QEMU_ARCH_I386)
+    QEMU_ARCH(ARM) | QEMU_ARCH(AARCH64) | QEMU_ARCH(I386) | QEMU_ARCH(X86_64))
 DEF("xen-domid-restrict", 0, QEMU_OPTION_xen_domid_restrict,
     "-xen-domid-restrict     restrict set of available xen operations\n"
     "                        to specified domain id. (Does not affect\n"
     "                        xenpv machine type).\n",
-    QEMU_ARCH_ARM | QEMU_ARCH_I386)
+    QEMU_ARCH(ARM) | QEMU_ARCH(AARCH64) | QEMU_ARCH(I386) | QEMU_ARCH(X86_64))
 SRST
 ``-xen-domid id``
     Specify xen guest domain id (XEN only).
@@ -5532,7 +5532,7 @@ ERST
 DEF("prom-env", HAS_ARG, QEMU_OPTION_prom_env,
     "-prom-env variable=value\n"
     "                set OpenBIOS nvram variables\n",
-    QEMU_ARCH_PPC | QEMU_ARCH_SPARC)
+    QEMU_ARCH(PPC) | QEMU_ARCH(PPC64) | QEMU_ARCH(SPARC) | QEMU_ARCH(SPARC64))
 SRST
 ``-prom-env variable=value``
     Set OpenBIOS nvram variable to given value (PPC, SPARC only).
@@ -5550,8 +5550,8 @@ SRST
 ERST
 DEF("semihosting", 0, QEMU_OPTION_semihosting,
     "-semihosting    semihosting mode\n",
-    QEMU_ARCH_ARM | QEMU_ARCH_M68K | QEMU_ARCH_XTENSA |
-    QEMU_ARCH_MIPS | QEMU_ARCH_RISCV | QEMU_ARCH_HEXAGON)
+    QEMU_ARCH(ARM) | QEMU_ARCH(AARCH64) | QEMU_ARCH(M68K) | QEMU_ARCH(XTENSA) | QEMU_ARCH(XTENSAEB) |
+    QEMU_ARCH(MIPS) | QEMU_ARCH(MIPSEL) | QEMU_ARCH(MIPS64) | QEMU_ARCH(MIPS64EL) | QEMU_ARCH(RISCV32) | QEMU_ARCH(RISCV64) | QEMU_ARCH(HEXAGON))
 SRST
 ``-semihosting``
     Enable :ref:`Semihosting` mode (ARM, M68K, Xtensa, MIPS, RISC-V only).
@@ -5566,8 +5566,8 @@ ERST
 DEF("semihosting-config", HAS_ARG, QEMU_OPTION_semihosting_config,
     "-semihosting-config [enable=on|off][,target=native|gdb|auto][,chardev=id][,userspace=on|off][,arg=str[,...]]\n" \
     "                semihosting configuration\n",
-QEMU_ARCH_ARM | QEMU_ARCH_M68K | QEMU_ARCH_XTENSA |
-QEMU_ARCH_MIPS | QEMU_ARCH_RISCV | QEMU_ARCH_HEXAGON)
+QEMU_ARCH(ARM) | QEMU_ARCH(AARCH64) | QEMU_ARCH(M68K) | QEMU_ARCH(XTENSA) | QEMU_ARCH(XTENSAEB) |
+QEMU_ARCH(MIPS) | QEMU_ARCH(MIPSEL) | QEMU_ARCH(MIPS64) | QEMU_ARCH(MIPS64EL) | QEMU_ARCH(RISCV32) | QEMU_ARCH(RISCV64) | QEMU_ARCH(HEXAGON))
 SRST
 ``-semihosting-config [enable=on|off][,target=native|gdb|auto][,chardev=id][,userspace=on|off][,arg=str[,...]]``
     Enable and configure :ref:`Semihosting` (ARM, M68K, Xtensa, MIPS, RISC-V,
diff --git a/system/qdev-monitor.c b/system/qdev-monitor.c
index b3ca619f3c9..76ea1399fc9 100644
--- a/system/qdev-monitor.c
+++ b/system/qdev-monitor.c
@@ -58,20 +58,21 @@ typedef struct QDevAlias
 } QDevAlias;
 
 /* default virtio transport per architecture */
-#define QEMU_ARCH_VIRTIO_PCI (QEMU_ARCH_ALPHA | \
-                              QEMU_ARCH_ARM | \
-                              QEMU_ARCH_HPPA | \
-                              QEMU_ARCH_I386 | \
-                              QEMU_ARCH_LOONGARCH | \
-                              QEMU_ARCH_MIPS | \
-                              QEMU_ARCH_OR1K | \
-                              QEMU_ARCH_PPC | \
-                              QEMU_ARCH_RISCV | \
-                              QEMU_ARCH_SH4 | \
-                              QEMU_ARCH_SPARC | \
-                              QEMU_ARCH_XTENSA)
-#define QEMU_ARCH_VIRTIO_CCW (QEMU_ARCH_S390X)
-#define QEMU_ARCH_VIRTIO_MMIO (QEMU_ARCH_M68K | QEMU_ARCH_HEXAGON)
+#define QEMU_ARCH_VIRTIO_PCI (QEMU_ARCH(ALPHA) | \
+                              QEMU_ARCH(ARM) | QEMU_ARCH(AARCH64) | \
+                              QEMU_ARCH(HPPA) | \
+                              QEMU_ARCH(I386) | QEMU_ARCH(X86_64) | \
+                              QEMU_ARCH(LOONGARCH64) | \
+                              QEMU_ARCH(MIPS) | QEMU_ARCH(MIPSEL) | \
+                              QEMU_ARCH(MIPS64) | QEMU_ARCH(MIPS64EL) | \
+                              QEMU_ARCH(OR1K) | \
+                              QEMU_ARCH(PPC) | QEMU_ARCH(PPC64) | \
+                              QEMU_ARCH(RISCV32) | QEMU_ARCH(RISCV64) | \
+                              QEMU_ARCH(SH4) | QEMU_ARCH(SH4EB) | \
+                              QEMU_ARCH(SPARC) | QEMU_ARCH(SPARC64) | \
+                              QEMU_ARCH(XTENSA) | QEMU_ARCH(XTENSAEB))
+#define QEMU_ARCH_VIRTIO_CCW (QEMU_ARCH(S390X))
+#define QEMU_ARCH_VIRTIO_MMIO (QEMU_ARCH(M68K) | QEMU_ARCH(HEXAGON))
 
 /* Please keep this table sorted by typename. */
 static const QDevAlias qdev_alias_table[] = {
-- 
2.56.1


