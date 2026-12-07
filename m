Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB658606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EwDG8Ah/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=C/916Ybj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDM-0001iY-Ou; Mon, 07 Dec 2026 14:17:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCo-0001Uw-Ui
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCn-0005ka-8f
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:16:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671017;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=QqpsWN+usb8CsnHvxuxsSgteWRqwt6DTZIbo94Ob8so=;
 b=EwDG8Ah/cniG4y9R/mjCJNbyM2jCR1QznDdr48+p/Daddswmxc384RDeUcvMTKRgmh/SWj
 UTGSoS9bZduiMAyDRp103XuVlVfXnsONSqbQMs3sad27Qj7EqTLJdfgNT8Cm57p9jTM9Ao
 SSMp0g116Lae/vAM0Bt4rNW1EHNIuuw=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-570-5q5edTpJMnugUlwahx4CYA-1; Mon, 7 Dec 2026 19:16:54 +0000
X-MC-Unique: 5q5edTpJMnugUlwahx4CYA-1
X-Mimecast-MFC-AGG-ID: 5q5edTpJMnugUlwahx4CYA_1796671014
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f33438950so689479285a.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671014; x=1797275814; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QqpsWN+usb8CsnHvxuxsSgteWRqwt6DTZIbo94Ob8so=;
 b=C/916YbjnEH3ajn5yPYcqCz4OwQjKHejMt8jM2m3xWjZ9SWc0T2RLGXq5hb7oymnoY
 RTDozyLdNoWGKYBCKwNlp0C37MKX62lX95CpsISwFFkawmmlBjTboNw1SSQeTYJKK+Mx
 Hr3Y4kPOOzWpExF1Qcnswr0lzEHnbclWfUzpC6k/UtN5T7flY0gpyqd4SpMGp2aeB3yE
 9/WeUOqPApPVSgI2Qw2L0eigAq2GdaTktcNJnBYuKO9I4vBK3SfW7BOFxhFoJ13e/sLI
 ym9NWWhWW8b7SE7hnzQClbzniYhCGiXiPIi/D4YmIlitNHij4vvJU5hY9flrHTxTvpix
 CaMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671014; x=1797275814;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QqpsWN+usb8CsnHvxuxsSgteWRqwt6DTZIbo94Ob8so=;
 b=Y3CXMtS0ks1hfTkg9RhcXI/MpHDBlfPiaKjHawJXyXGK5viK1HvHtNq/dop+30xsz+
 3XW19VDxW4DQ2jd3QEAZ01Z2hDyhNBccGjsQAJ3qNheQQX9G72kCot9fXHYuhQupWatw
 eZhyOqqtqtLpoxsne/MzVIbsGR4+HfUCAvjZf3hq1JNNYnPq/7fjSEubNt1PBqeCUEyi
 BPlnlpnyq3AvCviQMScN7nc1q5wj0xw6ruDmUXTNlcB/NHJG5kRBrNjfnaZU+r50WGfa
 nU6YL8sYK/XHN9cdhZ/peizC/v+UhjxxdCMtM2KzfwNrtEAgGQ+sm5lC0ZbILyleT0Uj
 UzjA==
X-Gm-Message-State: APuU4Z/r4qySfRzFP4y4mqzFbSSp0pl5gD7u09TWKFBex8FAQFYeNuiP
 bTpZe/tBPfJnfcBsFe2TwFLxJ0F1DzBMFdYZXCleUvsr73Ejm6ewt6Iu75t1+tmYC0oBbeKlD4k
 lfrNSVE4Zq4DthdLOr2oeYYfHE3tGheD2jwzMoOiul8hizkQVxWieNaaZk3sUmajhI8WbM50a3E
 vGPKthEonmdpoG5DfNGJ+ZEnw1GN+3YsDjo2ua3Q==
