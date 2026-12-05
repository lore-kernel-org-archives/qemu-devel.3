Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF242606A32F
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 11:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WZKZxp1b
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZoJ3-0008K9-OP; Sat, 05 Dec 2026 06:51:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <akshatrawat095@gmail.com>)
 id 1xZlzp-000661-Cx
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 04:23:58 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <akshatrawat095@gmail.com>)
 id 1xZlzn-0007KZ-RY
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 04:23:57 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-386ab9ab619so2856028eec.1
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 01:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796462634; x=1797067434; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1EYUYfMoaQ0MlgUyn8OFFX5zOD2KxrsAG5bRnymGlwc=;
 b=WZKZxp1bUHxulUTPC/pzYlx1sTa/+EP24R634NF6H7Udo/0Y+N+z7ZP7sAlSE86pVj
 ygq8PZgkFjhg+5ARouv3qChj2pFbge81FqFHzLU4cpdCWQD5AaTra+gBvN8cQujOAFrF
 TxXSvkkUapzenqNlxuoZbVrjMWW8dMRE3rrNiV8X0m6en/uSLxcE0w27SPZOGfLTP+fz
 yMtb/NVldoqmlHywzSQifVoQD4lH1r/oxpwVog5kxzWh96+ZDsEJ94mbt6HufJRiknGG
 IYFwtXQ8+KppY3UjcOyE5XWn/ZwkGShkFZ7PmaJMw33nClEhQ9dE+Eay1mTbdp7HGQfy
 Xhqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796462634; x=1797067434;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1EYUYfMoaQ0MlgUyn8OFFX5zOD2KxrsAG5bRnymGlwc=;
 b=0xkYt4ky244T3tfPAEjGYin2DP9Fn+jty1rA9kHna/+LFXzcWGQgDofqe3FetLjor1
 L721PSssXEp8dbLEysLjUDpSDNNPp+Yk0KOKLO4pgW94xwnTIrIP6+TRGSJba9LxpYX/
 6jW5LsSRjln2quLfEbU74S+USqQBOA+3tM4qMyus3WL2ZI8xTsiqGmGnIgclGtd3BZDw
 XheCqbP0dd+mZR9Pes/LV6oEGcFrgwPl7Q9J49JtJ74e29oqSeyG3aAPKDHdx75frpde
 50OsNFYYaiAH5nIYUZnLN3zC+5jhs/Mj0c7ikKjxkSpHuqREhOjzyQgCk+tqhJdtPDUZ
 OqJQ==
X-Gm-Message-State: AB4q+uGwDLqiC8xjkKTbhst991DDxLHyhau2zYpryCeXLsgU2Hty0kx4
 exJCE1roj3owE5RcuBVpXY7HmFEbN6w7xRIqWkdQWNAWDkPc3ryFZqjwP+reyvlr
X-Gm-Gg: AZFdTZdHTGUmORObSsZhwfynLNUM64grLNGoH79Aacu6bbhtFJqrYFjuHz0AOHdP7s+
 yJN8C7GC7kE1AVARKUl1+oE1Zba21pgVms/c/HfZ0nCxKo7dMi20lwnTxMn9xZqpxG9Tegot3L1
 HsAHOOYbPZn4rk+s1HCPOcXPkwyu2mw8BL8Pu/R7+Q5IQxt7tmfOFktEzsMXK7arDtrxYf4Ybm7
 gxnGCreOPIw18kcxd2BkRZRcAH1ZkCQuldAfMqynC0cN+OR5c6PNbgZBneCJPUuUMDiib+6Pnu8
 qJVASHtfBhnDgp5dbtv6BhN7ffoXwVqYKEoIpc4TA6hQzCZrJ7Ggm+hL01KaQeBOQwkCrhXGjTL
 xJzIdIl60ILtDOsTuunZwABvF7tPTZwiBSwFBuQbewXuiZbZMrZMh5aIW1MyDmboxhvybs1nRFR
 Ekgqp4Cfs8PBHSbOpk26Tts3u4jy9OvP69qoicm48t8cZd/FWKoqMssoNJd2TqkyAv0pdD2pn2e
 1TOiB7Yf1BeXYkVa+UuO+ppR94IjEjPRJU9Sl+cpQ5V3Mu++5n7f1RCZegnCl+E2LVbNgjMSo6A
 mKLDvWpJ1K1fgtij3CmdzPYvFSUa1KTANW2iivPnvH4sIY8Z+UsDZxMnmt5j
