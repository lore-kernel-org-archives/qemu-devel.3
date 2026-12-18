Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F8E606A681
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=rp8ZheJH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xegFk-0003SE-50; Fri, 18 Dec 2026 17:16:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xegFe-0003RZ-Aj
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:16:35 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xegFc-0007mm-Ip
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 17:16:34 -0500
Received: from DESKTOP-TUU1E5L.localdomain (p50892ec8.dip0.t-ipconnect.de
 [80.137.46.200])
 by linux.microsoft.com (Postfix) with ESMTPSA id AE82520B716F;
 Fri, 18 Dec 2026 14:16:28 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com AE82520B716F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797632189;
 bh=TrsdWwCQZMQuMUrpDqXrEwDKYYTXv38y1ngNsZ+Qacs=;
 h=From:To:Cc:Subject:Date:From;
 b=rp8ZheJHZg2rq/O5C0wZ7Mgp2qVJKdv1F8ngzjovKZNYkaJWMuo+WICuYawAzE05R
 lMQIO6RLVjC7QaTZoasnjU6BnITS1f8y6oVEMUUKpOKaiE12GIqzpOQDiFghFb1YAO
 LY3yx1e/LBh6xzcqlBIgHeupxpDyXKMZ5/b+ubnQ=
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: qemu-devel@nongnu.org
Cc: Wei Liu <wei.liu@kernel.org>,
 =?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PULL 00/12] MSHV changes for 2026-12-18
Date: Fri, 18 Dec 2026 23:16:05 +0100
Message-Id: <20261218221617.266954-1-magnuskulke@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=13.77.154.182;
 envelope-from=magnuskulke@linux.microsoft.com; helo=linux.microsoft.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_MED=-2.3,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Various features and fixes for the x86 MSHV accelerator code.

The changes have been rebased and re-tested individually.

My public certificate is available at:
https://mkulke.github.io/magnuskulke.asc

Primary key fingerprint:
5255 B617 7982 9168 7022 31CA 68D9 BB56 DD17 8417

The following changes since commit fed0d8d56bfb507efe66c757cd0b8e41dac3e61f:

  Merge tag 'misc-next-pull-request' of https://gitlab.com/berrange/qemu into staging (2026-12-18 08:36:06 +1100)

are available in the Git repository at:

  https://github.com/mkulke/qemu.git tags/mkulke-pull-20261218

for you to fetch changes up to 77a955b1fcad102c8f4d0f614186cf0ed3c745db:

  target/i386/mshv: feature-gate tsc-deadline msr (2026-12-18 22:56:05 +0100)

----------------------------------------------------------------
mshv changes for 2026-12-18

----------------------------------------------------------------
Doru Blânzeanu (2):
  accel/mshv: size XSAVE buffers from the hypervisor
  accel/mshv: enable amx tiles support for guests

Magnus Kulke (8):
  accel/mshv: stop VM on vCPU execution errors
  target/i386/mshv: deliver legacy PIC interrupts
  accel/mshv: do not coalesce vCPU kicks
  accel/mshv: mark VGA mem as dirty in mshv_log_sync
  target/i386/mshv: set hypercall MSR runtime-unsafe
  target/i386/mshv: add SynIC MSR init routine
  target/i386/mshv: use common emulator for str pio
  target/i386/mshv: feature-gate tsc-deadline msr

Philippe Mathieu-Daudé (2):
  accel/mshv: Remove duplicated cpu_thread_is_idle assignment
  accel/mshv: Return -errno when vCPU creation fails

 accel/mshv/mem.c               |  13 +
 accel/mshv/mshv-all.c          |  68 +++--
 accel/mshv/trace-events        |   2 +
 hw/i386/x86-cpu.c              |   9 +-
 include/hw/hyperv/hvgdk_mini.h |  42 ++-
 include/system/mshv.h          |   3 +
 include/system/mshv_int.h      |   5 +
 meson.build                    |   1 +
 target/i386/cpu.c              |   4 +
 target/i386/mshv/mshv-cpu.c    | 533 +++++++++++++++++----------------
 target/i386/mshv/msr.c         |   4 +
 target/i386/mshv/synic.c       |  14 +
 target/i386/mshv/trace-events  |   7 +
 target/i386/mshv/trace.h       |   2 +
 14 files changed, 415 insertions(+), 292 deletions(-)
 create mode 100644 target/i386/mshv/trace-events
 create mode 100644 target/i386/mshv/trace.h

-- 
2.34.1


