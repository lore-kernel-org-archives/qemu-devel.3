Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904E6606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=T7HO/m38
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeG82-0002it-F2; Thu, 17 Dec 2026 13:23:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEBc-0004Tp-E5; Thu, 17 Dec 2026 11:18:56 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEBQ-00078J-Cr; Thu, 17 Dec 2026 11:18:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523012; bh=ZAfX0Sv4nhTGKVWMebaMbGWaYOQ523bLJNFatEzyy8o=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=T7HO/m38rG/B7Jdo3S9XFTVTQqsdMmrK54J46k8lRAdd2GvfvKBXZIzkLQTqM/X8N
 DgzMgOaq1i8L6AjH6SGteV7S4SstwrJD5itzuew+IRiHFbRLdfN3qDzD9CzHDxPI/H
 uWPmPM9Nep+irRL08FkJhlZ5QlQ6N5QQIS2ULl/Kcl9IffDziHz0wxvgUTTHX8BaKo
 wUh+R+YpfRwkKry+yCg7AgTthtmNIrRw0QuvDpkvfc2NKKPBGt5+nrypHDVfVepQT5
 GDsfhkckeJc0MuBmMakXPhAUuQx9sU1NhFtzx4ZuqMb/mTmMJL+itbzob2qOD+zf7b
 KplXjgIPuwmFg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 291DA1F0A85;
 Thu, 17 Dec 2026 18:56:52 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 26D0747BD3D;
 Thu, 17 Dec 2026 18:56:52 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 1D951F0294; Thu, 17 Dec 2026 18:56:52 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 02/56] hw/sd/sdcard: Fix incoming migration of SPI
 mode cards
Date: Thu, 17 Dec 2026 18:54:56 +0300
Message-ID: <20261217155557.2570656-2-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

sd_vmstate_pre_load() powers up the card when the OCR state is not
part of the migration stream. Since commit b66f73a0cb31, SPI mode
cards are already powered up at reset, so the incoming migration
of a machine with an SPI mode card aborts in sd_ocr_powerup():

  Assertion failed: (!FIELD_EX32(sd->ocr, OCR, CARD_POWER_UP)),
  function sd_ocr_powerup, file sd.c, line 409.

Only power up the card if it is not already powered up.

Cc: qemu-stable@nongnu.org
Fixes: b66f73a0cb31 ("hw/sd: Add SDHC support for SD card SPI-mode")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Message-ID: <20261123225349.54981-5-philmd@oss.qualcomm.com>
(cherry picked from commit b04f29e78cc2581266fa4d1c78d57525e8f7791c)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/sd/sd.c b/hw/sd/sd.c
index 6402355b403..3994459c1c2 100644
--- a/hw/sd/sd.c
+++ b/hw/sd/sd.c
@@ -1067,8 +1067,11 @@ static int sd_vmstate_pre_load(void *opaque)
     /* If the OCR state is not included (prior versions, or not
      * needed), then the OCR must be set as powered up. If the OCR state
      * is included, this will be replaced by the state restore.
+     * In SPI mode the card is already powered up after reset.
      */
-    sd_ocr_powerup(sd);
+    if (!FIELD_EX32(sd->ocr, OCR, CARD_POWER_UP)) {
+        sd_ocr_powerup(sd);
+    }
 
     return 0;
 }
-- 
2.47.3


