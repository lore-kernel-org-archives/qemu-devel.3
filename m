Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCE7606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 11:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/2g0LJ7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZoJ5-0008Ld-Dj; Sat, 05 Dec 2026 06:51:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <akshatrawat095@gmail.com>)
 id 1xZm07-00068z-De
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 04:24:17 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <akshatrawat095@gmail.com>)
 id 1xZm04-0007iw-AL
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 04:24:15 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-3282db206d3so201000eec.0
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 01:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796462651; x=1797067451; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9k+fNC8pKBIGlQW24Bfh/1/Pxhv8wWIFaF/wa38dB0Y=;
 b=i/2g0LJ7fsgwk7YUTKAuWQ+OJMbgpuYxwkXoETCrB0sVNaluSAfluDmI16AuDhFikW
 p2RpfGsUTCFKWGCab8OstQu7q5DLmVu1MAbzZJJRi3vHAIHEjYbLhXc+62qo9T899oNU
 i1o8jgRi/uQ6k1HfJ04fAx72Bfc/LSfoBDcLW9+bIhkEKFx38ApS1Lohh7AxvMBQpDxo
 7m8nQOL8/K37cHw7lt0Wrtaxohd7AzLdIqQFXKwMKLqzQNftopYcS0dArdEXbSxvEVLF
 kVs9KDwIOrSF4tNzA7429T61Qu02jZ/MewD4saDEBfAKmCVlZSp3iN0wE3dCIiKyxsNi
 8+Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796462651; x=1797067451;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9k+fNC8pKBIGlQW24Bfh/1/Pxhv8wWIFaF/wa38dB0Y=;
 b=GtpYMqy5U91HJ9fYcT3sCDUCp+5R28A5L01fPsPfiOpLt4emPHLPIKOlfYKVYRvI62
 Vppjb9x5hb/hJPBvHVNBABbaM5HEmkGJOttf9u2zxe74f0hHt0F3MpWih9vXKXf8WBdc
 CZ1BESmr7HpWqvgZHjaPS3YvS6ABf3/VnGPp+qYx/oGuRYKVqR7r/SAJsBY5jtxXBkIc
 mrDP8R1mEx3H36O2cwKUdpgZjbOpN2oz3GoxCfUf2D1K1wnBQeFm3l1Gf01KSDxXpkaG
 NHsPBx6zYVdzDL9wQr/GpUldd4UNzAX3TE9ippK2ee4Q7exScEQK3o9WJ/OK3pUme0T6
 bkEA==
X-Gm-Message-State: APuU4Z97wv2tEFqkkVGzMX8ymqnrxas4jNLGemD9QTfQ5AMyB7eEPgZ9
 9eYdPMa8ybzEE2wGoczv6tqf/v+90hyujiK/VT+X4MUyeVpL6BiKxmrbLXJuRsrD
X-Gm-Gg: AZFdTZdDkCEvm6dYwtdbQiKY8u7hPZI4aYGFj7Q63FbQ9qIUPbtBw+ENVVGlgSo8+2V
 LT2IvXsHR/KtZu+pWAQRfjmlX8O3wDZNDSD7sGiCLKRBLI7g7knp0btvswRAMZ0uloJmUHa/on3
 onF+3h2vEY0r7ObA3VSvQc4/eU/E6pej79zcpU44clgg+VbPDnVenYot2VeU4pPaz6mr4R73N3c
 cvqtupoGbP5n6XwWvXiXLz/gEyUu5oQAAs08qxu2GNxZVQeUcS6jO5XRx1p8A+f1NaHLcogyyTM
 q+jfnbT3wC0lmfMKKemNh+qmsvy7sSjXIfPjVBFcdELgj/KKEhLvCnUk7r3k5j6jtTLeZ/82Abr
 tT2OIqySc9CQ8pM/o9n8l2a3laL9BvJF6GNwFJZ/t2jPcto9nWqezcFQeSwhtgUlJ/B3HSleu3g
 z40fvLIC5gFsXE2ZxzL4gPw5T7l3tGc5wJGDt28MjoJ5Hhh3BrZtTgx/0UDGQkRrKygC+jUOb1W
 J2Zng7bb2ytZfzwpyvBM4buGC1hpZBFNSP0eRmmzbA/ogXeXdeb11P7V+NEqhX+4cVFPW4b9oJz
 fpzeEI6H9UymWuz7316WgOOI6A3eomNbKiPViE7RXU0/aa2lUZGsJ0AKfItH
