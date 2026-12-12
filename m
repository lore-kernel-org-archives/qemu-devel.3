Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452A7606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 00:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=condon.tech header.i=@condon.tech header.a=rsa-sha256 header.s=fm2 header.b=KGU9uKUC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GMhS1s5r
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcX9I-0000mW-11; Sat, 12 Dec 2026 19:09:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chad@condon.tech>) id 1xcWVo-0001yj-4n
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 18:28:20 -0500
Received: from fhigh-b7-smtp.messagingengine.com ([202.12.124.158])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chad@condon.tech>) id 1xcWVl-0000x1-I5
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 18:28:19 -0500
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 3454B7A00DE
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 18:28:14 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-01.internal (MEProxy); Sat, 12 Dec 2026 18:28:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=condon.tech; h=
 cc:cc:content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to; s=fm2; t=1797118094; x=1797204494; bh=R051YJAHF+u3rwVeRJy3R
 7on27nPWEhy/6bYnKsYHjg=; b=KGU9uKUCWuuVymaBRv7pkCQ8Sh/kAPvmnHBf5
 SfISF4oQ3boyvU+VnZ2iplaRucHkaoHFhrlOu7clQFP4dhmMxVhgMJ/1ddCcKngC
 RoldDxgbmnJRjdueFFU9XyYelLo4mo5aZmZWsVEHG/czanMI+4IVbh0KBh1rT7qq
 scDmuKw8UwU3y1AnCW4vRAgz4gkw4w4RLpYEVW96K0pjGZeA+ZxiaPt91nR62aaK
 asS8J+RXcgUmcQF2rhOviP91G2pg7dH0A4uAYrptXQ8hevU19bFSVatWen0mkJKJ
 M3kbVy3Ls9w79DU5OfuYFOt41cStg70pRwcFNBDhCo2I1RPRg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1797118094; x=1797204494; bh=R051YJAHF+u3rwVeRJy3R7on27nPWEhy/6b
 YnKsYHjg=; b=GMhS1s5rpUY2xcALDMQFWeZ9qW7fY9aMfPqBgbjyZPsnoxB3HWU
 xZVW+aVS3JxPoQ2UsHaBptPgT4aJF8GzdAvW69HhlIt0lPbo/gVhGe6pM7QHaEnK
 GfzUDomp/nxtxjb1i1XKHgjdQzzScd53rbKiYJ0bPftJOBtIWVOV9RWVIZtJufo8
 Z2MkPlK/xG8w3WwsVUh2s7dGjZ9zqS0pzhG7gcL2/MSweudhnA+fZU2osoHro2Pr
 JymETIcaJysaj1Y7efNmL2noniw22oTNqXYHd4Qe5nEo945nT38yW+Q65zjwKyu7
 tY7jOgC5mCmy30AlAr0u6sjxu5WAzuf+UkQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=condon.tech a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797118094; d=condon.tech;
 mf=PGNoYWRAY29uZG9uLnRlY2g+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm2:rsa-sha256:Gua5lf7RPKEd9eO6MuuHxasAvIq3M1a0dlPwsrLvZ02MBOl
 goOPliToa2Rkf2B5WxqVWLxMdaHLA6cVeNfHF6dq01PZYyhmV1qdTErW+V05zXVx
 OfReGnEj4aKzk09LAwiQ5NNiAAC3WcIPopbkRsnn2Fu/dFGVG/z4PncfqLF56Dba
 7lnG/sFEzm+BblCMf0QNMFiT+5gK1yfDu0OMKwBRiDVXMkzJEvo/prDObY0RBtvZ
 T6Y1Tttec0e0PSQdKKOme5dtJb5Y3W78O5AzN6XbS4F3mUwMXYpxszFw2hl5yB26
 2Xa7AUJjRExb1G08n9HfCAFhTTeX8tLUlrH/SBA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=9;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:3aK71+kU8QWzq92XM/nuDUo/q84yeXJmm63kzdw5oYg=:GgwUcJkkXuh/8jWF9aRZZpmZW/UtrjU/lAx/r/O5V04=;
X-ME-Sender: <xms:jdgdawxWTcPFdwhjS9VKeJMfJV__BwPmnHE7XE38f2E6ueJqPgKwAA>
 <xme:jdgda3-svVU6X19yHsbzrxSMelqVcS4ptG_EjEIgvyyrTHAyCLpBvmlPbFzIwEcGQ
 PCUg-y_Ajfvbrcv8ErGxqbMZo8sxoISlDcZeXJjYxTw--72n-XaN1vRUw>
