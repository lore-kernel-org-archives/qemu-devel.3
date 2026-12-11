Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4348C606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihhZsn5H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4q2-0003Mi-Fq; Fri, 11 Dec 2026 12:55:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daviolimen2007@gmail.com>)
 id 1xc4px-0003M7-0s
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:55:17 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daviolimen2007@gmail.com>)
 id 1xc4pu-0006EW-FC
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:55:16 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-386bd881d39so2242542eec.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797011713; x=1797616513; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eUuMvW1mGhhllQq1g31DTfHKIqUPv9fXgJTZyrJ9vOI=;
 b=ihhZsn5Hd+QA71VCTW/STXU2Zi8lAC74JSIG1Q5EbIOwXOF1G2Gcmx2yq/Wz6ccFNF
 Hbm6PPgnHkyXcld3El3jo0//ofiXz1Yxsb+ki5Okk9GCudwGTOSgDBBEnm/syxPBNXZK
 MQQ39jsV9TzQDphMQG+q50CwlWkTIkViYCALIy6aGz+Z4YAPIte3AYA0DoDVI1+E40vb
 YgLbWSJGbK6Txp+hITLq8GUO5EoMLj5tZS9FXjAG38Vami/ofYmV586HD+16uI2mKv2I
 VmSFbtsPAMWEJXGbWKtpAKwqVKiLF5f+YybBHJfWHRZPzYfCi6H5x2vLte4lW4JKuHL+
 YP2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797011713; x=1797616513;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eUuMvW1mGhhllQq1g31DTfHKIqUPv9fXgJTZyrJ9vOI=;
 b=yS9ntJPGPLKWptPiQwwA1iPgzGlycFthOlAEa1+5xoa3RRtFQHK+oqaF6Ns6BytIPY
 1+9GOX5YRcS4Rpd1D45gO1qXyyIOE8T5OFbseuvFXl3PJ1xuRj51CRLfBjDkggCsLe9P
 i47fFBGM8m+8OxZzoALUs6PscNeZG01jHP5PlF7n24cLE5iS496j+ize1eQq+rk5NZle
 H4VU5NxaUhD0DAFwa9/DlP+cwQnzuwvokUhOn/ZXdo9qCC6L5+cwbytCdbArVWR5ZZZC
 NKEmfO60I8bw5/5kf/JOU7iSb10tsKPXN6x4+pYv7c2QaTI0PkJC6etuDkCSyRtYOQXb
 /wWg==
X-Gm-Message-State: AB4q+uGciGR/mmPR5ziWkMoNxumRPtmYse0vmEIFyAbArfT9VcjPzXw0
 6Fc62qilYqcLR61Y0aixvIdPJTrpgb2bN1zXmDKjjUFpdSHbjK0yS402UMqfcpB9NGFZzg==
X-Gm-Gg: AZFdTZd1Pxn0m3VVD1WbYEBBNNjV2Z0JQzWnrXHGtmHo9zbTK0F+7uygV9YgW+ec0MY
 xqOCH0+4jHqpxCt9l9GUToEfmvVlmOV8PviiyBlMrBVQpNqmsrWChL9L55A93jthVDcFxCwamER
 pCeDR5HQ2LMVfSt8Q0djP9UWhscyLFOu+NsoGhu+QO+9YD6wK8GhaI4C4K+J1gRiL53rT8QlXpA
 o/QDIwbOJvhlRjBl+KwNyLN+Px+/++dKu8eLyGQp4C6LSuKGQKNE4yTKLVuBa1GML4hSTk+KXM/
 THZdRU5LPh7pI1yUIZ/qL7lYLlB9GXkIMr6/6JQ7IrM+b0YLyHWaQy0/ThpCGyowlkkDeM9LXjb
 w5OQpcbUPV8lyJkPmqDFHfnQgXTdIVSoX16i8XvotlO8xwcI2+yo5X6OBhKlpOAFJ+7xQd24RNI
 bTglYSZvy4GMybHeMA9Zl+tF5M3KwzV5dj/Z16YqPTVZGFX/H6YLbUh0iIqpgIxgbvIoeKSTwIy
 cAofF+j/SXi7ryhw+hK1fJ/doqekmkt7MhcWxDfZ0WnnShSdCd3Emypd6uQVs9gWuj6lhuiP17s
 DbUDh2YS0IpVaxDmfbMW+pVi1QZl/YV5//0/UADBnQ==
X-Received: by 2002:a05:7300:72d1:b0:36d:3c0f:cc6f with SMTP id
 5a478bee46e88-389e344f4d2mr3269011eec.3.1797011712397; 
 Fri, 11 Dec 2026 09:55:12 -0800 (PST)
