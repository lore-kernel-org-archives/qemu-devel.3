Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D67A3606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cz6Xn1y0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5MK-0003t7-RT; Mon, 30 Nov 2026 12:40:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lo-0003MH-Iw
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:40 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Ll-0005ly-0g
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:40 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3ac9f49b984so5997467a91.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796060374; x=1796665174; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D28NdbEfwN7devmMv+PdV0GLTWpEAQ8+gP/RFT1tVoo=;
 b=cz6Xn1y0emFIJZsSZpFYoOGRtStu2Bzalm0mX9JjixS3enGjDko/d/l4IOtNA6oNnF
 zLr6r0KHIFWdeZtbycRfa51nvCgdozrBzLIuqdYfMszqpXl91MrWmgbe7WrSmtPDJqnD
 ihBCkTZtOpb5BX3Hq0NSrk9KNwh9yFTE2GWW6QFoVIzcfH4O7wuP73HWoUwzU2qNB9uk
 uR1UiDIi3TjtQES5BsjK/OgwHl3FKUiGDRlkn4GDpTl7uAV30VnPu0KDeZmCONLkzfyq
 yB9PBwkUmD+X376pFfaLH1NZVuOyqGMQVu935d0mwTdk9F5KPf0xh6Rtz25TzrPnBHqa
 Embg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060374; x=1796665174;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=D28NdbEfwN7devmMv+PdV0GLTWpEAQ8+gP/RFT1tVoo=;
 b=iD0jGtikb3yksir7t4K0P2Be+U42SJpUygy5SgQDpWlluXKrJ4zsKVV29TGFUkb7DZ
 RrZM8p7x50fOLsQAgIJkmmULFavc2Qhh411tieE+jFHEaTnasdHAQfV685vIJd/gmjP9
 AQRzOhvdHGIP12uweD4YCI+cRsjhoHs4Bt61HUq8A68ft6V2KB4tByxhjnG/EtupBUFl
 4wlAhY0/5LD6g4rgSh5Cd58OJ8VsAxzP49Rg4J49pG6s6Ty76LE94uEX+0IGrJVKvWxv
 sLWWVhnIIOovtiuSk1fXMfNaehsf7lMiiOH9iE7GerJsuI5HbpxE/n51o8DLy0CuPEU+
 X6UA==
X-Gm-Message-State: APuU4Z9CUNN++AZahUTgTrByMDeFPa/J5nVIOkdzO1RPon9KIH6H7RdU
 ZC2vnBFP6dFd6kxZM11PqrcyFr/rVVMMDOi0kmqEKoZ72ds5v4EAAy6WXjuyj9HS
X-Gm-Gg: AZFdTZe0ZHUAvmKwQ3wjiP2FaKRs6haVek9sdfe2s6MX7Wc4UNAr7SOI4FB/KTn8HFR
 wY0KWtKEjlM8BRC0N1wNmx5VnvR2ES25hLytjXGcjzLmNiQEM+Dr1U4ZE9qVvRHFNr8W5vOezuC
 ZMpy/ZTmtYrtPsdJQs1+6qTPPG40XvPsd9EIBX5uil8+coPzczzT49K5aYPHHFF3TUL/RXcVj8U
 /PIDQdLR7c7irlW1Q0VSf+405LYZpg+ijpV4RKJEH7/F5UAAf2wDuU5WAQVtws+AFxwbL0bPDsp
 IeSj9dkQuDsMddQtT/vkXzAgqy9gqAZLt2ZQ2McvuOWrZGa777N5JwOPFhbAfGz0yXlVbQwqdWt
 ZiEd4GuERaX7oFPtmY+wGdNT39F+ZB2BDUDeOI2tYI/jH0v/p/KbCO9rXc7b4uwmnwbYwlOt/lC
 c7sxpZXBJsR0C+LPl87swIahbS7nKCdp+T9idXE+BCHpuLLPTLkO/vzOfLiyUz1uPtLsf99JsXo
 EyNgHi5c52wGoabhy3xXKB7D+utz+eWLkmCeKZLyZiwzToZwzS2pVtw2ICKE0WLCZOl0FGxCHhf
 tqdZtx0mrWqPsfXab0eiCfrev2VPwkmvomhN2aoxV6Mb742RnWUU0eJesOgx7etpOjJP114lY9O
 tvCKqf+zBBxeB1uSXCxwulNAgwYaOeEY=
X-Received: by 2002:a17:90b:4490:b0:3b0:a7b5:c044 with SMTP id
 98e67ed59e1d1-3b41c7bbef0mr22004464a91.1.1796060374364; 
 Mon, 30 Nov 2026 09:39:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm56117068a91.17.2026.11.30.09.39.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:39:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:38:50 +0000
Subject: [PATCH 3/9] hw/ide/ich: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ide-resettable-v1-3-b4601db78a8d@gmail.com>
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>, 
 qemu-block@nongnu.org, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
pci_ich9_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ide/ich.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/ide/ich.c b/hw/ide/ich.c
index c7d50a1..99957f8 100644
--- a/hw/ide/ich.c
+++ b/hw/ide/ich.c
@@ -103,9 +103,9 @@ static void pci_ich9_ahci_update_irq(void *opaque, int irq_num, int level)
     }
 }
 
-static void pci_ich9_reset(DeviceState *dev)
+static void pci_ich9_reset_hold(Object *obj, ResetType type)
 {
-    AHCIPCIState *d = ICH9_AHCI(dev);
+    AHCIPCIState *d = ICH9_AHCI(obj);
 
     ahci_reset(&d->ahci);
 }
@@ -188,7 +188,7 @@ static void ich_ahci_class_init(ObjectClass *klass, const void *data)
     k->revision = 0x02;
     k->class_id = PCI_CLASS_STORAGE_SATA;
     dc->vmsd = &vmstate_ich9_ahci;
-    device_class_set_legacy_reset(dc, pci_ich9_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = pci_ich9_reset_hold;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
 }
 

-- 
2.53.0


