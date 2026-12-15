Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAF1606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=hAywY1Ly
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYND-0006A7-OB; Tue, 15 Dec 2026 14:39:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYNB-000689-Bh
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:41 -0500
Received: from mail-oi1-x235.google.com ([2607:f8b0:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xdYN7-0007oP-SW
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:39:40 -0500
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-57e4bd7fb1eso469197b6e.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797363576; x=1797968376; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mU9nxUaw/5LKbbz2XLKdwQSxSaSx5l7GS550JeeKD8A=;
 b=hAywY1LycaNC85j1lnXRxHuvWR8T/BS7e8lL+rTTC9JzfjUMVI4IbQtMwYXWkW0wtF
 fEca7kZ7DjhIED7/Dc9pZsPJOXrABKwkqBn5QLYa1lU8nTPqJZpUzkQsmNyEkzlHrwoS
 tRNYuhj4E+iW23fHgwFgBKH+BXiLCsZeSDP9ADbRmAjpErHBctIElHcrADP116Wq4fXf
 WpDRDVb48UlHgYZ7KWqALvEgzwJXMH5NJsRA7FV4MKZAzarLPleAxa8yX+RpCk+CvI6V
 1xsKstWVZHanqkkREF6PSSmnctSSjKrerHw5ERsRKWKXcpyGXuLTEAujkrt5bg7N9WlS
 jM0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363576; x=1797968376;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mU9nxUaw/5LKbbz2XLKdwQSxSaSx5l7GS550JeeKD8A=;
 b=LtthSTs1jpYhW8h+/wNtMxEZv+vdcpiZG3VYvklixGJ6EuAj3LBvmSo5bAf63XVg/n
 XmH50eHWnZTcI+B9f1Sk+qCXGfvbt/LR80osCaRx/1VPzWH+y42DlCztlumRebWw8j8y
 iVOgn7tnl5jDC6qCleM6QL4WxsceFDTh8e4J9GuxgNdInnysK2oLyGh4dSAewLLxD8pa
 UiPafUJeGZPanBFZd//uu/SOJPA0bhEdKJe5QXtVNCkpZ7LyQ6qwaWQM+/owwnMQMkoZ
 zTB2CijAhzu80aPpoHFH0b1YPVgp/CKYYT6m8cpdHzO2hs0Mkt8ZALnZRuOfTdxT9tpb
 dXBA==
X-Gm-Message-State: AB4q+uEusrBsie5CyaiP6BkluBL/b0Q12JHEWch4nQZu87ZY6D5iuCUM
 4CoBWslgNi/4JQSGAap/KzJ9kWSouM6+ioeZHBziPK50kQjJE780IqermOldUII1ctH4WUXCBJl
 Q7dB0qIQ=
X-Gm-Gg: AZFdTZfKQhCb1/Bb14DUOdrVphUrwVYvw47dONQohjMk2Kjx8gXoZlPWzVnrhUrF7Sb
 YJbtfu1+U/ep8sz8h5nA1xK9dvi59WAE8IWi4rcLjKE9i9ChXPE1L61IoHAwEn80R9E6k7qe1gq
 UrWgoQVIKeJtE4F/CU9HH9zfW8RaJXyiyl/EghLdNA+FyEOCEcsSlHc0KMh8OVH3p5TqzYut+a+
 Raii9dTGjEM9ShOLhIfhKKexr6+IKcpTvLBeC+b10Z3B4/Mi6b/sTRF2rJRGDB19Efih0mJXC3j
 5Mf5gHFYdBGI/PXjdJEzOf9uQOPjSgp2R4GNjJszvZmk12ye5ofYYWsHOpWKpYoGjHYIJka4fCr
 RVRSAz6OtibkaRXykBI2uIiX0aVZ/ynpVdfkvGuS/s0RbCnz6Jxd+zR0p7nKi80bUZbzK5Mxy8Q
 0ANwHzGeiNlUNu2k5aebGV1OlDlY6VZoeEeXOwHJQ31BrR+kyAjaPcw71IrF8t+xik+qNtoynCN
 /986GdDWQ7qdwH3dfrDZKl0az8V19cxo6Hx69+ET+Q51PuBNuxNCW0QGJXGqH4cB29JvZ8gYY0E
 gG8WGTwjR4veM4VHojtlluIVWcxgS401Rdortup8RkDraurQDXFt6+9+FXoTKUspLPje1zmKIgL
 9yV5p
X-Received: by 2002:a05:6808:6ec1:b0:574:9463:5511 with SMTP id
 5614622812f47-581e574c244mr638020b6e.48.1797363576563; 
 Tue, 15 Dec 2026 11:39:36 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a11495sm2006273b6e.1.2026.12.15.11.39.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:39:36 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 15 Dec 2026 13:39:22 -0600
Subject: [PATCH 01/17] hw/pci-host/designware: check only the TYPE field of
 CR1 register
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-asrinivasan-designware_pcie_fixes-v1-1-835d3802030d@oss.tenstorrent.com>
References: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
In-Reply-To: <20261215-asrinivasan-designware_pcie_fixes-v1-0-835d3802030d@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Joel Stanley <joel@jms.id.au>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::235;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-oi1-x235.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

designware_pcie_update_viewport() ends up misclassifying memory regions
as CFG because it checks the entire CR1 register, rather than the TYPE
field alone. Linux may sometimes performs write to the CR1 register
with additional bits set (e.g bit 8: ECRC TLP Digest). Check only the
bottom 5 bits (which is the TYPE field).

Fixes: d64e5eabc4c7 ("pci: Add support for Designware IP block")
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 hw/pci-host/designware.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/hw/pci-host/designware.c b/hw/pci-host/designware.c
index 00c9449c4d..b45c109f43 100644
--- a/hw/pci-host/designware.c
+++ b/hw/pci-host/designware.c
@@ -44,7 +44,8 @@
 #define DESIGNWARE_PCIE_ATU_VIEWPORT               0x900
 #define DESIGNWARE_PCIE_ATU_REGION_INBOUND         BIT(31)
 #define DESIGNWARE_PCIE_ATU_CR1                    0x904
-#define DESIGNWARE_PCIE_ATU_TYPE_MEM               (0x0 << 0)
+#define DESIGNWARE_PCIE_ATU_TYPE_MEM               0x0
+#define DESIGNWARE_PCIE_ATU_TYPE_MASK              0x1f
 #define DESIGNWARE_PCIE_ATU_CR2                    0x908
 #define DESIGNWARE_PCIE_ATU_ENABLE                 BIT(31)
 #define DESIGNWARE_PCIE_ATU_LOWER_BASE             0x90C
@@ -279,7 +280,8 @@ static void designware_pcie_update_viewport(DesignwarePCIERoot *root,
 
     MemoryRegion *current, *other;
 
-    if (viewport->cr[0] == DESIGNWARE_PCIE_ATU_TYPE_MEM) {
+    if ((viewport->cr[0] & DESIGNWARE_PCIE_ATU_TYPE_MASK) ==
+        DESIGNWARE_PCIE_ATU_TYPE_MEM) {
         current = &viewport->mem;
         other   = &viewport->cfg;
         memory_region_set_alias_offset(current, target);

-- 
2.43.0


