Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1661606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=iuYimgGB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYTBN-0005Ob-V4; Tue, 01 Dec 2026 14:06:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <30628cc83f1908a501096d72ffd2f8fab29fc56b@kylie.crudebyte.com>)
 id 1xYTBH-0005Li-2m; Tue, 01 Dec 2026 14:06:24 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <30628cc83f1908a501096d72ffd2f8fab29fc56b@kylie.crudebyte.com>)
 id 1xYTBF-0006A1-7R; Tue, 01 Dec 2026 14:06:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Message-Id:Cc:To:Subject:Date:From:Content-Type:
 Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Content-ID:
 Content-Description; bh=nlUwrmngogdHlbvP2Nlfe9ReGsCp5UC06hEa32QS6ZQ=; b=iuYim
 gGB5+0su+zrp1vwjPkegnFUMgHpKCUCHtiyGh5DgzoDo9Pdw1sFlS4LmGd1iih3BzZPayG5pyLaTL
 5h0KK8hGGYGgIhu68cnli4XD9QNquG40Mzbb9ouF/256dPfilGCNLTARQhwjsZ5i6J6e7oIN0e3Gx
 RC8s9rSq//U8m1K1zR+7XAsc1yZTJlSoAfA8r4UmrFPusvenGsas5d4vbQ9TDrq/ehS+ab4ZT7OGp
 IslhldHhlNs1N+lKVrd+rZjNO9D2yCC0yNgf/DoX2yvRRQBPW6pbMYLmajXwLqvx6vTe4JxIqGFlR
 AX7Ucmy9UmdwFPAb3KxYBgU+y1Xmcs9mMX8tT+MnwzVZwXj98obD1wwtrlbrGa2/sqG1BGS5lQz02
 tjqc7kjhCCd3i22pk7umDgIMJdE6nfcpP1lYr8u9O26e2aWz0HvwctBySMkJmytiO2OiVZmipN7GQ
 Gk8cQTvJ36+e+Y96KMA7WKJ7FOnolJLiyWGJskr9T9anc38MHfxmKwUwN/9z0RDqP+AHkxaeMQisL
 R6hMiVfx9YP3QK+fX5x6Io2bl24ae6/jPFC0lhq3yiUsgk67DbSJrzWvK3/kpKJH/QELBtNOpJYS4
 x5qbxIB2gcxYH+dAuqHaw9dTynMyssHFPtK4KnbXNUdfdVY8nE8Ko8bz8gqoCQ=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Tue, 1 Dec 2026 19:51:04 +0100
Subject: [PATCH 0/7] 9pfs: fix TOCTUA on concurrent FID-type assignments
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Greg Kurz <groug@kaod.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Message-Id: <E1xYTB9-00000000oV7-1jBw@kylie.crudebyte.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=30628cc83f1908a501096d72ffd2f8fab29fc56b@kylie.crudebyte.com;
 helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

This series fixes the following issue:
https://gitlab.com/qemu-project/qemu/-/issues/4664
(see patch 1 for a more compact issue description)

The actual fix is only one patch:

  - Patch 1: fix TOCTUA issue by introducing an intermediate, early
    P9_FID_PENDING state

The rest of the patches are test case changes required for covering the
fixed issue:

  - Patch 2: splits the test virtio device's qvirtqueue_kick() into
    two functions (qvirtqueue_enqueue() and qvirtqueue_notify()).

  - Patch 3: adds new test virtio device function qvirtqueue_wait_next_used()
    which allows to wait for the next element made available the device,
    independent of order of appearance.

  - Patch 4: allows 9p test client to schedule several 9p requests
    simultaniously.

  - Patch 5: moves strct P9Hdr from .c to .h file.

  - Patch 6: allows 9p test client to retrieve the next 9p server response,
    independent of order of arrival.

  - Patch 7: finally provides the 9p test case guarding the issue fixed by
    patch 1.

Note: originally I started implementing the test as (non-deterministic)
race-test, but then realized, due to the way the fix applies behaviour, the
test actually degrades to a perfect deterministic 9p protocol check.

Christian Schoenebeck (7):
  hw/9pfs: make FID type assignment atomic across yields
  libqos/virtio: split qvirtqueue_kick into enqueue and notify
  libqos/virtio: add qvirtqueue_wait_next_used()
  tests/9p-client: add ability to schedule requests without notifying
  tests/9p-client: move struct P9Hdr into the client header file
  tests/9p-client: add v9fs_resp_pop_next_hdr()
  tests/9p: add FID type atomicity test cases

 hw/9pfs/9p.c                          | 55 ++++++++++++++++-
 hw/9pfs/9p.h                          | 21 +++++++
 tests/qtest/libqos/virtio-9p-client.c | 89 +++++++++++++++++++++++----
 tests/qtest/libqos/virtio-9p-client.h | 18 ++++++
 tests/qtest/libqos/virtio.c           | 73 +++++++++++++++++++---
 tests/qtest/libqos/virtio.h           |  6 ++
 tests/qtest/virtio-9p-test.c          | 71 +++++++++++++++++++++
 7 files changed, 311 insertions(+), 22 deletions(-)

-- 
2.47.3


