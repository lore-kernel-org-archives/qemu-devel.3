Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91492606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=BaxVkizQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc2zV-00059L-HC; Fri, 11 Dec 2026 10:57:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xc2zS-00057G-9H; Fri, 11 Dec 2026 10:56:58 -0500
Received: from [115.124.30.119] (helo=out30-119.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xc2zJ-0008IR-3O; Fri, 11 Dec 2026 10:56:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797004597; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=4vEFyfYkFdM3CgDIBO8UQci+Fl1uSALp8YRTfAaPACg=;
 b=BaxVkizQA4Ajv+R0LUhIkNjZ8Cp6Kw5jTq4kMEPYOzIqBxaCA8MsszD5lQZGQB39XXeB42w6E2KhbVPctvdyRt8c38OSXHIj837rVOhyMuEg9e9IpuzLGc3QdvcRGisa/m0O4qlES7p8Q7BH/88q7aSEs0+lvdLDgLY+GxKjYvk=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R121e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033040069076;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0XGzzAED_1797004595; 
Received: from localhost.localdomain(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XGzzAED_1797004595 cluster:ay36) by smtp.aliyun-inc.com;
 Fri, 11 Dec 2026 23:56:36 +0800
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
Subject: [PATCH v2 6/6] tests/tcg/riscv64: Check PMA fault metadata with
 VS-stage Bare
Date: Fri, 11 Dec 2026 23:56:26 +0800
Message-Id: <8b6f5f9f4d80752564c680f882d01998a018253a.1797002765.git.zhiwei_liu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.119 (deferred)
Received-SPF: pass client-ip=115.124.30.119;
 envelope-from=zhiwei_liu@linux.alibaba.com;
 helo=out30-119.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001,
 USER_IN_DEF_DKIM_WL=-7.5,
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reuse the inaccessible G-stage root from the nested PMA tests and set
VS-stage translation to Bare to exercise the direct G-stage walk.

Check that the load reports a load access fault, preserves the faulting
virtual address in mtval, and leaves mtval2 zero. Before the preceding
fix, mtval2 incorrectly contained the guest physical address shifted
right by two bits.

Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
AI-used-for: tests
---
 tests/tcg/riscv64/test-gstage-access-fault.S | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tests/tcg/riscv64/test-gstage-access-fault.S b/tests/tcg/riscv64/test-gstage-access-fault.S
index e8ebb4b684..28d425808c 100644
--- a/tests/tcg/riscv64/test-gstage-access-fault.S
+++ b/tests/tcg/riscv64/test-gstage-access-fault.S
@@ -209,6 +209,10 @@ _start:
         TRY_DATA 1, 7, 13
         TRY_FETCH 1, 14
 
+        /* Also check PMA failure during the non-recursive G-stage path. */
+        csrw vsatp, zero
+        TRY_DATA 0, 5, 15
+
         li t0, 0x8000000000000004
         csrw vsatp, t0
         li t0, (0x8000000000000000 | (G_ROOT >> 12))
-- 
2.43.0


