Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24809606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XxDtbNVq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZDJrP6lG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDO-0001jh-Gl; Mon, 07 Dec 2026 14:17:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeDA-0001Y6-7J
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:21 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD8-0006zK-M9
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671038;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lMvBCHo8iwLstyDGwi+eko6t/qpf8PP2lYu0I5svTTg=;
 b=XxDtbNVqhY8QuaakhG4tZs4+RDecWwp/1v253UaAF6sxFsgSQoMpEtXm1j0L+8qKE+7Sbm
 AbSLiv+YfukaqRiRjUVtAHeQFvAgIl1p4Q5jEsp1OoHXTKCsfSyeAROy6u6vl7iAxkysji
 3zlHjuAxwN2V0G6+WiBg7zF2/Q1E/OY=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-47-fR5Iv-mjM_WC_fJJJi0rvA-1; Mon, 7 Dec 2026 19:17:15 +0000
X-MC-Unique: fR5Iv-mjM_WC_fJJJi0rvA-1
X-Mimecast-MFC-AGG-ID: fR5Iv-mjM_WC_fJJJi0rvA_1796671035
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921db6a9009so63990446d6.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671035; x=1797275835; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lMvBCHo8iwLstyDGwi+eko6t/qpf8PP2lYu0I5svTTg=;
 b=ZDJrP6lGifZUxLYeFTPpUnxWU4eVfbrmZdhJ2RnI6bdkBqbJ9Asw2+gXL8QEyeBZCf
 WjbrzyMmt48BVhkyMwPNDh6wfdjsMm8456YDTdJIfkGVS0C340KuCva/H2cnFabZYe/8
 T5jLh9mZ+tWkZuyo4AHRZAeDsNwasL0X3zB0u8oyN3VwH7SjK0IuSMgkNEfhlLrcuvz7
 XWwHF1VrmT0fZn9yWc4qiI0RkAmAFX0uCAErFw23HhgZGK3Y7oz3qVA1nP6lv9qa/8z5
 aasnmWC0mJcwKLwHgajQWmhPaScZ0RgfWk8HSaeVSgvOVKMH8gAren6nm2n3u2Ldm8hs
 bGQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671035; x=1797275835;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lMvBCHo8iwLstyDGwi+eko6t/qpf8PP2lYu0I5svTTg=;
 b=Dfk1zYT7r+6mTHoD/UAAlNpqR2V9ri43885Fu7afi0I1Rc7VhmttYiO8EZ/J9LiKWo
 w7ahu2axPs0gr69B/NoPHf/F01Imd3inWrnIqMPtX4f0nPqDJiGDQYtvfECSLEjk409s
 VK0Loft/owC5YSQH0N1vD3QzqG1EZgV7calpM369d7/9D2ruwkLNFie1enIrRgVi4fAf
 a7MBB+NNN93g+EvJiK1Phk9CTzBqX2kJkFlCgeV5praGR17X0ZF4AVGHVWuy6I8sifD+
 WRVubKqV6IXL648pMkzbmPw/uK2wGCD5qy/6rC3wiGrzk/hRwWpPf8M8Cda62WEMHHCT
 lRDA==
X-Gm-Message-State: AB4q+uGW0jF6OGipNYWZ2LhdleVazRs+GdU74JoVDoxmLeT4MSL2gcrl
 DM/Pu3FSWHu5JPY90rxwKmqdArAADP8kMP4T4YXuTrHjZLyVmQZyT699JFkfYTPU5DsY7zvNwSc
 Ib+qC0dHZAWzWMiXl24j5uPA8HjyIIDtsvOf80yxcFW/QFwbQrK/Rsa/eVwSczr436zFJAkegvw
 2Ce9JLBb3MQYXaQPvNJMNnhPqvno8GBn4CBfhmdg==
X-Gm-Gg: AZFdTZckNgazoLnl4YAUTiUPnMntYUhK1MUtlmjVvuo45yMgoV5YS/SA1vyV/wBxEfh
 ptgnqI5qCUSYptw+taoNj4MsQDa1kT7ho05HSSXOP1mcOrjas5fkviAm5oapgwpHjWDx72qWzFW
 CJpSgnu3oCePmBx1s/aBIwPDqMXobeNRVB4/KsltmoTjvctBCa1kxsKcSqMjOJ5bgS+BqnOHQuC
 xPzigvJDhsqqgwSaK8h1PP5S+1EeasajU9ow2TZVpeixQ5i7Qumb9vwDAO8vFnwkItd+s7PX61U
 tqIUOFSMDq10yjBs/SlwWSF7839y+NIbWJLgM3Nh5FFEpMmF1W9ulgNX80p555LR/HLYTGpMJY/
 e0uoJIJFlgMLuJp0V9kXh8VxhZb5o0jYf5D2vYl3kqb/1
X-Received: by 2002:a05:6214:250d:b0:921:e0c0:4efe with SMTP id
 6a1803df08f44-921e23b0991mr170111336d6.1.1796671034538; 
 Mon, 07 Dec 2026 11:17:14 -0800 (PST)
X-Received: by 2002:a05:6214:250d:b0:921:e0c0:4efe with SMTP id
 6a1803df08f44-921e23b0991mr170110736d6.1.1796671033853; 
 Mon, 07 Dec 2026 11:17:13 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e05801f1sm96612396d6.23.2026.12.07.11.17.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:17:13 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 15/21] migration: Allow incoming failure path to work for
 SETUP phase
Date: Mon,  7 Dec 2026 14:16:38 -0500
Message-ID: <20261207191644.1521268-16-peterx@redhat.com>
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

Only oneliner change to allow the fail path to work even during SETUP
phase, by not explcitly requesting ACTIVE.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/migration.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/migration/migration.c b/migration/migration.c
index f0e6a74952..f87d987b86 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -855,8 +855,7 @@ fail:
      * present) in migration_incoming_state_destroy(), or the exit().
      */
     migration_call_notifiers(MIG_EVENT_INCOMING_FAILED, NULL);
-    migrate_set_state(&mis->state, MIGRATION_STATUS_ACTIVE,
-                      MIGRATION_STATUS_FAILED);
+    migrate_set_state(&mis->state, mis->state, MIGRATION_STATUS_FAILED);
     migrate_error_propagate(s, local_err);
     migration_incoming_state_destroy();
 
-- 
2.56.0


