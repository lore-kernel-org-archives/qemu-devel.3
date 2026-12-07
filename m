Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E643E606A33F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ckai2ugX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Zw4GgSOH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDH-0001bk-ED; Mon, 07 Dec 2026 14:17:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD6-0001XF-Bq
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD4-0006j6-E9
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671034;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=dxpebW0XykGQXHMhUVNjs2rY0lx+4f3NuOIZPcDka+8=;
 b=Ckai2ugXAKzYrAAk+Se/9ot2A9immBOUPnfroKJh7rLd7QUapCz6dykg27CVm+urRfl3uq
 z9Ilo0Ejtf7lWVgLEd/PEinmauQO3q6IA/11dI5pcbGHQrIG5dg+gqwiqrqAjFAdrEnh0q
 UvK+LValaUhECajroXdTOJ2RbN8KvQQ=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-396-4e5T14GZNhajZFbCmTDDjA-1; Mon, 7 Dec 2026 19:17:11 +0000
X-MC-Unique: 4e5T14GZNhajZFbCmTDDjA-1
X-Mimecast-MFC-AGG-ID: 4e5T14GZNhajZFbCmTDDjA_1796671031
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5364f562140so3578721cf.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671031; x=1797275831; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dxpebW0XykGQXHMhUVNjs2rY0lx+4f3NuOIZPcDka+8=;
 b=Zw4GgSOHLAcL2gh2LISPEYGbiOsmBUylO4sLh/c/mMK1RdKSAHx4nCKGviA7948pJU
 jC5YtmtX6tNr/V0OyazAFkcYSpYeCALL8efAJvqOty5xYnLtLnmXFk+eX853sPdsj6iD
 VDtcZNZLcgd9jGEbyhA7mVRbKRTj3NMAp+RMzjEVaz05e8aXvTlF1yRngb9pJVsFXE7r
 /q2FFQOQhpcS2hQJu/EpdCF/E1PA+l/m39qgJ0RrExksqFee9g/Iav+SlDjERj3en8Fx
 G5O5QQLAOrYHChRplICc7SZTINc1Bus/t3LaisVnkDE4QJJUgS2uHo1v7qdpjHaHwQ51
 5GuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671031; x=1797275831;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dxpebW0XykGQXHMhUVNjs2rY0lx+4f3NuOIZPcDka+8=;
 b=tRH+vULOKmuBfvVssj3gO//urATVe7xgq+NyEufcbHIH2rdJWBdaeIoO1iuDw9DJS2
 Cs1D55wAs7/8/UeqK3Fxxf6j/gcQfMiyV3PiLJ+N9A3dFgwZC3B6omZIxXZ0sy8ZPqlO
 OKa+pCnp/WFrwCeJQq3h5g0fvWBFNlewD61Bir2L7qxluoitP/nl+K1Vrd4vfVuA/8hf
 B8QiDcHHN7guabVwbs0Ikgegqok3/MwzjQtX/tOZ8FiwBCKsGdB7zWmG7ABlW+RTgeZ+
 9QtHXcWhaFxUS+mPv/Fxx6KFQlWRBFlScQrIGZSzjuJmaoXFjpRPT7jc/qnRZ/8Y9yp5
 slVA==
X-Gm-Message-State: APuU4Z9G7gn2yVEtndgLyyHtLsXGtNbp8HDEexP3Gf52clEvoZxcUntV
 V2OiTnSx9bNcQ55/tipm/fFqsqQnT+/LBbUCrnOxMJHmSPSMHYV6KENwReespkTBKUC47Ku5qMJ
 GREfGnao81+Jyac8IBV7EN8kji2Drommi5rxVGJdpjFHB4iH8ZSsj+j6L10ZawOIpqEHVDomWmX
 GNQN1uA40KBXTs4gOA8u/gaChOx2wAHWsGJWUX+A==
