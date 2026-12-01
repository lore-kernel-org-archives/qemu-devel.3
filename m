Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6FE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SLZW6r5T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYIiW-0007In-EF; Tue, 01 Dec 2026 02:56:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYIiP-0007BF-1G
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:55:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYIiK-0000kv-0A
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 02:55:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796111748;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=gwrW/Gg+WPNj/4b3isyhUb6ePlOCrb/FjkHbAyfql0M=;
 b=SLZW6r5Td9GNg22VrI/2+LGnCzwBMZBpDi5f+36zwRzYCUbzKzls923xI6k6cAmZaRqQA+
 LzCohC3hHPCWU5q3ck74T8HFbSjbgdQt/PY0Tz+Cyf5U7/FliiyUoPxxW+C9uV07E12Jd9
 AHkNrS4g6aHwz8R8noYSaS6n0tornmo=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-349-HJ8Hjz1APPeouB5IZU0OoA-1; Tue,
 1 Dec 2026 07:55:41 +0000
X-MC-Unique: HJ8Hjz1APPeouB5IZU0OoA-1
X-Mimecast-MFC-AGG-ID: HJ8Hjz1APPeouB5IZU0OoA_1796111739
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 755A11954B1A; Tue,  1 Dec 2026 07:55:39 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7A808342; Tue,  1 Dec 2026 07:55:37 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Harsh Prateek Bora <harshpb@linux.ibm.com>,
	qemu-ppc@nongnu.org
Cc: Nicholas Piggin <npiggin@gmail.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-devel@nongnu.org
Subject: [PATCH 0/3] hw/ppc/spapr: Remove obsolete code for the pseries-5.x
 machines
Date: Tue,  1 Dec 2026 08:55:33 +0100
Message-ID: <20261201075536.40736-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pseries-5.x machines have already been disabled automatically
since they are older than 6 years. We can remove the related code now.

Thomas Huth (3):
  hw/ppc/spapr: Remove obsolete code for the pseries-5.0 machine
  hw/ppc/spapr: Remove obsolete code for the pseries-5.1 machine
  hw/ppc/spapr: Remove obsolete code for the pseries-5.2 machine

 include/hw/pci-host/spapr.h |  3 ---
 include/hw/ppc/spapr.h      |  2 --
 hw/ppc/spapr.c              | 44 -------------------------------------
 hw/ppc/spapr_numa.c         | 42 +++--------------------------------
 hw/ppc/spapr_pci.c          |  2 --
 5 files changed, 3 insertions(+), 90 deletions(-)

-- 
2.56.1


