Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0DD606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KaMn8B2T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZOBs-0001pJ-CA; Fri, 04 Dec 2026 02:58:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xZOBg-0001oS-11
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 02:58:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xZOBb-0006vv-He
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 02:58:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796371111;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=4fj2QfMT2eAqx5t9Oq7sjkwFhwR3bb2OuR/8FbXxY08=;
 b=KaMn8B2TO+ssxYdYeFcq94trqPuV3UshMlqgeoNDHrJQb3W+945Ccc2B5NUhTpWcNBSX1W
 +6n4O5UHw79rySCPLykcbdZdhFThtqB0ETRtCpihdi+l7zsAclVaFC3F0OpgOFvexUv6Z2
 7YOwS75HL97+zYrgbi/X6MPr81fHtD8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-3-NaS7XIjFPby_AjbShJQpsw-1; Fri, 4
 Dec 2026 07:58:27 +0000
X-MC-Unique: NaS7XIjFPby_AjbShJQpsw-1
X-Mimecast-MFC-AGG-ID: NaS7XIjFPby_AjbShJQpsw_1796371106
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 83D4518A5DAC
 for <qemu-devel@nongnu.org>; Fri,  4 Dec 2026 07:58:26 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A63F93003E8A
 for <qemu-devel@nongnu.org>; Fri,  4 Dec 2026 07:58:25 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Subject: [PULL 0/3] New AI policy, and associated revamping of AGENTS.md
Date: Fri,  4 Dec 2026 08:58:21 +0100
Message-ID: <20261204075824.1776941-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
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
X-Spam-Status: No, score=-21.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit fbb87b0d358a3e8ab11d59bcdf80ac34c97f6e3e:

  Merge tag 'pbouvier/pr/build_windows_arm64-20261201' of https://gitlab.com/p-b-o/qemu into staging (2026-12-02 14:36:12 -0800)

are available in the Git repository at:

  https://gitlab.com/bonzini/qemu.git tags/for-upstream

for you to fetch changes up to e934c5d9ac7b9df419d577e6114b96c14577a645:

  AGENTS.md: make the human part of the design process (2026-12-04 08:56:26 +0100)

----------------------------------------------------------------
New AI policy.

----------------------------------------------------------------
Paolo Bonzini (3):
      docs/devel: relax policy on AI-generated contributions
      AGENTS.md: let agents know what the participation rules are
      AGENTS.md: make the human part of the design process

 docs/devel/code-provenance.rst |  71 ++--------------
 docs/devel/index-process.rst   |   1 +
 docs/devel/llm-usage.rst       | 189 +++++++++++++++++++++++++++++++++++++++++
 AGENTS.md                      | 133 ++++++++++++++++++++++++++---
 scripts/checkpatch.pl          |   5 +-
 5 files changed, 319 insertions(+), 80 deletions(-)
 create mode 100644 docs/devel/llm-usage.rst
-- 
2.56.1