Received: from laptop.vlan144.poli.usp.br ([143.107.167.144])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e77b8d7bsm7456770eec.23.2026.12.11.09.55.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:55:12 -0800 (PST)
From: =?UTF-8?q?Davi=20de=20Oliveira=20Mendon=C3=A7a?=
 <daviolimen2007@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Davi=20de=20Oliveira=20Mendon=C3=A7a?=
 <daviolimen2007@gmail.com>, Song Gao <17746591750@163.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH] hw/loongarch: Convert debug from DPRINTF to trace events
Date: Fri, 11 Dec 2026 14:55:02 -0300
Message-ID: <20261211175503.65541-1-daviolimen2007@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=daviolimen2007@gmail.com; helo=mail-dy1-x1335.google.com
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

Remove outdated ACPI_BUILD_DPRINTF macro from the virt-acpi-build.c
file and replace it with the modern QEMU trace events. This avoids
having to recompile to see debug info and standardizes the codebase,
instead of relying on macros defined independently in each file. Note
that, as this creates new trace.h and trace-events files, meson.build
had to include the hw/loongarch directory as a trace subdir.

Signed-off-by: Davi de Oliveira Mendonça <daviolimen2007@gmail.com>
---
 hw/loongarch/trace-events      |  6 ++++++
 hw/loongarch/trace.h           |  2 ++
 hw/loongarch/virt-acpi-build.c | 15 +++++----------
 meson.build                    |  1 +
 4 files changed, 14 insertions(+), 10 deletions(-)
 create mode 100644 hw/loongarch/trace-events
 create mode 100644 hw/loongarch/trace.h

diff --git a/hw/loongarch/trace-events b/hw/loongarch/trace-events
new file mode 100644
index 0000000000..b91251af6a
--- /dev/null
+++ b/hw/loongarch/trace-events
@@ -0,0 +1,6 @@
+# See docs/devel/tracing.rst for syntax documentation.
+
+# virt-acpi-build.c
+virt_acpi_build_init(void) "init ACPI tables"
+virt_acpi_build_no_fw_cfg(void) "bailing out"
+virt_acpi_build_disabled_acpi(void) "bailing out"
diff --git a/hw/loongarch/trace.h b/hw/loongarch/trace.h
new file mode 100644
index 0000000000..929e778179
--- /dev/null
+++ b/hw/loongarch/trace.h
@@ -0,0 +1,2 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#include "trace/trace-hw_loongarch.h"
diff --git a/hw/loongarch/virt-acpi-build.c b/hw/loongarch/virt-acpi-build.c
index c560f25c0b..96c43cd2ef 100644
--- a/hw/loongarch/virt-acpi-build.c
+++ b/hw/loongarch/virt-acpi-build.c
@@ -36,16 +36,11 @@
 #include "hw/acpi/aml-build.h"
 #include "hw/acpi/hmat.h"
 
+#include "trace.h"
+
 #define ACPI_BUILD_ALIGN_SIZE             0x1000
 #define ACPI_BUILD_TABLE_SIZE             0x20000
 
-#ifdef DEBUG_ACPI_BUILD
-#define ACPI_BUILD_DPRINTF(fmt, ...)        \
-    do {printf("ACPI_BUILD: " fmt, ## __VA_ARGS__); } while (0)
-#else
-#define ACPI_BUILD_DPRINTF(fmt, ...)
-#endif
-
 static void virt_madt_cpu_entry(int uid,
                                 const CPUArchIdList *apic_ids,
                                 GArray *entry, bool force_enabled)
@@ -497,7 +492,7 @@ static void acpi_build(AcpiBuildTables *tables, MachineState *machine)
     init_common_fadt_data(&fadt_data);
 
     table_offsets = g_array_new(false, true, sizeof(uint32_t));
-    ACPI_BUILD_DPRINTF("init ACPI tables\n");
+    trace_virt_acpi_build_init();
 
     bios_linker_loader_alloc(tables->linker,
                              ACPI_BUILD_TABLE_FILE, tables_blob,
@@ -677,12 +672,12 @@ void virt_acpi_setup(LoongArchVirtMachineState *lvms)
     AcpiBuildState *build_state;
 
     if (!lvms->fw_cfg) {
-        ACPI_BUILD_DPRINTF("No fw cfg. Bailing out.\n");
+        trace_virt_acpi_build_no_fw_cfg();
         return;
     }
 
     if (!virt_is_acpi_enabled(lvms)) {
-        ACPI_BUILD_DPRINTF("ACPI disabled. Bailing out.\n");
+        trace_virt_acpi_build_disabled_acpi();
         return;
     }
 
diff --git a/meson.build b/meson.build
index 35e10d8cf1..c90c5f536d 100644
--- a/meson.build
+++ b/meson.build
@@ -3655,6 +3655,7 @@ if have_system
     'hw/input',
     'hw/intc',
     'hw/isa',
+    'hw/loongarch',
     'hw/mem',
     'hw/mips',
     'hw/misc',
-- 
2.56.0


