Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F780606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YOQShS3q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSRL-0001OD-Gi; Tue, 15 Dec 2026 08:19:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRK-0001O3-4H
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xdSRI-0005jo-EM
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:19:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797340771;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=EEiLOStaOXd+7g1S4toWwsLl613VvqgWZ7aBn124V5s=;
 b=YOQShS3qNRzkoBAn9HBhR6KEc+G++aPNJyB+WYUZKTEDUEmWD1NfK48eaEjyEbp/40xZJX
 GMueeQoelxzIAtkbq7fh9T+ZD8X9ZlftJh9pdPS2FxEkqMmpLqm8X1nbMlWmoSDQuybrpM
 WeI9IWoZkwmWtSHCmNxXdvJCbNd2mV0=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-135-lMWr7yPsNL6DhK6EDJs01g-1; Tue,
 15 Dec 2026 13:19:29 +0000
X-MC-Unique: lMWr7yPsNL6DhK6EDJs01g-1
X-Mimecast-MFC-AGG-ID: lMWr7yPsNL6DhK6EDJs01g_1797340767
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 62A331965637; Tue, 15 Dec 2026 13:19:27 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C509B1956086; Tue, 15 Dec 2026 13:19:25 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>, Jason Wang <jasowangio@gmail.com>
Cc: qemu-devel@nongnu.org
Subject: [PATCH 00/13] hw/net: Disallow DMA transfers to IO memory in NIC
 devices
Date: Tue, 15 Dec 2026 14:19:10 +0100
Message-ID: <20261215131924.618737-1-thuth@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As far as I can see, there is no compelling reason for a NIC devices to
be allowed to do DMA transfers into its own IO memory or into the IO
memory of other devices. I assume that most device code simply used
MEMTXATTRS_UNSPECIFIED out of convenience, since this macro is easier
to use than setting up your own local MemTxAttrs variable, or it was
simply copy-n-pasted from other code that was using this macro already.

This wasn't a big issue in the past, but with the raise of LLM-based code
analyzis, people enjoy finding weird bugs where you tell the NIC to do
DMA transfers to IO memory, so I think we should do something about this.

Thus let's improve this situation by first introducing an easy-to-use macro
for normal RAM access only, and then update each device step by step
with this new macro.

Sanity tested with our CI on gitlab - but if one of the NICs still has
some odd feature that still needs IO memory transfers in some rare cases
that are not covered by the CI, please let me know!

Thomas Huth (13):
  Introduce a MEMTXATTRS_RAM_ONLY macro for accessing non-IO memory only
  hw/net/dp8393x: Disallow DMA transfers to IO memory
  hw/net/msf2-emac: Disallow DMA transfers to IO memory
  hw/net/npcm7xx_emc: Disallow DMA transfers to IO memory
  hw/net/npcm_gmac: Disallow DMA transfers to IO memory
  hw/net/allwinner-sun8i-emac: Disallow DMA transfers to IO memory
  hw/net/ftgmac100: Disallow DMA transfers to IO memory
  hw/net/imx_fec: Disallow DMA transfers to IO memory
  hw/net/bcm2838_genet: Disallow DMA transfers to IO memory
  hw/net/cadence_gem: Disallow DMA transfers to IO memory
  hw/net/eepro100: Disallow DMA transfers to IO memory
  hw/net/i82596: Disallow DMA transfers to IO memory
  hw/net/lasi_i82596: Disallow DMA transfers to IO memory

 include/exec/memattrs.h       |  6 ++++++
 hw/audio/intel-hda.c          | 13 +++++--------
 hw/net/allwinner-sun8i-emac.c |  8 ++++----
 hw/net/bcm2838_genet.c        |  4 ++--
 hw/net/cadence_gem.c          | 16 ++++++++--------
 hw/net/dp8393x.c              | 12 ++++++------
 hw/net/eepro100.c             | 10 +++++-----
 hw/net/ftgmac100.c            | 16 ++++++++--------
 hw/net/i82596.c               | 36 +++++++++++++++++------------------
 hw/net/imx_fec.c              | 22 ++++++++++-----------
 hw/net/lasi_i82596.c          |  2 +-
 hw/net/msf2-emac.c            |  8 ++++----
 hw/net/npcm7xx_emc.c          | 14 +++++++-------
 hw/net/npcm_gmac.c            | 14 +++++++-------
 hw/net/rtl8139.c              |  6 ++----
 hw/net/tulip.c                |  4 ++--
 hw/sd/sdhci.c                 |  2 +-
 17 files changed, 97 insertions(+), 96 deletions(-)

-- 
2.56.1


