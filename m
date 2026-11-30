Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9950E606A331
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KIUmXhJv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY0vo-0003iX-Oc; Mon, 30 Nov 2026 07:56:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY0vm-0003em-TR
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:56:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY0vl-0002sA-Eo
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:56:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796043387;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=bdvvGo186PqEvF9nurQofFihdlfTTKHWQAW9R6YyJ7Y=;
 b=KIUmXhJvs3Od1Tx5H7Sc12nwwm7DFxr1Z3MZ1FJn2KfKJEtjWNAIlXapjBdfkY86xl7pg1
 Q0FbHR8maKpp8GdZDVXcTkox6yHwALuNRqymO5gilhTKh5oFXB81cd/mSJt7Ji0lG4N41v
 rkI3wDGGAjX09GQef05JHLqaEINvIXI=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-629-K2naXO4rMIKblw0YA8XqQA-1; Mon,
 30 Nov 2026 12:56:22 +0000
X-MC-Unique: K2naXO4rMIKblw0YA8XqQA-1
X-Mimecast-MFC-AGG-ID: K2naXO4rMIKblw0YA8XqQA_1796043381
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 63DC21802571; Mon, 30 Nov 2026 12:56:21 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.6])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0BD501955F70; Mon, 30 Nov 2026 12:56:17 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PATCH 0/5] Fix build with clang 23
Date: Mon, 30 Nov 2026 13:56:10 +0100
Message-ID: <20261130125615.728947-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

clang 23 extended -Wunused-but-set-variable to file scope statics
(-Wunused-but-set-global), failing the build on five set-but-never-
read variables. Four are dead code; qemu-vmsr-helper is a real bug,
the helper never dropped privileges.

These are long standing issues, so I would say not stable candidates,
but it would be nice to have them in 11.2.

Cheers,

C.

Cédric Le Goater (5):
  qemu-vmsr-helper: Actually drop privileges
  qemu-keymap: Drop unused ctrl modifier
  tests/qtest/migration: Drop orphaned tmpfs global
  tests/unit/test-qtree: Drop unused destroy counters
  tests/unit/test-rcu-list: Drop unused n_nodes/n_updates counters

 qemu-keymap.c                             |  2 --
 tests/qtest/migration/compression-tests.c |  5 -----
 tests/unit/test-qtree.c                   |  4 ----
 tests/unit/test-rcu-list.c                | 11 -----------
 tools/i386/qemu-vmsr-helper.c             | 10 ++++++++++
 5 files changed, 10 insertions(+), 22 deletions(-)

-- 
2.56.1


