Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7C3606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R1jo7/mV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbIto-0003FO-I9; Wed, 09 Dec 2026 09:44:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbIsX-0001b8-Ea
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:42:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbIsV-0003SX-K4
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:42:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796827363;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=I++mxjAIrtlK+meF384yHIe+mKtfXyxdrK94893yrA0=;
 b=R1jo7/mV+CZZU7c3aVX4N61siHC1avhvj9zIr1NIbg4tyeyoQ6s61iGl/rYcZSw5xw6XCZ
 hwJJDzsG/XZaswdQBLr0jnuPNw9dotOmfZGmJX03nayqeJgCidxbESFTl6iuSDSgbARICy
 Y7Zj7hwP4XvU65RCCXlqMj/eri9/3tY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-381-N9sFg4UZO-Wv-f30M7Dhlw-1; Wed,
 9 Dec 2026 14:42:38 +0000
X-MC-Unique: N9sFg4UZO-Wv-f30M7Dhlw-1
X-Mimecast-MFC-AGG-ID: N9sFg4UZO-Wv-f30M7Dhlw_1796827351
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 9FA5A191387F; Wed,  9 Dec 2026 14:42:31 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A30951800240; Wed,  9 Dec 2026 14:42:30 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 09 Dec 2026 17:58:10 +0400
Subject: [PATCH v4 17/17] tests/qtest/test-hmp: check HMP register expressions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-query-reg-v4-17-ede1d5c5856c@redhat.com>
References: <20261209-query-reg-v4-0-ede1d5c5856c@redhat.com>
In-Reply-To: <20261209-query-reg-v4-0-ede1d5c5856c@redhat.com>
To: qemu-devel@nongnu.org
Cc: "Dr. David Alan Gilbert" <dave@treblig.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Zhao Liu <zhao1.liu@intel.com>, Peter Maydell <peter.maydell@linaro.org>, 
 Chinmay Rath <rathc@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, Max Filippov <jcmvbkbc@gmail.com>, 
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <laurent@vivier.eu>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Artyom Tarasenko <atar4qemu@gmail.com>, Helge Deller <deller@gmx.de>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Warner Losh <imp@bsdimp.com>, Kyle Evans <kevans@freebsd.org>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=7109;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=6T67pBR6m1P+Sw29W2lLIlEKQNU6dvVsxdSntkcIDxo=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGWiZfAnyHpfuiwuwt4+KBv4YDvWORFvfulDP7
 86vuWdQhZOJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxlomQAKCRDa6OEJdZac
 5QdFD/9hVCM/lIBkp5fb/Rf3jhY978w/xCwtk78W4OFU5Ub61FkqqAmA4sakRMmoDiXKnP2sWET
 twlb7LvRCBQi8IlzUsdt8tj5mEZFZthx+2BASpEUob4UhDgXInYlE/ieLyx1yTf+uhKDkI92vMi
 Fz9A09yXL26VJOhV/e66CDeLgCA5jJu3DUFt7zzyu92ZZkfSRyXNvFpM/4H2cmA567mXbzh9NXK
 1KRjsiNXFlibGfgSDUj0UcbtMe4HvxyETkNQLNYHnmh8E3zU5144z3K25hBiyGFc4OHjyuXs+K/
 sCUqeNhijh7MZaUGfIBFO5am/VUc1794o1WO0fjLEn6yv+X0SKW3jNmiQS3CGCtfVU8VEIkL3Ny
 2/dPhyBnXWNA6SBR3kKMgvH54OWKeHuskwgWncGLV1t8W9hMrHKDo+nJVpSkXKiKA65H9QT8zU4
 CZCHdyAGoIJxoIIng7W9qTynty2YJBth7Alk8JwNHmNjQ4nqTSM5GbA7KxYkIyCCJFzzpUpFC4P
 4AcATiWioiros2vEKL3G2IgdJ4hiW3hLwbpk85j3hYj/YI/DjzZ89zunv0dTnsJbjkxMANAwadR
 xEPzCQP6sYeyDpD+AuH5lUbJnMe4waqpXz/9M8pDL2xezdeehLqM/ogTFtpV8zauOJS2GbHehXM
 E3EHthW+mwiGfiA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HMP "p $reg" now resolves registers through the gdbstub, but the test
