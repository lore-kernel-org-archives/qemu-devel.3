Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E823606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dv5JvM7P;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=l/lIYulS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeD9-0001Xa-1h; Mon, 07 Dec 2026 14:17:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCq-0001V3-AL
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCo-0005t2-Ov
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671018;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=U0s+bJZLWlIFM3ctmTsgbPWN4ISp63XcktvXhmW1kSw=;
 b=dv5JvM7PRvdmHFbinUf3y+WphAzc1pO3sVnMUxlgJfm0mgRQ+eiA3jsNUerEmKGGcHuD30
 u4GD/uzl3rGCE3v1TLzxsjdgVqWmo+iPQWO1jSNAHZ1yjlhquRKwDtoGL+Caj4ZnJKLrr1
 yHNFMjLFMyWtMlxMi1/NkxMbWzy9Qt0=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-247-NT6aekH4OauNmzxOH2rDXQ-1; Mon, 7 Dec 2026 19:16:56 +0000
X-MC-Unique: NT6aekH4OauNmzxOH2rDXQ-1
X-Mimecast-MFC-AGG-ID: NT6aekH4OauNmzxOH2rDXQ_1796671015
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-949b0d3232fso530184185a.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671015; x=1797275815; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U0s+bJZLWlIFM3ctmTsgbPWN4ISp63XcktvXhmW1kSw=;
 b=l/lIYulSOHiKtZGDBsXKE9vkcRCzPmWKX4/rtl6JRWpxGpy34PHIK23/kEiV7GFneK
 sBH0DnUlnwWZ1UtRmLNKMJCfcBOY8Qx7cEOkL1ONhGvgc/S8P+9xW9Oypbs5KEE2m7T6
 1wznVz1JO7p1ixjGayQdHVIOcj2qGYwf21iZXboFlv2evik1RlzsOTgEPi/LHRUFViZJ
 tcVzzaYfkISYylgn+J3TqnEwAIiK0is4+CAW55x5NR9fkDGV+N8t1SmpPKRGVfwK82dg
 nDoxtuI8a07sC1Voav9te6YCkaFglET7XgKCh6VU67HmLIDG+uDfSanJzTLTLs9eL5tQ
 is8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671015; x=1797275815;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U0s+bJZLWlIFM3ctmTsgbPWN4ISp63XcktvXhmW1kSw=;
 b=YB/6lTQieonot/bVUWcVYF3eXXFXNacMSGc91WRr4EAO6ssnEjLAj9QSX3niRcyu0N
 sCO4ocnvdhPddhMdiiu50rHmiWM3n2kkUOog7kH6TGHsagPrf0m2+z0pVNVcCGyluf9c
 /m0SFq9H6H+qtsLNIZL0pBdKs5kB7epV8X5Em5uaInGJMDrVzd0WCv3wFdd70GY4rSc/
 YifBWNysLosrCP71pml9uU1aC0jBXok3I+gnqnlEUR66acQzRMKeOaOFQ3UZYX33U24B
 /EZAbSNmhc/A/ISbT6husAH7ms7LbSN+ealiUTZzanzugTX8DKWbEiD9oA8S8M2SuTlX
 +Fqw==
X-Gm-Message-State: APuU4Z9Ty/rzZPe8UQ4rlTekq8QUn2x+TByNP+wzedPxuNaVi7Hwm56w
 2upvkGDa8muMV6a10aegwZvnpyhdhCeEeuY4sXEMgsy/yqmKRf58a53BmP2nh2OkwZInbqpozUV
 EUjIKAfUZD2HnO6gTxV+WBV/D4xZjT35Ps+O6jaIHVPAl6bvlra5E0pXUHcQYtl09g+SfyPLHoR
 xJUyqChWpBU+HPhmsPm4YXZVHX8/yKtpibVm+VxQ==
