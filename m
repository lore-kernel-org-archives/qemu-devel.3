Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF16606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 01:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=KSqQlKRZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZITs-0002nO-K3; Thu, 03 Dec 2026 20:53:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xuehaolin@uniontech.com>)
 id 1xZITd-0002mM-Au
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 20:52:48 -0500
Received: from smtpbgau2.qq.com ([54.206.34.216])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xuehaolin@uniontech.com>)
 id 1xZITW-0001qH-P3
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 20:52:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
 s=onoh2408; t=1796349147;
 bh=Bkx7MBWMgpTqG6Gzhw0vvfd93Y/MVwHn6RcJHu0OHBY=;
 h=From:To:Subject:Date:Message-Id:MIME-Version;
 b=KSqQlKRZCIDV2ZlgXo8l/w52eubDOAoXj/7DITnh+Skoh+LLPz4axyG74g+BB4tXO
 xx/A/lOl2J86zH5QLsGgzy5ucbmtNUa86NJ5JP2/56IOeo4PE2xPl4k7GTQoQz5NJ9
 x4JUWmSnobCt4pnrkDC3zjlslydy3IMa0Qe8V7OQ=
X-QQ-mid: esmtpsz18t1796349142tf714e958
X-QQ-Originating-IP: EHkdC1+NvQM7oaTKQ1mGL386F1/aTbmB1i11EnoRX1s=
Received: from localhost.localdomain ( [1.202.39.170])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Fri, 04 Dec 2026 09:52:20 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8587426390675031590
From: xuehaolin@uniontech.com
To: qemu-devel@nongnu.org
Cc: mst@redhat.com,
	Jonathan.Cameron@huawei.com
Subject: [PATCH] hw/cxl: Check size of input data to FMAPI DCD mailbox commands
Date: Fri,  4 Dec 2026 09:52:17 +0800
Message-Id: <20261204015217.701238-1-xuehaolin@uniontech.com>
X-Mailer: git-send-email 2.20.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NxxlcBgwcd/d74hGPUsda7D4YgC1H+QUvwCeZhkxuXhMd/Cf2YOJfHxd
 CVKuKOWCGOUli72ejPXGcFYYZ2Yl5gUh0/HdCZ+Z0YMJbNy01Kg6d6VYSj7MO7pI+/UPtzx
 XDRkY6vQI4QP5rlY/gRBNZTKDIjozZa6aLPS+S49QRJSwb+Dk4/noX8DNNyi9AFmW1CH8FE
 UK0qqRBLvcEnI+W5ofUU876BXZcKzjByAgE3IbKJLivM2Zv+RgGU2Cqcn/SD4d+p1JaW+M2
 g+fRNQsG3yiAOyj2DZsKU1wNBK5L/r7PmpzsNHtq2JVxHmz1eKz32IBVivJeXxxc9hoAfbs
 m4h4f3efGuvYlNgWmX/oQQbCN24qNSnKorTzh7LqAPWRBL5kyIXMi51/22qlxFhU+RBW5Xp
 D96YxDJWWx0pcjwYNNWQSM5x7c8BP9OECZRxRnRHBVkGXRPG99cGs2IsDUtyo0LAYZVlJbB
 Q38lMhxSHYGpcGHRBUG3wXh7rucZp0rE8oQ9It4ENKCBwcWOWz1338nJw+JKrkf+uLUdjvU
 mX2KmqP/vQanm4GdPZ/w5oE4FdtV5MOE3jJy5+bUBqjIgjZhuilP1wiibP9lytth2SXxvyB
 LEDnh6o6GHzRw8UL3MtWrXitUpLO8rs7D+4pnPCKowwf4TtUNvGUsPesc/Vw6aGvOx3HATU
 /iXemEJCzEb3mK49QM3fhwORRLJe33v1VicCoW3RKe7aGtsLJ7xRzccfN/YOWuaW7PABHkz
 DcqHKt8xD9VMLkwUxWA3/CJBo1hkkcLT8ikBAsb0VFlcjKKgC1AbBNp4cy/jIkVQoyRGwpa
 ad5VwmLeNVfsdUpabAhMfPyUVVdDCbKKRxhhox/ibVcpsfjfsWptp3olvwSXCZIO8w5L9ci
 AFr35j40bZ6iMzWtA9Lk0TGsBC4bfrGlmbGgF4mzv5nXYaLky4DuJZ8baoFULJbBsEEWkbE
 oI6B8Gig+JglB0zGK4I8nOlfTJHmiMipCFMFcVH2CRkCFg+H3M7Yh5d/3cfhuzd4pZxZfTl
 6uAXNaHN7iuMvtmvqVd5eZt2CF4up6DRaIgDKShQ==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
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

From: xuehaolin <xuehaolin@uniontech.com>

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
index cbd6ebf9fe..3dc32a1193 100644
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


