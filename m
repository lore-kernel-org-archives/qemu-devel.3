Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF2B606A325
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 13:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BoGWq0y/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcNZN-0004WO-9t; Sat, 12 Dec 2026 08:55:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stirabos@redhat.com>)
 id 1xcKvh-00028b-57
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 06:06:17 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stirabos@redhat.com>)
 id 1xcKve-0001xd-Ly
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 06:06:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797073574;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=jftp8AVrU5nxQyr5gzdHyjpUEqSlQE9Ajx7hED2AyNU=;
 b=BoGWq0y/KT64rHpkSb2RL2D9bVaULHNQc8CePpmbaGSU5fB5YDJvWwwM1o+gJ5b0qVQ+ec
 PK8mlobmGpIxMwU2NKfQSD+dtC1dey/vRkM4q9PJOz4YSlqs+I8j2EYJb9HxtWJNnzgZXQ
 jU12X6Wm4/C7Z5UWuUbxaquLLRUuUHY=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-339-Fi_sTuFEOFSHkaP7dTO2oQ-1; Sat,
 12 Dec 2026 11:05:04 +0000
X-MC-Unique: Fi_sTuFEOFSHkaP7dTO2oQ-1
X-Mimecast-MFC-AGG-ID: Fi_sTuFEOFSHkaP7dTO2oQ_1797073503
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 389D5195608B; Sat, 12 Dec 2026 11:05:03 +0000 (UTC)
Received: from stirabos-thinkpadx1carbongen12.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2F01830002C9; Sat, 12 Dec 2026 11:05:00 +0000 (UTC)
From: Simone Tiraboschi <stirabos@redhat.com>
To: qemu-devel@nongnu.org
Cc: peterx@redhat.com, farosas@suse.de, infra.ai.cloud@bitdeer.com,
 pbonzini@redhat.com, berrange@redhat.com,
 Simone Tiraboschi <stirabos@redhat.com>
Subject: [PATCH 2/2] migration/dirtyrate: do not populate guest RAM while
 sampling
Date: Sat, 12 Dec 2026 12:04:49 +0100
Message-ID: <20261212110449.490000-3-stirabos@redhat.com>
In-Reply-To: <20261212110449.490000-1-stirabos@redhat.com>
References: <20261212110449.490000-1-stirabos@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=stirabos@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.842,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 12 Dec 2026 08:55:16 -0500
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In page-sampling mode, calc-dirty-rate draws (by default) 512 random pages
per GiB and hashes them, twice per measurement.
Reading a page the host has not populated yet faults it in,
and with THP a single 4k read installs the huge zero page over the
entire 2 MB region containing it.
Sampling therefore populates far more memory than it reads:
on an idle 1 GiB guest a single 2 second measurement
at the default sample count (512) takes the guest mapping from
1536 to 165376 present 4k pages, i.e. 640 MiB, because 512 random
samples land in roughly 320 distinct 2 MB regions.
The guest then pays 4k COW faults on all of it later on.

Use qemu_page_resident() to skip pages the host has not populated rather
than reading them.
Pages that are not resident at the end of the measurement are counted clean,
as there is nothing to migrate for them.
Pages that were not resident when the reference hash was taken get the
hash of an all-zero page recorded, so that a page which is populated in
between but still reads as zero is also counted clean.

This changes what the metric reports in two cases:
- A page discarded between the two passes, by ballooning,
  free page reporting or MADV_DONTNEED, used to be read back as zero
  and counted dirty while it is now counted clean and is no longer read back.
- A page the host swaps out is indistinguishable from one that was never populated,
  and is likewise counted clean.

Skipping the read is cheaper than performing it but we need the extra
mincore calls. So the actual performance impact depends on the
allocation ratio.
On an 8 GiB guest, one measurement at the default sample rate takes 2.6 ms
instead of ~20 ms when the memory is largely untouched, and 12 ms instead
of 8 ms when it is fully preallocated. At the maximum sample rate the
figures are 53 ms against 80 ms, and 213 ms against 139 ms.
The worst case is therefore a few ms added to a measurement whose calc-time
is at least one second.

