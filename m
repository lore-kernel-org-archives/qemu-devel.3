Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95AA606A681
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HL0WdSXI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc172-0005Mf-Cu; Fri, 11 Dec 2026 08:56:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daviolimen2007@gmail.com>)
 id 1xbsqC-0002JR-Jv
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 00:06:46 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daviolimen2007@gmail.com>)
 id 1xbsqA-0002GJ-JZ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 00:06:44 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-33fb4680717so1054026eec.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 21:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796965597; x=1797570397; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MaNAAi2/bMfd5rE7o4Sj3DAft6wvkHXa/VvHm+hPXo4=;
 b=HL0WdSXIe5ZQO562zltvnjJ3i7oK0bmYDHe6P/UwnlVBGiiZFrFr2UB4rIV083lMfe
 08xE+5PiQWvEb0IC519u3anIMFv5LMlxWZQ591bK2Hcr7ei/geJQbdS6FsPjl+HYPdIq
 ak1S4Evb8+VwS6r/IZYf+6h4pNmS4qVlSptM/iS4phBNZTte7ko5e7PwwnPrxqz6SJBH
 FnJdiCgRPgptfDhaF3PVMPYDfXgqUw+lwc6g1Om8KOYvyjxQX9AH0WpVPGfOH4OV6lKt
 PRCm7T1x12kheLjyKY9WLqWSPot3JA9BXTdMovV91+IRanTYvI7MhtGOGs/e0ZNkTeDq
 C3ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796965597; x=1797570397;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MaNAAi2/bMfd5rE7o4Sj3DAft6wvkHXa/VvHm+hPXo4=;
 b=eraAHj+ARvgmgKZccET+xdTau9GiMH0lyRdDPjCLY+wZteLfwkGIcbio0mzQqOA7Nr
 48b8mpIVrmvkJUyEf120uWZDB9zmACfiZXLNfADP0sXu5n8KZ22diEBxfjftixWtRIXK
 HLQIKq4P28ri6pSQcdP3ICTbZV3d/GeS4YnKzDHxRS8qz1jGfJEo2+CbO0eB4EsaRdA9
 y8H/cEFNuyiiyweLnJ0yIqatDmDDFBOPEzj+yc/b4jjfaxyUIVMvBWsYmhP3uu0UeYhO
 IMlG9vvs0EPclpvClFr5jQAy3uuxMehT/QpvLKajI0cEWpnjyIFUKiJkC0rrYqgYTToL
 mLLg==
X-Gm-Message-State: AB4q+uHDUFQfxns4cmxGoVrpsiKNbvas5C/uGQlYNwD33r6js+u7BFv5
 6JAFXA5sry6+izzprq4bAhmu5IdqZ2cXsp4OJejcjFUP5P4zOeH3x1h5GRFJBLqE4skOog==
X-Gm-Gg: AZFdTZebwJSoIrGvO1+1bpRVULihFx1XdgurtFZCFgjGhZXwIPg3wJBeKSJ/MZmbKKV
 KaQPnPES5xPkIhcop1fsrzmsrgpX7rtPCls3LhxQPFZmDF4cfHbJ+WW7to01/IRK6FsM8PFHyI8
 6nf2mt9+hpBS3zlx9++QxHWUlT9jxD5pmMtNbS6xjW4eE1tCebSrTh8/EUGO3rQoVTkNouzZhSY
 PcWB/8JYfTX+nYAZv9PBuruXTfiLIZf3ivBQGEMmS8auJM2LxMOhoyi9TXL0+gRvuWG3vK2sXZM
 nFI66kxbqA+wq3VuHSLWXwZfIcAmoiwA3+XtKthxgnLewrxlQKxHZAbgv+D7heeAxj6ej8/wPdl
 c5aegO568pAKGTjS08goT5xLSJqdH+Mu5kgxKB/H3Q/5MpjtxkesrI3Cfko6GAH/ipMPM24rZmp
 KQksSpF5gGEkCDTAkc9BOBq/s+kEiTZixTqZJsnggrbi2fHIdLUe6vfx2hoUyTe6TZjqHhJIHt0
 kTy4VI+eplO/SVwFkzMAfKsol72B3ayki4RJotosu6pn6RmkVjp24SATFfspXTfoFLtVYYrUWnS
 UcAXOPuOjISZxs+lBDJK
X-Received: by 2002:a05:7300:7b96:b0:386:e4ce:7524 with SMTP id
 5a478bee46e88-389e366deefmr1668012eec.36.1796965596957; 
 Thu, 10 Dec 2026 21:06:36 -0800 (PST)
