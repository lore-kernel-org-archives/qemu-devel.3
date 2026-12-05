Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46359606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 11:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lf5X1mEk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZoJ3-0008Iz-6l; Sat, 05 Dec 2026 06:51:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <akshatrawat095@gmail.com>)
 id 1xZlzm-00065I-5n
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 04:23:54 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <akshatrawat095@gmail.com>)
 id 1xZlzk-0007KE-1i
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 04:23:53 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-3874cf36e63so2463572eec.0
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 01:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796462631; x=1797067431; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6iMDzV//uGpwyv10Gf98HqCshZTfTEXRxN2I6lqFNRw=;
 b=Lf5X1mEksdf3ZknbypXq/2dazm6D5wcjWvSlQyGscPYmquKbCGs8QmmV9WGaRphZ3w
 BjEuQxGmHM8IlrSI/yDt1VDbT9fXJioptId2qVjB3kHYVQ9y48k0GtANHNGYk2K5l6bo
 zndbhoD7CEGR/rVKAsVGSBiI39SM3gfeMKGfA2KpLoPHizW4DguN58Wsy7eOYZzozoHG
 KZqSG7ZpT9HxC6hSmvOcyw5rigpBqaXtO4vnJOX2bqE+RI/VQcAKJkgnbAlS0Jh0UCnj
 M5KzBlhXtQTNPpWrZT7DYrWLIRwX0DC+wNjGutCMes1ocPEwrikmZVF1DmOlXJojgLAT
 rlfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796462631; x=1797067431;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6iMDzV//uGpwyv10Gf98HqCshZTfTEXRxN2I6lqFNRw=;
 b=air4u7VCu6cxlXyOhute6o8nZjHxd/+WojYbxIviuGwAU3OWAlSkPgl3DzN325MnVh
 VUabb05sSiZqPI/iXgYzToZODwEQSF6+lW/6jR4byuIwLG6AUFw7zGLSY6T2yXtFMWb3
 GyXjN+BMvJQR+N3qqqVjV3Dgob3SbfZDJTEf/SvylI5ypgDFbS4F+u9sRYv1Ex6Jn48S
 Xm22yntJX98eDNYdex4Yft0EGR01mhSSEI99XsSFg/HYD6ORLtCTwZqJCc7dm4Suy+9o
 LDYMab3XmBUI62kOVzfPRmi7J3CUUgCW6IxCfXV0cEq8IULTROh2PpgaD5h3n1M5/KeP
 8urQ==
X-Gm-Message-State: AB4q+uG0L5yd2zl7Rtjeu96c/cDYdDiFmGK/+3KwOFNHLJn52wisLHHp
 m00FDynKiFVrR8CgsVe4NweyWsC3KBOoAyvCv1j1Mv7NQwmzbIdssLn+TQ4oQEJZ
X-Gm-Gg: AZFdTZcPwoR86Oi6bIvyl+oGLCL056JPr27H7tQ0alsDt73OKk6GfDYowKB3hJ823/I
 lPkeaNCX2wjfDmtsW8yjKs//LYgJInocba/fhCg5oqAriTfh4Ax9WUmRFPJ9yAEx3kt0qw5QsbZ
 MefTmBEUiF8akYEwT7Kl/WRHA056w4rbdFyXJbE4pGZQGgOAqwSLSeGA3Xy845dxb2wC4mG0YGF
 wdeb3Wx5t0a2karFRA3pqUUBWqJ4Mbqyhm59UBDEyynsGZYWGbeipzZNfGTZlIvSUTDQQmhqkss
 ZyDgf/2QXJT6qdhqWldSdSZ/Suk30DEzSpUoaPK443kb0hrlBnZNKannQXzeCIRNC5Dm49Nf03d
 W2ER9obQQ+zOYc0pbj+FJdDveoNmMfmX1v7AfyraMhm+V+UHoN1DbnWsi4fkRINXqcYbrbSUsN0
 sltTyaWuLhO24xrr5uqjAmZO+RZbjnb1QfnNiV5Ab9nu+/1F1TKetBV2baNuP8v+MEoXpGeJNds
 PguUp2kNb61ItSGfjLcG+7ftXr9tL63Fa4uiAaVZWc6pMCyvU5yP00yO7LIzQs3z1xOkViiVbMn
 tVCHOMh0kzHndSiQ5SVeDZHSLDr7lPV7+c/E0PqHwYbEpCTL3AOSNJSl0NUW
