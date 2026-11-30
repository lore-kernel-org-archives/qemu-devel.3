Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6321606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VKE9BrYk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY0vv-0003rm-Qa; Mon, 30 Nov 2026 07:56:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY0vt-0003nt-VO
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:56:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY0vs-0003W9-DO
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:56:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796043396;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=yH5cdU+0mNIU32PqZp9RxEO2oTO/qq5hCErsKpkuP80=;
 b=VKE9BrYkABVSB8mfS6Vp8yrkWDDxNRktwI8AV+D6IgCw3Gr/+jvtKaAHvT0l1Za+2iCZ7+
 JT2wIrwhj0eX8EpFvutTByE4/GPFrdLU8gdxkIwm45s+56vUPLJVql2L9t1T/7qKzw/R01
 27GXwZ+ECqF2/5p99Z5DPT5kF9Tali4=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-6-9NO_lU4_MWyidkpIh5OU9w-1; Mon,
 30 Nov 2026 12:56:31 +0000
X-MC-Unique: 9NO_lU4_MWyidkpIh5OU9w-1
X-Mimecast-MFC-AGG-ID: 9NO_lU4_MWyidkpIh5OU9w_1796043390
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3590E18028A9; Mon, 30 Nov 2026 12:56:30 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.6])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id CAA731956086; Mon, 30 Nov 2026 12:56:27 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PATCH 3/5] tests/qtest/migration: Drop orphaned tmpfs global
Date: Mon, 30 Nov 2026 13:56:13 +0100
Message-ID: <20261130125615.728947-4-clg@redhat.com>
In-Reply-To: <20261130125615.728947-1-clg@redhat.com>
References: <20261130125615.728947-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tmpfs has no users left since the unix migration tests derive the
socket path from MigrationTestEnv (commit 718b9e4eb6bc and friends).
clang 23 reports the leftover as -Wunused-but-set-global:

../tests/qtest/migration/compression-tests.c:21:14: error: variable 'tmpfs' set but not used [-Werror,-Wunused-but-set-global]
   21 | static char *tmpfs;
      |              ^
1 error generated.

Remove the leftover global.

Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 tests/qtest/migration/compression-tests.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/tests/qtest/migration/compression-tests.c b/tests/qtest/migration/compression-tests.c
index 848576054ff9..9aa5063871e8 100644
--- a/tests/qtest/migration/compression-tests.c
+++ b/tests/qtest/migration/compression-tests.c
@@ -17,9 +17,6 @@
 #include "migration/migration-util.h"
 #include "qemu/module.h"
 
-
-static char *tmpfs;
-
 static void set_multifd_compression(QTestState *from, QTestState *to,
                                     const char *method)
 {
@@ -174,8 +171,6 @@ static void migration_test_add_compression_smoke(MigrationTestEnv *env)
 
 void migration_test_add_compression(MigrationTestEnv *env)
 {
-    tmpfs = env->tmpfs;
-
     migration_test_add_compression_smoke(env);
 
     if (!env->full_set) {
-- 
2.56.1


