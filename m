Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4BB606BA5B
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NWSoZBjp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfiew-0004bj-KM; Mon, 21 Dec 2026 14:02:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xfiel-0004ac-0g
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:02:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xfieV-0003NA-Kc
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:02:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797879750;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=H7BdZVRpkZv0yeNAgt6EivqICioHqspKlljEZe1fN8I=;
 b=NWSoZBjp+0G3RoS/M0P3QEtROdFWiBasrTvoc8AGhBnNPDlLd9yTeGFwsoKcGF6RhQVAKt
 gm8DGoYIOVvq2O7N23jntIhOgptIE3NYa0aT/0ODJPTGGvh4WQBKNVTPSs8/FJaA/G9EcF
 VyUCcoYoJfkLKOmo7vA8yycgQ7LbW9o=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-140-bSrk2aibNw6qmZ4X50y99g-1; Mon,
 21 Dec 2026 19:02:27 +0000
X-MC-Unique: bSrk2aibNw6qmZ4X50y99g-1
X-Mimecast-MFC-AGG-ID: bSrk2aibNw6qmZ4X50y99g_1797879746
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8CDEB19560A3
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 19:02:26 +0000 (UTC)
Received: from eblake.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 13477421
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 19:02:25 +0000 (UTC)
From: Eric Blake <eblake@redhat.com>
To: qemu-devel@nongnu.org
Subject: [PULL 0/5] NBD patches for 2026-12-21
Date: Mon, 21 Dec 2026 13:01:54 -0600
Message-ID: <20261221190223.3230085-7-eblake@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit efd08ac5564fe63c1ad0a0362dcd3633e6261e0b:

  Merge tag 'pull-tcg-20261221' of https://gitlab.com/rth7680/qemu into staging (2026-12-21 16:01:46 +1100)

are available in the Git repository at:

  https://gitlab.com/ebblake/qemu.git tags/pull-nbd-2026-12-21

for you to fetch changes up to 8ca8640507e7ac8772f14a002c54ea92271fc084:

  iotests/041: add test for duplicate job-complete with throttled target (2026-12-21 12:40:31 -0600)

----------------------------------------------------------------
NBD patches through 2026-12-21

- Guillaume Vincke - add x-debug-query-nbd-client QMP command
- Eric Blake - reject tls-authz without tls-creds
- Fiona Ebner - improve iotest 041

----------------------------------------------------------------
Eric Blake (1):
      nbd/server: Reject tls-authz without tls-creds

Fiona Ebner (2):
      iotests/041: add test for mirror with throttled NBD export as target
      iotests/041: add test for duplicate job-complete with throttled target

Guillaume Vincke (2):
      nbd: Add an unstable query for the client state
      iotests: Add coverage for x-debug-query-nbd-client QMP command

 qapi/block-core.json                          |  87 +++++++++++++
 include/block/nbd.h                           |   4 +
 block/nbd.c                                   |  84 +++++++-----
 blockdev-nbd.c                                |   5 +
 nbd/client-connection.c                       |  22 ++++
 tests/qemu-iotests/041                        | 179 ++++++++++++++++++++++++++
 tests/qemu-iotests/041.out                    |   4 +-
 tests/qemu-iotests/tests/nbd-client-query     |  78 +++++++++++
 tests/qemu-iotests/tests/nbd-client-query.out |  15 +++
 9 files changed, 447 insertions(+), 31 deletions(-)
 create mode 100755 tests/qemu-iotests/tests/nbd-client-query
 create mode 100644 tests/qemu-iotests/tests/nbd-client-query.out

-- 
2.56.1


