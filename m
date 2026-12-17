Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E4A60A2617
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 16:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bFKovR0a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeDvx-00047E-Do; Thu, 17 Dec 2026 11:02:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xeDvu-00046Y-Te
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:02:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xeDvp-0002z9-R5
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:02:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797523332;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=DD5ZJOw+qNmvLysMCEIxTDNsT1mBzJbK+YEUzJDOt5I=;
 b=bFKovR0abeC+a/dJMP7i2EYDUcNYI8PsCXdk8053YYYQ+Bha4BP+y0Chsm+ViS9lh9ENnO
 Tmy0QUd13w1+JMTbi1zykY9zovsKwD48EMCZ8OsUvUij6wRZIM5SacslgdQsIeLseTsUtW
 E8mCjD/9Hq3W+0eEk+AZn0Zm3oPtras=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-17-75ibdrz1NomxZRm_KlAReg-1; Thu,
 17 Dec 2026 15:22:50 +0000
X-MC-Unique: 75ibdrz1NomxZRm_KlAReg-1
X-Mimecast-MFC-AGG-ID: 75ibdrz1NomxZRm_KlAReg_1797520969
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1189F180034F
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 15:22:49 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.32.26])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7988718004F8; Thu, 17 Dec 2026 15:22:47 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PULL 00/15] vfio queue
Date: Thu, 17 Dec 2026 16:22:26 +0100
Message-ID: <20261217152241.75079-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 7d4a0db378a08964c9926612835471bc32e33b29:

  Merge tag 'pull-hex-20261216' of https://github.com/qualcomm/qemu into staging (2026-12-17 13:17:06 +1100)

are available in the Git repository at:

  https://github.com/legoater/qemu/ tags/pull-vfio-20261217

for you to fetch changes up to 29d3cd8f8e63ccae96603d4401076f91bfb31c1a:

  vfio-user.rst: clarify handling of VFIO_USER_VERSION capabilities (2026-12-17 09:26:04 +0100)

----------------------------------------------------------------
vfio queue:

* Extract interrupt handling, PCI caps and ROM handling into separate files
* Rename IRQ, capability and BAR-mapping functions for consistency
* Replace deprecated g_memdup() with g_memdup2()
* Use qemu_put_buffer_async() in vfio_save_block() to avoid an extra copy
* Convert vfio-pci to the Resettable interface
* Wait for NVIDIA GB202 FSP readiness after reset
* Fix an assert with vfio-user and legacy vfio-pci devices
* Fix memory leaks of MemoryRegions when vfio-pci realize() fails
* Update vfio-user documentation (VFIO_USER_VERSION capabilities)

----------------------------------------------------------------
Cédric Le Goater (9):
      vfio/pci: Extract interrupt handling into pci-irq.c
      vfio/pci: Rename IRQ functions
      vfio/pci: Replace deprecated g_memdup() with g_memdup2()
      vfio/pci: Extract PCI capability setup into pci-caps.c
      vfio/pci: Rename capability functions
      vfio/pci: Rename vfio_sub_page_bar_update_mappings() function
      vfio/pci: Extract ROM handling into pci-rom.c
      vfio/pci: Rename vfio_opt_rom_in_denylist() to vfio_quirk_rom_in_denylist()
      vfio/pci: Do cleanup in vfio_pci_put_device()

Gustavo A. (2):
      vfio/pci: Convert to Resettable interface
      vfio/pci: Wait for NVIDIA GB202 FSP readiness after reset

Jie Song (1):
      vfio/migration: Use qemu_put_buffer_async to avoid an extra copy

Mark Cave-Ayland (3):
      hw/vfio: use object_dynamic_cast() when iterating over AddressSpace containers
      vfio: fix memory leaks during realize failures
      vfio-user.rst: clarify handling of VFIO_USER_VERSION capabilities

 docs/interop/vfio-user.rst |   72 +-
 hw/vfio/pci.h              |   48 +-
 hw/vfio-user/pci.c         |    2 +-
 hw/vfio/container-legacy.c |   11 +-
 hw/vfio/cpr.c              |    4 +-
 hw/vfio/iommufd.c          |   10 +-
 hw/vfio/migration.c        |    3 +-
 hw/vfio/pci-caps.c         |  730 ++++++++++
 hw/vfio/pci-irq.c          | 1640 +++++++++++++++++++++++
 hw/vfio/pci-quirks.c       |  120 +-
 hw/vfio/pci-rom.c          |  239 ++++
 hw/vfio/pci.c              | 3156 +++++---------------------------------------
 hw/vfio/region.c           |    2 +
 hw/vfio/meson.build        |    3 +
 hw/vfio/trace-events       |    2 +
 15 files changed, 3154 insertions(+), 2888 deletions(-)
 create mode 100644 hw/vfio/pci-caps.c
 create mode 100644 hw/vfio/pci-irq.c
 create mode 100644 hw/vfio/pci-rom.c


