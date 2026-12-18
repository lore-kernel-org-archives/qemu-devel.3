Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1333606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mev7Ha/0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeglo-0005vy-2M; Fri, 18 Dec 2026 17:49:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegks-0005Ik-IK
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:48:50 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xegkp-0003Ym-Co
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:48:50 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 986A74345B;
 Fri, 18 Dec 2026 22:48:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 170071F000DA;
 Fri, 18 Dec 2026 22:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797634116;
 bh=q8LHsXOafAbA6zoiQIDfAXCaYjaJ3PyfVVrJR1zkKbk=;
 h=From:To:Cc:Subject:Date;
 b=Mev7Ha/0ROLsKlX3gUiMPZgTtUpdpog8oajTspwc4Bjqo7BTgjtDUU10rblttnmFW
 R+dfkcpBHBOkifoJWcP483niNem59vejG3VjN8MOByXp0FldHQuyd6rzhA7MU5V+sS
 l8nBk9S6sGvGdTYXpsFwz5QJOhOoAgerE7WKeeREwvTy8bT5vXJn65gNqtFY3mzdvL
 dTzAhIcRumw8QrKpHDtntCSgjMl/zOzPi2umyS1R/7LUk2FVIzg5Qtalp9jb+bYtjE
 8HHODxu7PApMzJwNL43mrzyNPU811EuagnSbqBTp+dqFQ0mE96rGY3cu8b6x1NdIBl
 BQ6YtTkq3v8Ew==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>
Subject: [PULL 00/19] linux-user updates
Date: Fri, 18 Dec 2026 23:48:13 +0100
Message-ID: <20261218224833.3097-1-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

The following changes since commit 88504569ca0b866453260fbc01f7990bbbf40b47:

  Update version for v11.2.0 release (2026-12-16 19:23:46 +1100)

are available in the Git repository at:

  https://github.com/hdeller/qemu-hppa.git tags/linux-user-next-pull-request

for you to fetch changes up to 34cedae2bf8f2b498ae454c7c6587a291676ac71:

  linux-user: align target_time64_t like a pair of longs (2026-12-18 16:09:32 +0100)

----------------------------------------------------------------
linux-user updates

Many patches for linux-user, add MAP_SHARED_VALIDATE, hppa stack- and vdso
clock fixes, new QEMU_MMAP_TOP option and modify_ldt ABI fixes on x86-64.
Additional parameter checking in setsockopt(), a target_time64_t alignment fix
and some more syscall locking fixes.

----------------------------------------------------------------

Alex Rønne Petersen (2):
  linux-user/mmap: reject writable MAP_SHARED_VALIDATE fragments
  linux-user/mmap: fix MAP_SHARED_VALIDATE for guest page size != host
    page size

Artemii Mashanov (2):
  linux-user: honor dirfd for synthetic proc opens
  linux-user/x86_64: fix modify_ldt ABI and lm handling

Matt Turner (3):
  linux-user/hppa: export the vdso's clock functions
  linux-user/hppa: lay out the initial stack as the kernel does
  linux-user: add QEMU_MMAP_TOP for a kernel-like top-down layout

TAKANO Mitsuhiro (12):
  linux-user: return the timeout from getsockopt(SO_RCVTIMEO,
    SO_SNDTIMEO)
  linux-user: lock the whole filter in setsockopt(SO_ATTACH_FILTER)
  linux-user: validate the filter in setsockopt(SO_ATTACH_FILTER)
  linux-user: lock msgsz bytes of the message in msgsnd
  linux-user: check the ifc_buf pointer in SIOCGIFCONF
  linux-user: reject a zero length after page rounding in mprotect
  linux-user: return EINVAL when mremap's new_size rounds to zero
  linux-user: check mremap's new_size against the host page size too
  linux-user: do not write mtype when msgrcv fails
  linux-user: add SEM_STAT_ANY, MSG_STAT_ANY and SHM_STAT_ANY
  linux-user: convert si_signo in target_to_host_siginfo()
  linux-user: align target_time64_t like a pair of longs

 accel/tcg/user-exec.c                         |  29 ++
 docs/user/main.rst                            |  11 +
 include/user/mmap.h                           |   6 +
 include/user/page-protection.h                |   8 +
 linux-user/elfload.c                          |  49 ++-
 linux-user/hppa/cpu_loop.c                    |   4 +-
 linux-user/hppa/vdso.S                        |  20 +
 linux-user/hppa/vdso.ld                       |  17 +-
 linux-user/hppa/vdso.so                       | Bin 2224 -> 2592 bytes
 linux-user/main.c                             |  20 +
 linux-user/mmap.c                             |  44 +-
 linux-user/signal.c                           |   8 +-
 linux-user/syscall.c                          | 379 +++++++++++++-----
 linux-user/x86_64/target_syscall.h            |   4 +-
 tests/tcg/i386/meson.build                    |   1 +
 tests/tcg/i386/modify-ldt.c                   |  72 ++++
 tests/tcg/multiarch/linux/linux-ifconf.c      |  65 +++
 tests/tcg/multiarch/linux/linux-msgrcv.c      |  79 ++++
 .../tcg/multiarch/linux/linux-msgsnd-range.c  |  68 ++++
 tests/tcg/multiarch/linux/linux-null-buffer.c |  17 +
 .../tcg/multiarch/linux/linux-pidfd-siginfo.c |  80 ++++
 .../multiarch/linux/linux-sockopt-filter.c    |  84 ++++
 .../tcg/multiarch/linux/linux-sysv-stat-any.c | 113 ++++++
 tests/tcg/multiarch/linux/linux-test.c        |  58 +++
 tests/tcg/multiarch/linux/proc-openat.c       |  94 +++++
 tests/tcg/multiarch/linux/proc-openat2.c      |  83 ++++
 tests/tcg/multiarch/meson.build               |   8 +
 tests/tcg/multiarch/test-mmap.c               |  18 +
 tests/tcg/x86_64/meson.build                  |   1 +
 29 files changed, 1305 insertions(+), 135 deletions(-)
 create mode 100644 tests/tcg/i386/modify-ldt.c
 create mode 100644 tests/tcg/multiarch/linux/linux-ifconf.c
 create mode 100644 tests/tcg/multiarch/linux/linux-msgrcv.c
 create mode 100644 tests/tcg/multiarch/linux/linux-msgsnd-range.c
 create mode 100644 tests/tcg/multiarch/linux/linux-pidfd-siginfo.c
 create mode 100644 tests/tcg/multiarch/linux/linux-sockopt-filter.c
 create mode 100644 tests/tcg/multiarch/linux/linux-sysv-stat-any.c
 create mode 100644 tests/tcg/multiarch/linux/proc-openat.c
 create mode 100644 tests/tcg/multiarch/linux/proc-openat2.c

-- 
2.54.0