only checked that a few "p $pc + 8" variants did not crash, never that
the register was actually found.

Add a per-target table of registers that must resolve on every machine
of the target: the program counter, a general purpose register, and the
registers exposed through gdbstub internal features (x86 segment and
system registers, m68k and sparc64 system registers, RISC-V aliases).
Targets without named gdbstub registers (hppa, mips, sh4, tricore,
xtensa) get an empty entry and are expected to reject "p $pc", so the
table gets updated when they gain names. Also check that an unknown
register is rejected. Machines without a CPU, such as "none" or
"x-remote", are skipped.

Also check that expression arithmetic works, both on constants and on
registers.

The ad-hoc "p $eip/$pc/$pswa/$rip + 8" commands are dropped, as they
are covered by the new checks.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 tests/qtest/test-hmp.c | 145 +++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 140 insertions(+), 5 deletions(-)

diff --git a/tests/qtest/test-hmp.c b/tests/qtest/test-hmp.c
index c87230735087..30b6a422a49a 100644
--- a/tests/qtest/test-hmp.c
+++ b/tests/qtest/test-hmp.c
@@ -16,6 +16,8 @@
 
 #include "qemu/osdep.h"
 #include "libqtest.h"
+#include "qobject/qdict.h"
+#include "qobject/qlist.h"
 
 static int verbose;
 
