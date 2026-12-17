Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DE6606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 20:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=M5Pq6Bme
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeHxn-0000YI-V2; Thu, 17 Dec 2026 15:21:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE0z-0006ou-3C; Thu, 17 Dec 2026 11:07:39 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE0v-00026o-OS; Thu, 17 Dec 2026 11:07:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523012; bh=CtINP5u3ufA9KIsvvn9cCPP/DqA8DiAmVhuXkUHE4mU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=M5Pq6BmeipfAqKAuI3uGEF++L/a+Hlsx0IQUNcmMWdMnXqeyqRyZdNNxIn1sKzgkY
 IMd/H606h9EUNw4pVv1LAu6XXmKksvt56uWLRHNrN05NszdaklEzYi55LEAszUBOxp
 yjFXAqIDkBGE2mLfQzF+3t74jSSbjxHSxtfFIdiU1nLkHadeABE1nZFbiIdFlaGWQB
 0y5QWmx/Go0bmsfVUs75R3JLBuik0toKEYxkYiIz8/2edIb4bvx5FjAJvUrMYKg1Mf
 WOfIVOfbn+Bh1T17mXjz+0jzrdgQPMCYcf0S/L4p8622Y9Gk1ZYvt6HyemMoDWTQ5F
 MxVEtJ3Z4e9VQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 4DDBA1F0A95;
 Thu, 17 Dec 2026 18:56:52 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 4BBB247BD45;
 Thu, 17 Dec 2026 18:56:52 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 37D98F02A4; Thu, 17 Dec 2026 18:56:52 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Kevin Wolf <kwolf@redhat.com>, Eric Blake <eblake@redhat.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 10/56] block/qcow2: Detect corrupt images where first
 refcount block is empty
Date: Thu, 17 Dec 2026 18:55:04 +0300
Message-ID: <20261217155557.2570656-10-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Maydell <peter.maydell@linaro.org>

In a QCOW2 image, the header is always cluster zero, and so that
cluster must have a non-zero refcount.  This means that an image
where the first entry in the refcount table is zero, or where it
points to a refblock which is empty, must be corrupt.  Detect this in
alloc_refblock().

This fixes a bug where 'qemu-img amend -o refcount_bits=...' would
crash on a corrupted image where the entire refcount table was empty.
The crash happened because walk_over_reftable() would return with
new_reftable_size == 0 and new_reftable == NULL.
qcow2_change_refcount_table() updated s->refcount_table and
s->refcount_table_size with these bogus values, and
update_max_refcount_table_index() would crash trying to dereference
NULL[UINT_MAX]. We add a defensive assertion here that the
new refcount table isn't zero-sized; this can't be reached because
it only happens in the corruption case that we now detect.

Cc: qemu-stable@nongnu.org
Fixes: 791c9a004efbcff ("qcow2: Add function for refcount order amendment")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3690
Reported-by: a1gxer
Suggested-by: Kevin Wolf <kwolf@redhat.com>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Message-ID: <20261119140338.2918386-2-peter.maydell@linaro.org>
Reviewed-by: Eric Blake <eblake@redhat.com>
Reviewed-by: Kevin Wolf <kwolf@redhat.com>
Signed-off-by: Kevin Wolf <kwolf@redhat.com>
(cherry picked from commit 6345efb9f3fa0217ad7fe5ea34184524023b149c)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/block/qcow2-refcount.c b/block/qcow2-refcount.c
index 6512cda407c..85462c35e9c 100644
--- a/block/qcow2-refcount.c
+++ b/block/qcow2-refcount.c
@@ -3138,6 +3138,14 @@ alloc_refblock(BlockDriverState *bs, uint64_t **reftable,
     BDRVQcow2State *s = bs->opaque;
     int64_t offset;
 
+    if (reftable_index == 0 && refblock_empty) {
+        /* The header is in cluster 0 so it must have a non-zero refcount */
+        qcow2_signal_corruption(bs, true, -1, -1,
+                                "first refblock is empty");
+        error_setg(errp, "Image is corrupt (first refblock is empty)");
+        return -EIO;
+    }
+
     if (!refblock_empty && reftable_index >= *reftable_size) {
         uint64_t *new_reftable;
         uint64_t new_reftable_size;
@@ -3450,6 +3458,13 @@ int qcow2_change_refcount_order(BlockDriverState *bs, int refcount_order,
         }
     } while (new_allocation);
 
+    /*
+     * This can only happen if the reftable is all zeroes, but the header is
+     * in cluster 0 and must have a non-zero refcount, and we check that in
+     * alloc_refblock().
+     */
+    assert(new_reftable_size != 0);
+
     /* Second, write the new refblocks */
     ret = walk_over_reftable(bs, &new_reftable, &new_reftable_index,
                              &new_reftable_size, new_refblock,
-- 
2.47.3


