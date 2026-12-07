Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CDC606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O/CobCtU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BRaMBtr5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDI-0001dV-Ha; Mon, 07 Dec 2026 14:17:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD2-0001X0-Pn
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD0-0006RO-Fh
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671030;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=sgpbFBElGhyyHgV5aT5G2yRZgTPv5cZwGWYOm+ytk8c=;
 b=O/CobCtURfgmNGSgAUS8IVqrzfjAYwK+73apHuVUF+gG9eiiB8LdQxO16P+AhZA9aqnFTL
 3bVZO1a1qClOEP5MuGwHjzFMZ8kwu9YkHE8grt+c26TOEjhMzGuJlmENefUWOiv4QlD6JT
 qMqc4dxwTNm2KJWjRZaxFguMPibm2q0=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-152-tcNZzyptNoygJ75w6AR9Nw-1; Mon, 7 Dec 2026 19:17:06 +0000
X-MC-Unique: tcNZzyptNoygJ75w6AR9Nw-1
X-Mimecast-MFC-AGG-ID: tcNZzyptNoygJ75w6AR9Nw_1796671026
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55ca6405c20so2750871cf.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671026; x=1797275826; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sgpbFBElGhyyHgV5aT5G2yRZgTPv5cZwGWYOm+ytk8c=;
 b=BRaMBtr5Z7dsvZ3wnQWXB7cxlrN5KSdjJ6PRqwM8BF0pCD0ZpawIfSgMrxSH9Fp7A7
 o5XEJo04cWZaAat9MNXWxt2MwHkmu6zEW+NeUHBSOlZNlmQH7N7mTbQYO0VQFfhmkTjC
 59XMuFPQ1+1zEXsF+ij6eJGyWPiKGKxq+Px25Gyj8cmSWXPKgz8ocGk1MMt8l+lulwJ6
 EOJFc72hqxcnEeaegx2MaJdX2wTTUkHrD7zd6AuvC8z0lgfQATl9mgT56liA11BKybBE
 EPLF+lthgO8Y+uQ6Dj4x0ZXUsoMk+b3EcnToH1/Y77J3+ZtuJtaxy9dS/XT+v/OEGu3w
 LoRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671026; x=1797275826;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sgpbFBElGhyyHgV5aT5G2yRZgTPv5cZwGWYOm+ytk8c=;
 b=PMY0BniqCKTWgqW5Fp9KsGRJlAm3VL5fzqk0e3zkMX1WtNWb80dX4UAjcUPub+uwG2
 7GBIQVRtd4yzmA61ebgERh+rOpekN0uhtW24rGYtugk3fn1JEwxK7WWCqK9dfFUqrzTq
 0s7SrVn945A59TlFkg9RKfw5lbtox/TxTkp++XX6sogaqImS0HIxSn/0aheDZIxAFQ7v
 R8D8MxbXl0jL1nd8htjXWaUxflrRmb/BepTDLPIJCHl0ohOeHG1xnTATKBdOGE1iJZUd
 zq2uTLglWP0APsA2p249QjZKT0ni//sBLyG+jxkBfiVR2anFn+edpHtJ6EZpayQCEmx7
 F1Fw==
X-Gm-Message-State: APuU4Z+KMAt4MLGGU99kAyui5OaFP3IgrRqG5whn0/HC2w1sVGC7oz5/
 JUMLbf+4a0pvt0DUUrosIzOVgv8IrGlpbMhG2fK6EWJga/qT+RZWDQqygW9+dlvTVW1tHrgL+h0
 e3VHc+vblr+oKqzNegCo2PQAdWsWL6WZDi32b0kVgOz0rmk4F+SPmAD7WCrZ1Q6BAshwzePl0EN
 GqrqzuWokQexayJdCrSq5qFra+rAjKH2cMEXC6dA==
X-Gm-Gg: AZFdTZdP150ScoHudbpCmd1opaLhjefObOnFNAt72ahVcnYEQ7elcNuBCNDFOFz6abk
 ie6QonZinzr1FHicNTa12rE/alhOY9TBlD3OTrIMUwrWDHLtvvpnpoXSLZgW6DfXyd97iVskgfK
 U+jLKBPoCwGzXKcwqauakjBF8muqKkBOJ1y1wY4Sf0bfs7L93d81+mTzsmSf+Sq8y+LAdO1RsAD
 Uagg/LIrHuXbzDRLM9lvjaZBdk9Il07xoY5XQ0s/HlvmI8egnRuKZCKNi0l2koL6cM1gV13bYte
 rTBsiaC5n7ymhxdYncbA2x3Qxoi54k7QQbgc4eeEARhk8Luy1Jejdy7oXlngJetcbfmTs/K5vXc
 8zxfHZ9DEzuzwdfHJ5roPvyBXAIKxlH4Uq7Glyy2Vb8hl
X-Received: by 2002:a05:622a:5289:b0:55c:aee9:4f69 with SMTP id
 d75a77b69052e-55e67a222c3mr7557461cf.5.1796671025493; 
 Mon, 07 Dec 2026 11:17:05 -0800 (PST)
