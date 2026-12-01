Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03F3606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QCzPnOUs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOhD-0001Le-GL; Tue, 01 Dec 2026 09:19:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xYOgo-000119-2q
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:18:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xYOgm-0002fO-Ig
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:18:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796134716;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=vqFIrYHsNwa/JoR67p8MLJGUfYeP7+pVZHbjjQy35o4=;
 b=QCzPnOUsSB8pjlOzoPIt27kjMe4aL1I6/EpxcKoSglufXVC3tYzDkcwiIOc9vxmeKsJbgR
 PbLfdQeQ9dljeRBx16Hts6b6Wf6UuecSnhbB1L/Z3A1k1fA2l5pBA6XOwOtfO9Y4kwTso4
 hC65pQ0VMxlCohoDpirHKfWg+CWbqfo=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-404-hRqz7oUTOjeAPQkjAAmr5g-1; Tue,
 1 Dec 2026 14:18:31 +0000
X-MC-Unique: hRqz7oUTOjeAPQkjAAmr5g-1
X-Mimecast-MFC-AGG-ID: hRqz7oUTOjeAPQkjAAmr5g_1796134710
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0BB7A180AD53; Tue,  1 Dec 2026 14:18:30 +0000 (UTC)
Received: from merkur.fritz.box (unknown [10.44.32.40])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 96E5B18011F1; Tue,  1 Dec 2026 14:18:28 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: qemu-block@nongnu.org
Cc: kwolf@redhat.com,
	richard.henderson@linaro.org,
	qemu-devel@nongnu.org
Subject: [PULL 0/6] Block layer patches
Date: Tue,  1 Dec 2026 15:18:20 +0100
Message-ID: <20261201141826.295840-1-kwolf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

  https://repo.or.cz/qemu/kevin.git tags/for-upstream

for you to fetch changes up to c06e442945b8c70b2369d1442fe2f4dc84b20a78:

  tests/qemu-iotests: cover the dmg LZFSE truncated-decode fix (2026-12-01 15:03:28 +0100)

----------------------------------------------------------------
Block layer patches

- Fix performance regression for non-serialising requests
- qcow2, vhdx, dmg: Image validation fixes

----------------------------------------------------------------
Julio Faracco (2):
      block/dmg-lzfse: reject truncated LZFSE decodes
      tests/qemu-iotests: cover the dmg LZFSE truncated-decode fix

Kevin Wolf (1):
      block: Restore fast path for non-serialising requests

Peter Maydell (3):
      block/qcow2: Detect corrupt images where first refcount block is empty
      tests/qemu-iotest: Add test for qcow2 image with empty reftable
      block/vhdx-log: Fix loop index type in vhdx_log_flush_desc()

 block/dmg-lzfse.c                            |  15 ++-
 block/io.c                                   |   4 +
 block/qcow2-refcount.c                       |  15 +++
 block/vhdx-log.c                             |   3 +-
 tests/qemu-iotests/315                       |  59 +++++++++++
 tests/qemu-iotests/315.out                   |   9 ++
 tests/qemu-iotests/tests/dmg-lzfse-short     | 141 +++++++++++++++++++++++++++
 tests/qemu-iotests/tests/dmg-lzfse-short.out |   2 +
 8 files changed, 241 insertions(+), 7 deletions(-)
 create mode 100755 tests/qemu-iotests/315
 create mode 100644 tests/qemu-iotests/315.out
 create mode 100755 tests/qemu-iotests/tests/dmg-lzfse-short
 create mode 100644 tests/qemu-iotests/tests/dmg-lzfse-short.out


