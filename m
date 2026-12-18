Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3658606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uhCTC91S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWb-0003zU-31; Fri, 18 Dec 2026 11:09:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV8-00010Z-JA
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:19 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV5-0001IQ-4S
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:10 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so19044525e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610080; x=1798214880; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7mlBnSCOepPGqtSAi5i7tvOenV2sNT1acbBe+zh8eAQ=;
 b=uhCTC91Se4HHG8mX71buB525wFxmMufujU2gQV+ASlmxRFwmIUKIRhMIwZ56uz67ni
 8DKYuLyfRu85C5GrGxFwoVpgrcmAqkV0XCTfQbfjir+LLvxBc3GFYwjyLgPEHPLI1g0t
 X3+7bO/p6mBVRLbIb71lWl7P57Djpm3Xmsl3PPL8FX63Rv6waLQ6A+WjweTlcr5nKLBz
 BwMbsePUcV2WSWTvolo8YJ+cIHM9WPoMhnj64Hq3yzG0zWcg+MotbpIiBWbaSpGm6RfB
 Zc5w05zx8/ZjTg4xeV15K5Su63+oUY3at7TbaPHeVGjIBxBzHosTHwXFaHBcWJeGFSIg
 xENw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610080; x=1798214880;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7mlBnSCOepPGqtSAi5i7tvOenV2sNT1acbBe+zh8eAQ=;
 b=NEJW2qCjXSSLyMwLdJD/jkOsGPleXhjwphTQZ8sBi5yQ4p4KADqSMBUYhYZTU82aSx
 vvR5M8ubohdpKHOmPnioMOPSDg8esM3seeTSnnXo0BrgIjSar9hJrcz+yH8P/UxTGT28
 9y/51Jm9RwX1ffWDsEinfka2KzysN0ClwaerxS6ybdv8QA4JeCwlUFaObsnHNo0GvjoA
 y5QRKqJs4EvKuNXzpk/cdeFL1LilgXCKeN4Q+kX3dLdq8uwg52DUWHiuMjiWKGx7+PUv
 cGUiv5gzORvofxQADUuZ/DOP893j923RDcyx3pn4kdoHfhrJVsfJ443PvjW44UblhGUW
 bu7w==
X-Gm-Message-State: AB4q+uFxuhrjzaZvW2vRaOOvLmXRPwDW+mTFC2B57PxkbVhkg/OCyp/F
 bWeOVggpepUdAZaMAVYQ3tig1AlXWlkMyXyarqXgIzx/qnPUW49GdGx4tB5o8UObZdN4uJ0ZTGG
 dFAgxFC0=
X-Gm-Gg: AZFdTZdH6yCup578dkVwJGJgE/fZZxApSVTYTpBkQhMrdoBM78/InFaLkSAvTgrP5Zx
 j8CmMpc2+g7GkXrL7r6wpmOe6H+GkPvuI/ylbKLZKD9iSiy1wudg+Dk6B2CJOKMToVM4XVSYN3U
 uzpCMUyhQDKqSq1LDuZaFluGNn20t7bNthXFOCEoF3o5JIkAQTSkxD9SKdeuzwdFoZ0S3UvlgoZ
 EkYbX0O5qZGp81dvWvDL7gQTtmWmxMIb8Hf03lmoRvzzioXLhEmiTF6pVAG+MjlDZC0sC/tZCO0
 XV58GntCfc1jZ+Kttn7yHMUar52ce/GJRyWbhCt/V+euMo9QfYfsD6vHWN0uBR2a/FHX0l+N8WM
 nFtr1gzwmOpjQ3bSJEWjC9HkyrWrFId6usF1FNFwIO9YC3Ndg+NKfVeGBusm4NNucUmy/wXHndS
 vSJqycU8v23csQLxtKuM7ipWiORMEx57OMGSEDJ+ZBXW0r2HweF9TuNTswNU6k+PVLCjJxa/k+P
 ISKjrDcsyGSBZePhqlWkx7GiD41JK/fdqC9GTHVX7XW8RDr9uQbrrBD8XDHYpuzDrzQ8Aa+Tfq2
 3IKYWmIvI6N9cU6M1Rrh9cb7wG5CGH3+nfBYRFmvprYmnVInGq016pmvUKImNRJ2hwifNSz/Sge
 8bZkFQQRYVrpuwi0tdD1dfirPui7sDOJtYZbgvqjQopAyovFjVmn5VaU=
