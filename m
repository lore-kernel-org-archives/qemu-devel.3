Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2DF606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ut6WP2K9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeE11-0006aJ-UW; Thu, 17 Dec 2026 11:07:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeDxN-0005Xd-El
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:03:51 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeDxL-00083q-Ig
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:03:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797523425;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=C0Wr9W3kRvlbehPE5VUhzxZ1Pw0N7c0fkQxeQh6nKVg=;
 b=Ut6WP2K9m6DVF5FJwtoTSHgL6JcAi+Riyozup8jEDOBElOvZai4tBAsti8DaibaeLVTF0C
 i+m3PJGALDQ6yPcn/kTHC0MnZFeAoQddupglx2nV9lJyBtLzcEHXT5rOV3evVGO/icJO9z
 x5outxDgmVgTi21WniQTXN8Kvk/nAac=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-442-KkC4vXm1OdKV6BQssY91Wg-1; Thu,
 17 Dec 2026 16:03:43 +0000
X-MC-Unique: KkC4vXm1OdKV6BQssY91Wg-1
X-Mimecast-MFC-AGG-ID: KkC4vXm1OdKV6BQssY91Wg_1797523422
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EB6E41956044
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 16:03:41 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2D4071956086; Thu, 17 Dec 2026 16:03:40 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PULL 00/14] Misc next patches
Date: Thu, 17 Dec 2026 16:03:25 +0000
Message-ID: <20261217160339.2839010-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 7d4a0db378a08964c9926612835471bc32e33b29:

  Merge tag 'pull-hex-20261216' of https://github.com/qualcomm/qemu into staging (2026-12-17 13:17:06 +1100)

are available in the Git repository at:

  https://gitlab.com/berrange/qemu tags/misc-next-pull-request

for you to fetch changes up to cc53210eef56f728f95c1a56d58caa9f7ea184a8:

  monitor: remove obsolete/redundant exports (2026-12-17 16:01:55 +0000)

----------------------------------------------------------------
* Diagnose Anubis in front of asset download URLs
* Robustness fixes to functional test asset handling
* Avoid redundant pre-cache operations on tests
* Add ability to opt-in to asset download progress
* Fix default initializers in SM3 crypto cipher
* Drop redundant test conditions for SM3
* Convert from dup() to qemu_dup()
* Cleanup monitor methods

----------------------------------------------------------------

Daniel P. Berrangé (13):
  tests/functional: check if we are served an Anubis challenge
  tests/functional: don't write timestamp unless successful
  tests/functional: delete tmp file on interrupt
  tests/functional: honour make jobs in precache
  tests/functional: don't display stack trace on download fail
  tests/functional: always raise AssetError when download fails
  tests/functional: only run pre-cache once per class
  tests/functional: optionally display download progress
  crypto: set default initializer hmac/hash arrays to -1
  crypto: unconditionally report SM3 hash length
  tests/unit: drop conditionals for SM3
  tests/unit: register one test per hash/hmac algorithm
  monitor: remove obsolete/redundant exports

Filip Hejsek (1):
  treewide: use qemu_dup() instead of dup()

 crypto/hash-glib.c                     |   3 +-
 crypto/hash.c                          |   4 +-
 crypto/hmac-glib.c                     |   4 +-
 docs/devel/testing/functional.rst      |   6 +
 hw/virtio/virtio.c                     |   2 +-
 include/qemu/osdep.h                   |   2 +-
 io/channel-file.c                      |   2 +-
 migration/cpr-exec.c                   |   2 +-
 monitor/monitor-internal.h             |   2 -
 monitor/qmp.c                          |   3 +-
 qemu-nbd.c                             |   2 +-
 system/vl.c                            |   9 +-
 tests/Makefile.include                 |   2 +-
 tests/functional/qemu_test/asset.py    |  72 +++++-
 tests/functional/qemu_test/testcase.py |   8 +-
 tests/qtest/bios-tables-test.c         |   2 +-
 tests/unit/test-crypto-hash.c          | 325 +++++++++++--------------
 tests/unit/test-crypto-hmac.c          | 272 ++++++++++-----------
 tests/unit/test-util-sockets.c         |   6 +-
 tests/unit/test-vmstate.c              |   2 +-
 ui/dmabuf.c                            |   2 +-
 util/osdep.c                           |  28 +--
 22 files changed, 375 insertions(+), 385 deletions(-)

-- 
2.56.1


