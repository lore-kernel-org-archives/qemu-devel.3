Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6627F606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 05:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=YDXU6i7B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbAdO-0007xP-7U; Wed, 09 Dec 2026 00:54:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xuehaolin@uniontech.com>)
 id 1xbAdL-0007wu-Jf
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 00:54:31 -0500
Received: from smtpbgau2.qq.com ([54.206.34.216])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xuehaolin@uniontech.com>)
 id 1xbAdE-0005ns-MU
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 00:54:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
 s=onoh2408; t=1796795626;
 bh=4G8EpCYkWl1KoYDejZWMIAicmXqLHts8lZ7GaXfRa64=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=YDXU6i7BcN6AgnLGJ+1bPTCuktLRR8DahJ6DUL3FhgdlOJq5m42HX0d8/hoE5g1kd
 tDZ63W+D3pTIgeLAglvgbx1EVaYlCWYEaECIcq3aJBBP9dbgzXtxir24QbDGdg7Xib
 LQjWRICB1tFyA8AE7jrIGVYFJtg40gUT+WI2clkI=
X-QQ-mid: zesmtpgz4t1796795599tb3d0b674
X-QQ-Originating-IP: zwWvYawRuaiqLVKi0kQS9BT97QvkfSJuJ1kBvXNEF4s=
Received: from localhost.localdomain ( [123.114.60.34])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Wed, 09 Dec 2026 13:53:17 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 2925100483666231409
EX-QQ-RecipientCnt: 6
From: xuehaolin <xuehaolin@uniontech.com>
To: qemu-devel@nongnu.org
Cc: linux-cxl@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
 Junjie Cao <junjie.cao@linux.dev>, Anisa Su <anisa.su@samsung.com>,
 xuehaolin <xuehaolin@uniontech.com>
Subject: [PATCH] hw/cxl: Check size of input data to FMAPI DCD mailbox commands
Date: Wed,  9 Dec 2026 13:53:14 +0800
Message-ID: <55B22E618D41172E+20261209055314.3573170-1-xuehaolin@uniontech.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NUTz4BkILuKLFT0T2dP6sxw1kDnueWvHYR2PdbE7GwgSHo2SYh2eb6+X
 fFYkANF9C4CpYZAQ1SCg7v2KxBROFp6Yq45uq6Edk5WJoUJSZ36VoVw+HxyFdr0RVLXTiYX
 nGOg8ByGySAcBHUeskKGF15U3Klzw0GmhXTdDSmKCzIJdsWECoe6fmqlYKGllAW6wuoeJl4
 9o+OWMIj4178UtxW2Vr5L3aDlL0hwXvQU9nY6hNLKWqI3uAWF+gQ/jQG3KpwS34ea7OFjba
 lx1IsrtA4tIYbbVAVkc+F7MAsdmKL5u/82YS//6kYlCb5hTR7bKwW75H4Kf1x7scrPYUt4n
 7ErMucPNnDkaVpZPQSZ3OwS6tkwZ65hDeuML1BgBwKQ0EpKVA7Dfm929BrUKWQZzknUPIqe
 JDWiE8wP21pZI/GWwKaJdBd+KOyK+XjmgHI2VfrpM5NdjhgNQPLSNDCsehb/EF/BVgdQ807
 qzkP+AiiXuvh/r6EUZgA0VsUXKGYVhNtw574scBPVA1gcki6fr45FY+lEVmKvXPT6M4FdIN
 DaiEYJiKqp02mWCGGKaU2KN8FtKhANdd9VqEWLWXe+IldnDu24GKrJSdFwBgxlgzURfBXTt
 U2+JMVe91p4bH6BIeC6XqsyE52ihLIneHNPnRZ0gRP3d4X7xp/Q41fk0JlCiiLzH3ztAtog
 5f1Ur6gXvDA7/bz/w+6LRKrJUs+tNgj0xAj1UEZSREEabHxAgdnf0BQsKnWERCnSecx72KS
 fvRZ43ctEuOGIHZ9dkBSOSLVWfYpHt+vreBq0r/0UUvwufOIJ+xPiAUMZXMCtWyakKStW8W
 VlFsmKcg38KRLPycsh97Jjc6k50pjfBpDzlyKCKa2zfUTUE8Tv0xGTZLY3HhwpPqgk4dfHu
 HZcQusYWzHIWwCbQU2ohmWlkwWZZvv0d61PfzLpT5TXd1rCizMFdAqq+/TVue8/nXM+1Jf/
 61048LqrlN68KEHPi5NAq1EGImsT+LSGuqewA6ULW/6mOdcwRoSY8VtwgE/if5rIezaw5Ry
 mNRPIfwDOB+f0sx0gueD60MZFXpesI5EcE9YbBcw==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
Received-SPF: pass client-ip=54.206.34.216;
 envelope-from=xuehaolin@uniontech.com; helo=smtpbgau2.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cmd_fm_initiate_dc_add() (0x5604) and cmd_fm_initiate_dc_release()
(0x5605) are missing input message size checks.  These must be done in
the individual commands when the command has a variable length input
payload.

A buggy or malicious guest might send undersized messages via the
mailbox.  As that size is used to take a copy of the mailbox content,
each command must check there is sufficient data.  In this case the
first check is that there is enough data to read the fixed header
including the extent count, and the second that there is enough for
those extents to be accessed.

This mirrors the earlier fix in commit 7edbbff5ee85 which added the
same checks to the older DCD commands cmd_dcd_add_dyn_cap_rsp() and
cmd_dcd_release_dyn_cap().

Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/3603
Signed-off-by: xuehaolin <xuehaolin@uniontech.com>
---
 hw/cxl/cxl-mailbox-utils.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index cbd6ebf9fe..3dc32a1193 100444
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -4300,6 +4300,15 @@ static CXLRetCode cmd_fm_initiate_dc_add(const struct cxl_cmd *cmd,
     CXLType3Dev *ct3d = CXL_TYPE3(cci->d);
     int i, rc;
 
+    if (len_in < sizeof(*in)) {
+        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
+    }
+
+    if ((uint64_t)in->ext_count * sizeof(*in->extents) >
+        len_in - sizeof(*in)) {
+        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
+    }
+
     switch (in->selection_policy) {
         case CXL_EXTENT_SELECTION_POLICY_PRESCRIPTIVE: {
             /* Adding extents exceeds device's extent tracking ability. */
@@ -4387,6 +4396,15 @@ static CXLRetCode cmd_fm_initiate_dc_release(const struct cxl_cmd *cmd,
     CXLType3Dev *ct3d = CXL_TYPE3(cci->d);
     int i, rc;
 
+    if (len_in < sizeof(*in)) {
+        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
+    }
+
+    if ((uint64_t)in->ext_count * sizeof(*in->extents) >
+        len_in - sizeof(*in)) {
+        return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
+    }
+
     switch (in->flags & CXL_EXTENT_REMOVAL_POLICY_MASK) {
         case CXL_EXTENT_REMOVAL_POLICY_PRESCRIPTIVE: {
             CXLDCExtentList updated_list;
-- 
2.43.0