X-ME-Received: <xmr:jdgda8Lmk1o_Qmf0nNBzOGDdbKv_ULQ3Lm8nWyShZWCk-hU18vITuofELGdI5YqNdZohuowSM9C3WDXL_JXwfZutcgmbGPA>
X-ME-Proxy-Cause: dmFkZTGZr5mBcMqf7mZ0PtL2JJC7sB4kuG1Rfm5MXwrhtteiuQcuzQdAx7Psu/Owoo6S9m
 2y+gk0pvyndVVN7ln7aCmsU5AArr6dQeAd8OieS1rR42YY0STfezQhp3lkX3UA1DKJjeW3
 l4MvyksTTDwWcCOSY4eLsC8qYhu9ZaW1y+5u9ch3T596rV9eBSUNrxHQ/yXSlEbz9X2t+d
 OHI5rAVOUb5wzCQmTJP9zAfcPxnyy3TNsFf8/AIVi6AuimZfnvJkrDjRvgLHlix9oB+rHV
 GaPGh9Yg0Wjb262olTH2JZlA2p921FvtuNXLuuQKOakayT+MHxQfnHpcJJhb+ivU0sOrsT
 YafzPcx74J+iVbbaLzRbNMgzjfiWGgAogwvVSfC4GUQ3TMiCPGBVaF6ZdmLBZHOSaSkx9d
 yDPt+OwI6AW9uctXDnHTyI1qo4GVltcbKuTCVjO8nZewnXJI6LR0EMaxIJ2wT3ThzlMkUV
 BGtW9UGOLdU7IUlp+AaTVqoc5NrmvTToaN4xHR1mAfOjh/uZzoEWLovNvMgCyGzdfSts98
 MAp+W0tIXTe6Dr3Dnjv4+NqQqbjw8uEb05DegwBH0jbu9DsjGMhkXXk8j1FEB/8BecfBwb
 AROaMDadtFcDVfICQf90f2VHOGngfHFdh9XWcFAr2N8iFa7pkVtXs6AZTAYA
X-ME-Proxy: <xmx:jdgda1f8EE3sv9Pkaa6Qxp8F7fiv6tbdOYdguiNDoD9GakDaYTajlw>
 <xmx:jdgdaz9qm4tZnpVYFoWPmoEYf-6Sgcn5tToizCqrPtE88kV-2eU-HQ>
 <xmx:jdgda6r15DVQ8Bvet2v-cJHj7XNGDwgHawFHI5mjb0560pOADjnfAA>
 <xmx:jdgdawDM85kJZSqKCWx-4WCL5QxnuDpc9fWmIbctH54yCt7otfnuFw>
 <xmx:jtgda2bb0Vu0XbgMxF-ETwUfPr-JBYu3EmPW0sj8KalzVPgXrFg75YJK>
Feedback-ID: i61414698:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 12 Dec 2026 18:28:12 -0500 (EST)
From: Chad Condon <chad@condon.tech>
To: qemu-devel@nongnu.org
Cc: Chad Condon <chad@condon.tech>, Michael Rolnik <mrolnik@gmail.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH] target/avr: Include RAMPZ in the ELPM address
Date: Sat, 12 Dec 2026 15:27:42 -0800
Message-ID: <20261212232742.2026372-1-chad@condon.tech>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=202.12.124.158; envelope-from=chad@condon.tech;
 helo=fhigh-b7-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 12 Dec 2026 19:09:04 -0500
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

`gen_get_addr()` documents `H` as being in `0x00ff0000` format, which is
how `gen_set_addr()` and the `RAMPn` `OUT` handler store it, but it builds
the address with a deposit that takes the low 8 bits of H. Those bits
are always zero, so `RAMPZ` was ignored and `ELPM` could only read the
first 64 KiB of flash.

Use a 16-bit address for `LD`/`ST` via `X`/`Y`/`Z`. The ATmega2560 has a
64 KiB data space, and the datasheet documents `RAMPZ` only for `ELPM`
and `SPM`. QEMU's supported CPU models have no `RAMPX`, `RAMPY` or
`RAMPD`. The datasheet lists `LD`/`ST` as `Rd <- (Z)` and `(Z) <- Rr`,
with no `RAMPn`. The AVR Instruction Set Manual says `RAMPn` extends
`LD`/`ST` only "in devices with more than 64 KB data space". Existing
`LD`/`ST` paths keep using the 16-bit pointer. I added a separate helper
for `ELPM` that ORs `RAMPZ` into the Z address.

Add a qtest that boots a small hand-assembled image on the mega2560,
reads flash address `0x20000` with `ELPM` and `RAMPZ` set to 2, and
checks that `LD` via Z still reads SRAM with `RAMPZ` non-zero.

