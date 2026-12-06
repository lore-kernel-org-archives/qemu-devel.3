Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08845606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 17:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yjt1XEsJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaFiT-0001pk-KN; Sun, 06 Dec 2026 12:08:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xaFiP-0001o5-0H; Sun, 06 Dec 2026 12:07:58 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xaFiN-0000Ia-3F; Sun, 06 Dec 2026 12:07:56 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C5A6F40DCF;
 Sun,  6 Dec 2026 17:07:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D285B1F0092B;
 Sun,  6 Dec 2026 17:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796576873;
 bh=0gKwizbBNqvv+sgjDrb63+zSI8JyDj9kz2OyuINPAhk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Yjt1XEsJl30Fc4BT7LNRUDE+yzQRFRMWj3YeXgDiWproAlPPx21pqVNOKUC5qaw5K
 QShaV78bRJHhMYXf97ftiIrFy67G4hrzzGKdawh7tw4ToNo+Kob1fySmditRmmt/W9
 gJJqjsdwwUx1ePRcJTJeQope2suHhHi1Hr0cBe7o9+Gi2nXPzM8H2kR/fd+3TEyxw8
 dLYky3Gr0YVip5IGcuPQ2faGA0mLQLhVjGq+dvVuhsN0Iw0ebkPxHw2PMVpRkdlT+/
 UpDr2iwWj4lCEr4/b61BGc1FODr+Kghsh+XKpjya+oEPgvblBXNghUhvOMTiNUM8kA
 8KmsfMjwX9i2Q==
From: Niklas Cassel <cassel@kernel.org>
To: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>,
 qemu-block@nongnu.org, qemu-devel@nongnu.org
Subject: [PATCH v2 03/13] hw/ide/ahci: clear a stale error status when an NCQ
 command is queued
Date: Sun,  6 Dec 2026 18:07:29 +0100
Message-ID: <20261206170741.2686220-4-cassel@kernel.org>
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

Successfully queueing an NCQ command should clear ERR_STAT, BUSY and
DRQ, see ACS-6 table 369 and SATA 3.5a DFPDMAQ2.

Simply restarting the port after a fatal error does not clear ERR_STAT.
The task file status in PxTFD only changes when the device sends a FIS,
i.e. when queueing a new NCQ command.

Without this, we would incorrectly again enter the HBA stopped state
when queueing a new NCQ command after restarting the port. Add a qtest
that issues an NCQ command after a failed WRITE DMA EXT.

Fixes: 2967dc8209dd ("hw/ide/ahci: write D2H FIS when processing NCQ command")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 hw/ide/ahci.c           |  9 ++++--
 tests/qtest/ahci-test.c | 61 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+), 3 deletions(-)