The saving is smaller for shared and file-backed memory backends, where
mincore(2) reports page cache residency rather than the state of QEMU's
page tables, and so reports more pages as resident.

The cost to the guest depends on the host kernel. Before commit
1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault", v6.13), a
write fault on a region backed by the huge zero page shattered the PMD,
so the guest took 512 extra faults per 2 MB region and khugepaged then
had to collapse the area again. Since v6.13 the wp-fault allocates a
THP directly and the penalty is gone, but kernels without that commit
are still widely deployed.

AI-used-for: code
Signed-off-by: Simone Tiraboschi <stirabos@redhat.com>
---
 migration/dirtyrate.c | 54 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 50 insertions(+), 4 deletions(-)

diff --git a/migration/dirtyrate.c b/migration/dirtyrate.c
index 776611fef7..64f6349f77 100644
--- a/migration/dirtyrate.c
+++ b/migration/dirtyrate.c
@@ -377,6 +377,38 @@ static uint32_t compute_page_hash(void *ptr)
 }
 
 
+/*
+ * Hash of an all-zero target page.  It is recorded as the reference hash of
+ * sampled pages that the host had not populated yet, so that a page which
+ * gets populated but still reads as zero is correctly counted as clean.
+ */
+static uint32_t zero_page_hash(void)
+{
+    static uint32_t hash;
+    static bool computed;
+
+    if (!computed) {
+        g_autofree void *zero_page = g_malloc0(qemu_target_page_size());
+
+        hash = compute_page_hash(zero_page);
+        computed = true;
+    }
+    return hash;
+}
+
+/*
+ * Check whether the sampled page is populated on the host, without faulting
+ * it in.  Reading guest RAM that the host has not populated yet would fault
+ * in the (THP) zero page, which both costs memory and leaves the guest
+ * paying for 4k COW faults later on.
+ */
+static bool ramblock_vfn_resident(struct RamblockDirtyInfo *info, uint64_t vfn)
+{
+    size_t page_size = qemu_target_page_size();
+
+    return qemu_page_resident(info->ramblock_addr + vfn * page_size, page_size);
+}
+
 /*
  * get hash result for the sampled memory with length of TARGET_PAGE_SIZE
  * in ramblock, which starts from ramblock base address.
@@ -421,10 +453,14 @@ static bool save_ramblock_hash(struct RamblockDirtyInfo *info)
 
     rand  = g_rand_new();
     for (i = 0; i < sample_pages_count; i++) {
-        info->sample_page_vfn[i] = g_rand_int_range(rand, 0,
-                                                    info->ramblock_pages - 1);
-        info->hash_result[i] = get_ramblock_vfn_hash(info,
-                                                     info->sample_page_vfn[i]);
+        uint64_t vfn = g_rand_int_range(rand, 0, info->ramblock_pages - 1);
+
+        info->sample_page_vfn[i] = vfn;
+        if (ramblock_vfn_resident(info, vfn)) {
+            info->hash_result[i] = get_ramblock_vfn_hash(info, vfn);
+        } else {
+            info->hash_result[i] = zero_page_hash();
+        }
     }
     g_rand_free(rand);
 
@@ -530,6 +566,16 @@ static void calc_page_dirty_rate(struct RamblockDirtyInfo *info)
     int i;
 
     for (i = 0; i < info->sample_pages_count; i++) {
+        if (!ramblock_vfn_resident(info, info->sample_page_vfn[i])) {
+            /*
+             * The page is not populated on the host: it was never touched,
+             * or it was discarded (ballooning, free page reporting,
+             * MADV_DONTNEED) or swapped out.  There is nothing to send for
+             * it, so count it as clean instead of reading (and thereby
+             * populating) it.
+             */
+            continue;
+        }
         hash = get_ramblock_vfn_hash(info, info->sample_page_vfn[i]);
         if (hash != info->hash_result[i]) {
             trace_calc_page_dirty_rate(info->idstr, hash, info->hash_result[i]);
-- 
2.56.1


