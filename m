Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF59606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 04:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dC/e3M2k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf8S1-0002xU-6j; Sat, 19 Dec 2026 23:23:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf8Ry-0002x3-Mb
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 23:23:10 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf8Rx-0007RY-7O
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 23:23:10 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9CF42600FF;
 Sun, 20 Dec 2026 04:23:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 567831F000DA;
 Sun, 20 Dec 2026 04:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797740588;
 bh=b+pCmeUZFRXZQGYv5DsRCXKj3K6TnYmxxs6H8wTLcmA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=dC/e3M2k2rX/p4wi+Ei0Hvmj2fqXrOuYxzqyCWraK6lPtjO8yNo7eC6B0mCLzMQE5
 AQkMxZgmTmlC8UCCdgAE5dtoqyrk/D79pywct2yU0XdHQ08eQ6d71L+vCNZTdemZmz
 54JMUVpi1C3e8VWHEjo+CGPSAeuSau9K5C/D5coVHUho3h/pyHfoOX9r0B8MHYKYT8
 4sVUdyDzIrv/Rf/1kmN+ubRZjkwV3/RSrjboAmONUge/pOPiKGtXz1E4rzO0edDyOy
 pfp3DZJLS/zVa49i3hKQMUdM2bmlQ8K68TQCU5Yd8ytdmImfBvEhEDiSiGYOS9FMIZ
 Jmeh2plUfe//Q==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>, Keith Monahan <keith@techtravels.org>
Subject: [PULL 1/1] hw/audio/harmony: don't fail without a sound card
Date: Sun, 20 Dec 2026 05:23:04 +0100
Message-ID: <20261220042304.5127-2-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220042304.5127-1-deller@kernel.org>
References: <20261220042304.5127-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keith Monahan <keith@techtravels.org>

Fixes the s390x regression: QEMU refused to start when no stream
could be opened. Warn and continue. Don't retry on reset.

Signed-off-by: Keith Monahan <keith@techtravels.org
Signed-off-by: Helge Deller <deller@gmx.de>
---
 hw/audio/harmony.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/audio/harmony.c b/hw/audio/harmony.c
index 613d9aa85e..828ad9e95c 100644
--- a/hw/audio/harmony.c
+++ b/hw/audio/harmony.c
@@ -17,6 +17,7 @@
 #include "qemu/osdep.h"
 #include <math.h>
 #include "qemu/bswap.h"
+#include "qemu/error-report.h"
 #include "qemu/log.h"
 #include "qapi/error.h"
 #include "hw/core/irq.h"
@@ -552,7 +553,8 @@ static void harmony_open_voices(HarmonyState *s)
         .big_endian = HOST_BIG_ENDIAN,
     };
 
-    if (s->voice_out && as.freq == s->freq) {
+    /* no retry of a failed open at the same rate */
+    if (as.freq == s->freq) {
         return;
     }
     s->freq = as.freq;
@@ -824,10 +826,10 @@ static void harmony_realize(DeviceState *dev, Error **errp)
         return;
     }
 
+    /* not fatal: without a voice there is no sample clock, DMA idles */
     harmony_open_voices(s);
     if (!s->voice_out) {
-        error_setg(errp, "harmony: initializing audio output failed");
-        return;
+        warn_report("harmony: no audio output voice, playback will stall");
     }
 }
 
-- 
2.54.0


