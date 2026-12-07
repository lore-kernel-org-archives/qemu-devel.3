Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB04606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZLtrSVc6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FDdOHote
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeCq-0001Us-Bu; Mon, 07 Dec 2026 14:17:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCk-0001U4-IR
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:16:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCi-0005M6-Bo
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:16:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671012;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=U64hbEBzPcVr2JXeYIngWtaFcl+jAYjq9Ul57Vbuxuo=;
 b=ZLtrSVc6qEGl2VSxE7ktEA6r7areP17Cdkbgz9OFO+4HX4lo56m0Lq9zNRb6AYlqj5+Wpn
 UPx0MsKaswwBVyPPaETrFnHShBKissEUeR6frGvM5IWNRSFsYIFpC1x8ZMvPv0QsgqXj41
 tBIpqN6NAfpZ/R2pcFKnNPmN5Aibm3A=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-575-JPghBIyxONGynI7NzZJkQw-1; Mon, 7 Dec 2026 19:16:49 +0000
X-MC-Unique: JPghBIyxONGynI7NzZJkQw-1
X-Mimecast-MFC-AGG-ID: JPghBIyxONGynI7NzZJkQw_1796671008
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-537548d4bc0so92593571cf.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671008; x=1797275808; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U64hbEBzPcVr2JXeYIngWtaFcl+jAYjq9Ul57Vbuxuo=;
 b=FDdOHoteYJPi7XG99qrqAXuKdhpqFjiTb6KXTk52TVdVBTyrsLr8AzMoX4Hy0aprK+
 yjE9lhXwArmFqXVPK4n/5Ptr0n9bZPdr4xdSEtuZeedhPwYeQX0Iu4Txze2YDK1oEBn3
 iEcmPBf5ZtLV7XggjEtDLdj0ho18sydeR2CT6rbpmcQBgC/GvnDGdKr9bdyM3rP7a73k
 dxD3L7Ce5n29Or8n/jWV01OyeWEGkbAaGII9+NGDmQr2MdK4qYw2yhaw+7ugNS19/Luk
 IPQPFPce14tiSzGCCl8EF34Q43lOWBrJ7nrrjNMTuoUdOx6XAULZUPL73cO1QPvRIWlP
 7+bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671008; x=1797275808;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U64hbEBzPcVr2JXeYIngWtaFcl+jAYjq9Ul57Vbuxuo=;
 b=wK3Ci0RXWch8Ymt0cSisLs39Ob0y8Mi/Unovw9toXtNIdPYmNg2qM72kjZKS/GNcn5
 f0dGHsmUt5eid7b75GYES/4YQWg6TuATqpguyEigpaecQFW5u09i44YJ5ouE5tubGtyx
 UkoXy0VLjlOj1TckGXZrkuo1FAhI+uRQUhtBiDe7S9a+3KUGo8yJDEnf4I6lD8eAQp8h
 TK6niyREw92Muj935el4kvnu4k+9VQop/aEFWrl8jmpXXT7jzQ+voLVJZsjfm/6j5/XI
 TY5CgaccP+LSIIDyi6gx3K6vQiKodTlTxa/W0PGwHdHQ/Tv3VdZ4T7M1g6jBJ2M3TgiE
 RZzw==
X-Gm-Message-State: APuU4Z9MHz7Wfmtl0BDLP/wN4C1ijL6xBh+KZDl4Eek1qXlIpqLakxI6
 5xK+gXQanR0ycgQXfk7dX73vFLlzWy3Q28zoqTN/LFW0Zw7Xfcx9hbR/i8MzEbYAcVSYFPZGylr
 sAKlA+BY9E+iINS3+uFedugtRkdbtvhqIyjrntNrhG+ni/Q/OC9pDSEHWaeLU4iLZkqjbsuZc8h
 rKCKoKbLFGTdVxEk+tGme5RLh5JzgM4XvrZpacSg==
X-Gm-Gg: AZFdTZdVUK95NUry4tTQe5HvUg/xO3OMMHwPylpJOCnNd/BsTKj1YqlL1T2ob8ScsqS
 3hfNK4JIOMTJ2+yOV7xK9DYR9GxH+n18hwa6SgqQCCAPTkDNNWBeohzdIamncFttdhaZkRi2Kiu
 qMKwE4ZQuuNvUcpd3hZ1587ZsOq2lWZBgEMXAcrjxNMTdV28ohA4MzxPKIovnHvUvt1PrWUlLyN
 ewHs21GF/5mRDa27fx0D9fWzSAfayxnTlNC8RkHkquQUIpUEQMSzGrN4peT7H98fXJ0FkjIbrRZ
 JH8PBtltxWTZyIvHp3QPuXBrMlfAFedjYLhQa6jrYWIaf+YTTKEe7QBg0o8dDhj3Kb4ZT+Oi3P2
 xlbB7RuyXtiPPiTLe7Su3h8y3L4xqdWwWahZEKs2s9wyU
