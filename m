Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFD9606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dupond.be header.i=@dupond.be header.a=rsa-sha256 header.s=dkim header.b=Q83u/qNw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd6ok-0004Ji-Ni; Mon, 14 Dec 2026 09:14:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jean-louis@dupond.be>)
 id 1xd6oi-0004IR-Rc; Mon, 14 Dec 2026 09:14:16 -0500
Received: from apollo.dupie.be ([51.159.20.238])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jean-louis@dupond.be>)
 id 1xd6oh-000848-90; Mon, 14 Dec 2026 09:14:16 -0500
Received: from lt-jeanlouis (unknown
 [IPv6:2a02:a03f:faf8:2701:d5d4:b41a:3175:be85])
 by apollo.dupie.be (Postfix) with ESMTPSA id 8B0CB1520F1B;
 Mon, 14 Dec 2026 15:14:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dupond.be; s=dkim;
 t=1797257653;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Jr02G9KyRC1Z01RRJl/r9s6gwNAEgA9tn7H86fOCFD8=;
 b=Q83u/qNw7ca0rO/Wt7Sh2FD4f4wzDRt7mYNquC6xZRTvSsA3ZmHizvh4N0szXdIs8MGysX
 7QVPArYdtfLQ4tT3rb2XtyLYYXqDou1JXY78GrlPTFd358m+jVNAamyb/XmvRhKkGGQTe1
 g8jIhDqR5QgD9jzWnK7qESj0dEpEt35miIm7M33vJEa1rhz58lclu/l0q1wGNh99HxbR7Z
 a9pcvmY2CRYqhsNFCQHjvNxHuTTNi2B9CiZsY2KM0Q8mZfKU7MBs83b/+TsqfT3+6wMAN6
 ak2eT5kzvPoX9VipHf6aPKlcxOZecFz0tjyPEpaZLEZDHFxefowIUW8eoK3Iqw==
From: Jean-Louis Dupond <jean-louis@dupond.be>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, qemu-block@nongnu.org,
 Hanna Reitz <hreitz@redhat.com>, Fiona Ebner <f.ebner@proxmox.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Jean-Louis Dupond <jean-louis@dupond.be>
Subject: [PATCH v3 0/2] block: measure for commit
Date: Mon, 14 Dec 2026 15:14:00 +0100
Message-ID: <20261214141402.481825-1-jean-louis@dupond.be>
X-Mailer: git-send-email 2.56.1
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=51.159.20.238; envelope-from=jean-louis@dupond.be;
 helo=apollo.dupie.be
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In some cases we want to calculate the size an image will be after we commit A into B.
This for example on block storage, where you need to resize the target storage before you start the merge.

v3:
- Drop bdrv_open_backing_chain_until
- Fix some calculation issues for encrypted clusters
- Rename argument to '--commit-base'
- Extended the tests

Jean-Louis Dupond (2):
  block: support measure for commit
  iotests/290: add test case for qemu-img measure

 block.c                          |  5 +-
 block/crypto.c                   |  1 +
 block/qcow2.c                    | 96 ++++++++++++++++++++++++++++----
 block/raw-format.c               |  2 +-
 docs/tools/qemu-img.rst          |  8 ++-
 include/block/block-io.h         |  3 +-
 include/block/block_int-common.h |  2 +-
 qemu-img-cmds.hx                 |  4 +-
 qemu-img.c                       | 53 ++++++++++++++++--
 tests/qemu-iotests/178.out.qcow2 |  6 +-
 tests/qemu-iotests/178.out.raw   |  6 +-
 tests/qemu-iotests/290           | 66 ++++++++++++++++++++++
 tests/qemu-iotests/290.out       | 67 ++++++++++++++++++++++
 13 files changed, 289 insertions(+), 30 deletions(-)

-- 
2.56.1


