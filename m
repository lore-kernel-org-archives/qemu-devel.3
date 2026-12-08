Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9594F606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:49:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaroi-0002Ah-I2; Tue, 08 Dec 2026 04:49:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xarod-00029E-11
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 04:48:55 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xarob-0004dE-2Z
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 04:48:54 -0500
Received: from loongson.cn (unknown [10.40.46.54])
 by gateway (Coremail) with SMTP id _____8CxfdJ+0hdrRLMmAA--.1960S3;
 Tue, 08 Dec 2026 17:48:46 +0800 (CST)
Received: from fedora.loongson.cn (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJDxRs1w0hdrxoQ6AA--.36149S5;
 Tue, 08 Dec 2026 17:48:40 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Song Gao <17746591750@163.com>
Cc: Xianglai Li <lixianglai@loongson.cn>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 qemu-devel@nongnu.org
Subject: [PATCH 3/3] tests/data/acpi/loongarch64: Update expected DSDT.*
Date: Tue,  8 Dec 2026 17:50:10 +0800
Message-ID: <20261208095010.418913-4-maobibo@loongson.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208095010.418913-1-maobibo@loongson.cn>
References: <20261208095010.418913-1-maobibo@loongson.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJDxRs1w0hdrxoQ6AA--.36149S5
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxXr15WryrXF13CFyxuF1rGrX_yoW5ur48p3
 4aywnakr4xtFn3GFZ8WF93WF1kJrZF9FsrWF1rJry2kF42kryDXw1agr93ta45Aw1UXw4x
 Zw18Gry8tFn3X3XCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
 xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
 1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv
 67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
 Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
 6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
 vE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
 42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
 kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU2F4iUUUUU
Received-SPF: pass client-ip=114.242.206.163; envelope-from=maobibo@loongson.cn;
 helo=mail.loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update DSDT table with pci native hotplug feature enabled.

--- acpi_old/tests/data/acpi/loongarch64/virt/DSDT.dsl  2026-12-08 17:22:44.868000000 +0800
+++ acpi_new/tests/data/acpi/loongarch64/virt/DSDT.dsl  2026-12-08 17:19:24.077000000 +0800
@@ -11,7 +11,7 @@
  *     Signature        "DSDT"
  *     Length           0x000010FF (4351)
  *     Revision         0x01 **** 32-bit table (V1), no 64-bit math support
- *     Checksum         0x01
+ *     Checksum         0x00
  *     OEM ID           "BOCHS "
  *     OEM Table ID     "BXPC    "
  *     OEM Revision     0x00000001 (1)
@@ -1276,7 +1276,7 @@ DefinitionBlock ("", "DSDT", 1, "BOCHS "
                 CreateDWordField (Arg3, 0x04, CDW2)
                 CreateDWordField (Arg3, 0x08, CDW3)
                 Local0 = CDW3 /* \PCI0._OSC.CDW3 */
-                Local0 &= 0x1E
+                Local0 &= 0x1F
                 If ((Arg1 != One))
                 {
                     CDW1 |= 0x08

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 tests/data/acpi/loongarch64/virt/DSDT         | Bin 4351 -> 4351 bytes
 tests/data/acpi/loongarch64/virt/DSDT.memhp   | Bin 5572 -> 5572 bytes
 tests/data/acpi/loongarch64/virt/DSDT.numamem | Bin 4357 -> 4357 bytes
 .../data/acpi/loongarch64/virt/DSDT.topology  | Bin 4653 -> 4653 bytes
 tests/qtest/bios-tables-test-allowed-diff.h   |   4 ----
 5 files changed, 4 deletions(-)

diff --git a/tests/data/acpi/loongarch64/virt/DSDT b/tests/data/acpi/loongarch64/virt/DSDT
index 9850873cfe67a9397149967c66690933f2b69d94..1e4005c4e4dc8023f67b37334788e58ab224b756 100644
GIT binary patch
delta 26
hcmeyb_+OFBCD<k8zW@URBf~~6V{S(I&34=eSpjnP2W0>N

delta 26
hcmeyb_+OFBCD<k8zW@URBjZLcV{S&d&34=eSpjnV2W0>N

diff --git a/tests/data/acpi/loongarch64/virt/DSDT.memhp b/tests/data/acpi/loongarch64/virt/DSDT.memhp
index 5a6a3bc29e75ff5a20b7aa1d87dfff0cf8595668..5a5e690de9825d734170658224fcccba75361cb6 100644
GIT binary patch
delta 26
hcmX@2eMFnfCD<k8h$sUCBkM*kV{S(I&34>vTmWT&2Alu@

delta 26
hcmX@2eMFnfCD<k8h$sUCBilwUV{S&d&34>vTmWT;2Alu@

diff --git a/tests/data/acpi/loongarch64/virt/DSDT.numamem b/tests/data/acpi/loongarch64/virt/DSDT.numamem
index 3a6580b4ee93f9d2a44faffd6ffe9d3ae9ecd4d2..ba664a06c520e7eafd37b8e41bd32f76b1f5dc4d 100644
GIT binary patch
delta 26
hcmZowYE|NL33dr#6=Yyw?B2*_%*`mj*^c`-D*#bg1`7ZH

delta 26
hcmZowYE|NL33dr#6=Yyw?Agd=%*`mb*^c`-D*#bm1`7ZH

diff --git a/tests/data/acpi/loongarch64/virt/DSDT.topology b/tests/data/acpi/loongarch64/virt/DSDT.topology
index 7901fd9e07225a9d726f94e83e11724d9daae013..ca464a91755949a293e1055f8f9d93ffc1205a7a 100644
GIT binary patch
delta 26
hcmZ3hvQ~x5CD<iISBQauv3MhwF*l?9W;^cpYyewv2AKc=

delta 26
hcmZ3hvQ~x5CD<iISBQauv1B8cF*l>!W;^cpYyew#2AKc=

diff --git a/tests/qtest/bios-tables-test-allowed-diff.h b/tests/qtest/bios-tables-test-allowed-diff.h
index 2ed837faee..dfb8523c8b 100644
--- a/tests/qtest/bios-tables-test-allowed-diff.h
+++ b/tests/qtest/bios-tables-test-allowed-diff.h
@@ -1,5 +1 @@
 /* List of comma-separated changed AML files to ignore */
-"tests/data/acpi/loongarch64/virt/DSDT",
-"tests/data/acpi/loongarch64/virt/DSDT.memhp",
-"tests/data/acpi/loongarch64/virt/DSDT.numamem",
-"tests/data/acpi/loongarch64/virt/DSDT.topology",
-- 
2.54.0


