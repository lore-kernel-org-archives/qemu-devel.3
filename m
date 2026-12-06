Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D26606A321
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 17:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2e96Gp6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaFiv-00024k-PL; Sun, 06 Dec 2026 12:08:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xaFim-0001z6-Co; Sun, 06 Dec 2026 12:08:20 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xaFik-0001iv-Ho; Sun, 06 Dec 2026 12:08:20 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5FFBB422B7;
 Sun,  6 Dec 2026 17:08:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B5F01F0092B;
 Sun,  6 Dec 2026 17:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796576897;
 bh=QuluG2Wp/+gzbNV/LDThF5YFu4/jZq/m1zfWcwCsVz0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=A2e96Gp6k9SxSmpTSlx+FaiXrSXmE36WXmymHf8XyPNc1BPLagKC+MajDBawd3nTy
 FLbWM3uKbLLlMPsLr79y4yogrywaEAXh+Ol5KKHqVa0Tz5cWeVln5gQNE1JUqy3TSF
 QaJwVzPhoOKnglb8QrOwy2ItOUU6gChcsqZwqpBIP9r4zUWshs0XVPyBrM83DpAqEO
 jmTpCxHSiUlldxjKS91WmyugyIz9VdSooEqRAk+MVXMdqZqCd1PpZpK1197UFdtCkN
 9zZ8EDKofHbN/LB0JOCRYYR9yaqJVXOAl6uGcbz7dHIX/0r0hdv4wItuTgG/o/QHSx
 H/P0/XEr4QgOQ==
From: Niklas Cassel <cassel@kernel.org>
To: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>,
 qemu-block@nongnu.org, qemu-devel@nongnu.org
Subject: [PATCH v2 13/13] hw/ide: report ACS-6 compliance behind AHCI
Date: Sun,  6 Dec 2026 18:07:39 +0100
Message-ID: <20261206170741.2686220-14-cassel@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206170741.2686220-1-cassel@kernel.org>
References: <20261206170741.2686220-1-cassel@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=cassel@kernel.org; helo=sea.source.kernel.org
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Behind AHCI, a disk now implements the General Purpose Logging and
Sense Data Reporting feature sets, the NCQ logs and RECEIVE FPDMA
QUEUED.

Report compliance with ACS-6 in IDENTIFY DEVICE: word 80 sets
every major version bit from ATA/ATAPI-4 to ACS-6 (bits 13:4), and
word 81 reports the latest ACS-6 minor version, ACS-6 version 11
(0070h).

A disk on another controller has none of these, and keeps reporting
ATA/ATAPI-4 to ATA/ATAPI-7, with the ATA/ATAPI-5 minor version (0016h).

Correct the comment of that major version, which named ATA-3 to
ATA/ATAPI-6. Check both in the identify qtests.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 hw/ide/core.c           | 9 +++++++--
 tests/qtest/ahci-test.c | 2 ++
 tests/qtest/ide-test.c  | 2 ++
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/hw/ide/core.c b/hw/ide/core.c
index f3595ee9b8..c4896443d4 100644
--- a/hw/ide/core.c
+++ b/hw/ide/core.c
@@ -221,8 +221,13 @@ static void ide_identify(IDEState *s)
         put_le16(p + 78, (1 << 7));
     }
 
-    put_le16(p + 80, 0xf0); /* ata3 -> ata6 supported */
-    put_le16(p + 81, 0x16); /* conforms to ata5 */
+    if (s->ncq_queues) {
+        put_le16(p + 80, 0x3ff0); /* ATA/ATAPI-4 -> ACS-6 supported */
+        put_le16(p + 81, 0x70); /* conforms to ACS-6 version 11 */
+    } else {
+        put_le16(p + 80, 0xf0); /* ATA/ATAPI-4 -> ATA/ATAPI-7 supported */
+        put_le16(p + 81, 0x16); /* conforms to ata5 */
+    }
     /* 14=NOP supported, 5=WCACHE supported, 0=SMART supported */
     put_le16(p + 82, (1 << 14) | (1 << 5) | 1);
     /* 13=flush_cache_ext,12=flush_cache,10=lba48 */
diff --git a/tests/qtest/ahci-test.c b/tests/qtest/ahci-test.c
index d06599e0b3..bc056c0623 100644
--- a/tests/qtest/ahci-test.c
+++ b/tests/qtest/ahci-test.c
@@ -851,6 +851,8 @@ static void ahci_test_identify(AHCIQState *ahci)
 
     sect_size = le16_to_cpu(*((uint16_t *)(&buff[5])));
     g_assert_cmphex(sect_size, ==, AHCI_SECTOR_SIZE);
+    g_assert_cmphex(le16_to_cpu(buff[80]), ==, 0x3ff0);
+    g_assert_cmphex(le16_to_cpu(buff[81]), ==, 0x70);
 }
 
 static void ahci_test_io_rw_simple(AHCIQState *ahci, unsigned bufsize,
diff --git a/tests/qtest/ide-test.c b/tests/qtest/ide-test.c
index d82efdfdda..c6438326ea 100644
--- a/tests/qtest/ide-test.c
+++ b/tests/qtest/ide-test.c
@@ -749,6 +749,8 @@ static void test_identify(void)
     assert_bit_clear(buf[84], 0x20);
     assert_bit_clear(buf[86], 0x8000);
     g_assert_cmphex(buf[119], ==, 0);
+    g_assert_cmphex(buf[80], ==, 0xf0);
+    g_assert_cmphex(buf[81], ==, 0x16);
 
     ide_test_quit(qts);
     free_pci_device(dev);
-- 
2.56.1