X-Received: by 2002:a05:7300:d213:b0:381:6b5:56e6 with SMTP id
 5a478bee46e88-3875211bd90mr4251258eec.16.1796462630560; 
 Sat, 05 Dec 2026 01:23:50 -0800 (PST)
Received: from LAPTOP-LJ15R92N.localdomain ([152.59.25.166])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875226fa94sm15773333eec.29.2026.12.05.01.23.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 01:23:50 -0800 (PST)
From: Akshat Rawat <akshatrawat095@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, kwolf@redhat.com, hreitz@redhat.com,
 stefanha@redhat.com, fam@euphon.net,
 Akshat Rawat <akshatrawat095@gmail.com>
Subject: [PATCH 1/3] block/io: emulate FUA after bdrv_co_write_req_finish()
Date: Sat,  5 Dec 2026 09:25:12 +0000
Message-ID: <20261205092514.404-2-akshatrawat095@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205092514.404-1-akshatrawat095@gmail.com>
References: <20261205092514.404-1-akshatrawat095@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=akshatrawat095@gmail.com; helo=mail-dy1-x1329.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a driver does not handle BDRV_REQ_FUA natively, bdrv_driver_pwritev()
and bdrv_co_do_pwrite_zeroes() emulate it by calling bdrv_co_flush(bs).
However, both run inside bdrv_aligned_pwritev() before
bdrv_co_write_req_finish() increments bs->write_gen. If bs->flushed_gen
already equals bs->write_gen prior to the request, bdrv_co_flush() sees
bs->flushed_gen == current_gen and skips flushing bs to disk.

Moreover, calling bdrv_co_write_req_finish() after bdrv_co_flush() bumped
bs->write_gen after the disk flush already completed, leaving bs looking
unflushed for the next flush.

Move emulated FUA flushing out of bdrv_driver_pwritev() and
bdrv_co_do_pwrite_zeroes() into bdrv_aligned_pwritev(), running
bdrv_co_flush(bs) only after bdrv_co_write_req_finish() has incremented
bs->write_gen.

Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
---
 block/io.c | 111 +++++++++++++++++++++++++++++------------------------
 1 file changed, 60 insertions(+), 51 deletions(-)

diff --git a/block/io.c b/block/io.c
index 5e2734e5..96e6ff89 100644
--- a/block/io.c
+++ b/block/io.c
@@ -48,7 +48,8 @@
 #define MAX_ZERO_CHECK_BUFFER (128 * KiB)
 
 static int coroutine_fn bdrv_co_do_pwrite_zeroes(BlockDriverState *bs,
-    int64_t offset, int64_t bytes, BdrvRequestFlags flags);
+    int64_t offset, int64_t bytes, BdrvRequestFlags flags,
+    bool *emulate_fua);
 
 static void coroutine_fn
 bdrv_wait_serialising_requests_locked(BdrvTrackedRequest *self);
