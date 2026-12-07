Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA4E606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=go/wPUEl;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nDuR7CAR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDL-0001gU-RM; Mon, 07 Dec 2026 14:17:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCv-0001Vn-7z
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCt-0006Ge-Ml
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671023;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OhiX8QWljC1uxJhdbc0pRf2ccRLDwKXsoiz62u41QFU=;
 b=go/wPUElVQzXZ7dWbM+lasQJxpaoK/Ok+LjLWW+kEAIvydLoJ4CtKU0omkKHHj3UaBEZNY
 NmA8y/f5ksoSqLytGPeZ+nyDwAeqaIixK9rgsHI4/vwy7LB1UFrdBuFrn+64kcG2wxnlX2
 J2HgEGX5GdbJBj7ioUz78qv4gVVRNRY=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-379-5olGC7KkPveDn3nRj7PG2Q-1; Mon, 7 Dec 2026 19:17:00 +0000
X-MC-Unique: 5olGC7KkPveDn3nRj7PG2Q-1
X-Mimecast-MFC-AGG-ID: 5olGC7KkPveDn3nRj7PG2Q_1796671020
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-949b0d322fbso576768985a.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671020; x=1797275820; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OhiX8QWljC1uxJhdbc0pRf2ccRLDwKXsoiz62u41QFU=;
 b=nDuR7CAR43DWSOvQ+uUZFsWvQSxqEB+pxO2akAlL0suciNsTWQz1crvfYaMlnfKryG
 c4DpwWO4nVQjIv0Meotg6CObLb+LpFj0xmd18PWFdv9jNsch0p/1+tGtn/lszJK3KJlr
 LFFkCvn7itUzj0yNbbnwiSbUXnZShLg64PkbzQJicNqTmQdegCwmsLEWhTBd2yua94N/
 yJ0NGHswkjCsi+7X2tG2lFK5zd0e/F6p/G9KUnC6xEs0qZ6ImE43xcQA8sJ0QVftLSJy
 HetkQvMG2NmTiQqkUPkJ6R+wM6M0aCXKaR4a6T9iabSmpKK2ZDGOrERFwIOT7DnDhIOj
 dd2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671020; x=1797275820;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OhiX8QWljC1uxJhdbc0pRf2ccRLDwKXsoiz62u41QFU=;
 b=TxtkXuylQoXhNwI05XpA9Wej7ZRVcHT04X2K1WfIX01zvKjyreXh82Sjc7ES3ScIjA
 06tNlUYleHlhAZhtfm7t9hfEZBSC3K+46Oo0KFJlAIZqcrvuTuGj5TPpwHm43wx/7Cpr
 cvXBKlwiTAz1MZGpnljelYwnuQmzl7QgXhuzyCLgXQWEE/KLeCRl92skEZFNmSI8qrve
 vZ3hJAII/ysGXjs1Q4u67F7qwJ7TSP1F0ixwHKmK216/FcCJBH41F/6liAxSAHC1bhMX
 92GjaltqwOXwjYmXDQepYmCYMWxePS7LtYVI3mKfcnoAjxDzDcJXutTk8uO1W5CO0VRM
 gD+Q==
X-Gm-Message-State: APuU4Z+IX/Q4M70qsqfs/DysURQwtrmjCsPzhrmKYimKtDX+F4yZw9nF
 i2E6VB+G0J4Xe1JhicYXualPUlWQ7g70jQJtBRP3s6CderT0l51pukCnJgXescsJDsNHfKAj8BX
 HWcc7hetk3OttB0YgPaUkC/01RNqzwxNAQtZmcLQVUzLjnB5IwAsGmk0Bn+hYSVolUmayr3iJVj
 +H3QWrmJVTTrN0EYwzSrAb8KPv9Ve+mrYT7Sh7aQ==
X-Gm-Gg: AZFdTZc40JqrhTmPdK2oZvEzSMykKtcYnbSUoc8kVDssNwgJo9lmQr1GDdAB1Bqq+zT
 v6LWbG2PuBbkFnVN/W85Zb+kinSFxDdG/gLOz5UiYbn5EXBJW+qrnxxx10CVXcZpEuNdn94FMMo
 0v6vOqfqXzXvI6ySO0P0i21PeiJNyXiKoI2FPnu4pw+WULTrt7SV8xtFIn4hH3DFd3HaIKEAz5s
 uOCJUmFHXLJQrksk0KWfhB192qfu+iK0XdXH8FqkFl/MePVYk3dio4y6nnCp4t00VbQQzCWxHKk
 H3bzHKtE6RXiirPoWPC4wTwDQcyMOJM/VTWwPs5TvK1j7mFs3GW9wTStYHKudvedul4vf9vd/6r
 F/PUfXS85IZDkaj5hltnS0wdlX0ljRjp1am57DvpESyBK
