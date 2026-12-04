Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B9C606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=RNSq95v/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZK5D-0000ss-4z; Thu, 03 Dec 2026 22:35:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhumingjie.123@picoheart.com>)
 id 1xZK5A-0000s7-Tk
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 22:35:37 -0500
Received: from va-2-28.ptr.blmpb.com ([209.127.231.28])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhumingjie.123@picoheart.com>)
 id 1xZK58-00053R-Tj
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 22:35:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796355320; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=y++ChToHzWDspw4YCz3kVQrU9i8/8WNg3rpFUyDph3k=;
 b=RNSq95v/GQg5j174Kgi7BNAOVkp12KSANtX01egz1H2ke2UAdzmr+4SFGxDnz+YUdOBTMU
 3MaEwhUV9WO9v1171u1TH2TZlL9r6Yh/+PdEwy3t1WX4Ez4YNSSxSFvN+s7BCnonwK+RHe
 VTG1AVToU46kqT1EZJaw2tPKpFrW8vkdkV4Qx3slkr9Ba+MZ4kGRdq3MRgMUmLRMiPGsZj
 4B7YeUY9eo1psmTx1ceZ9TJ2D7uP1RsxWfqJhLRMQB6t44ejm1NgNuYFmqpiTdEh3U/sty
 EAlxAOnpuwhgxTabs7tg/4/ZFFwFYzk2hmCThJycSmYhqYEtN2mRKmYfnJ893A==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b1234f6+1759a0+nongnu.org+zhumingjie.123@picoheart.com>
X-Original-From: Mingjie Zhu <zhumingjie.123@picoheart.com>
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH v2] target/riscv: Keep delegated STIP visible in sip under Sstc
Date: Fri,  4 Dec 2026 11:35:15 +0800
X-Mailer: git-send-email 2.54.0
Received: from L67K0VQC6L ([210.22.96.226]) by smtp.feishu.cn with ESMTPS;
 Fri, 04 Dec 2026 11:35:17 +0800
References: <20261125035601.51127-1-zhumingjie.123@picoheart.com>
To: <qemu-devel@nongnu.org>
Cc: <qemu-riscv@nongnu.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
 "Alistair Francis" <alistair.francis@wdc.com>, 
 "Weiwei Li" <liwei1518@gmail.com>, 
 "Daniel Henrique Barboza" <daniel.barboza@oss.qualcomm.com>, 
 "LIU Zhiwei" <zhiwei_liu@linux.alibaba.com>, 
 "Chao Liu" <chao.liu@processmission.com>, 
 "Yang Shen" <shenyang.young@picoheart.com>, 
 "Ziang Wang" <wangziang.ok@picoheart.com>, 
 "Mingjie Zhu" <zhumingjie.123@picoheart.com>
From: "Mingjie Zhu" <zhumingjie.123@picoheart.com>
Message-Id: <20261204033515.60286-1-zhumingjie.123@picoheart.com>
In-Reply-To: <20261125035601.51127-1-zhumingjie.123@picoheart.com>
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=209.127.231.28;
 envelope-from=zhumingjie.123@picoheart.com; helo=va-2-28.ptr.blmpb.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yang Shen <shenyang.young@picoheart.com>

With Sstc enabled and STIP delegated to S-mode, an M-mode read of
sip can incorrectly report STIP as zero even though the interrupt
is pending in mip. With menvcfg.STCE=1, stimecmp=0 and
mideleg[5]=1, the unpatched build returns mip=0xa0 but sip=0x0.
Delegated STIP should be visible in sip (privileged specification
Section 3.1.9), and with Sstc it reflects the stimecmp timer
signal (Section 12.1.3), so sip should also report bit 5.

rmw_mvip64() is shared by sip and mvip accesses. Its alias_mask
controls which bits are taken from mip when assembling the value
for the current CSR view. The STIP exception is appropriate for
mvip/mviph, but the env->priv == PRV_M condition also applies it
to an M-mode read of sip. The timer remains pending in mip; only
the value assembled for sip is wrong. Check csrno instead and
apply this exception only to CSR_MVIP and CSR_MVIPH.

Signed-off-by: Yang Shen <shenyang.young@picoheart.com>
Signed-off-by: Ziang Wang <wangziang.ok@picoheart.com>
Signed-off-by: Mingjie Zhu <zhumingjie.123@picoheart.com>
---
Changes in v2:
- Rebase onto Alistair Francis' riscv-to-apply.next branch. The
  rmw_mip64() VSTIP/hvip change from v1 is already covered by the
  queued changes there, so this version only keeps the rmw_mvip64()
  fix that keeps a delegated STIP visible in the sip view.

 target/riscv/tcg/csr.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index b4288b5576..cb514c8f47 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -4232,9 +4232,12 @@ static RISCVException rmw_mvip64(CPURISCVState *env, int csrno,
 
     /*
      * If sstc is present, mvip.STIP is not an alias of mip.STIP so clear
-     * that our in mip returned value.
+     * that our in mip returned value. This only applies to accesses to
+     * mvip itself (an M-mode-only CSR, so no privilege check is needed);
+     * for the sip view an interrupt delegated via mideleg must keep the
+     * (read-only, stimecmp-driven) mip.STIP state visible to S-mode.
      */
-    if (cpu->cfg.ext_sstc && (env->priv == PRV_M) &&
+    if (cpu->cfg.ext_sstc && (csrno == CSR_MVIP || csrno == CSR_MVIPH) &&
         get_field(env->menvcfg, MENVCFG_STCE)) {
         alias_mask &= ~MIP_STIP;
     }
-- 
2.34.1

