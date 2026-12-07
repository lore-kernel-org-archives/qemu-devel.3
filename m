Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA98606A32D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lc7kFM5J;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=osSiVBgc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDF-0001YJ-Mo; Mon, 07 Dec 2026 14:17:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCs-0001VJ-L5
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCr-00064Q-0Z
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671021;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Kxkp4+4QMId/1MXTqNPS9gBpSUGkvu9wX8udiWbgcaU=;
 b=Lc7kFM5JCZLPJJmsV8jIeocMnVUlSbROXWeosjGQNV7r2G2BQ+93lP7SS8UCmatYMKGc0u
 Oo4Lr9RcX8Vtlcy7vbWidj7X+TLbzsrEmpUFWkSU9Dst0Ntgr7CFv91kV3tK6NXhNY0vdm
 eIohIfIImDodxeAci9xwOMxC2RFlwCU=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-355-ZKvavvCNMu6Y3pOm-JyOcg-1; Mon, 7 Dec 2026 19:16:57 +0000
X-MC-Unique: ZKvavvCNMu6Y3pOm-JyOcg-1
X-Mimecast-MFC-AGG-ID: ZKvavvCNMu6Y3pOm-JyOcg_1796671017
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f2c0e6653so1870885a.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671017; x=1797275817; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Kxkp4+4QMId/1MXTqNPS9gBpSUGkvu9wX8udiWbgcaU=;
 b=osSiVBgc4qNzWcgrXwk1D0YfK/DQDs4TTYQPURDfrJ29XWSremXsjICNeonYW8jwZb
 eCD3gh3kkhRClQGYnA9Yikspjd4uyhfIW40bD5YW8ItgbLHefs0GTKtNU0IF4kVesuy1
 UBeGNIFpIGpolpOSvBDJQlMZ+oywOwRrbg49qUqeFNTMmmnPRkZbUTM4Ps5h1Z+AixUv
 gb502XwC8mdoAAhYXlzvPlHbFbin7jEOomXuPnytvyLLNiELD2EM6CIQK8Or2tMurG/5
 QOgZjxY2L/dP4K8PT75OCcUsLlwUPfDkL7h6ka3hfnufKAVbSTgtenHQtqquM/vasZIr
 Qq1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671017; x=1797275817;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Kxkp4+4QMId/1MXTqNPS9gBpSUGkvu9wX8udiWbgcaU=;
 b=cB5XDoGPo6GHvGGmWhiioWJh6rRiHoLtV7WBR9IR47UCjzBeVEGekiJHHltKjan60I
 luMbfYvErV3gC/sC3c/rE0rQoeEOGlFzZwwBgkJzgBK94BORsRDh4MUgQBi+/hAATR8L
 i9AjQbPQ/FpjL10eWssuQyss22g89e1NnFxeOVX6pKrNgkQNDd+g7FbM44Z+gv9uX0N+
 z8Gfv3rD60RUoXJhogLsQ4iogcmFtCldiv1BcHzk3Ok0r/yoiD1LrNsByofZjf2kpSdC
 1BeB2AY2bzYDD9c8QLPYBYw5Hf9WpJgb4xr7VbKOAq2ryavMjnW24p2rypJEprbvjnaX
 gFtg==
X-Gm-Message-State: APuU4Z8AbYrCJrTSEaMtSymUxybrpGv9YkvaoQHUAhepH6GGGI2Cws6l
 OgY8flwj9O95NiRwDjiIlKyXNF0DUZIKVVLkcrt2hSY8FaiWcuzoDg69g68m5ac4aGZehCPicTF
 ArOr3efWjiYJknJyEn8QjaP5fNISbMb+EdT0UHspr0wfdQQMHA7SXM5jXgFWEIWUxkKqFwMLPb1
 s/N8wa9X5SBHydYkwM9bXT3mh8l0Y0wRV1Qk2hCw==
X-Gm-Gg: AZFdTZcXejPfSlaFCKwgKDGv8TIz69w6m3j2VxwdeRvs/ZTd+IPZDIqtPfSOGpKckC+
 /H+pCqIeVB8dq/4e2gMQXJVPGaZ0e2p8BZC9W+i/T1quNuvpCxmLP0m82VhzgBWaNpOyitp0Swv
 FMG6Rp4jgMVcUEULZL4CsYC6y0OX8tWvHN23HLtMW7Rnw9KS5cnsWyA6iWaxbOhYPdiiKxNks+9
 Z/T+DMuFeIWkHqRkzRTmSK580ZScud8I1yNYLE59ccW1RIfaiKLRB8izqrMzhCfsjJ6ywNnieqN
 IRMpzDdhNZLr1+xD3QPGKcZ12d4mI0HWLzxib5BpCY9WDm7Bb3S/+SwLEnzEgOEFyKPtlcHf4CK
 Bxssx9aF+LYskrVGzevS0iNSZ4ABYfbfcp26pMXcZ2OCJ
X-Received: by 2002:a05:620a:4625:b0:949:a71d:82e0 with SMTP id
 af79cd13be357-94a8279b772mr1629812085a.13.1796671016683; 
 Mon, 07 Dec 2026 11:16:56 -0800 (PST)
X-Received: by 2002:a05:620a:4625:b0:949:a71d:82e0 with SMTP id
 af79cd13be357-94a8279b772mr1629807585a.13.1796671016071; 
 Mon, 07 Dec 2026 11:16:56 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f4c613esm990069085a.24.2026.12.07.11.16.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:16:55 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 05/21] migration/postcopy: Postpone dest resume path main
 channel process
Date: Mon,  7 Dec 2026 14:16:28 -0500
Message-ID: <20261207191644.1521268-6-peterx@redhat.com>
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

Delay it until postcopy_pause_incoming(), so as to leave room for adding
the handshake logic soon.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/migration.c | 8 --------
 migration/savevm.c    | 8 ++++++++
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/migration/migration.c b/migration/migration.c
index 6457d8025a..76a798f1c9 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -919,14 +919,6 @@ static bool postcopy_try_recover(void)
     if (mis->state == MIGRATION_STATUS_POSTCOPY_PAUSED) {
         /* Resumed from a paused postcopy migration */
 
-        /* This should be set already in migration_incoming_setup() */
-        assert(mis->from_src_file);
-        /* Postcopy has standalone thread to do vm load */
-        qemu_file_set_blocking(mis->from_src_file, true, &error_abort);
-
-        /* Re-configure the return path */
-        mis->to_src_file = qemu_file_get_return_path(mis->from_src_file);
-
         migrate_set_state(&mis->state, MIGRATION_STATUS_POSTCOPY_PAUSED,
                           MIGRATION_STATUS_POSTCOPY_RECOVER);
 
diff --git a/migration/savevm.c b/migration/savevm.c
index fe94ba96e4..961b1e8da9 100644
--- a/migration/savevm.c
+++ b/migration/savevm.c
@@ -3024,6 +3024,14 @@ static bool postcopy_pause_incoming(MigrationIncomingState *mis)
 
     trace_postcopy_pause_incoming_continued();
 
+    /* This should be set already in migration_incoming_setup() */
+    assert(mis->from_src_file);
+    /* Postcopy has standalone thread to do vm load */
+    qemu_file_set_blocking(mis->from_src_file, true, &error_abort);
+
+    /* Re-configure the return path */
+    mis->to_src_file = qemu_file_get_return_path(mis->from_src_file);
+
     return true;
 }
 
-- 
2.56.0


