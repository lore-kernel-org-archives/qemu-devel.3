Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C4C606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIiV4nnr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYde-00037A-VM; Fri, 18 Dec 2026 09:08:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeYdP-0002vj-D0
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:08:39 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeYdO-0007xe-1C
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:08:35 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3615261EAE;
 Fri, 18 Dec 2026 14:08:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5387D1F000DB;
 Fri, 18 Dec 2026 14:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797602912;
 bh=zf5ppi2teIHh97kn4uw3WTJifd4Yq00Q4xRpdEtBweI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=kIiV4nnrK6VWqe9bfqCfafgpMDXj2GDQ8GitJIQXCLkbV7FJWXIoxjBco0q/y5cEQ
 5mRiMuPScF6xp6m0lQksHJ05k8XGyvoQmJCnvv1DjAxaXYkOE982IlL7gDyLFQGOHD
 nTgmRty0GmOObzx9mzI1Zj1iQrPNNxQx8jD2o01iIiz+mLEPzIs1WncrrFkXJDMT5s
 diuXvpaes+AjA+54rsdKsm/s9ZH8KoTBF9CEbxCQaYsJlgdBDG7SEQHpyUE1KrB+5Z
 fv8oseyIkYGj77bQq8B4P6hQ/4yVgLotrlPKxAzd7rk7eVpZHt5oBqpQZZgAq5AB2n
 TVMT6YsfBqKdA==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Mr Lalley <mr_lalley@yahoo.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Helge Deller <deller@gmx.de>,
 BALATON Zoltan <balaton@eik.bme.hu>, Keith Monahan <keith@techtravels.org>
Subject: [PULL v2 7/7] hw/misc: Harmony sound registers now handled by harmony
 driver
Date: Fri, 18 Dec 2026 15:08:15 +0100
Message-ID: <20261218140815.17593-8-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218140815.17593-1-deller@kernel.org>
References: <20261218140815.17593-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=deller@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

No need to handle the LASI AUDIO registers here.

Signed-off-by: Helge Deller <deller@gmx.de>
---
 hw/misc/lasi.c | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/hw/misc/lasi.c b/hw/misc/lasi.c
index 76029804e1..d4ef832af1 100644
--- a/hw/misc/lasi.c
+++ b/hw/misc/lasi.c
@@ -86,13 +86,7 @@ static MemTxResult lasi_chip_read_with_attrs(void *opaque, hwaddr addr,
         val = s->iar;
         break;
 
-    case LASI_AUDIO ... LASI_AUDIO + 0xFF:
-        /*
-         * Harmony audio not yet emulated.  DIAG (0x3c) reports a running
-         * sample clock, which HP-UX 9 checks before using the beeper.
-         */
-        val = (addr == LASI_AUDIO + 0x3c);
-        break;
+    case LASI_AUDIO:    /* handled by harmony audio driver */
     case LASI_LPT:
     case LASI_UART:
     case LASI_LAN:
@@ -164,8 +158,8 @@ static MemTxResult lasi_chip_write_with_attrs(void *opaque, hwaddr addr,
     case LASI_LPT:
         /* XXX: reset parallel port */
         break;
-    case LASI_AUDIO ... LASI_AUDIO + 0xFF:
-        /* XXX: Harmony audio is not emulated */
+    case LASI_AUDIO:
+        /* handled by harmony audio driver */
         break;
     case LASI_UART:
         /* XXX: reset serial port */
-- 
2.54.0