AI-used-for: diagnosis, the code change in target/avr/translate.c, and
 the new test tests/qtest/avr-elpm-test.c
Signed-off-by: Chad Condon <chad@condon.tech>
---
 MAINTAINERS                 |  1 +
 target/avr/translate.c      | 28 ++++++++----
 tests/qtest/avr-elpm-test.c | 90 +++++++++++++++++++++++++++++++++++++
 tests/qtest/meson.build     |  2 +-
 4 files changed, 111 insertions(+), 10 deletions(-)
 create mode 100644 tests/qtest/avr-elpm-test.c

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc4389..d5f3da2b83 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -244,6 +244,7 @@ F: docs/system/target-avr.rst
 F: gdbstub/gdb-xml/avr-cpu.xml
 F: target/avr/
 F: tests/functional/avr/
+F: tests/qtest/avr-elpm-test.c
 
 Hexagon TCG CPUs
 M: Brian Cain <brian.cain@oss.qualcomm.com>
diff --git a/target/avr/translate.c b/target/avr/translate.c
index 3c57606097..9291147587 100644
--- a/target/avr/translate.c
+++ b/target/avr/translate.c
@@ -1458,29 +1458,39 @@ static void gen_set_zaddr(TCGv addr)
     gen_set_addr(addr, cpu_rampZ, cpu_r[31], cpu_r[30]);
 }
 
-static TCGv gen_get_addr(TCGv H, TCGv M, TCGv L)
+/* 16-bit data space address: RAMPn is not used for LD/ST on these parts. */
+static TCGv gen_get_addr(TCGv M, TCGv L)
 {
     TCGv addr = tcg_temp_new_i32();
 
-    tcg_gen_deposit_tl(addr, M, H, 8, 8);
-    tcg_gen_deposit_tl(addr, L, addr, 8, 16);
+    tcg_gen_deposit_tl(addr, L, M, 8, 8);
 
     return addr;
 }
 
 static TCGv gen_get_xaddr(void)
 {
-    return gen_get_addr(cpu_rampX, cpu_r[27], cpu_r[26]);
+    return gen_get_addr(cpu_r[27], cpu_r[26]);
 }
 
 static TCGv gen_get_yaddr(void)
 {
-    return gen_get_addr(cpu_rampY, cpu_r[29], cpu_r[28]);
+    return gen_get_addr(cpu_r[29], cpu_r[28]);
 }
 
 static TCGv gen_get_zaddr(void)
 {
-    return gen_get_addr(cpu_rampZ, cpu_r[31], cpu_r[30]);
+    return gen_get_addr(cpu_r[31], cpu_r[30]);
+}
+
+/* 24-bit program space address, RAMPZ:Z, as used by ELPM. */
+static TCGv gen_get_rampz_zaddr(void)
+{
+    TCGv addr = gen_get_zaddr();
+
+    tcg_gen_or_tl(addr, addr, cpu_rampZ);
+
+    return addr;
 }
 
 /*
@@ -2054,7 +2064,7 @@ static bool trans_ELPM1(DisasContext *ctx, arg_ELPM1 *a)
     }
 
     TCGv Rd = cpu_r[0];
-    TCGv addr = gen_get_zaddr();
+    TCGv addr = gen_get_rampz_zaddr();
 
     tcg_gen_qemu_ld_tl(Rd, addr, MMU_CODE_IDX, MO_UB);
     return true;
@@ -2067,7 +2077,7 @@ static bool trans_ELPM2(DisasContext *ctx, arg_ELPM2 *a)
     }
 
     TCGv Rd = cpu_r[a->rd];
-    TCGv addr = gen_get_zaddr();
+    TCGv addr = gen_get_rampz_zaddr();
 
     tcg_gen_qemu_ld_tl(Rd, addr, MMU_CODE_IDX, MO_UB);
     return true;
@@ -2080,7 +2090,7 @@ static bool trans_ELPMX(DisasContext *ctx, arg_ELPMX *a)
     }
 
     TCGv Rd = cpu_r[a->rd];
-    TCGv addr = gen_get_zaddr();
+    TCGv addr = gen_get_rampz_zaddr();
 
     tcg_gen_qemu_ld_tl(Rd, addr, MMU_CODE_IDX, MO_UB);
     tcg_gen_addi_tl(addr, addr, 1); /* addr = addr + 1 */
