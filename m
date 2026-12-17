Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB27606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=TCnlokdj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJh9-0000nW-4A; Thu, 17 Dec 2026 17:11:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEOo-0007r1-0I; Thu, 17 Dec 2026 11:32:31 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEOc-0003Mq-Ax; Thu, 17 Dec 2026 11:32:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797522936; bh=WNu3qjxTwAKkJDY7ZnZLOplvZO38MEkfpcppq4nqxXU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=TCnlokdjUnx06uBRwmZ0HIc6Id4izAr2sMkaRYngOuIVOZNFhHLYVCizLKxSITuJz
 cddiSVRJO6EBExdRWTr+TxzrXvx3oDoGGEZCmFtgPVUpGidUH8qD659k1HEqyfOWdq
 5glT8jE3D4AcU5r/s+RAdpiWfBpk0sb8+2GUFamVT3hyIXVvGUH1wm38quDJnGi47b
 BBxARTJ31yJKSoQqoVv11ij0Il79uAhqyyqNkmCLay2Pgl8YW0mp4AqiCiXv3fNPdO
 WFIdFosgaUNOu/EzjkqKZU0MLEEZ1iso9PQ8Ul1qaeeABFTCu9u2z96dTuFDiLZ8hm
 QOa8i7CN/gATw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id CF6751F0A16;
 Thu, 17 Dec 2026 18:55:36 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id CD06847BD02;
 Thu, 17 Dec 2026 18:55:36 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id C3972F022A; Thu, 17 Dec 2026 18:55:36 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 02/52] hw/misc/mac_via: register VM change state
 handler once
Date: Thu, 17 Dec 2026 18:54:23 +0300
Message-ID: <20261217155527.2551635-2-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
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

From: Peter Maydell <peter.maydell@linaro.org>

In the mac_via post-load function we register a VM change state
handler callback, which is a one-shot (it deletes itself when run).

However, loading twice before the VM resumes means the post_load hook
adds the handler again, overwriting the old v1s->vmstate.  This can
result in a use-after-free on resume because the first-registered
callback does not delete itself (which is permitted) but the
second-registered callback (which is not).

Follow the pattern used by vapic.c and only register the callback
if it has not already been registered.

Cc: qemu-stable@nongnu.org
Fixes: eb064db94ccd62f054 ("q800: add a block backend to the PRAM")
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261127144439.627586-2-peter.maydell@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
(cherry picked from commit 93e8960718e5aef36a1146831c673d428fa87367)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/misc/mac_via.c b/hw/misc/mac_via.c
index 03b1feda505..11afe1aacc7 100644
--- a/hw/misc/mac_via.c
+++ b/hw/misc/mac_via.c
@@ -1192,7 +1192,7 @@ static int via1_post_load(void *opaque, int version_id)
 {
     MOS6522Q800VIA1State *v1s = MOS6522_Q800_VIA1(opaque);
 
-    if (v1s->blk) {
+    if (v1s->blk && !v1s->vmstate) {
         v1s->vmstate = qemu_add_vm_change_state_handler(
                            via1_postload_update_cb, v1s);
     }
-- 
2.47.3


