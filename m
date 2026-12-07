Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71094606A32D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YdrwxIO1;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=b08hW4mA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDY-00024H-61; Mon, 07 Dec 2026 14:17:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD8-0001Xv-UD
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD6-0006vB-Rs
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671036;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+cxg8FNLJ1uZpZwoFMea7Va3MlQEZo75zjucx63usKo=;
 b=YdrwxIO1ylycM2EFOjJ7r0rrC2ErllgSPKNcavTKJBzBO7xR/gJ/Ex1hbCCd2DdiZPBDHS
 jKxRQi4aXJZhlqj7UVPh6TQeU4ddE++iWnjNbGFYdv8+ba1G6NloL73cJqatCn+zJ1m4ly
 h0rPQSdVts+PE4nXHoxaAxR68nxv2VE=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-297--LJaKRC7NmeN9d0SSowOrg-1; Mon, 7 Dec 2026 19:17:13 +0000
X-MC-Unique: -LJaKRC7NmeN9d0SSowOrg-1
X-Mimecast-MFC-AGG-ID: -LJaKRC7NmeN9d0SSowOrg_1796671033
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94961511b61so612866085a.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671033; x=1797275833; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+cxg8FNLJ1uZpZwoFMea7Va3MlQEZo75zjucx63usKo=;
 b=b08hW4mAeUyhY82pEvzAstX+WUhUIc66bqJCCEv/FdDwiuW5D7H5emtR5Zi++sXocV
 OY61ofAgTIr5jfcJeeXH3Ay2TBcc+ayjeNIigSYzN0uhPrg/kmmOdP2knvGWqLHI3CEa
 AubkTv7IkNizsmgszJm/S6qA7bhWoNOefyvBKnavGQM51jpSh4CcF7M59LAl/FoqdcA8
 ffubNdTGxVghuj12yCSvtNApFFabJsrykDuVHR9Hc/Kp5GvBQ0DX7/cTiHMM6TKDi49q
 adPo5l0dRUm4kYoe6F8Glim2hCRKbhQi5prkAbgmvTdyYxMu17PrWcdWJHgvCC0FOI9+
 zNMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671033; x=1797275833;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+cxg8FNLJ1uZpZwoFMea7Va3MlQEZo75zjucx63usKo=;
 b=x7zW1lkkCoxmLAdAdMq4WNEtiSDAY3pMHtXrXlvQ0IqLZpCERMvP/neBtMttDrG8eC
 aKMbK3Ocs7p3hrdkB6qHm+OhP+Dv85yfKTobo5HuErNbFoMED7BmybciqKRw1wX1gk13
 B1aeBgX+8Zn3ixA2fQyGDxsGqcbj3M3JUesqklDixoHbwW73MxGBZWyhbzUFEmOc5y5U
 QSNhWKzeAW4ah9OkctHhZxtFpyfLmjJf27GW+Iw+MHKq0F+2Wgm65hIg3dqUCXF7i73h
 eMmyZlhItmIS3jJblJ9iZdUNt/lmHt6DHxP20ZjTHPNJ5q8RhC03o3o0uMHuSDJaJh2/
 cM6A==
X-Gm-Message-State: APuU4Z8581CTkL+Qhau4/InBh5l4im7aJO3R4XUbc0p4pdipnjNcgSij
 TK081Wu3cxSevdjNMeH6owJzJW3yHaFlNXVYaJ4Xrwz9AlqMYCIJOKTjrJdYxA3ax9vvQd2gWPZ
 ieZh2tnkoJgFlM/B/gIdtviqkaORRHTYdxZpDKAgkZNRooh/XfHlZYC2CoLSlzht/40MBaLy2fP
 KR5n+7ybsbPsfSrTRQQIkQQD5cKMTjqpqa7TCS8A==
X-Gm-Gg: AZFdTZeO3l4MPE8pTOJstag0wVHYMt7JIL+7Y3+Kcj7r1qwOFWKEvp+CJeJzXAY1O3x
 KvJ2tEjae4C9Tb9Ym/rA3X2hXwrckO1k9nBJFQMvW7uSlddw4djaHQOuo3V1lX9XHGy9y0L/cbA
 AHktSp6AiluwXHIMQVXlfbcetcXE3pQHvlmlX509vBC+fjdWjV7sAsuhB5s3ula+rrGjO06sHgq
 leLf6DModFU+xXTDoNcmC1hWQ7HqaYcB4HsA23lQFLL8LcUKion3AVuTmQ4I4xE8Qq2Otml9ZOz
 qnVZJ2pZSDsUliw97RzC/RUAkwinISD0h0Nn9dA41lgM2Mh2/KaAZY9Z6lmBWhY/3VpPty9vGTh
 ox5gqtTEV+OqqmmN/agxR8Z0FVdkAKjneyScQ3g+TrOS0
X-Received: by 2002:a05:620a:8803:b0:94a:7a0f:e844 with SMTP id
 af79cd13be357-94a8268d02fmr1498703185a.1.1796671032831; 
 Mon, 07 Dec 2026 11:17:12 -0800 (PST)