X-Received: by 2002:a05:600c:314a:b0:4bc:8888:bef8 with SMTP id
 5b1f17b1804b1-4bd9e0eef8dmr111268815e9.35.1797610079996; 
 Fri, 18 Dec 2026 08:07:59 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.59
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:59 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 23/42] tests/functional/arm: Add SC-OBC Module A1 test
Date: Fri, 18 Dec 2026 16:07:17 +0000
Message-ID: <20261218160736.656188-24-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maximilian Zimmermann <maxz@spacecubics.com>

Add a functional test for the scobc-a1 machine, so that regressions in
the board or its console UART are caught.

The test boots the Zephyr v4.5.0 hello_world sample built for the
scobc_a1 board directly into HRMEM and waits for the boot banner and the
greeting on the console UART.

Reviewed-by: Alex Bennée <alex.bennee@linaro.org>
Signed-off-by: Maximilian Zimmermann <maxz@spacecubics.com>
Message-id: 20261204-add-scobc-a1-board-v2-3-99f33808e2cb@spacecubics.com
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 MAINTAINERS                           |  1 +
 tests/functional/arm/meson.build      |  1 +
 tests/functional/arm/test_scobc_a1.py | 30 +++++++++++++++++++++++++++
 3 files changed, 32 insertions(+)
 create mode 100755 tests/functional/arm/test_scobc_a1.py

diff --git a/MAINTAINERS b/MAINTAINERS
index 99ec3022930..a04236b2cc2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1102,6 +1102,7 @@ L: qemu-arm@nongnu.org
 S: Maintained
 F: hw/arm/scobc_a1.c
 F: docs/system/arm/scobc-a1.rst
+F: tests/functional/arm/test_scobc_a1.py
 
 Stellaris
 M: Peter Maydell <peter.maydell@linaro.org>
diff --git a/tests/functional/arm/meson.build b/tests/functional/arm/meson.build
index 72c7afc84a1..88e567e90e9 100644
--- a/tests/functional/arm/meson.build
+++ b/tests/functional/arm/meson.build
@@ -70,6 +70,7 @@ tests_arm_system_thorough = [
   'realview',
   'replay',
   'sabrelite',
+  'scobc_a1',
   'smdkc210',
   'stellaris',
   'sx1',
diff --git a/tests/functional/arm/test_scobc_a1.py b/tests/functional/arm/test_scobc_a1.py
new file mode 100755
index 00000000000..41d18cfef01
--- /dev/null
+++ b/tests/functional/arm/test_scobc_a1.py
@@ -0,0 +1,30 @@
+#!/usr/bin/env python3
+#
+# Functional test that boots Zephyr on the Space Cubics SC-OBC Module A1
+#
+# Copyright (c) 2026 Space Cubics Inc.
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+from qemu_test import QemuSystemTest, Asset, wait_for_console_pattern
+
+
+class ScobcA1Machine(QemuSystemTest):
+
+    ASSET_HELLO_WORLD = Asset(
+        'https://downloads.spacecubics.com/development/scobc-a1/qemu/'
+        'zephyr-v4.5.0-hello_world.elf',
+        '1578aebe742e4b3fc10af22994de4cd7feda3b54be19486a2efe42c099734c60')
+
+    def test_scobc_a1_hello_world(self):
+        self.set_machine('scobc-a1')
+        kernel_path = self.ASSET_HELLO_WORLD.fetch()
+        self.vm.set_console()
+        self.vm.add_args('-kernel', kernel_path)
+        self.vm.launch()
+        wait_for_console_pattern(self, '*** Booting Zephyr OS build v4.5.0 ***')
+        wait_for_console_pattern(self, 'Hello World! scobc_a1')
+
+
+if __name__ == '__main__':
+    QemuSystemTest.main()
-- 
2.43.0