X-Received: by 2002:a05:622a:310:b0:538:684:448b with SMTP id
 d75a77b69052e-55e38da6e6bmr176646341cf.60.1796671008199; 
 Mon, 07 Dec 2026 11:16:48 -0800 (PST)
X-Received: by 2002:a05:622a:310:b0:538:684:448b with SMTP id
 d75a77b69052e-55e38da6e6bmr176645811cf.60.1796671007563; 
 Mon, 07 Dec 2026 11:16:47 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e36669bc4sm99853581cf.19.2026.12.07.11.16.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:16:47 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 01/21] migration: Introduce migration_outgoing_resume()
Date: Mon,  7 Dec 2026 14:16:24 -0500
Message-ID: <20261207191644.1521268-2-peterx@redhat.com>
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

The resume logic in migration_start_outgoing() is actually almost
standalone.  We tried to dedup the code by sharing but it turns out it
isn't that helpful on readability either.  Move the logic out, hopefully
more readable.

Said that, the main reason to do it is getting prepared for the handshake
feature.

I intentionally used migration_outgoing_*() as prefix, because I plan to
introduce more outgoing helpers soon, so they will share the same.  Whether
to rename migration_start_outgoing() is another question, no rush to answer.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/migration.c | 70 +++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 29 deletions(-)

diff --git a/migration/migration.c b/migration/migration.c
index 5686209ab1..bfb62a837e 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -3075,6 +3075,37 @@ static int postcopy_resume_handshake(MigrationState *s)
     return -1;
 }
 
+static bool migration_outgoing_resume(MigrationState *s, Error **errp)
+{
+    ERRP_GUARD();
+
+    /* Resume only happens with postcopy */
+    migration_rate_set(migrate_max_postcopy_bandwidth());
+
+    if (!qemu_file_set_blocking(s->to_dst_file, true, errp)) {
+        return false;
+    }
+
+    assert(migrate_postcopy_ram());
+    open_return_path_on_source(s);
+
+    /*
+     * This needs to be done before resuming a postcopy.  Note: for newer
+     * QEMUs we will delay the channel creation until postcopy_start(), to
+     * avoid disorder of channel creations.
+     */
+    if (migrate_postcopy_preempt() && s->preempt_pre_7_2) {
+        postcopy_preempt_setup(s);
+    }
+
+    /* Wakeup the main migration thread to do the recovery */
+    migrate_set_state(&s->state, MIGRATION_STATUS_POSTCOPY_RECOVER_SETUP,
+                      MIGRATION_STATUS_POSTCOPY_RECOVER);
+    qemu_sem_post(&s->postcopy_pause_sem);
+
+    return true;
+}
+
 /* Return zero if success, or <0 for error */
 static int postcopy_do_resume(MigrationState *s)
 {
@@ -4003,24 +4034,22 @@ done:
 void migration_start_outgoing(MigrationState *s)
 {
     Error *local_err = NULL;
-    uint64_t rate_limit;
-    bool resume = (s->state == MIGRATION_STATUS_POSTCOPY_RECOVER_SETUP);
     int ret;
 
-    if (resume) {
-        /* This is a resumed migration */
-        rate_limit = migrate_max_postcopy_bandwidth();
-    } else {
-        /* This is a fresh new migration */
-        rate_limit = migrate_max_bandwidth();
-
-        /* Notify before starting migration thread */
-        if (migration_call_notifiers(MIG_EVENT_SETUP, &local_err)) {
+    if (s->state == MIGRATION_STATUS_POSTCOPY_RECOVER_SETUP) {
+        if (!migration_outgoing_resume(s, &local_err)) {
             goto fail;
         }
+        /* If resume succeeded, we're done */
+        return;
     }
 
-    migration_rate_set(rate_limit);
+    /* Notify before starting migration thread */
+    if (migration_call_notifiers(MIG_EVENT_SETUP, &local_err)) {
+        goto fail;
+    }
+
+    migration_rate_set(migrate_max_bandwidth());
     if (!qemu_file_set_blocking(s->to_dst_file, true, &local_err)) {
         goto fail;
     }
@@ -4034,23 +4063,6 @@ void migration_start_outgoing(MigrationState *s)
         open_return_path_on_source(s);
     }
 
-    if (resume) {
-        /*
-         * This needs to be done before resuming a postcopy.  Note: for newer
-         * QEMUs we will delay the channel creation until postcopy_start(), to
-         * avoid disorder of channel creations.
-         */
-        if (migrate_postcopy_preempt() && s->preempt_pre_7_2) {
-            postcopy_preempt_setup(s);
-        }
-
-        /* Wakeup the main migration thread to do the recovery */
-        migrate_set_state(&s->state, MIGRATION_STATUS_POSTCOPY_RECOVER_SETUP,
-                          MIGRATION_STATUS_POSTCOPY_RECOVER);
-        qemu_sem_post(&s->postcopy_pause_sem);
-        return;
-    }
-
     if (migrate_mode_is_cpr()) {
         ret = migration_stop_vm(s, RUN_STATE_FINISH_MIGRATE);
         if (ret < 0) {
-- 
2.56.0


