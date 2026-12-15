Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D261E606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=AfimpLg1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdT84-0005qF-Ei; Tue, 15 Dec 2026 09:03:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vsementsov@yandex-team.ru>)
 id 1xdT7s-0005gU-GV
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:03:32 -0500
Received: from forwardcorp1d.mail.yandex.net ([178.154.239.200])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <vsementsov@yandex-team.ru>)
 id 1xdT7m-0002wZ-UY
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:03:30 -0500
Received: from mail-nwsmtp-smtp-corp-main-68
 (mail-nwsmtp-smtp-corp-main-68.yp-c.yandex.net)
 by forwardcorp1d.mail.yandex.net (postfix) with ESMTPS id 5DD3080817;
 Tue, 15 Dec 2026 17:03:18 +0300 (MSK)
Received: from i115954770.yandex-team.ru
 by mail-nwsmtp-smtp-corp-main-68 with ESMTPSA id H3Z2Ej4aaSw0-f5M2jIGi;
 Tue, 15 Dec 2026 17:03:17 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
 s=default; t=1797343398;
 bh=+dXQyvpw4EYwNFAngvGQsigtU/CDjMrnuUMYVP8axt0=;
 h=Message-ID:Date:Cc:Subject:To:From;
 b=AfimpLg1QU1RmUEyAH1ahsqVIGADtgqcsNMCAImrN+mObCREo/EwZ0cVTf7YcEMxz
 hLJwhC7SGmwdK0HCr4AkIzypJRC8YWs8kAoq+gphXiJ3YjjihgpzRZvXg0jV7w/yGa
 0KH4VZ4DFHtA1/oSiN7j1f1pCWvpionnhft7vU9A=
Authentication-Results: mail-nwsmtp-smtp-corp-main-68;
 dkim=pass header.i=@yandex-team.ru
From: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
To: mst@redhat.com
Cc: qemu-devel@nongnu.org,
	vsementsov@yandex-team.ru
Subject: [PATCH] pcie: Allow migration of the slot interlock status
Date: Tue, 15 Dec 2026 17:03:14 +0300
Message-ID: <20261215140314.939743-1-vsementsov@yandex-team.ru>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=178.154.239.200;
 envelope-from=vsementsov@yandex-team.ru; helo=forwardcorp1d.mail.yandex.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A guest can set the slot interlock before migration. Comparing its
status with the destination's reset value rejects a valid PCI config.
Exclude EIS from the comparison so the incoming status is restored.
AI-used-for: code
Signed-off-by: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>

 hw/pci/pcie.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/pci/pcie.c b/hw/pci/pcie.c
index bd00305ecca..4bad8effe03 100644
--- a/hw/pci/pcie.c
+++ b/hw/pci/pcie.c
@@ -746,9 +746,9 @@ void pcie_cap_slot_init(PCIDevice *dev, PCIESlot *s)
     pci_word_test_and_set_mask(dev->w1cmask + pos + PCI_EXP_SLTSTA,
                                PCI_EXP_HP_EV_SUPPORTED);
 
-    /* Avoid migration abortion when this device hot-removed by guest */
+    /* Presence and interlock status can change at runtime. */
     pci_word_test_and_clear_mask(dev->cmask + pos + PCI_EXP_SLTSTA,
-                                 PCI_EXP_SLTSTA_PDS);
+                                 PCI_EXP_SLTSTA_PDS | PCI_EXP_SLTSTA_EIS);
 
     dev->exp.hpev_notified = false;
 
-- 
2.43.0


