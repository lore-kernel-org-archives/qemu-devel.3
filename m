Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3252606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 17:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCwEK7B0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaFiu-00024X-Ll; Sun, 06 Dec 2026 12:08:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xaFii-0001wu-JU; Sun, 06 Dec 2026 12:08:18 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xaFif-0001Md-W0; Sun, 06 Dec 2026 12:08:15 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C9B0B60A51;
 Sun,  6 Dec 2026 17:08:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8AE11F0092B;
 Sun,  6 Dec 2026 17:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796576892;
 bh=mjcJPy8V3oh3JS94QX+K5iON/jyvS6lUUY9hX0zyDEI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=aCwEK7B0JdoHG/rkU/zV7NCCN0cHX19vkwb+EguYjqupIdKZ4BxMajGSB3j8FQFQG
 hgm0yTwgjEjgDqyZwFdFaxsmHg6Ez5o7zxgilDyFAJxA9F5xN58ghBCgTigNkaDhmA
 HAIqLxOfgOjrhB9tWGkoWCEfJbwXB/fpGBuhXPjSLYNDClnTjeBwLQn7fIpQ8Jzz72
 ONyfGZS/oU4hNIRD7MniOuDl9stA+39LcYxDR+s/Rnb67aDwuvLhvWJ/FE51TESzUD
 0Gh66H0OkSeksVonwBqXLWYTLSEEJevwU91vCOrA1/tVP19fJvRkvZ39eIylzqnZic
 JN81Xgeg8sIaA==
From: Niklas Cassel <cassel@kernel.org>
To: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>,
 qemu-block@nongnu.org, qemu-devel@nongnu.org
Subject: [PATCH v2 11/13] hw/ide: report out-of-range accesses as ILLEGAL
 REQUEST
Date: Sun,  6 Dec 2026 18:07:37 +0100
Message-ID: <20261206170741.2686220-12-cassel@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206170741.2686220-1-cassel@kernel.org>
References: <20261206170741.2686220-1-cassel@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=cassel@kernel.org; helo=tor.source.kernel.org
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

A non-queued read or write beyond the last logical sector is aborted by
ide_sect_range_ok() before any block I/O is done, without sense data.

Report sense data ILLEGAL REQUEST / LOGICAL BLOCK ADDRESS OUT OF RANGE
for non-NCQ commands trying to do this. Add a qtest for it.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Niklas Cassel <cassel@kernel.org>
---
 hw/ide/core.c           | 22 ++++++++++++++--------
 tests/qtest/ahci-test.c | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+), 8 deletions(-)

diff --git a/hw/ide/core.c b/hw/ide/core.c
index 2dd7a220cc..3236b10812 100644
--- a/hw/ide/core.c
+++ b/hw/ide/core.c
@@ -770,8 +770,9 @@ void ide_set_sector(IDEState *s, int64_t sector_num)
     }
 }
 
-static void ide_rw_error(IDEState *s) {
-    ide_abort_command(s);
+static void ide_rw_error(IDEState *s, SCSISense sense)
+{
+    ide_abort_command_with_sense(s, sense);
     ide_bus_set_irq(s->bus);
 }
 
@@ -926,7 +927,7 @@ static void ide_sector_read(IDEState *s)
     trace_ide_sector_read(sector_num, n);
 
     if (!ide_sect_range_ok(s, sector_num, n)) {
-        ide_rw_error(s);
+        ide_rw_error(s, SENSE_CODE(LBA_OUT_OF_RANGE));
         block_acct_invalid(blk_get_stats(s->blk), BLOCK_ACCT_READ);
         return;
     }
@@ -958,14 +959,19 @@ void ide_set_inactive(IDEState *s, bool more)
     ide_cmd_done(s);
 }
 
-void ide_dma_error(IDEState *s)
+static void ide_dma_error_with_sense(IDEState *s, SCSISense sense)
 {
     ide_dma_buf_commit(s, 0);
-    ide_abort_command(s);
+    ide_abort_command_with_sense(s, sense);
     ide_set_inactive(s, false);
     ide_bus_set_irq(s->bus);
 }
 
