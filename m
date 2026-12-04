Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E30606A32F
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZXmM2bqK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZSzj-0004Yw-6u; Fri, 04 Dec 2026 08:06:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZSyY-0003Uy-Bn
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:05:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZSyT-0003A2-RF
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:05:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796389517;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=vVIBzp0uJzfvJsEV632c0dm9L+fYLDpuc3WkRTxrdgc=;
 b=ZXmM2bqKZsQW4DQAWe6UMCE1URnoP9bzN4Q8k4/NOoN4fT2d5J7Jd0U7kNezMI3897os6I
 YUj5+hm8hbNev/lFQ9qyvyy1CoxA/fPxQepIgQ6lni309MS8sDH6zHyAS/QBUOmw6SaPeJ
 LBiXilfzqi5gkOmtU60qC1puI/EUDMY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-581-isatmMAuN7KTR5e8_GTFcw-1; Fri,
 4 Dec 2026 13:05:13 +0000
X-MC-Unique: isatmMAuN7KTR5e8_GTFcw-1
X-Mimecast-MFC-AGG-ID: isatmMAuN7KTR5e8_GTFcw_1796389512
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 73A0818BC4B6
 for <qemu-devel@nongnu.org>; Fri,  4 Dec 2026 13:05:12 +0000 (UTC)
Received: from berrange.csb (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B777C1954235; Fri,  4 Dec 2026 13:05:11 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PULL for-11.2 0/4] Misc fixes patches
Date: Fri,  4 Dec 2026 13:05:06 +0000
Message-ID: <20261204130510.855744-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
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
X-Spam-Status: No, score=-21.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit f210851c088e477e9b79fa906b60c4f15a8bb011:

  Update version for v11.2.0-rc3 release (2026-12-03 07:27:42 -0800)

are available in the Git repository at:

  https://gitlab.com/berrange/qemu tags/misc-fixes-pull-request

for you to fetch changes up to 696f0d77439cc2a5f5cd04818ff0b0ffc7123418:

  hw/virtio: don't mark virtio-crypto as secure (2026-12-04 12:46:05 +0000)

----------------------------------------------------------------
* fix denial of service where TLS client can cause QEMU to
  get stuck in a busy wait blocked on I/O. CVE-2026-141376
* fix denial of service where websocket client can cause
  QEMU to get stuck in a busy wait on EOF. CVE-2026-141286
* fix broken sunxi kernel URL for some arm functional tests
* don't mark virtio-crypto devices as secure

----------------------------------------------------------------

Daniel P. Berrangé (4):
  io: fix busy-wait when uncorking
  io: fix EOF check in websocket decoding code
  tests/functional: update to newer sunxi kernels again
  hw/virtio: don't mark virtio-crypto as secure

 hw/virtio/virtio-crypto-pci.c           |  2 +-
 hw/virtio/virtio-crypto.c               |  1 -
 io/channel-tls.c                        |  6 +--
 io/channel-websock.c                    | 50 ++++++++++++++++++++++---
 tests/functional/arm/test_bpim2u.py     | 26 +++++++------
 tests/functional/arm/test_cubieboard.py | 16 ++++----
 tests/functional/arm/test_orangepi.py   | 20 +++++-----
 tests/functional/arm/test_replay.py     | 12 +++---
 8 files changed, 88 insertions(+), 45 deletions(-)

-- 
2.56.1