X-Received: by 2002:a05:622a:5289:b0:55c:aee9:4f69 with SMTP id
 d75a77b69052e-55e67a222c3mr7556811cf.5.1796671024806; 
 Mon, 07 Dec 2026 11:17:04 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e36687d84sm99656191cf.24.2026.12.07.11.17.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:17:04 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 10/21] migration/multifd: Refactor multifd_send_setup()
 failure path
Date: Mon,  7 Dec 2026 14:16:33 -0500
Message-ID: <20261207191644.1521268-11-peterx@redhat.com>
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

Firstly, let it take an Error** to report error.

We used to have it do either setting FAILING or error propagate.  The
caller can do it now and it should only report the Error** instead.

One channel_created variable is needed to keep our old behavior on failure
case, but note that we used to try to always create N channels even if
something failed, now we stop at the 1st failure and keep the Error** to be
reported upwards.  Hence, we need the new variable to remember how many
channels we have created with no error and wait for them.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/multifd.h   |  2 +-
 migration/migration.c |  4 ++--
 migration/multifd.c   | 44 +++++++++++++++++++++++--------------------
 3 files changed, 27 insertions(+), 23 deletions(-)

diff --git a/migration/multifd.h b/migration/multifd.h
index fbc35702b0..49a2e25d2d 100644
--- a/migration/multifd.h
+++ b/migration/multifd.h
@@ -35,7 +35,7 @@ typedef enum {
     MULTIFD_SYNC_ALL,
 } MultiFDSyncReq;
 
-bool multifd_send_setup(void);
+bool multifd_send_setup(Error **errp);
 void multifd_send_shutdown(void);
 void multifd_send_channel_created(void);
 int multifd_recv_setup(Error **errp);
diff --git a/migration/migration.c b/migration/migration.c
index 2319090fe9..9b9735aa69 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -3778,8 +3778,8 @@ static void *migration_thread(void *opaque)
 
     update_iteration_initial_status(s);
 
-    if (!multifd_send_setup()) {
-        goto out;
+    if (!multifd_send_setup(&local_err)) {
+        goto fail;
     }
 
     /*
diff --git a/migration/multifd.c b/migration/multifd.c
index 503014f76b..7789e4f3a4 100644
--- a/migration/multifd.c
+++ b/migration/multifd.c
@@ -915,10 +915,11 @@ static bool multifd_new_send_channel_create(gpointer opaque, Error **errp)
     return true;
 }
 
-bool multifd_send_setup(void)
+bool multifd_send_setup(Error **errp)
 {
-    MigrationState *s = migrate_get_current();
-    int thread_count, ret = 0;
+    ERRP_GUARD();
+
+    int thread_count, channel_created = 0, ret = 0;
     uint32_t page_count = multifd_ram_page_count();
     bool use_packets = multifd_use_packets();
     uint8_t i;
@@ -938,7 +939,6 @@ bool multifd_send_setup(void)
 
     for (i = 0; i < thread_count; i++) {
         MultiFDSendParams *p = &multifd_send_state->params[i];
-        Error *local_err = NULL;
 
         qemu_sem_init(&p->sem, 0);
         qemu_sem_init(&p->sem_sync, 0);
@@ -956,9 +956,14 @@ bool multifd_send_setup(void)
         p->name = g_strdup_printf(MIGRATION_THREAD_SRC_MULTIFD, i);
         p->write_flags = 0;
 
-        if (!multifd_new_send_channel_create(p, &local_err)) {
-            migrate_error_propagate(s, local_err);
-            ret = -1;
+        if (!*errp) {
+            /*
+             * Only try to create new channels if no error before; count so
+             * we know how much to wait.  Capture the 1st error.
+             */
+            if (multifd_new_send_channel_create(p, errp)) {
+                channel_created++;
+            }
         }
     }
 
@@ -967,34 +972,33 @@ bool multifd_send_setup(void)
      * creation can still fail, but no more channels will be created
      * past this point.
      */
-    for (i = 0; i < thread_count; i++) {
+    for (i = 0; i < channel_created; i++) {
         qemu_sem_wait(&multifd_send_state->channels_created);
     }
 
-    if (ret) {
-        goto err;
+    if (channel_created < thread_count) {
+        /* Error must have happened once and only once */
+        assert(*errp);
+        return false;
     }
 
+    /* Then we have created all the threads successfully, no error */
+    assert(thread_count == channel_created);
+    assert(*errp == NULL);
+
     for (i = 0; i < thread_count; i++) {
         MultiFDSendParams *p = &multifd_send_state->params[i];
-        Error *local_err = NULL;
 
-        ret = multifd_send_state->ops->send_setup(p, &local_err);
+        /* TODO: switch send_setup() to use bool retval */
+        ret = multifd_send_state->ops->send_setup(p, errp);
         if (ret) {
-            migrate_error_propagate(s, local_err);
-            goto err;
+            return false;
         }
         assert(p->iov);
     }
 
     multifd_device_state_send_setup();
-
     return true;
-
-err:
-    migrate_set_state(&s->state, MIGRATION_STATUS_SETUP,
-                      MIGRATION_STATUS_FAILING);
-    return false;
 }
 
 bool multifd_recv(void)
-- 
2.56.0