X-Received: by 2002:a05:693c:6209:b0:386:ad3b:a48a with SMTP id
 5a478bee46e88-38751fc5a67mr4867376eec.5.1796462650767; 
 Sat, 05 Dec 2026 01:24:10 -0800 (PST)
Received: from LAPTOP-LJ15R92N.localdomain ([152.59.25.166])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875226fa94sm15773333eec.29.2026.12.05.01.23.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 01:24:10 -0800 (PST)
From: Akshat Rawat <akshatrawat095@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, kwolf@redhat.com, hreitz@redhat.com,
 stefanha@redhat.com, fam@euphon.net,
 Akshat Rawat <akshatrawat095@gmail.com>
Subject: [PATCH 3/3] tests: add regression coverage for emulated FUA flushes
Date: Sat,  5 Dec 2026 09:25:14 +0000
Message-ID: <20261205092514.404-4-akshatrawat095@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205092514.404-1-akshatrawat095@gmail.com>
References: <20261205092514.404-1-akshatrawat095@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=akshatrawat095@gmail.com; helo=mail-dy1-x132e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 05 Dec 2026 06:51:55 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a /block-backend/emulate_fua_flush unit test covering FUA writes,
write-zeroes (both native zero without FUA and pwritev fallback),
max_transfer splitting, unaligned RMW writes, flush error propagation,
and BDRV_O_NO_FLUSH handling.

Also add iotests/file-fua to verify with blkdebug that FUA writes and
write-zeroes under file-posix aio=threads invoke flush during the write
operation rather than skipping it until close.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5056
Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
---
 tests/qemu-iotests/tests/file-fua     |  76 +++++++++++
 tests/qemu-iotests/tests/file-fua.out |  15 ++
 tests/unit/test-block-backend.c       | 188 +++++++++++++++++++++++++-
 3 files changed, 278 insertions(+), 1 deletion(-)
 create mode 100755 tests/qemu-iotests/tests/file-fua
 create mode 100644 tests/qemu-iotests/tests/file-fua.out

