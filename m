Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A118606A335
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZKVlOxea
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc14u-0003sY-Ly; Fri, 11 Dec 2026 08:54:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xc14r-0003rK-JH
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:54:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xc14p-0004NN-EN
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 08:54:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796997263;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=F/vR2tEk9C7BntnCLC/eGLiBK57gsVx+qUJvRZVfvnY=;
 b=ZKVlOxeaHpWxXMDetDbn1xjoawh6h/PxoX5VbszqeCJ2Fb/6BHp+lSMPBpWjBYNz3w+Q0D
 N17sYIRbFOIcjDLw2BnU/etrmTWQpUgg2Lv5CtPqym4nih8W00AeQDQa2gCqeXKtBuV/56
 KjPKoBeEUn7A1TNAXiMuEahkg8ieDyY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-393-HNOFxLMfOeCw-Dg5_P3tiw-1; Fri,
 11 Dec 2026 13:54:17 +0000
X-MC-Unique: HNOFxLMfOeCw-Dg5_P3tiw-1
X-Mimecast-MFC-AGG-ID: HNOFxLMfOeCw-Dg5_P3tiw_1796997257
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BC25B1800488; Fri, 11 Dec 2026 13:54:16 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id AA5DD1956086; Fri, 11 Dec 2026 13:54:15 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH] scripts: add cleanup script for closed confidential issues
Date: Fri, 11 Dec 2026 13:54:14 +0000
Message-ID: <20261211135414.1891332-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.842,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The general intent is that all confidential issues will eventually
have the confidential flag removed. IOW, theoretically there
should not be any closed confidential issues, but that's not the
case for a number of reasons:

 * Maintainers forget to toggle a bug to public when posting
   the patch
 * When closing a issue as a duplicate, we keep it private
   as long as the duplicate is also private.
 * We have been spammed with some flaws which are likely
   valid but we decline to triage them.
 * Sometimes a reporter closes themselves with no comment,
   but may be because the issue is invalid, or maybe it is
   a duplicate, or something else

Items 3 and 4 will remain closed and confidential forever.
Items 1 and 2 need to be toggled to public at some point.

The added script is an aid for cleaning up closed confidential
issues in items 1 and 2.

Issues which are marked as duplicates, will automatically be
marked as public if they dupe is now public

Other issues will be flagged for human attention, on the basis
that they probably have a public patch but this needs to be
verified.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 scripts/gitlab-conf-issue-cleanup | 67 +++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100755 scripts/gitlab-conf-issue-cleanup

diff --git a/scripts/gitlab-conf-issue-cleanup b/scripts/gitlab-conf-issue-cleanup
new file mode 100755
index 00000000000..84557625f30
--- /dev/null
+++ b/scripts/gitlab-conf-issue-cleanup
@@ -0,0 +1,67 @@
+#!/bin/sh
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# Query for closed confidential issue cleanup
+#
+# Goal: long term all confidential issues should become public
+#
+# Exceptions which we keep private as a precaution:
+#
+#   * label=Closed::Spam - the reporter was flagged as a
+#     spammer for abusing project with bulk filed issues.
+#     Might be a valid security flaw, but project won't
+#     triage the such issues.
+#
+#   * label=Closed::Report - the reporter closed their own
+#     issue with no explanation. It might be a invalid
+#     bug or it might be an unidentified dupe of something
+#     else.
+#
+#   * label=Kind::Question - a question about some security
+#     aspect. Might be relevant security information, but
+#     actual flaws will be tracked separately.
+#
+# Actions:
+#   * If an issue is marked as a duplicate, then it
+#     should be made public when the target issue is
+#     also public. This script automates that action
+#
+#   * If an issue has a patch published, it should be
+#     made public. This script flags that for manual
+#     human review and action
+#
+#   * Otherwise
+#      - Add one of the above exception labels
+#      - Mark as a duplicate of another issue
+#      - Make public for some other justification
+##
+
+closed_issues=$(
+    glab api --paginate 'projects/:id/issues?confidential=true&state=closed&not[labels]=Closed::Reporter,Closed::Spam,Kind::Question' --method GET |
+    jq -r '.[] |  [.iid, ._links.closed_as_duplicate_of] | @csv'
+	     )
+
+for row in $closed_issues
+do
+    issueid=$(echo $row | awk -F , '{print $1}' | sed -e 's,",,g')
+    dupe=$(echo $row | awk -F , '{print $2}' | sed -e 's,",,g')
+    if test "$dupe" == ""
+    then
+	echo "Confidential issue $issueid is closed and not a duplicate, take action:"
+	echo "  - If a patch is published, make this issue public"
+	echo "  - Tag with Closed::Spam, or Closed::Reporter or Kind::Question to hide"
+	continue
+    fi
+
+    dupeapi=$(echo $dupe | sed -e 's,.*v4/,,')
+    dupeid=$(echo $dupeapi | sed -e 's,.*issues/,,')
+    echo "Confidential issue $issueid is closed as duplicate of $dupeid"
+
+    conf=$(glab api $dupeapi | jq '.confidential')
+    if test $conf = "false"
+    then
+	echo " >> Dupe $dupeid is public, making $issueid public too"
+	glab issue update --public $issueid
+    fi
+done
-- 
2.56.1


