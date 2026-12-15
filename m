Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A23606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HTF2R5i7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdO8R-0004xT-AQ; Tue, 15 Dec 2026 03:43:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xdO8Q-0004xI-6V
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:43:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xdO8O-0008Vo-5F
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:43:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797324222;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=CKXxoIpOAF/9y5kwFwA60SdNKu7xTzSURCG2l8lL9Ag=;
 b=HTF2R5i7ljwrY2id6rJkNKAwAZSFvpSbFM+1Kc/VcTf1BH4HCheq4qe6KUUuMz8MrV6gwa
 3cXagxdUFClI9/innrj6XHqWuHU+kaKAZgxmUHsNYQQ2hD/TA9YoGEEUlEkHE61hbvkRuP
 MCCNlhXqjA8zY/ewsNdfz9islzw9Z4g=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-294-Q6xENiVSPx6h6Kxz6ZHRBQ-1; Tue,
 15 Dec 2026 08:43:41 +0000
X-MC-Unique: Q6xENiVSPx6h6Kxz6ZHRBQ-1
X-Mimecast-MFC-AGG-ID: Q6xENiVSPx6h6Kxz6ZHRBQ_1797324220
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BC1681956044; Tue, 15 Dec 2026 08:43:39 +0000 (UTC)
Received: from eashurov-thinkpadx1carbongen12.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 82F88428; Tue, 15 Dec 2026 08:43:36 +0000 (UTC)
From: Elizabeth Ashurov <eashurov@redhat.com>
To: qemu-devel@nongnu.org
Cc: kkostiuk@redhat.com, michael.roth@amd.com, dholler@redhat.com,
 armbru@redhat.com, fdeutsch@redhat.com, yvugenfi@redhat.com,
 kramdoss@redhat.com, fmatousc@redhat.com,
 Elizabeth Ashurov <eashurov@redhat.com>
Subject: [PATCH v7 0/2] Add Windows driver information commands
Date: Tue, 15 Dec 2026 10:43:29 +0200
Message-ID: <20261215084331.3382101-1-eashurov@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eashurov@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- guest-get-driver-packages: List out-of-box driver packages from
  the Windows Driver Store using DISM.
- guest-get-driver-services: List registered driver services from
  the Service Control Manager, including status and optional
  driver binary metadata.

Changes in v7:
- Clarified the driver date representation and Unix epoch in QAPI documentation.

Elizabeth Ashurov (2):
  qga: Add guest-get-driver-packages command for Windows
  qga: Add guest-get-driver-services command for Windows

 qga/commands-win32.c | 692 +++++++++++++++++++++++++++++++++++++++++++
 qga/meson.build      |   2 +-
 qga/qapi-schema.json |  94 ++++++
 3 files changed, 787 insertions(+), 1 deletion(-)


base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.55.0


