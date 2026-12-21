Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A7B606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Rq466BoZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfZcV-0003u6-L0; Mon, 21 Dec 2026 04:23:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2141602904@qq.com>) id 1xfZcT-0003td-4z
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:23:49 -0500
Received: from out162-62-57-210.mail.qq.com ([162.62.57.210])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2141602904@qq.com>) id 1xfZcL-00029r-Mv
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:23:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797845010; bh=O7GISAcFZe8VpVi/9hhT5+KBtjxr6LagHEqXFpUyDQc=;
 h=From:To:Cc:Subject:Date;
 b=Rq466BoZweUtcTpZ69aqYispWpRPP2mhR87LvonFXWN7yR77nkCd40GODxvzvjPwE
 WMwd1weU9tPhOn7g/3zr5GE3Mjhyc71Qa/VeYk1NiLKiv7GnZ+mXp28wnWkIbEUkOQ
 E2njUcCAZrinI5Vg5INjDnqjSg+gKXcBMVUezD5A=
Received: from localhost.localdomain ([111.15.93.168])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 5DA270ED; Mon, 21 Dec 2026 17:23:26 +0800
X-QQ-mid: xmsmtpt1797845006tsizfivk5
Message-ID: <tencent_AFB17AE750CE2B77EDA3FB3AC88D324CDC06@qq.com>
X-QQ-XMAILINFO: NlxVGCthfHmZesteM4UyVnJZbdg2FodMZBPIOQh7txVqYsr+RTfej6uP3S5tal
 qbJJCEg3oBFhXutfoVjISFcA0IzQh7yPwQ87k1obcWq7jnH6uFrh8yrim9QFiMjuuldCAao0BmCT
 mFMLm67CpTvjhufPrpt9CjYbdtLgn101m7YlLvBASvmAvRvmRHsniOrjSQbr3+NSW2Xhmgldladw
 qnH9qna7OHYVOCCUr1pRC7cszr5fqgoy8BbnreWDS+NRLGmjZfk5MxZEtVwS4zLDeDABqCrUgzTd
 ncqath0z1OKGbomAL9AniiIOCVkgPHJ1Yj2SJJ7mislIfX8RHaZOP+fUFTGuL03QMoAMjxzm9YEI
 7JqJ/QznaYJnOhiQerOLlUdu5RbH5u2U3hcNMaEYQ8naGTrShU139OH+TYpJT50pLS4hV99l7rgJ
 HXwAZ3Of+Kp4sL1FvzDYcXGgqtX00Q07YjBvoEy77161N9xYKVjJAuOJakEeC4h+Bw3WGwBioILK
 vTF/EYnROr3WOs80qGV5KaHlg5eynpjxrbqVyCFIRxGrmEU5UVGAK17NpMh8Zubrsiyh1sMScG8S
 PaiAKgpxuBVbNoWk6MR7SwAmKmMEB0CQeR59m8Gwfjvhab+SS1LECRLm5Yl0Kh3Ae7cHzkBWIxW1
 8JBK8SSAQCa+CEOmQ7n8HhRdy39zLdPJDgkN2EHxWREo/I5y+LgUS9icDEHMk0tbmaeGadic6lTo
 GQQhJSjqvGEbF0WAkfN9n4VF5cO0BvXcWPncVFNbo3/zO//dxoLOAPSBm6rNfSfCRCPQxettfcPF
 DPqBKoCr9W2dfeNrkuZK6aR9QDQXh/4lXLZIv4En9RgSeuzQqwHrqc2+l6Cn4ubyS4RAqrC1NR6J
 peik7cpLWCprh3moYhV9KXyW9elcw2Ja1/U8IcpuVRTGxctJSrVmA3iD5IwoS+eVKTmE1V9a6Ie1
 LiMArm6bvHznB+VRuEEhCg8debfJVYZhTZGHDQ3sxKhGGy6Sa3zg2MWOcyoEzznGhk6PCu8mVJDq
 YtfjW7hspB/x9Wf3YBjt3cij7Atjo=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: chenjiuliang <2141602904@qq.com>
To: qemu-devel@nongnu.org
Cc: alex.bennee@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 erdnaxe@crans.org
Subject: [PATCH] contrib/plugins/cflow: Fix missing branches from address zero
Date: Mon, 21 Dec 2026 17:23:24 +0800
X-OQ-MSGID: <20261221092324.93343-1-2141602904@qq.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.210; envelope-from=2141602904@qq.com;
 helo=out162-62-57-210.mail.qq.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We noticed that cflow misses branches from address zero.

Testing showed that cflow treats a previous PC of zero as a sign
that no instruction has executed yet. However, zero is a valid PC.

We can distinguish the initial state from a branch at address zero
by checking both the previous PC and the address immediately after
the previous translation block.

Fixes: f63c987b0563 ("contrib/plugins: control flow plugin")
AI-used-for: code
Signed-off-by: chenjiuliang <2141602904@qq.com>
---
 contrib/plugins/cflow.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/contrib/plugins/cflow.c b/contrib/plugins/cflow.c
index 319a7a7fc0..745fb67bf3 100644
--- a/contrib/plugins/cflow.c
+++ b/contrib/plugins/cflow.c
@@ -240,8 +240,15 @@ static void vcpu_tb_branched_exec(unsigned int cpu_index, void *udata)
     uint64_t npc = qemu_plugin_u64_get(pc_after_block, cpu_index);
     uint64_t pc = qemu_plugin_u64_get(tb_pc, cpu_index);
 
-    /* return early for address 0 */
-    if (!lpc) {
+    /*
+     * Address 0 is a valid PC, so only skip the edge when no previous
+     * block has been recorded for this vCPU yet. Both values are zero
+     * before the first block executes. A wrap-around sequential
+     * successor at the top of the address space could also make
+     * pc_after_block zero, but skipping then would additionally require
+     * last_pc to be zero; no reachable case has been exercised here.
+     */
+    if (!lpc && !npc) {
         return;
     }
 
-- 
2.54.0 (Apple Git-157)