Received: from laptop.lan ([2804:214:8017:4d00:6ab3:9e42:13d9:52f4])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e77b8d7bsm1733002eec.23.2026.12.10.21.06.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 21:06:36 -0800 (PST)
From: =?UTF-8?q?Davi=20de=20Oliveira=20Mendon=C3=A7a?=
 <daviolimen2007@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?q?Davi=20de=20Oliveira=20Mendon=C3=A7a?= <daviolimen2007@gmail.com>
Subject: [PATCH] hw/i386/acpi-build: Replace DPRINTF with trace events
Date: Fri, 11 Dec 2026 02:06:25 -0300
Message-ID: <20261211050625.73376-1-daviolimen2007@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=daviolimen2007@gmail.com; helo=mail-dy1-x1333.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:56:22 -0500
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

Clean the codebase by removing the outdated ACPI_BUILD_DPRINTF macro
from the acpi-build.c file and replacing it with modern QEMU trace
events. This avoids having to recompile to see debug info and
standardizes the codebase even more, instead of relying on macros
defined independently in each file.

Signed-off-by: Davi de Oliveira Mendonça <daviolimen2007@gmail.com>
---
 hw/i386/acpi-build.c | 18 ++++++------------
 hw/i386/trace-events |  6 ++++++
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/hw/i386/acpi-build.c b/hw/i386/acpi-build.c
index 9855154349..8a7835bce9 100644
--- a/hw/i386/acpi-build.c
+++ b/hw/i386/acpi-build.c
@@ -57,6 +57,8 @@
 #include "system/reset.h"
 #include "hw/hyperv/vmbus-bridge.h"
 
+#include "trace.h"
+
 /* Supported chipsets: */
 #include "hw/southbridge/ich9.h"
 #include "hw/acpi/pcihp.h"
@@ -92,14 +94,6 @@
 
 #define ACPI_BUILD_TABLE_SIZE             0x20000
 
-/* #define DEBUG_ACPI_BUILD */
-#ifdef DEBUG_ACPI_BUILD
-#define ACPI_BUILD_DPRINTF(fmt, ...)        \
-    do {printf("ACPI_BUILD: " fmt, ## __VA_ARGS__); } while (0)
-#else
-#define ACPI_BUILD_DPRINTF(fmt, ...)
-#endif
-
 typedef struct AcpiPmInfo {
     bool s3_disabled;
     bool s4_disabled;
@@ -2081,7 +2075,7 @@ void acpi_build(AcpiBuildTables *tables, MachineState *machine)
 
     table_offsets = g_array_new(false, true /* clear */,
                                         sizeof(uint32_t));
-    ACPI_BUILD_DPRINTF("init ACPI tables\n");
+    trace_acpi_build_init();
 
     bios_linker_loader_alloc(tables->linker,
                              ACPI_BUILD_TABLE_FILE, tables_blob,
@@ -2316,17 +2310,17 @@ void acpi_setup(void)
 #endif
 
     if (!x86ms->fw_cfg) {
-        ACPI_BUILD_DPRINTF("No fw cfg. Bailing out.\n");
+        trace_acpi_build_no_fw_cfg();
         return;
     }
 
     if (!pcms->acpi_build_enabled) {
-        ACPI_BUILD_DPRINTF("ACPI build disabled. Bailing out.\n");
+        trace_acpi_build_disabled_build();
         return;
     }
 
     if (!x86_machine_is_acpi_enabled(X86_MACHINE(pcms))) {
-        ACPI_BUILD_DPRINTF("ACPI disabled. Bailing out.\n");
+        trace_acpi_build_disabled_acpi();
         return;
     }
 
diff --git a/hw/i386/trace-events b/hw/i386/trace-events
index 3337a7e19c..a2ddb981a8 100644
--- a/hw/i386/trace-events
+++ b/hw/i386/trace-events
@@ -142,3 +142,9 @@ vmmouse_request_relative(void) ""
 vmmouse_request_absolute(void) ""
 vmmouse_disable(void) ""
 vmmouse_data(uint32_t size) "data: size=%" PRIu32
+
+# acpi-build.c
+acpi_build_init(void) "init ACPI tables"
+acpi_build_no_fw_cfg(void) "bailing out"
+acpi_build_disabled_build(void) "bailing out"
+acpi_build_disabled_acpi(void) "bailing out"
-- 
2.56.0