diff --git a/tests/qtest/avr-elpm-test.c b/tests/qtest/avr-elpm-test.c
new file mode 100644
index 0000000000..b05118184d
--- /dev/null
+++ b/tests/qtest/avr-elpm-test.c
@@ -0,0 +1,90 @@
+/*
+ * QTest for AVR ELPM: the RAMPZ register must be part of the address,
+ * so that program memory above 64 KiB can be read.  LD/ST must keep
+ * using 16-bit addresses regardless of RAMPZ.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "libqtest.h"
+
+#define FLASH_FAR_OFFSET 0x20000    /* RAMPZ = 2, Z = 0 */
+
+static const uint8_t code[] = {
+    0x02, 0xe0,             /* ldi r16, 0x02                          */
+    0x0b, 0xbf,             /* out 0x3b, r16   ; RAMPZ = 2            */
+    0xe0, 0xe0,             /* ldi r30, 0x00                          */
+    0xf0, 0xe0,             /* ldi r31, 0x00   ; Z = 0                */
+    0x18, 0xe0,             /* ldi r17, 0x08                          */
+    0x10, 0x93, 0xc1, 0x00, /* sts 0x00C1, r17 ; Enable tx            */
+    0x16, 0xe0,             /* ldi r17, 0x06                          */
+    0x10, 0x93, 0xc2, 0x00, /* sts 0x00C2, r17 ; Set the data bits    */
+    0x86, 0x91,             /* elpm r24, Z     ; read 0x20000         */
+    0x80, 0x93, 0xc6, 0x00, /* sts 0x00C6, r24 ; Output the byte      */
+    0x25, 0xe5,             /* ldi r18, 0x55                          */
+    0x20, 0x93, 0x00, 0x02, /* sts 0x0200, r18 ; Store in SRAM        */
+    0xf2, 0xe0,             /* ldi r31, 0x02   ; Z = 0x0200           */
+    0x30, 0x81,             /* ld r19, Z       ; RAMPZ is still 2     */
+    0x30, 0x93, 0xc6, 0x00, /* sts 0x00C6, r19 ; Output the byte      */
+    0xff, 0xcf,             /* rjmp .-2        ; Stop                 */
+};
+
+static void test_elpm_above_64k(void)
+{
+    g_autofree char *serialtmp = NULL;
+    g_autofree char *flashtmp = NULL;
+    g_autofree uint8_t *flash = g_malloc0(FLASH_FAR_OFFSET + 1);
+    QTestState *qts;
+    int fd;
+    char out[3] = { 0 };
+    int n = 0, tries;
+
+    /* The byte at 0x20000 is what ELPM must return; code[0] is not 'T'. */
+    memcpy(flash, code, sizeof(code));
+    flash[FLASH_FAR_OFFSET] = 'T';
+
+    fd = g_file_open_tmp("qtest-avr-elpm-fXXXXXX", &flashtmp, NULL);
+    g_assert(fd != -1);
+    g_assert(write(fd, flash, FLASH_FAR_OFFSET + 1) == FLASH_FAR_OFFSET + 1);
+    close(fd);
+
+    fd = g_file_open_tmp("qtest-avr-elpm-sXXXXXX", &serialtmp, NULL);
+    g_assert(fd != -1);
+    close(fd);
+
+    qts = qtest_initf("-M arduino-mega-2560-v3 -bios %s -no-shutdown "
+                      "-chardev file,id=serial0,path=%s "
+                      "-serial chardev:serial0 -accel tcg",
+                      flashtmp, serialtmp);
+    unlink(flashtmp);
+
+    fd = open(serialtmp, O_RDONLY);
+    g_assert(fd != -1);
+    for (tries = 0; tries < 3000 && n < 2; tries++) {
+        if (read(fd, &out[n], 1) == 1) {
+            n++;
+        } else {
+            g_usleep(10000);
+        }
+    }
+    /* 'T': ELPM read 0x20000; 'U': LD via Z ignored RAMPZ */
+    g_assert_cmpstr(out, ==, "TU");
+
+    close(fd);
+    unlink(serialtmp);
+    qtest_quit(qts);
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+
+    if (!qtest_has_accel("tcg") || !qtest_has_machine("arduino-mega-2560-v3")) {
+        g_test_skip("TCG or arduino-mega-2560-v3 not available");
+        return 0;
+    }
+    qtest_add_func("avr/elpm-above-64k", test_elpm_above_64k);
+
+    return g_test_run();
+}
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 6e2938d913..c0e43ba217 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -155,7 +155,7 @@ qtests_alpha = ['boot-serial-test'] + \
   qtests_filter + \
   (config_all_devices.has_key('CONFIG_VGA') ? ['display-vga-test'] : [])
 
-qtests_avr = [ 'boot-serial-test' ]
+qtests_avr = [ 'boot-serial-test', 'avr-elpm-test' ]
 
 qtests_hppa = \
   (config_all_accel.has_key('CONFIG_TCG') and \
-- 
2.56.1


