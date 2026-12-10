Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E921606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UEX5NAez
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbevK-0000ga-Tk; Thu, 10 Dec 2026 09:15:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xbevJ-0000gA-Dh
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 09:15:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xbevH-0002LX-FW
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 09:15:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796912103;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=6dp2fYijfiy0laBW/Av73WRs9iV7LSEHOeeUttkxhno=;
 b=UEX5NAezCay/45yO8bHCpPG7bWLCbZM1FAUH94AfJpMiC4KIpARFm/fWWcrI/MDaAtxiAN
 x+kKQEUztv4q/70STgvygk+6Gk+8X8MxU4NM9+mWZzU08v/gDCYSRwyuwK4b9V5vScFRVb
 bso+x2R0YND5oBlcHjtxwpgh+/oUZHg=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-25-63--Lw36PyW3bOM22RtWIw-1; Thu,
 10 Dec 2026 14:14:59 +0000
X-MC-Unique: 63--Lw36PyW3bOM22RtWIw-1
X-Mimecast-MFC-AGG-ID: 63--Lw36PyW3bOM22RtWIw_1796912098
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 392FA188B305; Thu, 10 Dec 2026 14:14:58 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E92C23001451; Thu, 10 Dec 2026 14:14:56 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: qemu-devel@nongnu.org,
	Richard Henderson <richard.henderson@linaro.org>
Subject: [PULL 0/7] Hardening and security patches
Date: Thu, 10 Dec 2026 15:14:47 +0100
Message-ID: <20261210141454.310269-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

 Hi Richard!

It's likely too late for 11.2, but if you haven't tagged rc4 yet,
here are some more fixes that could still go into the release.
Otherwise, I think this can also wait for v12.0 and then go via
the stable tree instead. Anyway:

The following changes since commit 7223ad1c9ba358d5ead37c5b536061dfe2b3257c:

  Merge tag 'pull-ppc-for-11.2-rc4-20261208' of https://gitlab.com/harshpb/qemu into staging (2026-12-08 07:28:48 -0800)

are available in the Git repository at:

  https://gitlab.com/thuth/qemu.git tags/pull-request-2026-12-10

for you to fetch changes up to ac332a3c25cfccf858577f7b5a1d13e6a2b48265:

  hw/uefi: Fix double-free in build_trust_list_authvar() (CVE-2026-149289) (2026-12-10 15:06:09 +0100)

----------------------------------------------------------------
* Various hardening and security-related fixes
* Switch to a new asset location for the broken URL in the 40p test

----------------------------------------------------------------
Ankush (1):
      disas/sparc: Use unsigned long for shift operation

Daniel P. Berrangé (1):
      tests/functional: update URL to rs6000 firmware

Thomas Huth (1):
      hw/uefi: Fix double-free in build_trust_list_authvar() (CVE-2026-149289)

Tristan Madani (4):
      hw/display/g364fb: validate display window against VRAM size
      hw/display/sm501: validate framebuffer and cursor addresses against VRAM size
      hw/display/tcx: validate blit source address against VRAM size
      hw/display/artist: fix off-by-one in VRAM read bounds check

 disas/sparc.c                    |  4 ++--
 hw/display/artist.c              |  2 +-
 hw/display/g364fb.c              |  6 +++++-
 hw/display/sm501.c               | 14 +++++++++++++-
 hw/display/tcx.c                 |  8 ++++++++
 hw/uefi/var-service-pkcs7.c      |  1 -
 tests/functional/ppc/test_40p.py |  3 +--
 7 files changed, 30 insertions(+), 8 deletions(-)


