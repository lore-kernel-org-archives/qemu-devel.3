Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1A7606A32D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Cralwbc5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OC2N1bgS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDL-0001fx-06; Mon, 07 Dec 2026 14:17:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeD0-0001W9-NK
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCx-0006RC-9g
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671027;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=28an5GUxX3zusjS9uB6mELRHp/Aj8if8Z9iu8KCvg70=;
 b=Cralwbc5aC6a/0bhvgkgPwWjn2h/TY+niz4a/Jhbm97YvCrVh2VJ9Ll+1eNyNeLNtsO9/3
 S19gdIg41qDoo0z6ghL0JgS+WVlwIkPXoE2xGKdSYm8qhfq4pJLS/wWf7MDbBhbia1YKIt
 d9rsDz4kmyc33YgLHgdGfpF/wF4wV5k=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-28-rqllSWUxPPquXdM91AV_3g-1; Mon, 7 Dec 2026 19:17:04 +0000
X-MC-Unique: rqllSWUxPPquXdM91AV_3g-1
X-Mimecast-MFC-AGG-ID: rqllSWUxPPquXdM91AV_3g_1796671024
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94960131b4eso705971885a.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671023; x=1797275823; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=28an5GUxX3zusjS9uB6mELRHp/Aj8if8Z9iu8KCvg70=;
 b=OC2N1bgSQBQQQI+5Rlig4NwvlXcqMzpE/CzX3tOOG03bgiR6CCQYBDHnpR80i7d7iy
 LNhY9LG4nvYoLZkOdmP3CzbDxS6ktLHXZ4+XHk1aLIP8DQNRvoXcfI3pHHXUw8gVlIeK
 JjfkX7x9tSbv/+Cuh64HBtO3qHanbYxz65q8ugN/0oN3qYjqbQkltfbL8BuG3k0MVYq7
 eBNtSzyJ3gfe2PqAz78znl6nwbS2alOOwdkXpQtLJTQZ0JbsdmP2U04TUSs8Pu8nJ1zf
 R3uwtiWtAdW5Ukrh230kC2nKOBjJnU+ZV1geXjqG15XF4N/jBif1MDSfImFhcPZn8JmE
 7ScA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671023; x=1797275823;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=28an5GUxX3zusjS9uB6mELRHp/Aj8if8Z9iu8KCvg70=;
 b=LtF7vGXl+TRcMc3b04QIaL99bVj+CW6L7Ys6QOijDn9pV50Z4eCq71eSaiP4vh5KIV
 hKh+JIq45bBJ4GlPOvm0sAop4zK0K+P4tJTXINb6zrDASXkaV1O7xewxy4b6cIK9zMy+
 IXPT1fqMT6cDFpvtIvB0QJNYx3GwFE4doZnBV2LOkNxC7+8IVYtjNCblj6ZE7tTfbPS5
 LJNMBjW33Db6MUuFjpycsyuBa9b0ZLAk2LpU8XpOe0bdo2hm/Fwvp29jT3KnA+qlBVq9
 RACw29fDFk1xgazPuS28OUgaGo8alFDlpyE6ausEBJpUGpNKk175AmxM31kHhtwwyWqw
 t12g==
X-Gm-Message-State: APuU4Z9jk0y5RClAti0eMB60BxFXv13bWWTVeiydLVj6H/JL3QqIFuxc
 k7n0g1OwDRSx91pxxFKN5IxvVks5x6XgEGc27dYmewzLS2ZB8ljXlKqSbQ2DG9CX2cp+1yfBM+Y
 zqB0hz3VvriMiysGBJjRwUadmMsPw9RLa6oUnBRB3Lce7IGkP6uZHAo8wg+pebbcYuzgaj1eH4I
 f/wMhIKt5njjm4knhvZwXjohIVSVvGfCElxVrjQg==
X-Gm-Gg: AZFdTZdqdzAYpngXkEJfeTja6GG/ppulou8JP5xiIwFWrxi6YrPxXoBPFrzyf/R3G9E
 RUSPoNP9bHBgveVXwufKL6BpLWdVyrVJyDa8vxt9H885BGwZ9RqytWiit2GbHtif+vI7lGdGNWM
 mG0rJS0CRqbN9l8g62nw7v+C47e7mce2e3eXWYn7FTK5Ng10MXi9ynN0EVbfqSfYxQDwEzi3eXQ
 agdmRk4oYHidb9jqBLafGY1uF4h9HaqlGcN1QoWF+QnsXFoerbxynjV5afmyoOv6f9HRREMUMIG
 cw746LFs0nbrbjo3NOb7E6qaLiezGsyRJzNQehtgykVt1DxdOAACdiILpdzIGrEKfKFUojz720g
 pbFWuGn27j0YL3+D8u1gcoTSWgrI78vUlYRQqErW/VdLi
X-Received: by 2002:a05:620a:4625:b0:949:a71d:82e0 with SMTP id
 af79cd13be357-94a8279b772mr1629870385a.13.1796671023534; 
 Mon, 07 Dec 2026 11:17:03 -0800 (PST)
X-Received: by 2002:a05:620a:4625:b0:949:a71d:82e0 with SMTP id
 af79cd13be357-94a8279b772mr1629865285a.13.1796671023002; 
 Mon, 07 Dec 2026 11:17:03 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e05971f6sm98165896d6.31.2026.12.07.11.17.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:17:02 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 09/21] migration/bg-snapshot: Make fail path allow SETUP
 phase
Date: Mon,  7 Dec 2026 14:16:32 -0500
Message-ID: <20261207191644.1521268-10-peterx@redhat.com>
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

Use migration_state_fail_unless_cancelling() for bg-snapshot thread too,
allowing it to both detect CANCELLING, meanwhile make it ready for SETUP
phase too.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/migration.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/migration/migration.c b/migration/migration.c
index cf3091ec51..2319090fe9 100644
--- a/migration/migration.c
+++ b/migration/migration.c
@@ -4034,9 +4034,7 @@ fail_with_bql:
 fail:
     /* local_err is guaranteed to be set when reaching here */
     migrate_error_propagate(s, local_err);
-    migrate_set_state(&s->state, MIGRATION_STATUS_ACTIVE,
-                      MIGRATION_STATUS_FAILING);
-
+    migration_state_fail_unless_cancelling(s);
 done:
     bg_migration_iteration_finish(s);
     qemu_fclose(fb);
-- 
2.56.0


