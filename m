Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D6E606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V4ba8xGJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeBSQ-0002Hl-7j; Thu, 17 Dec 2026 08:23:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xeBSO-0002HW-Ln
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:23:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xeBSM-0002tq-HL
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:23:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797513816;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=GLoOB+EQs+hL9R0JIJznpc0FSd6W8Y+sYR7q7kmiYQA=;
 b=V4ba8xGJlaT/aHlyQAfoPfpAY8RAsXfelEgzoiq9K3NObBooRN5YsaL/cPHlZrungxa1b2
 jbhC625WYWxLQDqZQA7rEEcrRN4ZKK4TZaDYz9DJ3jOBGsIrdh17E75P48P2b7HRgvDTWx
 JsdUwCrUhJ5TEaSECSQ6Gs1UMFzIdtY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-633-c4NApy1mOgC39Ms9Ks63tQ-1; Thu,
 17 Dec 2026 13:23:32 +0000
X-MC-Unique: c4NApy1mOgC39Ms9Ks63tQ-1
X-Mimecast-MFC-AGG-ID: c4NApy1mOgC39Ms9Ks63tQ_1797513811
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B9C711800495; Thu, 17 Dec 2026 13:23:30 +0000 (UTC)
Received: from eashurov-thinkpadx1carbongen12.raanaii.csb (unknown
 [10.44.32.27])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5E545180047A; Thu, 17 Dec 2026 13:23:25 +0000 (UTC)
From: Elizabeth Ashurov <eashurov@redhat.com>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com, kkostiuk@redhat.com, yvugenfi@redhat.com,
 marcandre.lureau@redhat.com, berrange@redhat.com, jsnow@redhat.com,
 peter.maydell@linaro.org, mchehab+huawei@kernel.org,
 pierrick.bouvier@oss.qualcomm.com, crosa@redhat.com,
 Elizabeth Ashurov <eashurov@redhat.com>
Subject: [PATCH 0/4] Remove shell dependencies from QEMU build helpers
Date: Thu, 17 Dec 2026 15:23:09 +0200
Message-ID: <20261217132313.3978365-1-eashurov@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eashurov@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series removes shell dependencies from several QEMU build
steps as part of the effort to support native Windows QGA builds.

It converts three shell scripts to Python and makes the Meson
lookup for sh mandatory only for user-mode builds.

Unlike the previous qemu-version.sh conversion, which was reverted
in commit b72d23197b, this approach keeps the existing Meson custom
target so that incremental builds can recreate a missing version
header.

Additional changes needed for native Windows QGA builds will be
handled separately.

Elizabeth Ashurov (4):
  scripts: Convert make-config-poison to Python
  scripts: Convert hxtool to Python
  scripts: Convert qemu-version to Python
  meson: Make the sh lookup conditional on user-mode builds

 docs/devel/docs.rst           |  4 +--
 meson.build                   | 10 +++---
 scripts/hx-to-header.py       | 59 +++++++++++++++++++++++++++++++++++
 scripts/hxtool                | 57 ---------------------------------
 scripts/make-config-poison.py | 35 +++++++++++++++++++++
 scripts/make-config-poison.sh | 19 -----------
 scripts/qemu-version.py       | 39 +++++++++++++++++++++++
 scripts/qemu-version.sh       | 25 ---------------
 8 files changed, 140 insertions(+), 108 deletions(-)
 create mode 100644 scripts/hx-to-header.py
 delete mode 100755 scripts/hxtool
 create mode 100644 scripts/make-config-poison.py
 delete mode 100755 scripts/make-config-poison.sh
 create mode 100644 scripts/qemu-version.py
 delete mode 100755 scripts/qemu-version.sh

-- 
2.55.0


