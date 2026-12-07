Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF384606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jKSDs4k4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BwFg9BTt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDN-0001iw-Bl; Mon, 07 Dec 2026 14:17:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD4-0001X2-6f
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD2-0006WU-0s
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671032;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=2VB6aa9CgwWvF6tQGJ+m/d7qNosHiSSqvssdOW2mveY=;
 b=jKSDs4k4VSeE7hbCo8mMc76xoxXX5yKqIsqtyau/KCEZr9lMd34q96QBulOxYxURx2WT1h
 QvRLKIOUYXxfyucQSYFJ+ZkWPR65QUVXmaMBXKdqY12EPqIcj2986+3CMCnpUSiIXAntiY
 muAI4vImdEZLH5qmvHaTJ0tkjnUYoik=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-390-TklO94naOQCkBdlt8jYWtg-1; Mon, 7 Dec 2026 19:17:09 +0000
X-MC-Unique: TklO94naOQCkBdlt8jYWtg-1
X-Mimecast-MFC-AGG-ID: TklO94naOQCkBdlt8jYWtg_1796671029
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55daa76673aso88439341cf.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671029; x=1797275829; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2VB6aa9CgwWvF6tQGJ+m/d7qNosHiSSqvssdOW2mveY=;
 b=BwFg9BTtxLKF8JTxn8uZsrD60RagMzYH/ZeFDzcUB1Sp5JPHzCcAuYdW1UxP6Xa2iL
 YsvC8iQLsaL4UuPaGEu43YNGckYu2kH3OY62TrmxCStRnppO/EtwuSLDG37xTanbh4m2
 Azht3lV73zO0Ax2IwkwO1tu3nmOi35/n3kCvkyxWBmzLBmkkwT2vEcmT38U08R/hiT2h
 pnMhijvx+0SodDfc3s/+15zL6sUKYvLxVVxx+NPIiE2a/BT5IsW2DPwixbdey5so4Ffo
 nc7tRMHGvIBHpsa/B+S+UW1S1NI3+OKW7i9dZLGHylL3tle7XDSV/qMmwwu4Tg0EReiX
 JAUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671029; x=1797275829;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2VB6aa9CgwWvF6tQGJ+m/d7qNosHiSSqvssdOW2mveY=;
 b=Sdy3rI+h63dsMn/EcJBtcpP8lpFExzHnDQHk32ztwwacAa1k1KND/2IaXXJR3zhBMF
 UpXbtCbbkXFOQk9PbRSBeMvqZuxz9j7q1VTa0eXtet++ShOZWMQcJ2BVGTFs2yKYdLTR
 5KDbfzDhO1sueboQPoGsKcUnZdZgKVT+NgJrPF3c+xZfRbi4dRYQT8ymyGiF9B0RllrP
 4Ii7XNrZP0KlbPHGLA0pmj6Qov/0MnyAB3ClNe3M36ao5juDXc8mSoyoYmd9bnlmCt5K
 a1bE6ZrgnreLZcjw6vTxClwLI3UXGcdam3xmjWH62NIKK36llFSzO7FuNVqD1ImmBvIw
 xzUw==
X-Gm-Message-State: APuU4Z+J46YH64gqTorSOHRXXPpRjX2BPxaucs3Rm1B/lKByuoHdxIqy
 u0AqG6rBhvJ/ACC3wL34labv3MOymKTiXk7bd0F92V2+5fNwNe9O/Qk9OD/dxnPlkHmpObS/Agv
 h8cFwUyl/lQE88tJqM8jKGC18ps8o4rsvOOhNwULb7dneg4BwZn9oA52S1hJftHotweHtqcnl8C
 Nj7l+sf5uBD9wIoooZXAEFk0+m8UWc6PJbVaA8Lg==