@@ -58,11 +60,6 @@ static const char *hmp_cmds[] = {
     "object_del mem1",
     "one-insn-per-tb on",
     "pmemsave 0 4096 \"/dev/null\"",
-    /* Targets name the program counter differently. */
-    "p $eip + 8",
-    "p $pc + 8",
-    "p $pswa + 8",
-    "p $rip + 8",
     "qom-list /",
     "qom-set /machine initrd test",
     "qom-get /machine initrd",
@@ -76,6 +73,57 @@ static const char *hmp_cmds[] = {
     NULL
 };
 
+typedef struct HmpArchRegs {
+    const char *arch;
+    const char *regs[6];
+} HmpArchRegs;
+
+/*
+ * Registers that "p $reg" must resolve on every machine of the target.
+ * An empty list means the target has no named gdbstub registers.
+ */
+static const HmpArchRegs hmp_arch_regs[] = {
+    { "aarch64",     { "pc", "sp" } },
+    { "alpha",       { "pc", "sp" } },
+    { "arm",         { "pc", "sp", "r1" } },
+    { "avr",         { "pc", "sp", "r1" } },
+    { "hexagon",     { "pc", "r01" } },
+    { "hppa",        { } },
+    { "i386",        { "eip", "cs.limit", "gdt.base", "ftw" } },
+    { "loongarch64", { "pc", "r1" } },
+    { "m68k",        { "pc", "d1", "ssp", "srp" } },
+    { "microblaze",  { "rpc", "r1" } },
+    { "mips",        { } },
+    { "mipsel",      { } },
+    { "mips64",      { } },
+    { "mips64el",    { } },
+    { "or1k",        { "npc", "r1" } },
+    { "ppc",         { "pc", "r1" } },
+    { "ppc64",       { "pc", "r1" } },
+    { "riscv32",     { "pc", "x1", "s0", "x0h" } },
+    { "riscv64",     { "pc", "x1", "s0", "x0h" } },
+    { "rx",          { "pc", "r1" } },
+    { "s390x",       { "pswa", "r1" } },
+    { "sh4",         { } },
+    { "sh4eb",       { } },
+    { "sparc",       { "pc", "npc", "sp" } },
+    { "sparc64",     { "pc", "sp", "pstate", "asi" } },
+    { "tricore",     { } },
+    { "x86_64",      { "rip", "cs.limit", "gdt.base", "ftw" } },
+    { "xtensa",      { } },
+    { "xtensaeb",    { } },
+};
+
+static const HmpArchRegs *hmp_test_registers(const char *arch)
+{
+    for (int i = 0; i < ARRAY_SIZE(hmp_arch_regs); i++) {
+        if (!strcmp(arch, hmp_arch_regs[i].arch)) {
+            return &hmp_arch_regs[i];
+        }
+    }
+    return NULL;
+}
+
 /* Run through the list of pre-defined commands */
 static void test_commands(QTestState *qts)
 {
@@ -125,6 +173,91 @@ static void test_info_commands(QTestState *qts)
     g_free(info_buf);
 }
 
+static uint64_t hmp_print(QTestState *qts, const char *expr)
+{
+    g_autofree char *response = qtest_hmp(qts, "p /x %s", expr);
+    char *end;
+    uint64_t val;
+
+    if (verbose) {
+        fprintf(stderr,
+                "\tprint HMP expression: %s\n"
+                "\tresult              : %s\n",
+                expr, response);
+    }
+
+    g_strstrip(response);
+    g_assert_null(strstr(response, "unknown register"));
+    g_assert_true(g_str_has_prefix(response, "0x"));
+    val = g_ascii_strtoull(response, &end, 16);
+    g_assert_cmpstr(end, ==, "");
+
+    return val;
+}
+
+static void check_hmp_register(QTestState *qts, const char *name)
+{
+    g_autofree char *reg = g_strdup_printf("$%s", name);
+    g_autofree char *add = g_strdup_printf("$%s + 8", name);
+    g_autofree char *sub = g_strdup_printf("$%s - $%s", name, name);
+    uint64_t val = hmp_print(qts, reg);
+
+    g_assert_cmphex(hmp_print(qts, add), ==, val + 8);
+    g_assert_cmphex(hmp_print(qts, sub), ==, 0);
+}
+
+static void test_hmp_expressions(QTestState *qts)
+{
+    g_autofree char *response = NULL;
+
+    g_assert_cmphex(hmp_print(qts, "1 + 2 * 3"), ==, 7);
+    g_assert_cmphex(hmp_print(qts, "(1 + 2) * 3"), ==, 9);
+    g_assert_cmphex(hmp_print(qts, "0x100 - 1"), ==, 0xff);
+    g_assert_cmphex(hmp_print(qts, "7 % 4"), ==, 3);
+    g_assert_cmphex(hmp_print(qts, "0xff & ~0xf"), ==, 0xf0);
+    g_assert_cmphex(hmp_print(qts, "-1"), ==, UINT64_MAX);
+    /* Unlike C, & | ^ bind tighter than + - */
+    g_assert_cmphex(hmp_print(qts, "2 + 3 | 4"), ==, 9);
+
+    response = qtest_hmp(qts, "p 1 / 0");
+    g_assert_nonnull(strstr(response, "division by zero"));
+}
+
+static bool machine_has_cpu(QTestState *qts)
+{
+    QDict *resp = qtest_qmp(qts, "{ 'execute': 'query-cpus-fast' }");
+    bool ret = !qlist_empty(qdict_get_qlist(resp, "return"));
+
+    qobject_unref(resp);
+    return ret;
+}
+
+static void test_hmp_registers(QTestState *qts)
+{
+    const HmpArchRegs *ar = hmp_test_registers(qtest_get_arch());
+    g_autofree char *response = NULL;
+    g_autofree char *pc_response = NULL;
+
+    g_assert_nonnull(ar);
+    if (!machine_has_cpu(qts)) {
+        return;
+    }
+
+    for (int i = 0; i < ARRAY_SIZE(ar->regs) && ar->regs[i]; i++) {
+        check_hmp_register(qts, ar->regs[i]);
+    }
+
+    /* An unknown name must be rejected without crashing QEMU. */
+    response = qtest_hmp(qts, "p $unknown_register");
+    g_assert_nonnull(strstr(response, "unknown register"));
+
+    /* Catch targets that gain named registers, so the table gets updated. */
+    if (!ar->regs[0]) {
+        pc_response = qtest_hmp(qts, "p $pc");
+        g_assert_nonnull(strstr(pc_response, "unknown register"));
+    }
+}
+
 static void test_machine(gconstpointer data)
 {
     const char *machine = data;
@@ -136,6 +269,8 @@ static void test_machine(gconstpointer data)
 
     test_info_commands(qts);
     test_commands(qts);
+    test_hmp_expressions(qts);
+    test_hmp_registers(qts);
 
     qtest_quit(qts);
     g_free(args);

-- 
2.56.1.663.g77904e546de3


