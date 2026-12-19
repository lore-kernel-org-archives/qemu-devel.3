Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E1B606A332
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 04:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rispop.dev header.i=@rispop.dev header.a=rsa-sha256 header.s=protonmail header.b=EBZlWAxg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xemIa-0005T8-Lf; Fri, 18 Dec 2026 23:44:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rishab@rispop.dev>)
 id 1xemIZ-0005Sn-BE; Fri, 18 Dec 2026 23:43:59 -0500
Received: from mail-244107.protonmail.ch ([109.224.244.107])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rishab@rispop.dev>)
 id 1xemIV-0001kr-Sk; Fri, 18 Dec 2026 23:43:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rispop.dev;
 s=protonmail; t=1797655423; x=1797914623;
 bh=CHW/FT10m4mAlZuTd4JHOb94O+5XPLeHkH0aFUvFMCY=;
 h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=EBZlWAxgrvEfSYxlBsF7POQ29AjtbYFHiBGLNEYQ+sTixDfO4e+XgmhYKhlFvSCtX
 CBGoMANgNyZMGYLY/CPZfjnqqQdp67gRzdGMtPzAm6aQplYMo0POZcG4DdIl0fg9Xn
 pzk+KuAKPi0VGgq7QIb906drAHQ5y+TWe0jru5shZGRLy5DQlURtfC+7IZV6bjU4Ui
 0eeRU/iQuQeBwBSX7WMM0oIe+rHFcfnmYj/U+oOp8rr69z4lEjMWtGskgIeN1AHfN2
 TgqP7dNNzEz/OgRS9LbPDV6lXKyUIK/IzDNIE7p8ZROfJsKGRIc7UZRS05uDrS3+++
 AKm8JblYOhLag==
X-Pm-Submission-Id: 4jrsNW3P7Yz1DF55
From: Rishab Pradeep <rishab@rispop.dev>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 wxchen0913@gmail.com, Rishab Pradeep <rishab@rispop.dev>
Subject: [PATCH v2 0/2] target/riscv: apply pointer masking to flh/fsh and
 Zcmp push/pop
Date: Fri, 18 Dec 2026 22:43:34 -0600
Message-ID: <20261219044336.30784-1-rishab@rispop.dev>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=109.224.244.107; envelope-from=rishab@rispop.dev;
 helo=mail-244107.protonmail.ch
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With pointer masking enabled, the ignore transformation applies to
every explicit memory access. flh/fsh and the Zcmp stack instructions
(cm.push, cm.pop, cm.popret, cm.popretz) form their addresses without
it, so a tagged pointer or tagged sp raises a load/store access fault,
whereas lw/flw/fld and ld/sd through the same pointer work. Spike,
Sail and Whisper mask flh/fsh as expected.

Patch 1 builds the flh/fsh address with get_address(), as flw/fsw and
fld/fsd already do. Neither instruction applied the mask before.

Patch 2 masks the address in place before each access in gen_pop() and
trans_cm_push(). sp is still written back with its tag, and the
cm.popret jump target is unchanged since it is an instruction fetch,
not an explicit data access.

Tested with the reproducer from the issue; both ELFs (pm_flh_fsh,
pm_zcmp_push_pop) pass with these patches and fail on master.

Changes in v2:
 - Patch 2: mask addr in place instead of using a second temporary,
   as get_address() does (Chen).
 - Patch 1: unchanged.

v1: https://lore.kernel.org/qemu-devel/20261204201732.254081-1-rishab@rispop.dev

Based on riscv-to-apply.next (3a60ec89d0), which carries the #4758 series
that adds gen_pm_adjust_addr().

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4967

Rishab Pradeep (2):
  target/riscv: apply pointer masking to flh/fsh
  target/riscv: apply pointer masking to Zcmp push/pop

 target/riscv/tcg/insn_trans/trans_rvzce.c.inc |  2 ++
 target/riscv/tcg/insn_trans/trans_rvzfh.c.inc | 14 ++------------
 2 files changed, 4 insertions(+), 12 deletions(-)

-- 
2.56.1