diff --git a/hw/ide/ahci.c b/hw/ide/ahci.c
index 3b872c6cf1..e3ae46e869 100644
--- a/hw/ide/ahci.c
+++ b/hw/ide/ahci.c
@@ -1150,13 +1150,16 @@ static void process_ncq_command(AHCIState *s, int port, const uint8_t *cmd_fis,
 
     /*
      * A NCQ command clears the bit in PxCI after the command has been QUEUED
-     * successfully (ERROR not set, BUSY and DRQ cleared).
-     *
-     * For NCQ commands, PxCI will always be cleared here.
+     * successfully (ERROR not set, BUSY and DRQ cleared). A device reports
+     * this status for every command that it queues (SATA 3.5a DFPDMAQ2,
+     * ACS-6 table 369), whatever the status of the previous command was, so
+     * PxCI will always be cleared here.
      *
      * (Once the NCQ command is COMPLETED, the device will send a SDB FIS with
      * the interrupt bit set, which will clear PxSACT and raise an interrupt.)
      */
+    ad->port.ifs[0].status = READY_STAT | SEEK_STAT;
+    ad->port.ifs[0].error = 0;
     ahci_clear_cmd_issue(ad, slot);
 
     /*
diff --git a/tests/qtest/ahci-test.c b/tests/qtest/ahci-test.c
index 6ec8356da0..8fc6a38bfc 100644
--- a/tests/qtest/ahci-test.c
+++ b/tests/qtest/ahci-test.c
@@ -1169,6 +1169,66 @@ static void test_flush_retry(void)
     ahci_shutdown(ahci);
 }
 
+/*
+ * An NCQ command issued after a failed non-NCQ command is queued with BSY,
+ * DRQ and ERR cleared (SATA 3.5a DFPDMAQ2), so its PxCI bit is cleared and
+ * it completes without the error of the earlier command.
+ */
+static void test_ncq_after_error(void)
+{
+    AHCIQState *ahci;
+    AHCICommand *cmd;
+    uint32_t bit;
+    uint64_t ptr;
+    uint8_t px;
+    int i;
+
+    prepare_blkdebug_script(debug_path, "write_aio");
+    ahci = ahci_boot_and_enable("-drive file=blkdebug:%s:%s,if=none,id=drive0,"
+                                "format=%s -M q35 -device ide-hd,drive=drive0",
+                                debug_path, tmp_path, imgfmt);
+    px = ahci_port_select(ahci);
+    ahci_port_clear(ahci, px);
+
+    /* A WRITE DMA EXT that fails with the injected I/O error */
+    ptr = ahci_alloc(ahci, 512);
+    cmd = ahci_command_create(CMD_WRITE_DMA_EXT);
+    ahci_command_set_buffer(cmd, ptr);
+    ahci_command_set_size(cmd, 512);
+    ahci_command_commit(ahci, cmd, px);
+    ahci_command_issue(ahci, cmd);
+    g_assert_cmphex(ahci_px_rreg(ahci, px, AHCI_PX_IS) & AHCI_PX_IS_TFES,
+                    !=, 0);
+    ahci_command_free(cmd);
+
+    /* Restart the port, as after any error (AHCI 1.3.1 6.2.2.1) */
+    ahci_px_clr(ahci, px, AHCI_PX_CMD, AHCI_PX_CMD_ST);
+    ahci_port_clear(ahci, px);
+    ahci_px_set(ahci, px, AHCI_PX_CMD, AHCI_PX_CMD_ST);
+
+    cmd = ahci_command_create(READ_FPDMA_QUEUED);
+    ahci_command_set_buffer(cmd, ptr);
+    ahci_command_set_size(cmd, 512);
+    ahci_command_commit(ahci, cmd, px);
+    ahci_command_issue_async(ahci, cmd);
+    bit = 1u << ahci_command_slot(cmd);
+    for (i = 0; i < 100000 && (ahci_px_rreg(ahci, px, AHCI_PX_SACT) & bit);
+         i++) {
+        usleep(50);
+    }
+    g_assert_cmphex(ahci_px_rreg(ahci, px, AHCI_PX_SACT) & bit, ==, 0);
+    /* The command was acknowledged without an error, and PxCI cleared */
+    g_assert_cmphex(ahci_px_rreg(ahci, px, AHCI_PX_IS) & AHCI_PX_IS_TFES,
+                    ==, 0);
+    g_assert_cmphex(ahci_px_rreg(ahci, px, AHCI_PX_CI) & bit, ==, 0);
+    /* STS.ERR and the ERR field: nothing left from the failed command */
+    g_assert_cmphex(ahci_px_rreg(ahci, px, AHCI_PX_TFD) & 0xff01, ==, 0);
+
+    ahci_command_free(cmd);
+    ahci_free(ahci, ptr);
+    ahci_shutdown(ahci);
+}
+
 /*
  * After a command fails, the HBA processes no further commands until software
  * clears PxCMD.ST (AHCI 1.3.1 6.2.2), so it does not execute the failed
@@ -2500,6 +2560,7 @@ int main(int argc, char **argv)
 
     qtest_add_func("/ahci/flush/simple", test_flush);
     qtest_add_func("/ahci/flush/retry", test_flush_retry);
+    qtest_add_func("/ahci/io/ncq/after_error", test_ncq_after_error);
     qtest_add_func("/ahci/io/dma/halt_after_error", test_halt_after_error);
     qtest_add_func("/ahci/flush/migrate", test_flush_migrate);
 
-- 
2.56.1


