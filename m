Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D126606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZPccGoDb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc2zT-00058L-GA; Fri, 11 Dec 2026 10:56:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xc2zQ-00056m-BV; Fri, 11 Dec 2026 10:56:56 -0500
Received: from [115.124.30.110] (helo=out30-110.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xc2zJ-0008Hl-1F; Fri, 11 Dec 2026 10:56:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797004590; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=NsP6YGkRzmFgk7XcPB5+goKnmM67EtUVsk9nzu1DChA=;
 b=ZPccGoDbiP4PNhok2XpEkCPfKtGejPGYfzLrJ8xd4XCgCIaXOqb/CDBIDJbAUFXyAuju57c4fWStbibnpoNTa0xaBuxsTu95sL4EP3I3DC1XB2LvGUTQU+uJYlSfPVSCAmSElRDtzIk9nTQA0LMkawywdkXVAiUzmY597qgsqzM=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R151e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033065142238;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0XGzzAC0_1797004588; 
Received: from localhost.localdomain(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XGzzAC0_1797004588 cluster:ay36) by smtp.aliyun-inc.com;
 Fri, 11 Dec 2026 23:56:29 +0800
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
Subject: [PATCH v2 0/6] target/riscv: Fix wrong behavior when G-Stage PMP/PMA
 fails
Date: Fri, 11 Dec 2026 23:56:20 +0800
Message-Id: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.110 (deferred)
Received-SPF: pass client-ip=115.124.30.110;
 envelope-from=zhiwei_liu@linux.alibaba.com;
 helo=out30-110.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes how QEMU reports PMP and PMA access failures during
RISC-V two-stage address translation.

When a G-stage walk fails while reading a VS PTE or translating an
implicit VS PTE A/D write, preserve the physical access error so QEMU
reports the access-fault cause for the original guest operation.

For direct G-stage translation, keep the guest fault address zero for
PMP/PMA access failures and preserve the faulting GPA for ordinary
guest-page faults. The three fixes each have a regression test.

The RISC-V softmmu regression passes with GCC 14 using the lp64d ABI.

Changes since v1

- Use -march=rv64g_zicsr for the regression in patch 2 so GCC builds it
  with the lp64d ABI, as Daniel Henrique Barboza suggested.
  https://lists.gnu.org/archive/html/qemu-riscv/2026-12/msg00181.html

v1: https://lists.gnu.org/archive/html/qemu-riscv/2026-11/msg00932.html

LIU Zhiwei (6):
  target/riscv: Preserve access faults while translating VS PTE reads
  tests/tcg/riscv64: Add nested-PTE-read access-fault regression
  target/riscv: Preserve access faults during VS PTE A/D translation
  tests/tcg/riscv64: Check access faults during VS A/D updates
  target/riscv: Keep the guest fault address zero for G-stage PMA errors
  tests/tcg/riscv64: Check PMA fault metadata with VS-stage Bare

 target/riscv/tcg/cpu_helper.c                |  15 +-
 tests/tcg/riscv64/system/meson.build         |   7 +
 tests/tcg/riscv64/test-gstage-access-fault.S | 247 +++++++++++++++++++
 3 files changed, 267 insertions(+), 2 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-gstage-access-fault.S


base-commit: 71f25c75417d31c214ba2cd26b273c114fc99987
-- 
2.43.0


