Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA1E606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UhrNB6cz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SEjLF/2H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeD2-0001Vf-FQ; Mon, 07 Dec 2026 14:17:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCl-0001UP-T2
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:16:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCj-0005U2-EL
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:16:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671013;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=U/7ye6A/gklT1ABodQgnEL8azD4IKerjGUMGfS/qmwk=;
 b=UhrNB6czX9CFbzAaMIJ+vo5wD6kwgfAlqR6WNkddbIAcIFznj1YfRzOKxNBOe5hm/6UrDZ
 3dHUWC2g+fcmPTEhrIB2q+HeeWr9FDJFmZfHzjH0XawQ+ppx8m1s2jEBrBEGv7RPFB6OpD
 gRqhPJ6/7Ta11N13up08LzuNBzmJqtc=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-218-Qbs1uv4tNaeRhg5VlyVtvw-1; Mon, 7 Dec 2026 19:16:50 +0000
X-MC-Unique: Qbs1uv4tNaeRhg5VlyVtvw-1
X-Mimecast-MFC-AGG-ID: Qbs1uv4tNaeRhg5VlyVtvw_1796671010
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921de759a01so91707866d6.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671010; x=1797275810; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U/7ye6A/gklT1ABodQgnEL8azD4IKerjGUMGfS/qmwk=;
 b=SEjLF/2HnJSYWSxjRnuJGJsdX9lcFHegI5g2F3KIkTGshSFoHJHg3pJ41FNgfxXxoH
 OJLX2jAgbJnZf/ub3J+Gctrr3XdtZplTjZwyRxqs+rb4MPKoehHi/r6qjBV9r2QQwE/P
 1qB8dAyRlwPpBIKBGBL4sAXrT9ULmWNyypxme4n/bD2fgLELuHXp3qZBEXNyGBHJv0vM
 wimZkzT6PP2+ZF3Vgh030E0yuOURFELrC7ZOotVReHZQa2cFlLH110JSZrg4uow9k2j+
 3hGEWbho8rJQOXVdbrWPBDJUjwuo1QNlnetZp/BJEYamlq+TDQABOSlcaxrEcHQwRQt6
 7DWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671010; x=1797275810;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U/7ye6A/gklT1ABodQgnEL8azD4IKerjGUMGfS/qmwk=;
 b=2X8/GUVSfOYa8DHN0XB5I3pKou+Afu22xLqhF7pZjHIDAiNhy7V4wEwbBGkDutDstu
 E+kFsOwbf1CUarblJXfKPJfMcQZELIPoVBlOCc/G9Sjvl6tSXyCq45edqJp4lC8k85Qh
 2SvFwMJ0vLnVSvK6M+ShQqimfXXm6TkrPOwiljTiEqzqXYYIawKEVDqsJ3qoAJuu/gcr
 H8n2peNrdSoESed92eHs66h4Z7HuLaCo1ScpRXa5ZFWhH6ONCiMhlchEyjcsSRQY4jbq
 8AOrsyPoZfUgX4vWydf3Qtw0nMXXs9y7ATKN228r6bkgdKoTejBuEcAj2wrNEqrSM5wM
 IdxA==
X-Gm-Message-State: AB4q+uErQ+h6gQIoUkZWkqgXKcye7CqYL5K7M410FuAsVOqg0Ob6XKwT
 iKj1HKuGDgtOYWG1Sm7TyVhi67I080DVuwLmz1MlMLnTV9by9o7KicenmXyANFiFJiiRAZBdOGl
 RMivTXEuL4Vjh1r87TBRdBa0FSl1PcqJnGaXNS/3svUDLgr6vCS52dFcv/jsLKhGdxMRCKR90cB
 qwaJjQfi04YCD0b8W9tca/fF7dzc3iAh9t13QOEA==
X-Gm-Gg: AZFdTZfPzjbp6V4DLfmEMz92yVE9ahvWBtxbGIt1U9PZMB0IDpGLXaR9GGQ5P4v7shL
 uaT/Gt4CTtZQGS5x/NG3wLVQFi89Zti9osgSvzE//trVsWpFtxDNQoSrlZSe4EBLwG1PpgtMgVz
 g70IxGD8dMZqUx0+vq8ej+v0j3ODYnJyGH4QDoAETMX+A1QwShecOSF2DInoJDv4mGFY3bL8Sdd
 J9OPT3Is1gfGkd9m5/1H/psYC5cL0PC+OQxPfcjM8V9wZkRsAjdP6AQP07js14rw8eSNJbZw51K
 WvRtUQn56W0fWtubKRaY0AmIwUJAYQee2VVZFnhK1toP2JmEib3zPi5ldrnuTKeYZXlOuJzZX7L
 7xZr3IyyDBpChtJ38xWPCd23AMBo4YLpTG9anCwCQ55WE
X-Received: by 2002:a05:6214:4e81:b0:921:fc96:37cc with SMTP id
 6a1803df08f44-921fc9637f4mr84428546d6.4.1796671009567; 
 Mon, 07 Dec 2026 11:16:49 -0800 (PST)
