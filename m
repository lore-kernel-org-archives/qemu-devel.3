Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBB2606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=j/J4Br06
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe9Xh-0006L0-9Q; Thu, 17 Dec 2026 06:21:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yanfei.xu@bytedance.com>)
 id 1xe9Xe-0006CQ-Cl
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:20:58 -0500
Received: from va-2-114.ptr.blmpb.com ([209.127.231.114])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yanfei.xu@bytedance.com>)
 id 1xe9XY-0007aN-I2
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:20:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797506440; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=mvb3PLoMP2C+LhbpdsUIH0nracdcFnEOzqbU+wzsGoA=;
 b=j/J4Br06qGnKKJQQbLOMJlgcro5LdPbaKxqpPMm6MnjAGqOsTP8mfw3U0eVZWpcSkk/A3q
 r2L+mceXzKvuMbmN3c+YrflulRWdhh2ygxWOGxX2fswAIM/DHXA+rNMQiWb2QRZbKcNLsH
 Jwp6Fyzi8TAsxLN3RZzwFre/gxM7ZzDm0pGeCyJBaFIiZoXaYrUfDRRNMV437yPXPLVCWf
 oZMHFoeSflw3Uf9sWujDZoGJlNfvureNzCUqS63B5NGWX4KJGYp5zXoRb7is4Vfe1PhCjw
 2LZu9sfbfqzN9QeSKXpHH0mQpo+O3WSjEoyFkqahAuSgyrDL/5OUe5JP3AigrQ==
Cc: <peterx@redhat.com>, <farosas@suse.de>, <isyanfei.xu@gmail.com>, 
 "Yanfei Xu" <yanfei.xu@bytedance.com>, <qemu-stable@nongnu.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b23c586+0d7fd7+nongnu.org+yanfei.xu@bytedance.com>
Message-Id: <20261217112024.1989663-1-yanfei.xu@bytedance.com>
X-Mailer: git-send-email 2.20.1
Content-Type: text/plain; charset=UTF-8
To: <qemu-devel@nongnu.org>
Date: Thu, 17 Dec 2026 19:20:24 +0800
X-Original-From: Yanfei Xu <yanfei.xu@bytedance.com>
Content-Transfer-Encoding: 7bit
From: "Yanfei Xu" <yanfei.xu@bytedance.com>
Subject: [PATCH] migration/multifd: Unblock receive synchronization on thread
 exit
Received-SPF: pass client-ip=209.127.231.114;
 envelope-from=yanfei.xu@bytedance.com; helo=va-2-114.ptr.blmpb.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

During migration cancellation, a receive thread can exit on EOF before
reaching SYNC. Without its notification, the destination can remain
blocked in multifd_recv_sync_main() indefinitely.

Wake the main thread on receive thread exit and propagate a sync failure
through RAM loading. Check the exit flag before releasing the channels so
that normal EOF after the final SYNC remains valid.

Fixes: 8b2db7f5fd95 ("migration: Start sending messages")
Cc: qemu-stable@nongnu.org
Signed-off-by: Yanfei Xu <yanfei.xu@bytedance.com>
---
 migration/multifd.c | 28 ++++++++++++++++++++++++----
 migration/multifd.h |  2 +-
 migration/ram.c     |  8 ++++----
 3 files changed, 29 insertions(+), 9 deletions(-)

diff --git a/migration/multifd.c b/migration/multifd.c
index 503014f76b..013f2cb11d 100644
--- a/migration/multifd.c
+++ b/migration/multifd.c
@@ -90,6 +90,8 @@ struct {
     /* global number of generated multifd packets */
     uint64_t packet_num;
     int exiting;
+    /* Set atomically when any receive thread exits, including normal EOF. */
+    bool thread_exit;
     /* multifd ops */
     const MultiFDMethods *ops;
 } *multifd_recv_state;
@@ -1172,14 +1174,14 @@ void multifd_recv_cleanup(void)
     multifd_recv_cleanup_state();
 }
 
