Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5521F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CWvldS2e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYLTm-0001JA-Uk; Tue, 01 Dec 2026 05:52:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYLTX-0001FT-I6
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:52:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYLTU-0006XM-Jy
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:52:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796122360;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IU6hfLd3Y3+ZNYqaKliiospN9NtFVqoJL+DZXcpob3U=;
 b=CWvldS2e0MAHC3JrdD2F3bh21AyV2QjGzhSQo7yAhZ2r6cM6D2WBnOjnd6Z30ML1Q0ummx
 kehknIEhMQhbnBZlbc8FlKRuD8ZicTgaKt0J40U+uiNIK4GOESiZvv+QMoLhpGPYgQqtS/
 5fqzd8j+v4A0l/AoClspN40hli/VMJo=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-511-33NOOEeAMJq4R-rK41C43w-1; Tue,
 1 Dec 2026 10:52:36 +0000
X-MC-Unique: 33NOOEeAMJq4R-rK41C43w-1
X-Mimecast-MFC-AGG-ID: 33NOOEeAMJq4R-rK41C43w_1796122356
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C6F191802509
 for <qemu-devel@nongnu.org>; Tue,  1 Dec 2026 10:52:35 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.48.27])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8463330002D3; Tue,  1 Dec 2026 10:52:34 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>,
 Peter Xu <peterx@redhat.com>
Subject: [PULL 4/7] tests/unit/test-qtree: Drop unused destroy counters
Date: Tue,  1 Dec 2026 11:52:21 +0100
Message-ID: <20261201105224.175168-5-clg@redhat.com>
In-Reply-To: <20261201105224.175168-1-clg@redhat.com>
References: <20261201105224.175168-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

destroyed_key_count and destroyed_value_count have been incremented in
the key and value destroy notifies since the QTree import (commit
e3feb2cc224f) but never checked. clang 23 reports them as
-Wunused-but-set-global:

../tests/unit/test-qtree.c:42:14: error: variable 'destroyed_key_count' set but not used [-Werror,-Wunused-but-set-global]
   42 | static guint destroyed_key_count;
      |              ^
../tests/unit/test-qtree.c:43:14: error: variable 'destroyed_value_count' set but not used [-Werror,-Wunused-but-set-global]
   43 | static guint destroyed_value_count;
      |              ^
2 errors generated.

Reviewed-by: Peter Xu <peterx@redhat.com>
Link: https://lore.kernel.org/qemu-devel/20261130125615.728947-5-clg@redhat.com
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 tests/unit/test-qtree.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/tests/unit/test-qtree.c b/tests/unit/test-qtree.c
index 4d836d22c717..1f506ac72ef5 100644
--- a/tests/unit/test-qtree.c
+++ b/tests/unit/test-qtree.c
@@ -39,19 +39,15 @@ static gint my_search(gconstpointer a, gconstpointer b)
 
 static gpointer destroyed_key;
 static gpointer destroyed_value;
-static guint destroyed_key_count;
-static guint destroyed_value_count;
 
 static void my_key_destroy(gpointer key)
 {
     destroyed_key = key;
-    destroyed_key_count++;
 }
 
 static void my_value_destroy(gpointer value)
 {
     destroyed_value = value;
-    destroyed_value_count++;
 }
 
 static gint my_traverse(gpointer key, gpointer value, gpointer data)
-- 
2.56.1