X-Gm-Gg: AZFdTZdzHwxq3QpNN+COzPsH4kvGil48NNdfnDe33CB6uPV5IVDOW73NAZKnfgXRqUS
 TJfOFHU8vDqsD3140qXHquBcmTb5vnVq29mdGdcGbQLpLdheMiVqU/Z489m/Vi7qC71rplPfvo2
 9tTqq6PLdr2UdKNfQirRQv/+yWtqMBIPF6AKPNpkIeWQF2hzvcYmrzsgVseMy6frQZsQN15ATIA
 56B0fPtzCg3BQGI/JrDieCB2TkjNDxdR0BfOjBhacOnEn59ffZaLbZoqEyI6NJe6YjulJMXyN6E
 bNKW4sjfBSBvscZgsqdIwdfSTjMW3P1WGgqcbO1JPbKMFncm1wYL0OgKdHtryjYj703+8SdGqui
 J5sRDM9fw3VcJI0GQvO+va/xP8v7meskVUakMzXEkx7fS
X-Received: by 2002:a05:620a:461f:b0:93e:cd74:33b with SMTP id
 af79cd13be357-94a827e28c6mr1739931585a.27.1796671013768; 
 Mon, 07 Dec 2026 11:16:53 -0800 (PST)
X-Received: by 2002:a05:620a:461f:b0:93e:cd74:33b with SMTP id
 af79cd13be357-94a827e28c6mr1739925785a.27.1796671013125; 
 Mon, 07 Dec 2026 11:16:53 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f52638csm1000632985a.43.2026.12.07.11.16.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:16:49 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 03/21] migration/postcopy: Convert postcopy_do_resume() to
 take errp
Date: Mon,  7 Dec 2026 14:16:26 -0500
Message-ID: <20261207191644.1521268-4-peterx@redhat.com>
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

Simple refactor to make it take an Error**.  No functional change intended.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/migration.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/migration/migration.c b/migration/migration.c
index 2b420c2140..28a3eeb330 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -3107,7 +3107,7 @@ static bool migration_outgoing_resume(MigrationState *s, Error **errp)
 }
 
 /* Return zero if success, or <0 for error */
-static int postcopy_do_resume(MigrationState *s)
+static bool postcopy_do_resume(MigrationState *s, Error **errp)
 {
     int ret;
 
@@ -3117,9 +3117,8 @@ static int postcopy_do_resume(MigrationState *s)
      */
     ret = qemu_savevm_state_resume_prepare(s);
     if (ret) {
-        error_report("%s: resume_prepare() failure detected: %d",
-                     __func__, ret);
-        return ret;
+        error_setg(errp, "resume_prepare() failure detected: %d", ret);
+        return false;
     }
 
     /*
@@ -3131,9 +3130,9 @@ static int postcopy_do_resume(MigrationState *s)
      */
     ret = postcopy_preempt_establish_channel(s);
     if (ret) {
-        error_report("%s: postcopy_preempt_establish_channel(): %d",
-                     __func__, ret);
-        return ret;
+        error_setg(errp, "postcopy_preempt_establish_channel() fail: %d",
+                   ret);
+        return false;
     }
 
     /*
@@ -3142,11 +3141,11 @@ static int postcopy_do_resume(MigrationState *s)
      */
     ret = postcopy_resume_handshake(s);
     if (ret) {
-        error_report("%s: handshake failed: %d", __func__, ret);
-        return ret;
+        error_setg(errp, "handshake failed: %d", ret);
+        return false;
     }
 
-    return 0;
+    return true;
 }
 
 /*
@@ -3203,10 +3202,11 @@ static MigThrError postcopy_pause(MigrationState *s)
         } while (postcopy_is_paused(s->state));
 
         if (s->state == MIGRATION_STATUS_POSTCOPY_RECOVER) {
+            Error *local_err = NULL;
             /* Woken up by a recover procedure. Give it a shot */
 
             /* Do the resume logic */
-            if (postcopy_do_resume(s) == 0) {
+            if (postcopy_do_resume(s, &local_err)) {
                 /* Let's continue! */
                 trace_postcopy_pause_continued();
                 return MIG_THR_ERR_RECOVERED;
@@ -3216,6 +3216,7 @@ static MigThrError postcopy_pause(MigrationState *s)
                  * pause again. Pause is always better than throwing
                  * data away.
                  */
+                error_report_err(local_err);
                 continue;
             }
         } else {
-- 
2.56.0