diff --git a/tests/qemu-iotests/tests/file-fua b/tests/qemu-iotests/tests/file-fua
new file mode 100755
index 00000000..5e85933c
--- /dev/null
+++ b/tests/qemu-iotests/tests/file-fua
@@ -0,0 +1,76 @@
+#!/usr/bin/env bash
+# SPDX-License-Identifier: GPL-2.0-or-later
+# group: rw auto quick
+#
+# Verify that FUA write and write-zeroes requests flush when FUA is emulated,
+# including file-posix under aio=threads.
+#
+# Regression test for:
+# https://gitlab.com/qemu-project/qemu/-/issues/5056
+#
+# Copyright (C) 2026 Akshat Rawat
+
+seq=$(basename "$0")
+echo "QA output created by $seq"
+
+status=1	# failure is the default!
+
+_cleanup()
+{
+    _cleanup_test_img
+    _rm_test_img "$TEST_IMG.raw"
+}
+trap "_cleanup; exit \$status" 0 1 2 3 15
+
+# get standard environment, filters and checks
+cd ..
+. ./common.rc
+. ./common.filter
+
+_supported_fmt raw qcow2
+_supported_proto file
+_require_drivers blkdebug
+
+size=1M
+_make_test_img $size
+$QEMU_IMG create -f raw "$TEST_IMG.raw" $size > /dev/null
+
+# Ignore the harness default --aio flag when testing aio=threads explicitly.
+QEMU_IO_OPTIONS=$(echo "$QEMU_IO_OPTIONS_NO_FMT" | sed 's/--aio [^ ]*//g')
+
+fmt_opts="driver=$IMGFMT,file.driver=blkdebug"
+fmt_opts+=",file.inject-error.0.event=flush_to_disk"
+fmt_opts+=",file.inject-error.0.errno=5"
+fmt_opts+=",file.inject-error.0.once=on"
+fmt_opts+=",file.image.driver=file"
+fmt_opts+=",file.image.filename=$TEST_IMG"
+fmt_opts+=",file.image.aio=threads"
+
+raw_opts="driver=blkdebug,inject-error.0.event=none"
+raw_opts+=",inject-error.0.iotype=flush"
+raw_opts+=",inject-error.0.errno=5"
+raw_opts+=",inject-error.0.once=on"
+raw_opts+=",image.driver=file"
+raw_opts+=",image.filename=$TEST_IMG.raw"
+raw_opts+=",image.aio=threads"
+
+echo
+echo "== FUA write with flush_to_disk error injection (aio=threads) =="
+$QEMU_IO -c "write -f 0 4k" --image-opts "$fmt_opts" 2>&1 | _filter_qemu_io
+
+echo
+echo "== FUA write-zeroes with flush_to_disk error injection (aio=threads) =="
+$QEMU_IO -c "write -z -f 0 4k" --image-opts "$fmt_opts" 2>&1 | _filter_qemu_io
+
+echo
+echo "== Direct blkdebug over file-posix (aio=threads) FUA write =="
+$QEMU_IO -c "write -f 0 4k" --image-opts "$raw_opts" 2>&1 | _filter_qemu_io
+
+echo
+echo "== Direct blkdebug over file-posix (aio=threads) FUA write-zeroes =="
+$QEMU_IO -c "write -z -f 0 4k" --image-opts "$raw_opts" 2>&1 | _filter_qemu_io
+
+# success, all done
+echo "*** done"
+rm -f "$seq.full"
+status=0
diff --git a/tests/qemu-iotests/tests/file-fua.out b/tests/qemu-iotests/tests/file-fua.out
new file mode 100644
index 00000000..1bca5b35
--- /dev/null
+++ b/tests/qemu-iotests/tests/file-fua.out
@@ -0,0 +1,15 @@
+QA output created by file-fua
+Formatting 'TEST_DIR/t.IMGFMT', fmt=IMGFMT size=1048576
+
+== FUA write with flush_to_disk error injection (aio=threads) ==
+qemu-io: write failed: Input/output error
+
+== FUA write-zeroes with flush_to_disk error injection (aio=threads) ==
+qemu-io: write failed: Input/output error
+
+== Direct blkdebug over file-posix (aio=threads) FUA write ==
+qemu-io: write failed: Input/output error
+
+== Direct blkdebug over file-posix (aio=threads) FUA write-zeroes ==
+qemu-io: write failed: Input/output error
+*** done
diff --git a/tests/unit/test-block-backend.c b/tests/unit/test-block-backend.c
index 4257b3f8..98bb4a2d 100644
--- a/tests/unit/test-block-backend.c
+++ b/tests/unit/test-block-backend.c
@@ -23,7 +23,7 @@
  */
 
 #include "qemu/osdep.h"
-#include "block/block.h"
+#include "block/block_int.h"
 #include "system/block-backend.h"
 #include "qapi/error.h"
 #include "qemu/main-loop.h"
@@ -70,6 +70,190 @@ static void test_drain_all_aio_error(void)
     blk_unref(blk);
 }
 