X-Gm-Gg: AZFdTZcgQsjB6zRHXiqbaBOsguqTjqadRlmfyS/9dlj/seW4esa8Na3IgQ2+t5iNCmm
 esaoM6YUsa4kvQSkPFhACSp8G2A0GCBU50epsPm7s+7fhVrg6ZZQvZQZCAaTsv1kAX5wZ5SDSH7
 iAl5udLonsrJKhcqUVivwG2LysfKueG7RjcvF8qujaMrY9nESGtigLUPLyl/DT7cxR4tGlH045s
 z82GETTJT+KW+AZzkL7FgOTc9vEy8NFHmLH9JzfnwW0Ho9db0HFR7VVo5yygMgvut7b4fpDcDv7
 A2NpcvyXq66xPohIi2p5++I34xTrMqZ+SKjvFCpkec1ozS4DY7z2Zjxg7swEKOVcyNAbccCO9yx
 xZ/BPcLY3i54qlN2SdzBuTwzi8bYh7f3uuslik3YZfWBV
X-Received: by 2002:a05:622a:58cf:b0:547:9b43:b1b1 with SMTP id
 d75a77b69052e-55e67b20674mr6708931cf.12.1796671030958; 
 Mon, 07 Dec 2026 11:17:10 -0800 (PST)
X-Received: by 2002:a05:622a:58cf:b0:547:9b43:b1b1 with SMTP id
 d75a77b69052e-55e67b20674mr6708401cf.12.1796671030347; 
 Mon, 07 Dec 2026 11:17:10 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e36564f84sm98522111cf.2.2026.12.07.11.17.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:17:09 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 13/21] migration: Delay qemufiles and return path into
 migration thread
Date: Mon,  7 Dec 2026 14:16:36 -0500
Message-ID: <20261207191644.1521268-14-peterx@redhat.com>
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

This paves way for handshake, because during handshake we can't have return
path yet; the migration thread needs to own the whole iochannel or it
races.

A few things on the movement:

- I kept it inside a BQL, so we don't worry on open/close return path race
  if migration_cleanup() could ever happen at all in the main thread
  concurrently of creating the rp-thread

- Do it (set bandwidth) right before we dump anything to the wire on the
  old stream so the bandwidth applies starting from the 1st byte.

- This literally removes creating of return-path for background-snapshot.
  It's never needed there: check_caps_background_snapshot() blocks both
  postcopy-ram and return-path features there.  Meanwhile, bg-snapshot
  ignores bandwidth set on the main qemufile anyway.  The only thing that
  may matter for bg-snapshot is setting blocking mode, so do it there.

  (PS: actually that's not required either, because qiochannel works well
  with nonblocking.. still let's keep the old behavior)

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/migration.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/migration/migration.c b/migration/migration.c
index 9b9735aa69..f0e6a74952 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -3798,6 +3798,16 @@ static void *migration_thread(void *opaque)
     }
 
     bql_lock();
+    /*
+     * Do this with BQL only for open_return_path_on_source() and only on
+     * the very safe side, to avoid migration_cleanup() happening somehow
+     * concurrently in the main thread.  I didn't verify if this could
+     * happen, but only that it used to happen in main thread only.
+     */
+    if (!migration_outgoing_setup_qemufiles(s, &local_err)) {
+        bql_unlock();
+        goto fail;
+    }
     qemu_savevm_state_header(s->to_dst_file);
     bql_unlock();
 
@@ -3917,13 +3927,16 @@ static void *bg_migration_thread(void *opaque)
     MigrationState *s = opaque;
     int64_t setup_start;
     MigThrError thr_error;
-    QEMUFile *fb;
+    QEMUFile *fb = NULL;
     Error *local_err = NULL;
     int ret;
 
     rcu_register_thread();
 
     migration_rate_set(RATE_LIMIT_DISABLED);
+    if (!qemu_file_set_blocking(s->to_dst_file, true, &local_err)) {
+        goto fail;
+    }
 
     setup_start = qemu_clock_get_ms(QEMU_CLOCK_HOST);
     /*
@@ -4037,7 +4050,9 @@ fail:
     migration_state_fail_unless_cancelling(s);
 done:
     bg_migration_iteration_finish(s);
-    qemu_fclose(fb);
+    if (fb) {
+        qemu_fclose(fb);
+    }
     object_unref(OBJECT(s));
     rcu_unregister_thread();
     return NULL;
@@ -4091,10 +4106,6 @@ void migration_start_outgoing(MigrationState *s)
         return;
     }
 
-    if (!migration_outgoing_setup_qemufiles(s, &local_err)) {
-        goto fail;
-    }
-
     if (migration_outgoing_kickoff(s, &local_err)) {
         /* If succeeded, we're done; otherwise, fallthrough */
         return;
-- 
2.56.0


