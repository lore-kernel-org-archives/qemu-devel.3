Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D3E6606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=derLbLD7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaVx5-0008Bh-RK; Mon, 07 Dec 2026 05:28:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xaVwy-0008AB-1L
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:28:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xaVwv-0000Tj-QL
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 05:28:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796639281;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=G3vUdN3G/VRF5oe2NUwMpoA9HGunM0QzbvfMpKB07h4=;
 b=derLbLD7BZhOTEYCoXEEq/E1U9detPveOLS//mDGnimihbuxynAd4TJs7mrcJY3t0gRt/P
 hwmcX7DSQSUnUPks3UeCxFGdpzRh8b4HcbcH2mx8R0PBJAkeEyRoGF/ozg2Vk34AqXYfb8
 WVMBHpe4O9hJGnO3YCgSL9PwodMOY8s=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-104-_fKQZrIZN0eQ2GaLLDgM4Q-1; Mon,
 7 Dec 2026 10:27:57 +0000
X-MC-Unique: _fKQZrIZN0eQ2GaLLDgM4Q-1
X-Mimecast-MFC-AGG-ID: _fKQZrIZN0eQ2GaLLDgM4Q_1796639276
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 66449195FCDE; Mon,  7 Dec 2026 10:27:56 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.48.8])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 57AC3355; Mon,  7 Dec 2026 10:27:54 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Jamin Lin <jamin_lin@aspeedtech.com>, kane_chen@aspeedtech.com,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PATCH for-12.0 2/2] tests/functional/arm/aspeed: Update buildroot
 images to 2026.11
Date: Mon,  7 Dec 2026 11:27:46 +0100
Message-ID: <20261207102746.405133-3-clg@redhat.com>
In-Reply-To: <20261207102746.405133-1-clg@redhat.com>
References: <20261207102746.405133-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The main changes compared to upstream 2026.11 buildroot are

  - Linux v7.3.7
  - latest OpenBMC U-Boot
  - extra packages (ssh, etc.)

See

  https://github.com/legoater/buildroot/commits/aspeed-2026.11

Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 tests/functional/arm/test_aspeed_ast2500_buildroot.py | 4 ++--
 tests/functional/arm/test_aspeed_ast2600_buildroot.py | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/tests/functional/arm/test_aspeed_ast2500_buildroot.py b/tests/functional/arm/test_aspeed_ast2500_buildroot.py
index 8196923ee04d..a7b8df0e3ab6 100755
--- a/tests/functional/arm/test_aspeed_ast2500_buildroot.py
+++ b/tests/functional/arm/test_aspeed_ast2500_buildroot.py
@@ -12,8 +12,8 @@ class AST2500Machine(AspeedTest):
 
     ASSET_BR2_202511_AST2500_FLASH = Asset(
         ('https://github.com/legoater/qemu-aspeed-boot/raw/master/'
-         'images/ast2500-evb/buildroot-2025.11/flash.img'),
-        '31e5a8e280b982fb0e7c07eb71c94851002f99ac604dfe620e71a5d47cc87e78')
+         'images/ast2500-evb/buildroot-2026.11/flash.img'),
+        '5233f18fe97df5096ad5a2ff396e7ea3f2521a0331e8efd824bf36eaf797d705')
 
     def test_arm_ast2500_evb_buildroot(self):
         self.set_machine('ast2500-evb')
diff --git a/tests/functional/arm/test_aspeed_ast2600_buildroot.py b/tests/functional/arm/test_aspeed_ast2600_buildroot.py
index 5d7ff56738d8..cac4c68974e3 100755
--- a/tests/functional/arm/test_aspeed_ast2600_buildroot.py
+++ b/tests/functional/arm/test_aspeed_ast2600_buildroot.py
@@ -18,8 +18,8 @@ class AST2600Machine(AspeedTest):
 
     ASSET_BR2_202511_AST2600_FLASH = Asset(
         ('https://github.com/legoater/qemu-aspeed-boot/raw/master/'
-         'images/ast2600-evb/buildroot-2025.11/flash.img'),
-        'c64a0755501393d570ca318e326e1e9f8372edc5a6452cdccc3649bc9fd2c138')
+         'images/ast2600-evb/buildroot-2026.11/flash.img'),
+        '5cc41014ec0bceb4c77b0f1dae24a9d1ed30826c5ee5391f3f78159ae05ba102')
 
     def test_arm_ast2600_evb_buildroot(self):
         self.set_machine('ast2600-evb')
-- 
2.56.1