+void ide_dma_error(IDEState *s)
+{
+    ide_dma_error_with_sense(s, SENSE_CODE(NO_SENSE));
+}
+
 int ide_handle_rw_error(IDEState *s, int error, int op)
 {
     bool is_read = (op & IDE_RETRY_READ) != 0;
@@ -981,7 +987,7 @@ int ide_handle_rw_error(IDEState *s, int error, int op)
         } else if (IS_IDE_RETRY_ATAPI(op)) {
             ide_atapi_io_error(s, -error);
         } else {
-            ide_rw_error(s);
+            ide_rw_error(s, SENSE_CODE(NO_SENSE));
         }
     }
     blk_error_action(s->blk, action, is_read, error);
@@ -1069,7 +1075,7 @@ static void ide_dma_cb(void *opaque, int ret)
 
     if ((s->dma_cmd == IDE_DMA_READ || s->dma_cmd == IDE_DMA_WRITE) &&
         !ide_sect_range_ok(s, sector_num, n)) {
-        ide_dma_error(s);
+        ide_dma_error_with_sense(s, SENSE_CODE(LBA_OUT_OF_RANGE));
         block_acct_failed(blk_get_stats(s->blk), &s->acct);
         return;
     }
@@ -1219,7 +1225,7 @@ static void ide_sector_write(IDEState *s)
     trace_ide_sector_write(sector_num, n);
 
     if (!ide_sect_range_ok(s, sector_num, n)) {
-        ide_rw_error(s);
+        ide_rw_error(s, SENSE_CODE(LBA_OUT_OF_RANGE));
         block_acct_invalid(blk_get_stats(s->blk), BLOCK_ACCT_WRITE);
         return;
     }
diff --git a/tests/qtest/ahci-test.c b/tests/qtest/ahci-test.c
index 14d4c79e2b..f49de2d02b 100644
--- a/tests/qtest/ahci-test.c
+++ b/tests/qtest/ahci-test.c
@@ -1231,6 +1231,24 @@ static uint32_t ahci_sense(AHCIQState *ahci, unsigned px)
     return (fis.lba_lo[2] & 0x0f) << 16 | fis.lba_lo[1] << 8 | fis.lba_lo[0];
 }
 
+/* Issue a 512-byte data-in command at @lba that is expected to be aborted */
+static void ahci_read_expect_abort(AHCIQState *ahci, unsigned px, uint8_t op,
+                                   uint64_t lba)
+{
+    uint64_t ptr = ahci_alloc(ahci, 512);
+    AHCICommand *cmd = ahci_command_create(op);
+
+    ahci_command_set_buffer(cmd, ptr);
+    ahci_command_set_size(cmd, 512);
+    ahci_command_set_offset(cmd, lba);
+    ahci_command_expect_error(cmd, ATA_ERR_ABRT);
+    ahci_command_commit(ahci, cmd, px);
+    ahci_command_issue(ahci, cmd);
+    ahci_command_verify(ahci, cmd);
+    ahci_command_free(cmd);
+    ahci_free(ahci, ptr);
+}
+
 /**
  * Fragmented DMA test: Perform a standard 4K DMA read/write
  * test, but make sure the physical regions are fragmented to
@@ -2944,6 +2962,19 @@ static void test_sense_data_set_features(void)
     ahci_shutdown(ahci);
 }
 
+static void test_sense_data_lba_range(void)
+{
+    const uint64_t lba = (uint64_t)test_image_size_mb * 1024 * 1024 / 512;
+    unsigned px;
+    AHCIQState *ahci = ahci_boot_with_sense_data(&px);
+
+    ahci_read_expect_abort(ahci, px, CMD_READ_PIO_EXT, lba);
+    g_assert_cmphex(ahci_sense(ahci, px), ==, 0x052100);
+    ahci_read_expect_abort(ahci, px, CMD_READ_DMA_EXT, lba);
+    g_assert_cmphex(ahci_sense(ahci, px), ==, 0x052100);
+    ahci_shutdown(ahci);
+}
+
 int main(int argc, char **argv)
 {
     const char *arch, *base;
@@ -3037,6 +3068,7 @@ int main(int argc, char **argv)
     qtest_add_func("/ahci/io/pio/read_log", test_read_log_pio);
     qtest_add_func("/ahci/io/sense_data/set_features",
                    test_sense_data_set_features);
+    qtest_add_func("/ahci/io/sense_data/lba_range", test_sense_data_lba_range);
 
     for (i = MODE_BEGIN; i < NUM_MODES; i++) {
         for (j = ADDR_MODE_BEGIN; j < NUM_ADDR_MODES; j++) {
-- 
2.56.1