X-Gm-Gg: AZFdTZcIyDSA72hjaXLAr8ZJpLR+h1WnMDB0E8yJKSypg7VZl11vap6/4XTbGlSO3wq
 8wVI3o8lgCYYayVvA+lycftBj/vz4WtT+R6VujnGwMuTICQr62RlCORKuQ+dgoPhF9ptbe3BZ6H
 iw+jygdPrTTxM76v46Y1ImeZR+/yWUVbVcRjZtYc5ENI6SluM5m/WtILmhgN5GxwVJSBzUn7W4Z
 TzzAK2vbwPyXu3MgnJ4BQW0H6Wlk6jEKgyd27u729osr8p90MSH9ukMhJCzR+J8f9aSlALMZeCa
 1rwuovOrNe8Xn/1DexpZE0HmwKAKAboypWYdYz/B6z9vpidivkTaKQyBX+iUI5EP5pxYYpEJ/nn
 xQ/+Hcz9PTkzjQfEDLdaA2B8xbjHUiwljEdO8tK2A4KuI
X-Received: by 2002:a05:620a:6604:b0:94a:7baf:a2c6 with SMTP id
 af79cd13be357-94a82f55ccamr1568771585a.80.1796671015268; 
 Mon, 07 Dec 2026 11:16:55 -0800 (PST)
X-Received: by 2002:a05:620a:6604:b0:94a:7baf:a2c6 with SMTP id
 af79cd13be357-94a82f55ccamr1568766385a.80.1796671014618; 
 Mon, 07 Dec 2026 11:16:54 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f389ccasm999760585a.2.2026.12.07.11.16.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:16:54 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 04/21] migration/postcopy: Move resume path main channel
 setup to thread
Date: Mon,  7 Dec 2026 14:16:27 -0500
Message-ID: <20261207191644.1521268-5-peterx@redhat.com>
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

Postpone the main channel operations (including return path re-init) into
the migration thread, paving way for handshake to happen for resume.

Now migration_outgoing_resume() can't fail, remove Error** and retval.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/migration.c | 26 +++++++++-----------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/migration/migration.c b/migration/migration.c
index 28a3eeb330..6457d8025a 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -3075,19 +3075,10 @@ static int postcopy_resume_handshake(MigrationState *s)
     return -1;
 }
 
-static bool migration_outgoing_resume(MigrationState *s, Error **errp)
+static void migration_outgoing_resume(MigrationState *s)
 {
-    ERRP_GUARD();
-
     /* Resume only happens with postcopy */
-    migration_rate_set(migrate_max_postcopy_bandwidth());
-
-    if (!qemu_file_set_blocking(s->to_dst_file, true, errp)) {
-        return false;
-    }
-
     assert(migrate_postcopy_ram());
-    open_return_path_on_source(s);
 
     /*
      * This needs to be done before resuming a postcopy.  Note: for newer
@@ -3102,8 +3093,6 @@ static bool migration_outgoing_resume(MigrationState *s, Error **errp)
     migrate_set_state(&s->state, MIGRATION_STATUS_POSTCOPY_RECOVER_SETUP,
                       MIGRATION_STATUS_POSTCOPY_RECOVER);
     qemu_sem_post(&s->postcopy_pause_sem);
-
-    return true;
 }
 
 /* Return zero if success, or <0 for error */
@@ -3111,6 +3100,13 @@ static bool postcopy_do_resume(MigrationState *s, Error **errp)
 {
     int ret;
 
+    if (!qemu_file_set_blocking(s->to_dst_file, true, errp)) {
+        return false;
+    }
+
+    migration_rate_set(migrate_max_postcopy_bandwidth());
+    open_return_path_on_source(s);
+
     /*
      * Call all the resume_prepare() hooks, so that modules can be
      * ready for the migration resume.
@@ -4098,10 +4094,7 @@ void migration_start_outgoing(MigrationState *s)
     Error *local_err = NULL;
 
     if (s->state == MIGRATION_STATUS_POSTCOPY_RECOVER_SETUP) {
-        if (!migration_outgoing_resume(s, &local_err)) {
-            goto fail;
-        }
-        /* If resume succeeded, we're done */
+        migration_outgoing_resume(s);
         return;
     }
 
@@ -4114,7 +4107,6 @@ void migration_start_outgoing(MigrationState *s)
         return;
     }
 
-fail:
     migration_connect_error_propagate(s, local_err);
     if (s->error) {
         error_report_err(error_copy(s->error));
-- 
2.56.0