-void multifd_recv_sync_main(void)
+int multifd_recv_sync_main(void)
 {
     int thread_count = migrate_multifd_channels();
     bool file_based = !multifd_use_packets();
     int i;
 
     if (!migrate_multifd()) {
-        return;
+        return 0;
     }
 
     /*
@@ -1207,6 +1209,16 @@ void multifd_recv_sync_main(void)
     for (i = 0; i < thread_count; i++) {
         trace_multifd_recv_sync_main_wait(i);
         qemu_sem_wait(&multifd_recv_state->sem_sync);
+
+        /* A notification can also come from an exiting thread. */
+        if (qatomic_read(&multifd_recv_state->thread_exit)) {
+            error_report("multifd: receive thread exited before "
+                         "synchronization completed");
+            return -EIO;
+        }
+        if (multifd_recv_should_exit()) {
+            return -EIO;
+        }
     }
 
     if (file_based) {
@@ -1214,11 +1226,13 @@ void multifd_recv_sync_main(void)
          * For file-based loading is done in one iteration. We're
          * done.
          */
-        return;
+        return 0;
     }
 
     /*
-     * Sync done. Release the channels for the next iteration.
+     * Sync done. Release the channels for the next iteration. Do not check
+     * thread_exit after this point: a released channel may see a normal
+     * EOF after the final SYNC.
      */
     for (i = 0; i < thread_count; i++) {
         MultiFDRecvParams *p = &multifd_recv_state->params[i];
@@ -1232,6 +1246,8 @@ void multifd_recv_sync_main(void)
         qemu_sem_post(&p->sem_sync);
     }
     trace_multifd_recv_sync_main(multifd_recv_state->packet_num);
+
+    return 0;
 }
 
 static int multifd_device_state_recv(MultiFDRecvParams *p, Error **errp)
@@ -1449,6 +1465,10 @@ static void *multifd_recv_thread(void *opaque)
         multifd_recv_terminate_threads(local_err);
     }
 
+    /* Wake the main thread if it is waiting for this channel to sync. */
+    qatomic_set(&multifd_recv_state->thread_exit, true);
+    qemu_sem_post(&multifd_recv_state->sem_sync);
+
     rcu_unregister_thread();
     trace_multifd_recv_thread_end(p->id, p->packets_recved);
 
diff --git a/migration/multifd.h b/migration/multifd.h
index fbc35702b0..65ba979992 100644
--- a/migration/multifd.h
+++ b/migration/multifd.h
@@ -43,7 +43,7 @@ void multifd_recv_cleanup(void);
 void multifd_recv_shutdown(void);
 bool multifd_recv_all_channels_created(void);
 bool multifd_recv_new_channel(QIOChannel *ioc, Error **errp);
-void multifd_recv_sync_main(void);
+int multifd_recv_sync_main(void);
 int multifd_send_sync_main(MultiFDSyncReq req);
 bool multifd_queue_page(RAMBlock *block, ram_addr_t offset);
 bool multifd_recv(void);
diff --git a/migration/ram.c b/migration/ram.c
index e6db3bf523..e3c699a69f 100644
--- a/migration/ram.c
+++ b/migration/ram.c
@@ -4485,8 +4485,8 @@ static int ram_load_precopy(QEMUFile *f)
              * (including all the guest memory pages within) are fully
              * loaded after this sync returns.
              */
-            if (migrate_mapped_ram()) {
-                multifd_recv_sync_main();
+            if (migrate_mapped_ram() && !ret) {
+                ret = multifd_recv_sync_main();
             }
             break;
 
@@ -4513,7 +4513,7 @@ static int ram_load_precopy(QEMUFile *f)
             }
             break;
         case RAM_SAVE_FLAG_MULTIFD_FLUSH:
-            multifd_recv_sync_main();
+            ret = multifd_recv_sync_main();
             break;
         case RAM_SAVE_FLAG_EOS:
             /* normal exit */
@@ -4524,7 +4524,7 @@ static int ram_load_precopy(QEMUFile *f)
                  * parsing ramblocks. Always ignore EOS for it.
                  */
                 !migrate_mapped_ram()) {
-                multifd_recv_sync_main();
+                ret = multifd_recv_sync_main();
             }
             break;
         case RAM_SAVE_FLAG_HOOK:
-- 
2.20.1

