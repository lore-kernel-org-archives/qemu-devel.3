Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E4F606A338
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=BXiZXmUQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe9XF-0005s4-Ek; Thu, 17 Dec 2026 06:20:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <bf932622d81a129280b554dd989d0a67f7b53df9@kylie.crudebyte.com>)
 id 1xe9X3-0005n2-83
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:20:22 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <bf932622d81a129280b554dd989d0a67f7b53df9@kylie.crudebyte.com>)
 id 1xe9Wy-0008Q6-Gn
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:20:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:Message-ID:Content-Type:
 Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Content-ID:
 Content-Description; bh=W2U/Am2b23h8pgMJm1NPAd1w7Ss45DfdnCSIyPRdOIs=; b=BXiZX
 mUQqo+MohBQf57TvoT2hTah1aLUrdHjls50JTaTCdxiWiuBH43/MJPWJit04A0vD4f/UUFxere96o
 2oJ+7W0bhBFC92VXdWOFFWeIUf8LJZ681eO3hevWYHpveXpFyTxGJxP5gu9W1fBxLIHVuuiof8VBM
 oi/Jh4DxByeuNvTiuzFe05wkrAu/S9C065kXGKm8FlugFjSBGG9pMx466zqmhBaeWQY6+k3PMKuWB
 zSdiSVuFLU5kycSsHWm6bp/mURVu+htv4tuwuS20Lc2GqyVVdI8B4mY+UBBxXtAe+IsCqypQmC6n/
 GcnOEtKCNgaYmK3/U24Aw1uPcM+2Vxo6uk1hnIlWUkf5VkMNqie7pZF8wjZpG9zMRPsbTnRuI91+i
 K/Z+7Z91RMzPOg3RSLFqN1to9zOwDWoagu9tnoyYFJjl97W+BYpxSO7L4ewKSdBlUIkvpyoU+LYLP
 7DTJV0/XdW+rdZ8jf7UAh3NfJNU3pHDSaCx0RypKOZhi9sGvpkpC3MagkJQsJlDro4HO6wahlDRUA
 cljXkP0SeSzEWlOPRMlTL5zLu845Y6QUEF4Cks53HWvurhZHTgS/aRplVzWusgcxL/fLJL0niyBzR
 CATVQ+rSJ1S1mN2lXnNBmGvGkBXayd3jsaq3M7Mb468CTZfWnAN8BNkYu0w3FQ=;
Message-ID: <cover.1797505880.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Thu, 17 Dec 2026 12:11:20 +0100
Subject: [PULL 0/8] 9p queue 2026-12-17
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
    Peter Maydell <peter.maydell@linaro.org>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=bf932622d81a129280b554dd989d0a67f7b53df9@kylie.crudebyte.com;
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

The following changes since commit 7d4a0db378a08964c9926612835471bc32e33b29:

  Merge tag 'pull-hex-20261216' of https://github.com/qualcomm/qemu into staging (2026-12-17 13:17:06 +1100)

are available in the Git repository at:

  https://github.com/cschoenebeck/qemu.git tags/pull-9p-20261217

for you to fetch changes up to bf932622d81a129280b554dd989d0a67f7b53df9:

  hw/9pfs: reduce contention in v9fs_co_open2() (2026-12-17 11:26:10 +0100)

----------------------------------------------------------------
9pfs changes:

- Hardening against export root escape attempts (as follow-up on
  CVE-2026-93834, already fixed by fe9e30899ff).

- Optimize CVE-2026-93834 fix fe9e30899ff (by reducing contention).

- Tests: Add new 9p test suite test-9p-internals.c, which tests specific
  9p server-internal functions by calling them directly.

----------------------------------------------------------------
Christian Schoenebeck (8):
      hw/9pfs: local_open_nofollow(): abort on illegal FID path components
      hw/9pfs: move struct LocalData into 9p-local.h
      meson: move 9pfs-util selection to toplevel meson file
      tests/unit: add forktest.h, a forked-child run-and-verify helper
      tests/unit: add test-9p-internals.c
      hw/9pfs: local: abort on corrupt V9fsPath objects
      tests/9p-internals: test 9p's local_path_sanity_check() function
      hw/9pfs: reduce contention in v9fs_co_open2()

 MAINTAINERS                    |   2 +
 hw/9pfs/9p-local.c             | 117 +++++++++++++++++-
 hw/9pfs/9p-local.h             |   5 +
 hw/9pfs/9p.h                   |   8 ++
 hw/9pfs/cofile.c               |  13 +-
 hw/9pfs/meson.build            |   8 +-
 meson.build                    |  10 ++
 tests/unit/forktest.h          | 132 ++++++++++++++++++++
 tests/unit/meson.build         |  22 ++++
 tests/unit/test-9p-internals.c | 270 +++++++++++++++++++++++++++++++++++++++++
 10 files changed, 570 insertions(+), 17 deletions(-)
 create mode 100644 tests/unit/forktest.h
 create mode 100644 tests/unit/test-9p-internals.c