@@ -1064,7 +1065,6 @@ bdrv_driver_pwritev(BlockDriverState *bs, int64_t offset, int64_t bytes,
                     BdrvRequestFlags flags)
 {
     BlockDriver *drv = bs->drv;
-    bool emulate_fua = false;
     int64_t sector_num;
     unsigned int nb_sectors;
     QEMUIOVector local_qiov;
@@ -1081,18 +1081,13 @@ bdrv_driver_pwritev(BlockDriverState *bs, int64_t offset, int64_t bytes,
         flags &= ~BDRV_REQ_FUA;
     }
 
-    if ((flags & BDRV_REQ_FUA) &&
-        (~bs->supported_write_flags & BDRV_REQ_FUA)) {
-        flags &= ~BDRV_REQ_FUA;
-        emulate_fua = true;
-    }
+    assert(!((flags & ~bs->supported_write_flags) & BDRV_REQ_FUA));
 
     flags &= bs->supported_write_flags;
 
     if (drv->bdrv_co_pwritev_part) {
-        ret = drv->bdrv_co_pwritev_part(bs, offset, bytes, qiov, qiov_offset,
-                                        flags);
-        goto emulate_flags;
+        return drv->bdrv_co_pwritev_part(bs, offset, bytes, qiov, qiov_offset,
+                                         flags);
     }
 
     if (qiov_offset > 0 || bytes != qiov->size) {
@@ -1102,7 +1097,7 @@ bdrv_driver_pwritev(BlockDriverState *bs, int64_t offset, int64_t bytes,
 
     if (drv->bdrv_co_pwritev) {
         ret = drv->bdrv_co_pwritev(bs, offset, bytes, qiov, flags);
-        goto emulate_flags;
+        goto out;
     }
 
     if (drv->bdrv_aio_pwritev) {
@@ -1119,7 +1114,7 @@ bdrv_driver_pwritev(BlockDriverState *bs, int64_t offset, int64_t bytes,
             qemu_coroutine_yield();
             ret = co.ret;
         }
-        goto emulate_flags;
+        goto out;
     }
 
     sector_num = offset >> BDRV_SECTOR_BITS;
@@ -1132,11 +1127,7 @@ bdrv_driver_pwritev(BlockDriverState *bs, int64_t offset, int64_t bytes,
     assert(drv->bdrv_co_writev);
     ret = drv->bdrv_co_writev(bs, sector_num, nb_sectors, qiov, flags);
 
-emulate_flags:
-    if (ret == 0 && emulate_fua) {
-        ret = bdrv_co_flush(bs);
-    }
-
+out:
     if (qiov == &local_qiov) {
         qemu_iovec_destroy(&local_qiov);
     }
@@ -1293,7 +1284,7 @@ bdrv_co_do_copy_on_readv(BdrvChild *child, int64_t offset, int64_t bytes,
                  * BDRV_REQ_MAY_UNMAP, if it will allow for a sparser copy
                  * that still correctly reads as zero? */
                 ret = bdrv_co_do_pwrite_zeroes(bs, align_offset, pnum,
-                                               BDRV_REQ_WRITE_UNCHANGED);
+                                               BDRV_REQ_WRITE_UNCHANGED, NULL);
             } else {
                 /* This does not change the data on the disk, it is not
                  * necessary to flush even in cache=writethrough mode.
@@ -1851,13 +1842,12 @@ fail:
 
 static int coroutine_fn GRAPH_RDLOCK
 bdrv_co_do_pwrite_zeroes(BlockDriverState *bs, int64_t offset, int64_t bytes,
-                         BdrvRequestFlags flags)
+                         BdrvRequestFlags flags, bool *emulate_fua)
 {
     BlockDriver *drv = bs->drv;
     QEMUIOVector qiov;
     void *buf = NULL;
     int ret = 0;
-    bool need_flush = false;
     int head = 0;
     int tail = 0;
 
@@ -1888,6 +1878,12 @@ bdrv_co_do_pwrite_zeroes(BlockDriverState *bs, int64_t offset, int64_t bytes,
         flags &= ~BDRV_REQ_MAY_UNMAP;
     }
 
+    if (bs->open_flags & BDRV_O_NO_FLUSH) {
+        flags &= ~BDRV_REQ_FUA;
+    }
+
+    assert(!((flags & BDRV_REQ_FUA) && !emulate_fua));
+
     /* Invalidate the cached block-status data range if this write overlaps */
     bdrv_bsc_invalidate_range(bs, offset, bytes);
 
@@ -1928,7 +1924,7 @@ bdrv_co_do_pwrite_zeroes(BlockDriverState *bs, int64_t offset, int64_t bytes,
                                              flags & bs->supported_zero_flags);
             if (ret != -ENOTSUP && (flags & BDRV_REQ_FUA) &&
                 !(bs->supported_zero_flags & BDRV_REQ_FUA)) {
-                need_flush = true;
+                *emulate_fua = true;
             }
         } else {
             assert(!bs->supported_zero_flags);
@@ -1951,10 +1947,9 @@ bdrv_co_do_pwrite_zeroes(BlockDriverState *bs, int64_t offset, int64_t bytes,
 
             if ((flags & BDRV_REQ_FUA) &&
                 !(bs->supported_write_flags & BDRV_REQ_FUA)) {
-                /* No need for bdrv_driver_pwrite() to do a fallback
-                 * flush on each chunk; use just one at the end */
+                /* Let bdrv_aligned_pwritev() flush once after completion. */
                 write_flags &= ~BDRV_REQ_FUA;
-                need_flush = true;
+                *emulate_fua = true;
             }
             num = MIN(num, max_transfer);
             if (buf == NULL) {
@@ -1982,9 +1977,6 @@ bdrv_co_do_pwrite_zeroes(BlockDriverState *bs, int64_t offset, int64_t bytes,
     }
 
 fail:
-    if (ret == 0 && need_flush) {
-        ret = bdrv_co_flush(bs);
-    }
     qemu_vfree(buf);
     return ret;
 }
@@ -2101,6 +2093,7 @@ bdrv_aligned_pwritev(BdrvChild *child, BdrvTrackedRequest *req,
     BlockDriverState *bs = child->bs;
     BlockDriver *drv = bs->drv;
     int ret;
+    bool emulate_fua = false;
 
     int64_t bytes_remaining = bytes;
     int max_transfer;
@@ -2135,39 +2128,46 @@ bdrv_aligned_pwritev(BdrvChild *child, BdrvTrackedRequest *req,
         flags &= ~BDRV_REQ_REGISTERED_BUF;
     }
 
+    if (bs->open_flags & BDRV_O_NO_FLUSH) {
+        flags &= ~BDRV_REQ_FUA;
+    }
+
     if (ret < 0) {
         /* Do nothing, write notifier decided to fail this request */
     } else if (flags & BDRV_REQ_ZERO_WRITE) {
         bdrv_co_debug_event(bs, BLKDBG_PWRITEV_ZERO);
-        ret = bdrv_co_do_pwrite_zeroes(bs, offset, bytes, flags);
+        ret = bdrv_co_do_pwrite_zeroes(bs, offset, bytes, flags, &emulate_fua);
     } else if (flags & BDRV_REQ_WRITE_COMPRESSED) {
+        if (flags & BDRV_REQ_FUA) {
+            emulate_fua = true;
+        }
         ret = bdrv_driver_pwritev_compressed(bs, offset, bytes,
                                              qiov, qiov_offset);
-    } else if (bytes <= max_transfer) {
-        bdrv_co_debug_event(bs, BLKDBG_PWRITEV);
-        ret = bdrv_driver_pwritev(bs, offset, bytes, qiov, qiov_offset, flags);
     } else {
-        bdrv_co_debug_event(bs, BLKDBG_PWRITEV);
-        while (bytes_remaining) {
-            int num = MIN(bytes_remaining, max_transfer);
-            int local_flags = flags;
-
-            assert(num);
-            if (num < bytes_remaining && (flags & BDRV_REQ_FUA) &&
-                !(bs->supported_write_flags & BDRV_REQ_FUA)) {
-                /* If FUA is going to be emulated by flush, we only
-                 * need to flush on the last iteration */
-                local_flags &= ~BDRV_REQ_FUA;
-            }
-
-            ret = bdrv_driver_pwritev(bs, offset + bytes - bytes_remaining,
-                                      num, qiov,
-                                      qiov_offset + bytes - bytes_remaining,
-                                      local_flags);
-            if (ret < 0) {
-                break;
+        if ((flags & BDRV_REQ_FUA) &&
+            !(bs->supported_write_flags & BDRV_REQ_FUA)) {
+            flags &= ~BDRV_REQ_FUA;
+            emulate_fua = true;
+        }
+        if (bytes <= max_transfer) {
+            bdrv_co_debug_event(bs, BLKDBG_PWRITEV);
+            ret = bdrv_driver_pwritev(bs, offset, bytes, qiov, qiov_offset,
+                                      flags);
+        } else {
+            bdrv_co_debug_event(bs, BLKDBG_PWRITEV);
+            while (bytes_remaining) {
+                int num = MIN(bytes_remaining, max_transfer);
+
+                assert(num);
+                ret = bdrv_driver_pwritev(bs, offset + bytes - bytes_remaining,
+                                          num, qiov,
+                                          qiov_offset + bytes - bytes_remaining,
+                                          flags);
+                if (ret < 0) {
+                    break;
+                }
+                bytes_remaining -= num;
             }
-            bytes_remaining -= num;
         }
     }
     bdrv_co_debug_event(bs, BLKDBG_PWRITEV_DONE);
@@ -2177,6 +2177,15 @@ bdrv_aligned_pwritev(BdrvChild *child, BdrvTrackedRequest *req,
     }
     bdrv_co_write_req_finish(child, offset, bytes, req, ret);
 
+    /*
+     * Emulate FUA only after bdrv_co_write_req_finish() has incremented
+     * bs->write_gen; otherwise bdrv_co_flush() can see the generation as
+     * still flushed and skip flushing to disk.
+     */
+    if (ret == 0 && emulate_fua) {
+        ret = bdrv_co_flush(bs);
+    }
+
     return ret;
 }
 
-- 
2.53.0