X-Gm-Gg: AZFdTZcgBlt8we7dPoABbQdTVZuDH/spcTdNXg/8tgVLHqz8NaG92RGEYItNDSJX2i4
 TucHl7r7DckJGUhuADAz1lQkzVVb7pze7pWCQsL/GYOF0XR1cqfZ+p6W4XOe+3zAJCfTb4E3CrX
 ex8kC7KOkE1VIFflob3Cnw6S+/7X3E707Rrn1KXU8yThZkVn5v5shSC5fa8DcDN/8Xzn+o5huG7
 7Vou1Je9TmqgrlFt61Mv9FXpFv3//Ei1m//W6xq1QpL7aUvUGxlDEIb2vp8aqiCHXxa3R04nN4w
 n95NXmFoABEkflF5lddneovNETszqqiSfTdCL0UZNKFWaiK2dWcP8bT4an7XIjbJ/OGnO0hk9be
 wWI1bHqBOcq3hlFfzc9Z5OqYB4Y6qgDwMaO5zW2CE106d
X-Received: by 2002:a05:622a:2609:b0:537:f05d:6ae9 with SMTP id
 d75a77b69052e-55e38957a42mr158529691cf.13.1796671029188; 
 Mon, 07 Dec 2026 11:17:09 -0800 (PST)
X-Received: by 2002:a05:622a:2609:b0:537:f05d:6ae9 with SMTP id
 d75a77b69052e-55e38957a42mr158529181cf.13.1796671028546; 
 Mon, 07 Dec 2026 11:17:08 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e366aaa8csm97558001cf.28.2026.12.07.11.17.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:17:07 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 12/21] migration/postcopy: Introduce
 postcopy_preempt_channel_wait()
Date: Mon,  7 Dec 2026 14:16:35 -0500
Message-ID: <20261207191644.1521268-13-peterx@redhat.com>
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

Move the preempt channel wait (sem_wait() + qemufile check) to be a smaller
helper, to be used in handshake code.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/postcopy-ram.h |  1 +
 migration/postcopy-ram.c | 14 +++++++-------
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/migration/postcopy-ram.h b/migration/postcopy-ram.h
index edba7b0240..9731cc2663 100644
--- a/migration/postcopy-ram.h
+++ b/migration/postcopy-ram.h
@@ -196,6 +196,7 @@ enum PostcopyChannels {
 void postcopy_preempt_new_channel(MigrationIncomingState *mis, QEMUFile *file);
 void postcopy_preempt_setup(MigrationState *s);
 int postcopy_preempt_establish_channel(MigrationState *s);
+int postcopy_preempt_channel_wait(MigrationState *s);
 bool postcopy_is_paused(MigrationStatus status);
 bool try_mark_postcopy_blocktime_begin(MigrationIncomingState *mis,
                                        RAMBlock *rb, ram_addr_t start,
diff --git a/migration/postcopy-ram.c b/migration/postcopy-ram.c
index 5509cbdcb8..daa1daa4d8 100644
--- a/migration/postcopy-ram.c
+++ b/migration/postcopy-ram.c
@@ -2252,6 +2252,12 @@ out:
     postcopy_preempt_send_channel_done(s, ioc, local_err);
 }
 
+int postcopy_preempt_channel_wait(MigrationState *s)
+{
+    qemu_sem_wait(&s->postcopy_qemufile_src_sem);
+    return s->postcopy_qemufile_src ? 0 : -1;
+}
+
 /*
  * This function will kick off an async task to establish the preempt
  * channel, and wait until the connection setup completed.  Returns 0 if
@@ -2273,13 +2279,7 @@ int postcopy_preempt_establish_channel(MigrationState *s)
         postcopy_preempt_setup(s);
     }
 
-    /*
-     * We need the postcopy preempt channel to be established before
-     * starting doing anything.
-     */
-    qemu_sem_wait(&s->postcopy_qemufile_src_sem);
-
-    return s->postcopy_qemufile_src ? 0 : -1;
+    return postcopy_preempt_channel_wait(s);
 }
 
 void postcopy_preempt_setup(MigrationState *s)
-- 
2.56.0


