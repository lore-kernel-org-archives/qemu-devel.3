Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8F2606A680
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jQhmdrQe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY0vx-0003sC-Eq; Mon, 30 Nov 2026 07:56:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY0vw-0003rz-HZ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:56:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY0vv-0003jb-1T
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:56:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796043399;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LU1g8rVLxY0SnKPiKdnmvUv39WDdpKLYgRWIJqhVZzA=;
 b=jQhmdrQe4gNwmW4Z7nH40MfypJu3G8MsNYhVjfPsK33vvrGriRnEwZoWnxwrw7jGUVQgLH
 WpxHsI/HsMeBLMhPowPbWhyWobcqpyRKIB6U7OxPRL6mxsTL6z6FBqyAdNSV8F8l8Fe+yi
 ZPi8W+ae3h9kb7iPUhTh923Ddp1kBZc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-248-iRlL2qSMO72g4-LG_F53Zg-1; Mon,
 30 Nov 2026 12:56:34 +0000
X-MC-Unique: iRlL2qSMO72g4-LG_F53Zg-1
X-Mimecast-MFC-AGG-ID: iRlL2qSMO72g4-LG_F53Zg_1796043392
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C04071945103; Mon, 30 Nov 2026 12:56:32 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.6])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A1E601956086; Mon, 30 Nov 2026 12:56:30 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PATCH 4/5] tests/unit/test-qtree: Drop unused destroy counters
Date: Mon, 30 Nov 2026 13:56:14 +0100
Message-ID: <20261130125615.728947-5-clg@redhat.com>
In-Reply-To: <20261130125615.728947-1-clg@redhat.com>
References: <20261130125615.728947-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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


