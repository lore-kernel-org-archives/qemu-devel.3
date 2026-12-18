Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0819C606A696
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F7JHcdkh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXZQ-0004ex-Mx; Fri, 18 Dec 2026 08:00:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xeXYz-0004Z6-6h
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:59:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@redhat.com>) id 1xeXYv-000645-Hs
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:59:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797598792;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=PMuT+pWjg9gbzrqJpvLQmJE3L1qendeXBSSywLlkSpU=;
 b=F7JHcdkhaNaUZYUuwnHoeF3EvRo/eIkJPEzV/ng6DvSwZgW+6ohukhdAHMXvJ00fZIXiTb
 LmEA2VA3b+PeoffMVWWSYFQdPEVXdrLamdAvfODBPAO6rfOlu17C7/9gyEmw7LwvTM2UVd
 FPsYmGkIb89i0X4qny0NY6eiIbdt8nU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-562-_OXQz2MzMC-A2TTGoXM8Rg-1; Fri,
 18 Dec 2026 12:59:50 +0000
X-MC-Unique: _OXQz2MzMC-A2TTGoXM8Rg-1
X-Mimecast-MFC-AGG-ID: _OXQz2MzMC-A2TTGoXM8Rg_1797598789
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2C0121800471; Fri, 18 Dec 2026 12:59:49 +0000 (UTC)
Received: from blackfin.pond.sub.org (unknown [10.44.22.3])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A38031956086; Fri, 18 Dec 2026 12:59:48 +0000 (UTC)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 4FE4021E6A04; Fri, 18 Dec 2026 13:59:46 +0100 (CET)
From: Markus Armbruster <armbru@redhat.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org
Subject: [PULL 0/3] QAPI patches for 2026-12-18
Date: Fri, 18 Dec 2026 13:59:43 +0100
Message-ID: <20261218125946.3751674-1-armbru@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=armbru@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 8465b64f4f8c626e28d9a89373e4c9243ccc4be4:

  Merge tag 'pull-qapi-qom-2026-12-17' of https://repo.or.cz/qemu/armbru into staging (2026-12-17 23:43:57 +1100)

are available in the Git repository at:

  https://repo.or.cz/qemu/armbru.git tags/pull-qapi-2026-12-18

for you to fetch changes up to 404cc2469413d2cfde5281bc29b57521546b0be6:

  qapi: Fix memory leak in string_output_set() (2026-12-18 11:39:28 +0100)

----------------------------------------------------------------
QAPI patches for 2026-12-18

----------------------------------------------------------------
John Snow (1):
      qapi: convert intro sections fixup

Markus Armbruster (1):
      qapi: Convert intro for chardev-window-size-changed

Oscar Alejandro Sánchez Lucero (1):
      qapi: Fix memory leak in string_output_set()

 qapi/char.json                          |  8 ++++----
 qapi/machine-s390x.json                 |  4 ++--
 qapi/qom.json                           |  6 +++---
 qapi/string-output-visitor.c            |  3 ++-
 tests/unit/test-string-output-visitor.c | 26 ++++++++++++++++++++++++++
 5 files changed, 37 insertions(+), 10 deletions(-)

-- 
2.55.0


