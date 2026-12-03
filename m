Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C0C606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=kZHYbGNF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ96g-0006mp-15; Thu, 03 Dec 2026 10:52:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dblanzeanu@linux.microsoft.com>)
 id 1xZ96c-0006ma-NU
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:52:22 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dblanzeanu@linux.microsoft.com>) id 1xZ96a-0001GQ-SZ
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:52:22 -0500
Received: from laptop.localdomain (unknown [81.196.141.97])
 by linux.microsoft.com (Postfix) with ESMTPSA id E8F3220B7166;
 Thu,  3 Dec 2026 07:52:13 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E8F3220B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1796313136;
 bh=7BBcYAz7BmLIv2CXA7vfNi7EGT+KyRz13XjgPFHarSc=;
 h=From:To:Cc:Subject:Date:From;
 b=kZHYbGNFazEnpWFqXIxxVhTN1PpyWXQHl2J9Cs5ZNyGAU5INO7lZQWR6znyAZkeed
 rf32BJB3pxiQkJBIY6MKDciPyB6gl3/8yw3SkGMsP7CC3B5L6jmzFe9cAZPPW6k9Br
 3E7G11QGyivrfMvoxCScj3SBqVuD/KQXC3l87WpA=
From: =?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <dblanzeanu@microsoft.com>,
 Wei Liu <liuwe@microsoft.com>,
 Magnus Kulke <magnuskulke@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>,
 =?UTF-8?q?Doru=20Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Wei Liu <wei.liu@kernel.org>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH v4 0/2] Add CPU topology extension support for mshv guests
Date: Thu,  3 Dec 2026 17:52:09 +0200
Message-ID: <20261203155211.42970-1-dblanzeanu@linux.microsoft.com>
X-Mailer: git-send-email 2.48.1.vfs.0.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=13.77.154.182;
 envelope-from=dblanzeanu@linux.microsoft.com; helo=linux.microsoft.com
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch changes how MSHV constructs and registers the guest CPUID table.
It consists of three commits:

1. mshv/mshv-cpu.c: Collect all Intel topology subleaves and AMD cache subleaves
2. target/i386/mshv: Initialize the extended CPUID limit for host/max CPUs

Previous to the first commit, `collect_cpuid_entries` treated `0x0b` and `0x1f`
like ordinary leaves and collected only sub-leaf zero. But these Intel topology
leaves contain one sub-leaf per topology level.
With this patch, now it repeatedly calls `cpu_x86_cpuid` and stores every
result until ECX[15:8] becomes zero (same as kvm does).
This fix correctly reports CPU topology and cache leaves when TOPOEXT is
enabled.

The second commit changes the minimum extended CPUID xlevel to 0x8000_001E during
mshv instance initialization for host/max CPUs (the ones that have TOPOEXT
enabled).

Changes since V3:
- Slight changes in commit message to better reflect the changes in the code
- Refactor the leaf collection to use a switch statement instead of if/else

Changes since V2:
- Drop the unconditional SMT support in the mshv partition. It will be submitted
  in a later patch
- Change how xlevel is set, from generic accelerator to mshv specific.
  Now, mshv follows kvm's approach of setting xlevel to the host's visible
  extended CPUID maximum for host/max CPUs.

Changes since V1:
- Enable SMT support in the mshv partition

Doru Blânzeanu (2):
  mshv/mshv-cpu.c: Collect all Intel topology subleaves and AMD cache
    subleaves
  target/i386/mshv: Initialize the extended CPUID limit for host/max
    CPUs

 target/i386/mshv/mshv-cpu.c | 131 ++++++++++++++++++++++--------------
 1 file changed, 80 insertions(+), 51 deletions(-)

-- 
2.48.1.vfs.0.0