X-Received: by 2002:a05:620a:8803:b0:94a:7a0f:e844 with SMTP id
 af79cd13be357-94a8268d02fmr1498697085a.1.1796671032094; 
 Mon, 07 Dec 2026 11:17:12 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f38c388sm995404085a.3.2026.12.07.11.17.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:17:11 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 14/21] migration: Introduce
 migration_channel_process_incoming_one()
Date: Mon,  7 Dec 2026 14:16:37 -0500
Message-ID: <20261207191644.1521268-15-peterx@redhat.com>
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

Pure code movement, move the legacy path for peek / identify into a
separate function. Handshake will soon change how it works.

No function change intended.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/channel.c | 85 ++++++++++++++++++++++++---------------------
 1 file changed, 46 insertions(+), 39 deletions(-)

diff --git a/migration/channel.c b/migration/channel.c
index 1aeb881485..d41610e9b5 100644
--- a/migration/channel.c
+++ b/migration/channel.c
@@ -494,6 +494,51 @@ static void migration_incoming_channel_watch(MigrationIncomingState *mis,
     migration_incoming_early_channel_insert(mis, ioc, source);
 }
 
+static void
+migration_channel_process_incoming_one(MigrationIncomingState *mis,
+                                       QIOChannel *ioc, Error **errp)
+{
+    MigChannelType ch;
+
+    if (migration_has_main_and_multifd_channels()) {
+        /*
+         * If all main+multifd channels are present already, this must
+         * be the preempt channel.
+         *
+         * QEMU can't register an IO watch for it if there is only the
+         * last preempt channel left, because it means the IO watch
+         * will never fire and nobody will pick it up: we rely on the
+         * one before the last one to pick both.
+         *
+         * See comment in migration_incoming_channel_readable() on
+         * the migration_incoming_detect_preempt_channel() call.
+         */
+        migration_incoming_channel_preempt_setup(ioc);
+    } else {
+        if (qio_channel_is_peekable(ioc)) {
+            /*
+             * Register an IO watch for the peekable channel, deciding
+             * the type of channel later by peeking at it whenever
+             * possible.  migration_incoming_channel_install() will be
+             * postponed.
+             */
+            migration_incoming_channel_watch(mis, ioc);
+        } else {
+            /*
+             * Non-peekable channels (file, TLS, etc.), cannot register
+             * IO watch because (1) there's nothing to peek, (2) after
+             * registering IO watch, QEMU will lose the real ordering
+             * it gets from accept(), which is still so far the only
+             * source of truth to identify a channel in this case.
+             */
+            ch = migration_channel_identify(mis, ioc, errp);
+            if (ch) {
+                migration_incoming_channel_install(mis, ioc, ch, errp);
+            }
+        }
+    }
+}
+
 /**
  * @migration_channel_process_incoming - Create new incoming migration channel
  *
@@ -506,7 +551,6 @@ void migration_channel_process_incoming(QIOChannel *ioc)
 {
     MigrationIncomingState *mis = migration_incoming_get_current();
     Error *local_err = NULL;
-    MigChannelType ch;
 
     trace_migration_incoming_channel_process(
         ioc, object_get_typename(OBJECT(ioc)));
@@ -514,44 +558,7 @@ void migration_channel_process_incoming(QIOChannel *ioc)
     if (migrate_channel_requires_tls_upgrade(ioc)) {
         migration_tls_channel_process_incoming(ioc, &local_err);
     } else {
-        if (migration_has_main_and_multifd_channels()) {
-            /*
-             * If all main+multifd channels are present already, this must
-             * be the preempt channel.
-             *
-             * QEMU can't register an IO watch for it if there is only the
-             * last preempt channel left, because it means the IO watch
-             * will never fire and nobody will pick it up: we rely on the
-             * one before the last one to pick both.
-             *
-             * See comment in migration_incoming_channel_readable() on
-             * the migration_incoming_detect_preempt_channel() call.
-             */
-            migration_incoming_channel_preempt_setup(ioc);
-        } else {
-            if (qio_channel_is_peekable(ioc)) {
-                /*
-                 * Register an IO watch for the peekable channel, deciding
-                 * the type of channel later by peeking at it whenever
-                 * possible.  migration_incoming_channel_install() will be
-                 * postponed.
-                 */
-                migration_incoming_channel_watch(mis, ioc);
-            } else {
-                /*
-                 * Non-peekable channels (file, TLS, etc.), cannot register
-                 * IO watch because (1) there's nothing to peek, (2) after
-                 * registering IO watch, QEMU will lose the real ordering
-                 * it gets from accept(), which is still so far the only
-                 * source of truth to identify a channel in this case.
-                 */
-                ch = migration_channel_identify(mis, ioc, &local_err);
-                if (ch) {
-                    migration_incoming_channel_install(mis, ioc, ch,
-                                                       &local_err);
-                }
-            }
-        }
+        migration_channel_process_incoming_one(mis, ioc, &local_err);
     }
 
     if (local_err) {
-- 
2.56.0