+typedef struct BDRVTestFUAState {
+    int write_count;
+    int flush_count;
+    bool inject_flush_error;
+} BDRVTestFUAState;
+
+static int64_t coroutine_fn bdrv_test_fua_co_getlength(BlockDriverState *bs)
+{
+    return 65536;
+}
+
+static void bdrv_test_fua_refresh_limits(BlockDriverState *bs, Error **errp)
+{
+    bs->bl.request_alignment = 512;
+}
+
+static int coroutine_fn bdrv_test_fua_co_preadv(BlockDriverState *bs,
+                                               int64_t offset, int64_t bytes,
+                                               QEMUIOVector *qiov,
+                                               BdrvRequestFlags flags)
+{
+    qemu_iovec_memset(qiov, 0, 0, bytes);
+    return 0;
+}
+
+static int coroutine_fn bdrv_test_fua_co_pwritev(BlockDriverState *bs,
+                                                int64_t offset, int64_t bytes,
+                                                QEMUIOVector *qiov,
+                                                BdrvRequestFlags flags)
+{
+    BDRVTestFUAState *s = bs->opaque;
+
+    g_assert(!(flags & BDRV_REQ_FUA));
+    s->write_count++;
+    return 0;
+}
+
+static int coroutine_fn bdrv_test_fua_co_pwrite_zeroes(BlockDriverState *bs,
+                                                       int64_t offset,
+                                                       int64_t bytes,
+                                                       BdrvRequestFlags flags)
+{
+    BDRVTestFUAState *s = bs->opaque;
+
+    g_assert(!(flags & BDRV_REQ_FUA));
+    s->write_count++;
+    return 0;
+}
+
+static int coroutine_fn bdrv_test_fua_co_flush_to_disk(BlockDriverState *bs)
+{
+    BDRVTestFUAState *s = bs->opaque;
+
+    s->flush_count++;
+    return s->inject_flush_error ? -EIO : 0;
+}
+
+static BlockDriver bdrv_test_fua = {
+    .format_name            = "test-fua",
+    .instance_size          = sizeof(BDRVTestFUAState),
+    .bdrv_co_getlength      = bdrv_test_fua_co_getlength,
+    .bdrv_refresh_limits    = bdrv_test_fua_refresh_limits,
+    .bdrv_co_preadv         = bdrv_test_fua_co_preadv,
+    .bdrv_co_pwritev        = bdrv_test_fua_co_pwritev,
+    .bdrv_co_pwrite_zeroes  = bdrv_test_fua_co_pwrite_zeroes,
+    .bdrv_co_flush_to_disk  = bdrv_test_fua_co_flush_to_disk,
+    .bdrv_child_perm        = bdrv_default_perms,
+};
+
+static BlockDriver bdrv_test_fua_no_zero = {
+    .format_name            = "test-fua-no-zero",
+    .instance_size          = sizeof(BDRVTestFUAState),
+    .bdrv_co_getlength      = bdrv_test_fua_co_getlength,
+    .bdrv_refresh_limits    = bdrv_test_fua_refresh_limits,
+    .bdrv_co_preadv         = bdrv_test_fua_co_preadv,
+    .bdrv_co_pwritev        = bdrv_test_fua_co_pwritev,
+    .bdrv_co_flush_to_disk  = bdrv_test_fua_co_flush_to_disk,
+    .bdrv_child_perm        = bdrv_default_perms,
+};
+
+static void test_emulate_fua_flush(void)
+{
+    BlockBackend *blk;
+    BlockDriverState *bs;
+    BDRVTestFUAState *s;
+    uint8_t buf[8192] = { 0 };
+    int ret;
+
+    blk = blk_new(qemu_get_aio_context(), BLK_PERM_ALL, BLK_PERM_ALL);
+    bs = bdrv_new_open_driver(&bdrv_test_fua, "fua-node", BDRV_O_RDWR,
+                              &error_abort);
+    s = bs->opaque;
+    blk_insert_bs(blk, bs, &error_abort);
+    bdrv_unref(bs);
+
+    /*
+     * A write with BDRV_REQ_FUA on a driver without native FUA support must
+     * flush even when flushed_gen == write_gen prior to the write.
+     */
+    ret = blk_pwrite(blk, 0, 512, buf, BDRV_REQ_FUA);
+    g_assert_cmpint(ret, ==, 0);
+    g_assert_cmpint(s->write_count, ==, 1);
+    g_assert_cmpint(s->flush_count, ==, 1);
+
+    /* A subsequent explicit flush has no new writes to flush. */
+    ret = blk_flush(blk);
+    g_assert_cmpint(ret, ==, 0);
+    g_assert_cmpint(s->flush_count, ==, 1);
+
+    /* Write zeroes with BDRV_REQ_FUA must also flush reliably. */
+    ret = blk_pwrite_zeroes(blk, 0, 512, BDRV_REQ_FUA);
+    g_assert_cmpint(ret, ==, 0);
+    g_assert_cmpint(s->write_count, ==, 2);
+    g_assert_cmpint(s->flush_count, ==, 2);
+
+    /* Follow-up flush must remain a no-op. */
+    ret = blk_flush(blk);
+    g_assert_cmpint(ret, ==, 0);
+    g_assert_cmpint(s->flush_count, ==, 2);
+
+    /* A request exceeding max_transfer splits writes but flushes once. */
+    bs->bl.max_transfer = 4096;
+    ret = blk_pwrite(blk, 0, sizeof(buf), buf, BDRV_REQ_FUA);
+    g_assert_cmpint(ret, ==, 0);
+    g_assert_cmpint(s->write_count, ==, 4);
+    g_assert_cmpint(s->flush_count, ==, 3);
+
+    /* Unaligned write (padding RMW) with FUA must still flush. */
+    ret = blk_pwrite(blk, 100, 100, buf, BDRV_REQ_FUA);
+    g_assert_cmpint(ret, ==, 0);
+    g_assert_cmpint(s->write_count, ==, 5);
+    g_assert_cmpint(s->flush_count, ==, 4);
+
+    /* Flush error is propagated and does not mark write_gen as flushed. */
+    s->inject_flush_error = true;
+    ret = blk_pwrite(blk, 0, 512, buf, BDRV_REQ_FUA);
+    g_assert_cmpint(ret, ==, -EIO);
+    g_assert_cmpint(s->flush_count, ==, 5);
+
+    s->inject_flush_error = false;
+    ret = blk_flush(blk);
+    g_assert_cmpint(ret, ==, 0);
+    g_assert_cmpint(s->flush_count, ==, 6);
+
+    blk_unref(blk);
+
+    /* Write zeroes falling back to pwritev with FUA must flush once. */
+    blk = blk_new(qemu_get_aio_context(), BLK_PERM_ALL, BLK_PERM_ALL);
+    bs = bdrv_new_open_driver(&bdrv_test_fua_no_zero, "fua-no-zero",
+                              BDRV_O_RDWR, &error_abort);
+    s = bs->opaque;
+    bs->bl.max_transfer = 4096;
+    blk_insert_bs(blk, bs, &error_abort);
+    bdrv_unref(bs);
+
+    ret = blk_pwrite_zeroes(blk, 0, sizeof(buf), BDRV_REQ_FUA);
+    g_assert_cmpint(ret, ==, 0);
+    g_assert_cmpint(s->write_count, ==, 2);
+    g_assert_cmpint(s->flush_count, ==, 1);
+
+    ret = blk_flush(blk);
+    g_assert_cmpint(ret, ==, 0);
+    g_assert_cmpint(s->flush_count, ==, 1);
+
+    blk_unref(blk);
+
+    /* With BDRV_O_NO_FLUSH, FUA writes and zeroes must not flush to disk. */
+    blk = blk_new(qemu_get_aio_context(), BLK_PERM_ALL, BLK_PERM_ALL);
+    bs = bdrv_new_open_driver(&bdrv_test_fua, "fua-no-flush",
+                              BDRV_O_RDWR | BDRV_O_NO_FLUSH, &error_abort);
+    s = bs->opaque;
+    blk_insert_bs(blk, bs, &error_abort);
+    bdrv_unref(bs);
+
+    ret = blk_pwrite(blk, 0, 512, buf, BDRV_REQ_FUA);
+    g_assert_cmpint(ret, ==, 0);
+    ret = blk_pwrite_zeroes(blk, 0, 512, BDRV_REQ_FUA);
+    g_assert_cmpint(ret, ==, 0);
+    g_assert_cmpint(s->write_count, ==, 2);
+    g_assert_cmpint(s->flush_count, ==, 0);
+
+    blk_unref(blk);
+}
+
 int main(int argc, char **argv)
 {
     bdrv_init();
@@ -80,6 +264,8 @@ int main(int argc, char **argv)
     g_test_add_func("/block-backend/drain_aio_error", test_drain_aio_error);
     g_test_add_func("/block-backend/drain_all_aio_error",
                     test_drain_all_aio_error);
+    g_test_add_func("/block-backend/emulate_fua_flush",
+                    test_emulate_fua_flush);
 
     return g_test_run();
 }
-- 
2.53.0


