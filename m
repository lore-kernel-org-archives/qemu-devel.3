Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141EC606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 13:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W8iivOqS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcNZh-0004e1-Tn; Sat, 12 Dec 2026 08:55:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stirabos@redhat.com>)
 id 1xcKvi-00028i-CM
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 06:06:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stirabos@redhat.com>)
 id 1xcKvf-0001xh-6K
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 06:06:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797073575;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=1pZdoH0dY7DcgoJEPTYQ/fRwyvHeJe0VJUJt+CDT8Aw=;
 b=W8iivOqSaTksNqBptxPsmtnMcx6aJD8FRvL5CnhMANfiAs0w+94sgncASZX1830OfM6FjO
 qqUc9GKUJpwVtswxnr019zvWOU5HI31bhL/PzL5AJ5SM50jvm4uKyvC1jXu52GSgcOFefg
 tix2/yh6ON4YwREY1YVxgjV6JUj1nD0=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-278-YJW6fUNWPjqGzogyRi5R0Q-1; Sat,
 12 Dec 2026 11:04:57 +0000
X-MC-Unique: YJW6fUNWPjqGzogyRi5R0Q-1
X-Mimecast-MFC-AGG-ID: YJW6fUNWPjqGzogyRi5R0Q_1797073496
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E33F319560B2; Sat, 12 Dec 2026 11:04:55 +0000 (UTC)
Received: from stirabos-thinkpadx1carbongen12.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 68D6030002C9; Sat, 12 Dec 2026 11:04:53 +0000 (UTC)
From: Simone Tiraboschi <stirabos@redhat.com>
To: qemu-devel@nongnu.org
Cc: peterx@redhat.com, farosas@suse.de, infra.ai.cloud@bitdeer.com,
 pbonzini@redhat.com, berrange@redhat.com,
 Simone Tiraboschi <stirabos@redhat.com>
Subject: [PATCH 0/2] migration/dirtyrate: avoid populating guest RAM during
 page sampling
Date: Sat, 12 Dec 2026 12:04:47 +0100
Message-ID: <20261212110449.490000-1-stirabos@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=stirabos@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.842,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 12 Dec 2026 08:55:17 -0500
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While investigating a performance issue on KubeVirt, where the dirty rate
is sampled every 30 seconds for a Prometheus metric, we found that
calc-dirty-rate in page-sampling mode populates large amounts of guest
memory that the guest never touched.

The sampling reads 512 random 4k pages per GiB.  With THP, each of those
reads installs the huge zero page over the whole 2 MB region it lands in,
so one measurement is enough to populate a large fraction of an idle
guest.  Measured with /proc/pid/pagemap on an idle 1 GiB guest, one
calc-dirty-rate with the default 512 samples and calc-time 2:

  before: 1536 -> 165376 present 4k pages (+640 MiB)
  after :  1056 ->   1056 present 4k pages (+0)

In 2, 3 cycles statistically almost all the guest memory is mapped.
The guest then, on older kernels, pays 4k COW faults over all of that
memory later on.

Performance is a wash or better: the sampling pass gets substantially
cheaper on guests with a lot of untouched memory, and somewhat more
expensive on fully populated ones, in both cases by an amount that is
small against the calc-time. Numbers are in patch 2.

How much the guest suffers depends on the host kernel. On kernels
without commit 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault",
merged in v6.13), the first guest write into a 2 MB region that sampling
had backed with the huge zero page shatters the PMD, costing 512 extra
faults for that region plus khugepaged work to undo it.
On v6.13 and later the wp-fault installs a THP directly:
I confirmed on a v7.3 host that thp_split_pmd does not move.
So, although already mitigated in the kernel, I think that the QEMU-side
fix is still worth having: it avoids populating memory nobody asked for
regardless of kernel version, and it makes the sampling pass cheaper
on sparsely allocated guests.

Patch 1 adds a qemu_page_resident() helper wrapping mincore(2).
Patch 2 uses it in the page-sampling path to skip pages the host has not
populated, instead of reading them.

Two things I would like feedback on:

- With this change, pages that are not resident at the end of the
  measurement are counted clean.  That covers never-populated pages, but
  also pages discarded by ballooning or free page reporting, and pages
  the host has swapped out; mincore(2) cannot distinguish them.  Counting
  them clean looks right to me for a metric that estimates migration
  cost, but it does change what the metric reports on a host under memory
  pressure or with ballooning active.

- More generally, dirty-bitmap and dirty-ring modes are implicitly not
  affected because they do not read guest memory at all.
  So valid alternatives are already available. That said, I am
  happy to treat this series as hardening for people who cannot use them.

The problem was originally spotted with Luiz Capitulino, and Andrea
Arcangeli suggested checking residency rather than reading page contents.

I am aware the tree is in freeze; this is not a regression fix, so it is
aimed at the next cycle.

Simone Tiraboschi (2):
  util/osdep: add qemu_page_resident()
  migration/dirtyrate: do not populate guest RAM while sampling

 include/qemu/osdep.h  | 21 +++++++++++++++++
 meson.build           |  4 ++++
 migration/dirtyrate.c | 54 +++++++++++++++++++++++++++++++++++++++----
 util/osdep.c          | 29 +++++++++++++++++++++++
 4 files changed, 104 insertions(+), 4 deletions(-)

-- 
2.56.1


