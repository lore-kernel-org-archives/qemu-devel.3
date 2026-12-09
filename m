Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4507606A336
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DU8C70Ia
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbIsW-0001Z5-PE; Wed, 09 Dec 2026 09:42:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbIsE-0001DH-A8
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:42:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbIs9-0001Xk-EB
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:42:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796827341;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hrrHPNYuxL2niaAsAG3KVjwp0nwp8Yy/Zj31KtC5vKg=;
 b=DU8C70IagugQhsiSoRitvwAyDG6uwzjyXqh8H4oqBLTj3iua94uUPr2I0r9uLkVsoMPYsL
 RGTK9hKvVRAM7EumrgVzGc5p6cu3zj3fjW4X8FPVSlZVYUznaY5XncoXQv+L+BZtuAjt5w
 2noDOqyo0jWxB8GBAwIg5CyZ9fuXFAA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-97-eWcz6d7vOzWh7ZtgWdZl5w-1; Wed,
 9 Dec 2026 14:42:12 +0000
X-MC-Unique: eWcz6d7vOzWh7ZtgWdZl5w-1
X-Mimecast-MFC-AGG-ID: eWcz6d7vOzWh7ZtgWdZl5w_1796827329
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id F05E41914115; Wed,  9 Dec 2026 14:42:08 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 196CF3000C24; Wed,  9 Dec 2026 14:42:07 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 09 Dec 2026 17:58:03 +0400
Subject: [PATCH v4 10/17] target/i386: drop HMP $pc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-query-reg-v4-10-ede1d5c5856c@redhat.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3388;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=MUzyQggYdWswenjp4xUlyRqu9oouSb8hqxWos0k3/LA=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGWiYDzWZlgGQOsfiqNQH89i23jQmZNFlcNvJw
 ok+kA5PcCWJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxlomAAKCRDa6OEJdZac
 5WrbD/4sluAK651SXf4Vz7vax81o/z7BdB4lUNzTAjmrped7bcrtCJenwostuw6ORPNJJuHlwGo
 tH/3FQemqIp2+vI87frouwVYoWzcS30bcqDIiQn7NMKdz13lLsfoA10JQE5g0JehJMLEGI7t5aC
 +W1uwFZLvDQ9ePKixpyK0ferFsJjyOx0tdBJtWcdSiKHZ8janFgXtvG45RGJfVMkWL27uoe+CZ8
 3qSDZorYkjGSAKXkpARkvdjKMag7sUlYDAgW2tdZkIpwymOcSIXXyz6bTdkXgtejHzb94TvK/cM
 ua6ay634UAuWps9PesN7BuzTi+0KsEbd5M2F8o+1P2v2NOn8BJbDHTfgWeNPFT/wWJnBUpzfRWK
 RExeGy9jpfL0YEkfKwdulMd3MMSH0kxqiiiuAbQRxW1CZIIvp1iUGAB5aRz/hoI4+EqDTY4coqt
 77oGEByc08er0OgNP4hJnIjk0rIa5lrGTgyGBlW1NOiOxk+Q0iSHCYDIMOggReqlBQIDpgH59XA
 Mm+8ZUgZliJCGHBkzmPTSMP2pkrfRxFYuAWHsPSgWcNZblHrOEuKP46tZNuog0UpYcS68jtwZGd
 6EOEI4aPr8eqxB5hC8aMrzwMX17BeRgWa6faAE1ZFQKkYvf+saP0Cd6TL/bcwrk5zIa6lOqsjYz
 HmuTVBTK+nGnz/g==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The to be deprecated MonitorDef provided a synthetic $pc alias on
x86 (which begin as an $eip alias). Preserving it requires x86-specific
semantics (CPUClass::get_pc() omits the historical truncation).
Use $eip or $rip instead, adding $cs.base as required.

It was never a documented feature, HMP is not a stable API, x86-only,
and the replacement ($rip/$eip + $cs.base) is arguably more correct.
Nobody asked for a deprecation window on ML either.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/about/removed-features.rst |  8 ++++++++
 target/i386/cpu.c               | 23 -----------------------
 tests/qtest/test-hmp.c          |  4 ++++
 3 files changed, 12 insertions(+), 23 deletions(-)

diff --git a/docs/about/removed-features.rst b/docs/about/removed-features.rst
index 3a05891db2b7..ff5aba708c40 100644
--- a/docs/about/removed-features.rst
+++ b/docs/about/removed-features.rst
@@ -916,6 +916,14 @@ Use ``multifd-channels`` instead.
 
 Use ``multifd-compression`` instead.
 
+``$pc`` register alias on x86 (removed in 12.0)
+'''''''''''''''''''''''''''''''''''''''''''''''
+
+The ``$pc`` alias (the linear instruction pointer) is no longer
+recognized in HMP expressions. Use ``$rip`` or ``$eip`` (depending
+on the target) instead, adding ``$cs.base`` when the linear address
+is needed.
+
 Host Architectures
 ------------------
 
diff --git a/target/i386/cpu.c b/target/i386/cpu.c
index 60d076d6b402..aa2ed9d0af83 100644
--- a/target/i386/cpu.c
+++ b/target/i386/cpu.c
@@ -44,7 +44,6 @@
 #include "exec/watchpoint.h"
 #ifndef CONFIG_USER_ONLY
 #include "confidential-guest.h"
-#include "monitor/hmp.h"
 #include "system/reset.h"
 #include "qapi/qapi-commands-machine.h"
 #include "system/qmp-cpu.h"
@@ -10939,25 +10938,6 @@ static const Property x86_cpu_properties[] = {
 
 #ifndef CONFIG_USER_ONLY
 
-#ifdef CONFIG_HMP
-static int64_t monitor_get_pc(MonitorHMP *hmp, const struct MonitorDef *md,
-                              int offset)
-{
-    CPUArchState *env = monitor_hmp_get_cpu_env(hmp);
-    int64_t ret = env->eip + env->segs[R_CS].base;
-
-    if (!(env->hflags & HF_CS64_MASK)) {
-        ret = (int32_t)ret;
-    }
-    return ret;
-}
-
-static const MonitorDef x86_monitor_defs[] = {
-    { "pc", 0, monitor_get_pc, },
-    { NULL },
-};
-#endif
-
 #include "hw/core/sysemu-cpu-ops.h"
 
 static const struct SysemuCPUOps i386_sysemu_ops = {
@@ -10973,9 +10953,6 @@ static const struct SysemuCPUOps i386_sysemu_ops = {
     .write_elf64_qemunote = x86_cpu_write_elf64_qemunote,
     .get_dump_info = x86_get_dump_info,
     .get_note_size = x86_get_note_size,
-#ifdef CONFIG_HMP
-    .monitor_defs = x86_monitor_defs,
-#endif
     .legacy_vmsd = &vmstate_x86_cpu,
 };
 #endif
diff --git a/tests/qtest/test-hmp.c b/tests/qtest/test-hmp.c
index a523dbb446ce..c87230735087 100644
--- a/tests/qtest/test-hmp.c
+++ b/tests/qtest/test-hmp.c
@@ -58,7 +58,11 @@ static const char *hmp_cmds[] = {
     "object_del mem1",
     "one-insn-per-tb on",
     "pmemsave 0 4096 \"/dev/null\"",
+    /* Targets name the program counter differently. */
+    "p $eip + 8",
     "p $pc + 8",
+    "p $pswa + 8",
+    "p $rip + 8",
     "qom-list /",
     "qom-set /machine initrd test",
     "qom-get /machine initrd",

-- 
2.56.1.663.g77904e546de3


