Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2105F606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=RnUCuEel
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJQX-00008R-Lj; Thu, 17 Dec 2026 16:55:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeERl-0008Ou-Hd; Thu, 17 Dec 2026 11:35:46 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeERY-0007pp-2z; Thu, 17 Dec 2026 11:35:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523018; bh=XIRljh2Po6Ho0/LMwNwqxC5tJgLupp7sYIsKuhwVMlU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=RnUCuEelzEIETig4ZgfDqZAYFF50+Qs1W/EGVwTutU/bNn4AraeKhCMLxmufrjzDv
 ZAIA6rex+WFOdp9WNt+TrufG1hr1Ydk8R11CiibeR2i/WOzP3inoqENDjpDseWTKGK
 1CNw6sTS+F2tvbPfTW5wOxLx0sjqLoeSTpjv23ZUB44sjn5FlmVCo3pZuZwTHt/0lY
 HwfNG8biRNcLopE4pEpekOlzf5UCxiQxvsuqoRc2+ww18TEg2EbU2LuWN48moKFesc
 TTwmzHIWyuXDESCJw76Luoq2fgEz4dUWpgeYVuJJwUHJxldX33McfXBhXI/Rs+dJZR
 DidmKYywCJs6w==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 0260E1F0AF1;
 Thu, 17 Dec 2026 18:56:58 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id F3E4547BD7C;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id EBE21F0300; Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 56/56] target/hexagon: report architecture name to
 gdbstub
Date: Thu, 17 Dec 2026 18:55:50 +0300
Message-ID: <20261217155557.2570656-56-mjt@tls.msk.ru>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Without gdb_arch_name, target.xml contains no <architecture> element,
only xi:include of hexagon-core.xml, hexagon-hvx.xml and hexagon-sys.xml.

LLDB only follows those includes when it already knows the target
architecture. When connecting with gdb-remote before any module is
loaded, it does not, so it never reads any register description and
fails with "the debug server did not describe any registers". Stops
are then reported as SIGTRAP with no pc, and breakpoints can't be
matched.

Report "hexagon" as architecture name, so LLDB can use it as triple.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Brian Cain <brian.cain@oss.qualcomm.com>
Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
(cherry picked from commit d72dfa617986c5d827ad8e05e29995d60b642cf9)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/target/hexagon/cpu.c b/target/hexagon/cpu.c
index 12d27ce1381..29149306fe6 100644
--- a/target/hexagon/cpu.c
+++ b/target/hexagon/cpu.c
@@ -764,6 +764,11 @@ static const TCGCPUOps hexagon_tcg_ops = {
 #endif /* !CONFIG_USER_ONLY */
 };
 
+static const gchar *hexagon_gdb_arch_name(CPUState *cs)
+{
+    return "hexagon";
+}
+
 static void hexagon_cpu_class_init(ObjectClass *c, const void *data)
 {
     HexagonCPUClass *mcc = HEXAGON_CPU_CLASS(c);
@@ -786,6 +791,7 @@ static void hexagon_cpu_class_init(ObjectClass *c, const void *data)
     cc->gdb_write_register = hexagon_gdb_write_register;
     cc->gdb_stop_before_watchpoint = true;
     cc->gdb_core_xml_file = "hexagon-core.xml";
+    cc->gdb_arch_name = hexagon_gdb_arch_name;
     cc->disas_set_info = hexagon_cpu_disas_set_info;
 #ifndef CONFIG_USER_ONLY
     cc->sysemu_ops = &hexagon_sysemu_ops;
-- 
2.47.3