X-Received: by 2002:a05:620a:3954:b0:947:832b:5527 with SMTP id
 af79cd13be357-94a82de2963mr1460510485a.42.1796671019788; 
 Mon, 07 Dec 2026 11:16:59 -0800 (PST)
X-Received: by 2002:a05:620a:3954:b0:947:832b:5527 with SMTP id
 af79cd13be357-94a82de2963mr1460504885a.42.1796671019167; 
 Mon, 07 Dec 2026 11:16:59 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f5180a5sm995540385a.38.2026.12.07.11.16.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:16:58 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 07/21] migration: Introduce
 migration_state_fail_unless_cancelling()
Date: Mon,  7 Dec 2026 14:16:30 -0500
Message-ID: <20261207191644.1521268-8-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207191644.1521268-1-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce a helper to set FAILING only if not CANCELLING, use it in
multiple places.  More will come very soon.

We could do even better, e.g. we should set it always together with error
propagation to s->error, leave it for later.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/migration.h |  2 ++
 migration/migration.c | 23 ++++++++++++-----------
 2 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/migration/migration.h b/migration/migration.h
index 057c85d611..2cd2d5beae 100644
--- a/migration/migration.h
+++ b/migration/migration.h
@@ -669,4 +669,6 @@ void dirty_bitmap_mig_init(void);
 bool should_send_vmdesc(void);
 
 void migration_cleanup_json_writer(MigrationState *s);
+void migration_state_fail_unless_cancelling(MigrationState *s);
+
 #endif
diff --git a/migration/migration.c b/migration/migration.c
index 76a798f1c9..959c309041 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -102,6 +102,15 @@ static bool stop_return_path_thread_on_source(MigrationState *s);
 static void migration_release_dst_files(MigrationState *ms);
 static void migration_completion_end(MigrationState *s);
 
+void migration_state_fail_unless_cancelling(MigrationState *s)
+{
+    if (s->state == MIGRATION_STATUS_CANCELLING) {
+        /* Leave cancelling alone, the failure can be caused by this */
+        return;
+    }
+    migrate_set_state(&s->state, s->state, MIGRATION_STATUS_FAILING);
+}
+
 static void migration_downtime_start(MigrationState *s)
 {
     trace_vmstate_downtime_checkpoint("src-downtime-start");
@@ -2637,10 +2646,7 @@ static int postcopy_start(MigrationState *ms, Error **errp)
     if (migrate_postcopy_preempt()) {
         migration_wait_main_channel(ms);
         if (postcopy_preempt_establish_channel(ms)) {
-            if (ms->state != MIGRATION_STATUS_CANCELLING) {
-                migrate_set_state(&ms->state, ms->state,
-                                  MIGRATION_STATUS_FAILING);
-            }
+            migration_state_fail_unless_cancelling(ms);
             error_setg(errp, "%s: Failed to establish preempt channel",
                        __func__);
             return -1;
@@ -2800,9 +2806,7 @@ static int postcopy_start(MigrationState *ms, Error **errp)
 fail_closefb:
     qemu_fclose(fb);
 fail:
-    if (ms->state != MIGRATION_STATUS_CANCELLING) {
-        migrate_set_state(&ms->state, ms->state, MIGRATION_STATUS_FAILING);
-    }
+    migration_state_fail_unless_cancelling(ms);
     bql_unlock();
     return -1;
 }
@@ -2999,10 +3003,7 @@ fail:
     if (local_err || qemu_file_get_error_obj(s->to_dst_file, &local_err)) {
         migrate_error_propagate(s, local_err);
     }
-
-    if (s->state != MIGRATION_STATUS_CANCELLING) {
-        migrate_set_state(&s->state, s->state, MIGRATION_STATUS_FAILING);
-    }
+    migration_state_fail_unless_cancelling(s);
 }
 
 /**
-- 
2.56.0