X-Received: by 2002:a05:6214:4e81:b0:921:fc96:37cc with SMTP id
 6a1803df08f44-921fc9637f4mr84428106d6.4.1796671008977; 
 Mon, 07 Dec 2026 11:16:48 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e05b8282sm96948956d6.45.2026.12.07.11.16.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:16:48 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 02/21] migration: Split migration_start_outgoing() logic
 into two parts
Date: Mon,  7 Dec 2026 14:16:25 -0500
Message-ID: <20261207191644.1521268-3-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207191644.1521268-1-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

Split it into two pieces:

a) migration_outgoing_setup_qemufiles(), responsible for setting up
   qemufiles and throttle values

b) migration_outgoing_kickoff(), responsible for finally do the rest things
   and kickoff the thread

I did such a split not only I want to separate the channel operations so
it's better readable, but also paving way for handshake, because for a
handshake process, it'll be bi-directional, so we can't handover ownership
of the other qemufile to return path yet.  We need full ownership of the
iochannel.

It means, for handshake, we need to do b) first, do whatever handshake
procedure we want, then do a) finally.

There might be slight reorder of what we do in migration_start_outgoing()
helper, but no user-visible functional change intended (aka, the re-order
shouldn't matter).

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/migration.c | 80 ++++++++++++++++++++++++++++---------------
 1 file changed, 52 insertions(+), 28 deletions(-)

diff --git a/migration/migration.c b/migration/migration.c
index bfb62a837e..2b420c2140 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -3749,6 +3749,28 @@ static void qemu_savevm_wait_unplug(MigrationState *s, int old_state,
     }
 }
 
+static bool migration_outgoing_setup_qemufiles(MigrationState *s, Error **errp)
+{
+    ERRP_GUARD();
+
+    migration_rate_set(migrate_max_bandwidth());
+
+    if (!qemu_file_set_blocking(s->to_dst_file, true, errp)) {
+        return false;
+    }
+
+    /*
+     * Open the return path. For postcopy, it is used exclusively. For
+     * precopy, only if user specified "return-path" capability would
+     * QEMU uses the return path.
+     */
+    if (migrate_postcopy_ram() || migrate_return_path()) {
+        open_return_path_on_source(s);
+    }
+
+    return true;
+}
+
 /*
  * Master migration thread on the source VM.
  * It drives the migration and pumps the data down the outgoing channel.
@@ -4031,43 +4053,22 @@ done:
     return NULL;
 }
 
-void migration_start_outgoing(MigrationState *s)
+static bool migration_outgoing_kickoff(MigrationState *s, Error **errp)
 {
-    Error *local_err = NULL;
     int ret;
 
-    if (s->state == MIGRATION_STATUS_POSTCOPY_RECOVER_SETUP) {
-        if (!migration_outgoing_resume(s, &local_err)) {
-            goto fail;
-        }
-        /* If resume succeeded, we're done */
-        return;
-    }
+    ERRP_GUARD();
 
     /* Notify before starting migration thread */
-    if (migration_call_notifiers(MIG_EVENT_SETUP, &local_err)) {
-        goto fail;
-    }
-
-    migration_rate_set(migrate_max_bandwidth());
-    if (!qemu_file_set_blocking(s->to_dst_file, true, &local_err)) {
-        goto fail;
-    }
-
-    /*
-     * Open the return path. For postcopy, it is used exclusively. For
-     * precopy, only if user specified "return-path" capability would
-     * QEMU uses the return path.
-     */
-    if (migrate_postcopy_ram() || migrate_return_path()) {
-        open_return_path_on_source(s);
+    if (migration_call_notifiers(MIG_EVENT_SETUP, errp)) {
+        return false;
     }
 
     if (migrate_mode_is_cpr()) {
         ret = migration_stop_vm(s, RUN_STATE_FINISH_MIGRATE);
         if (ret < 0) {
-            error_setg(&local_err, "migration_stop_vm failed, error %d", -ret);
-            goto fail;
+            error_setg(errp, "migration_stop_vm failed, error %d", -ret);
+            return false;
         }
     }
 
@@ -4087,7 +4088,30 @@ void migration_start_outgoing(MigrationState *s)
                 migration_thread, s, QEMU_THREAD_JOINABLE);
     }
     s->migration_thread_running = true;
-    return;
+
+    return true;
+}
+
+void migration_start_outgoing(MigrationState *s)
+{
+    Error *local_err = NULL;
+
+    if (s->state == MIGRATION_STATUS_POSTCOPY_RECOVER_SETUP) {
+        if (!migration_outgoing_resume(s, &local_err)) {
+            goto fail;
+        }
+        /* If resume succeeded, we're done */
+        return;
+    }
+
+    if (!migration_outgoing_setup_qemufiles(s, &local_err)) {
+        goto fail;
+    }
+
+    if (migration_outgoing_kickoff(s, &local_err)) {
+        /* If succeeded, we're done; otherwise, fallthrough */
+        return;
+    }
 
 fail:
     migration_connect_error_propagate(s, local_err);
-- 
2.56.0


