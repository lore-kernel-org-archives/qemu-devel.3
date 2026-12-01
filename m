Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C19606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GzAFTzFG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYLTn-0001Kw-5Q; Tue, 01 Dec 2026 05:53:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYLTP-0001EL-EP
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:52:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYLTN-0006Wo-LV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:52:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796122353;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=GX7bIkVaIkfgt1mApoJNQEdGFSaaCVWE+16gL70U3pc=;
 b=GzAFTzFG+4q3CVlISAKSQtwAxT/6vPePN6bevmy7KFSL38fEXDOpnFEHBhe0hnQp0CuRFU
 XIw8M3Qp5ehLRtu2KSIB6FQb2TEpIF7xStjAYfVai4G2gRecGA32PQIfihL08oRDAMPUD1
 SepStN2sqZxVjQ1VRr1NOHFcTJtaTGs=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-447-j6l4UmYiOuqXyLhfFRQ1KQ-1; Tue,
 1 Dec 2026 10:52:29 +0000
X-MC-Unique: j6l4UmYiOuqXyLhfFRQ1KQ-1
X-Mimecast-MFC-AGG-ID: j6l4UmYiOuqXyLhfFRQ1KQ_1796122348
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 483DA1944D69
 for <qemu-devel@nongnu.org>; Tue,  1 Dec 2026 10:52:28 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.48.27])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2672430002E8; Tue,  1 Dec 2026 10:52:26 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PULL 0/7] vfio queue
Date: Tue,  1 Dec 2026 11:52:17 +0100
Message-ID: <20261201105224.175168-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit fae886567b48c672977acde6b775dd7e2d2121c1:

  Merge tag 'hw-misc-20261130' of https://github.com/philmd/qemu into staging (2026-11-30 14:02:58 -0800)

are available in the Git repository at:

  https://github.com/legoater/qemu/ tags/pull-vfio-20261201

for you to fetch changes up to a1fbdb9361f11f2cce2a253f3816a6474af155d2:

  vfio-user: block migration (2026-12-01 09:36:50 +0100)

----------------------------------------------------------------
vfio queue:

* Fix clang 23 build failures
* Fix a crash in vfio/pci when the host fails to assign a BAR
* Block migration of vfio-user devices

----------------------------------------------------------------
Cédric Le Goater (6):
      qemu-vmsr-helper: Actually drop privileges
      qemu-keymap: Drop unused ctrl modifier
      tests/qtest/migration: Drop orphaned tmpfs global
      tests/unit/test-qtree: Drop unused destroy counters
      tests/unit/test-rcu-list: Drop unused n_nodes/n_updates counters
      vfio/pci: Fix crash when BAR has zero size

Oguzhan KAYNAK (1):
      vfio-user: block migration

 hw/vfio-user/pci.c                        |  9 +++++++++
 hw/vfio/pci.c                             |  4 +++-
 qemu-keymap.c                             |  2 --
 tests/qtest/migration/compression-tests.c |  5 -----
 tests/unit/test-qtree.c                   |  4 ----
 tests/unit/test-rcu-list.c                | 11 -----------
 tools/i386/qemu-vmsr-helper.c             | 10 ++++++++++
 7 files changed, 22 insertions(+), 23 deletions(-)