X-Received: by 2002:a05:7300:cf0f:b0:387:44ca:2d6 with SMTP id
 5a478bee46e88-387520af3bbmr4615472eec.8.1796462634473; 
 Sat, 05 Dec 2026 01:23:54 -0800 (PST)
Received: from LAPTOP-LJ15R92N.localdomain ([152.59.25.166])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875226fa94sm15773333eec.29.2026.12.05.01.23.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 01:23:54 -0800 (PST)
From: Akshat Rawat <akshatrawat095@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, kwolf@redhat.com, hreitz@redhat.com,
 stefanha@redhat.com, fam@euphon.net,
 Akshat Rawat <akshatrawat095@gmail.com>
Subject: [PATCH 2/3] block/file-posix: let block layer emulate FUA under
 aio=threads
Date: Sat,  5 Dec 2026 09:25:13 +0000
Message-ID: <20261205092514.404-3-akshatrawat095@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205092514.404-1-akshatrawat095@gmail.com>
References: <20261205092514.404-1-akshatrawat095@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=akshatrawat095@gmail.com; helo=mail-dy1-x132d.google.com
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

file-posix unconditionally advertised BDRV_REQ_FUA in
bs->supported_write_flags even under aio=threads, relying on
raw_co_prw() calling bdrv_co_flush(bs) after thread-pool completion.
Because bdrv_co_write_req_finish() has not incremented bs->write_gen yet
while raw_co_prw() is executing, bdrv_co_flush(bs) saw
bs->flushed_gen == bs->write_gen and returned without flushing if no other
unflushed writes were pending.

Only advertise BDRV_REQ_FUA when aio=native (with laio_has_fua()) or
aio=io_uring (with luring_has_fua()) actually supports native FUA writes,
allowing the generic block layer in bdrv_aligned_pwritev() to emulate FUA
once after bdrv_co_write_req_finish() (and once across max_transfer
splits).

If a request still reaches the raw_co_prw() thread-pool fallback with
BDRV_REQ_FUA set (for example, misaligned O_DIRECT or runtime
aio_setup_linux_aio() fallback), call raw_co_flush_to_disk() directly so
the flush cannot be bypassed by an unincremented bs->write_gen.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5056
Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
---
 block/file-posix.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/block/file-posix.c b/block/file-posix.c
index 3318912b..5bf02e41 100644
--- a/block/file-posix.c
+++ b/block/file-posix.c
@@ -844,11 +844,11 @@ static int raw_open_common(BlockDriverState *bs, QDict *options,
 #endif
     s->needs_alignment = raw_needs_alignment(bs);
 
-    bs->supported_write_flags = BDRV_REQ_FUA;
-    if (s->use_linux_aio && !laio_has_fua()) {
-        bs->supported_write_flags &= ~BDRV_REQ_FUA;
-    } else if (s->use_linux_io_uring && !luring_has_fua()) {
-        bs->supported_write_flags &= ~BDRV_REQ_FUA;
+    bs->supported_write_flags = 0;
+    if (s->use_linux_aio && laio_has_fua()) {
+        bs->supported_write_flags |= BDRV_REQ_FUA;
+    } else if (s->use_linux_io_uring && luring_has_fua()) {
+        bs->supported_write_flags |= BDRV_REQ_FUA;
     }
 
     bs->supported_zero_flags = BDRV_REQ_MAY_UNMAP | BDRV_REQ_NO_FALLBACK;
@@ -2656,8 +2656,12 @@ raw_co_prw(BlockDriverState *bs, int64_t *offset_ptr, uint64_t bytes,
     assert(qiov->size == bytes);
     ret = raw_thread_pool_submit(handle_aiocb_rw, &acb);
     if (ret == 0 && (flags & BDRV_REQ_FUA)) {
-        /* TODO Use pwritev2() instead if it's available */
-        ret = bdrv_co_flush(bs);
+        /*
+         * Native FUA fallback (e.g. misaligned O_DIRECT or libaio init
+         * failure): invoke raw_co_flush_to_disk() directly because
+         * bdrv_co_write_req_finish() has not updated bs->write_gen yet.
+         */
+        ret = raw_co_flush_to_disk(bs);
     }
     goto out; /* Avoid the compiler err of unused label */
 
-- 
2.53.0


