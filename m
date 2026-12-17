Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DE9606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=fotliI+f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJl6-0003SE-G7; Thu, 17 Dec 2026 17:15:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEQT-0008Al-Hm; Thu, 17 Dec 2026 11:34:12 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEQE-00024s-9d; Thu, 17 Dec 2026 11:33:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797522942; bh=yJKkZRDLI5h9hulcGsFPvtxTQ9jHfaIs14Mae8bucfI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=fotliI+fdTXSPsnE51ro5J4GJiF5jCloyW7TN57ag89Ev4pH74sGrm96HkonPL0Hd
 j17xOBXVTr4He7wKPyq4axF3qwhAdT0NFB8ir5g3IURpPtWKPh77EPVsgIWg9QSejw
 Cb9p3m6EbZjNBN6WTvpp/9RQT8VqnClQqbDTroE+c5xWmd6A8GIKdbrztKjM1zHRCj
 pLOAx5syMKPdawaMiByeeu1OWsrMjNZjKdI4m5Q7mdWYE6PvL3nZdegKKiWkW/S1ta
 6reIom0uPPdruG2Wqaor+N3z8U7XMN6Wd6dmpOjIqKioHRdw2TKnTN9Jlv5c7ZuUYz
 TPRqupQcMofIg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 064A01F0A5D;
 Thu, 17 Dec 2026 18:55:42 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 0403347BD28;
 Thu, 17 Dec 2026 18:55:42 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id D9AF2F0270; Thu, 17 Dec 2026 18:55:41 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Andrew Nguyen <xmphyr@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 37/52] hw/net/vmxnet3: at least one TX queue and RX
 queue
Date: Thu, 17 Dec 2026 18:54:58 +0300
Message-ID: <20261217155527.2551635-37-mjt@tls.msk.ru>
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Nguyen <xmphyr@gmail.com>

Previously, there was no check for a minimum number of queues when
validating a VMXNET3 configuration. Therefore, a migration state with
zero RX queues and zero TX queues would be valid, meaning there are no
interrupt indices to validate.

This change will require at least one RX queue and one TX queue. Although
there's no public specification for the minimum, zero queues just doesn't
make sense. Guest software doesn't tend to program zero queues and other
parts of vmxnet3.c implicitly assume a non-zero number of queues (e.g.,
vmxnet3_indicate_packet():1052).

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4729
Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Andrew Nguyen <xmphyr@gmail.com>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Message-ID: <20261203-4729-out-of-bounds-rx-interrupt-idx-v6-1-6a0a4066fcce@gmail.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
(cherry picked from commit 96ac69c9e9d38a139b98153bfe7a49b517abd7e3)
(Mjt: subject redatcted to refer to vmxnet3 device, not whole hw/net*)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/net/vmxnet3.c b/hw/net/vmxnet3.c
index 30a178d34e9..7e3d015dd0c 100644
--- a/hw/net/vmxnet3.c
+++ b/hw/net/vmxnet3.c
@@ -1398,17 +1398,18 @@ static bool vmxnet3_validate_queues(VMXNET3State *s)
 {
     /*
     * txq_num and rxq_num are total number of queues
-    * configured by guest. These numbers must not
-    * exceed corresponding maximal values.
+    * configured by guest. These numbers must be at
+    * least one and not exceed corresponding maximal
+    * values.
     */
 
-    if (s->txq_num > VMXNET3_DEVICE_MAX_TX_QUEUES) {
+    if (!s->txq_num || s->txq_num > VMXNET3_DEVICE_MAX_TX_QUEUES) {
         qemu_log_mask(LOG_GUEST_ERROR, "vmxnet3: Bad TX queues number: %d\n",
                       s->txq_num);
         return false;
     }
 
-    if (s->rxq_num > VMXNET3_DEVICE_MAX_RX_QUEUES) {
+    if (!s->rxq_num || s->rxq_num > VMXNET3_DEVICE_MAX_RX_QUEUES) {
         qemu_log_mask(LOG_GUEST_ERROR, "vmxnet3: Bad RX queues number: %d\n",
                       s->rxq_num);
         return false;
@@ -2420,11 +2421,21 @@ static int vmxnet3_post_load(void *opaque, int version_id)
         vmxnet3_use_msix_vectors(s, VMXNET3_MAX_INTRS);
     }
 
-    if (!vmxnet3_validate_queues(s)) {
-        return -1;
-    }
-    if (!vmxnet3_validate_interrupts(s)) {
-        return -1;
+    if (s->device_active) {
+        if (!vmxnet3_validate_queues(s)) {
+            return -1;
+        }
+        if (!vmxnet3_validate_interrupts(s)) {
+            return -1;
+        }
+    } else {
+        /*
+         * Device inactive: ignore incoming state. If the guest decides to
+         * later make the device active, vmxnet3_activate_device will overwrite
+         */
+        s->txq_num = 0;
+        s->rxq_num = 0;
+        s->event_int_idx = 0;
     }
 
     return 0;
-- 
2.47.3


