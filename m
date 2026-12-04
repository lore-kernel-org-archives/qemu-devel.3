Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5E0606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTfUDZel
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLBX-00022q-CK; Thu, 03 Dec 2026 23:46:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xmphyr@gmail.com>) id 1xZLBU-00022d-5i
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 23:46:12 -0500
Received: from mail-oi1-x22a.google.com ([2607:f8b0:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xmphyr@gmail.com>) id 1xZLBS-0000rZ-6g
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 23:46:11 -0500
Received: by mail-oi1-x22a.google.com with SMTP id
 5614622812f47-57309bd40b1so144188b6e.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 20:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796359568; x=1796964368; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OEbxyg4RCZalZsKU/hGvD1iPTG3YWpeHuVvI+ZFQt2c=;
 b=QTfUDZelEApwLQyNkYU3cbvHZ3xs3kAGLhgJf9lE6ftE08ycHEqLOeAUiPdiXcGldW
 lQtE9Xx+MW18N/+IuDoNdCRUXPa8P+IXCZ5O/QOxkJGLtwosp9agHaGEiV1W7dHd73CX
 pdnOcKkJqma+TkQX94fwqQI9q3iRJ7j5Dc1+MbHZlMK0PDTnNGZ4ptfoqicQ3klsTVVE
 h6+3u6gIwkyM20sWLLEEeWLPKjqTDVL6QIT+nXcYORqj4SQaDqubfJy7zsmsXdhPBZFv
 8KQMW8LgkbNJZuSp2G2skpGS/OgnP32xiHiL2rZQtDeqICEOoai5TtW6xqhwy7PeGv4K
 hHMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796359568; x=1796964368;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=OEbxyg4RCZalZsKU/hGvD1iPTG3YWpeHuVvI+ZFQt2c=;
 b=VrF1abW/7lhzQJuM3qApZzFvN/OHqxUrWgT48AjpZ2rD03odtjxOi1E3FC7Fzp4A3j
 PKm7AKTi/xlDXxz6GSBiUJcPDhkPbC6PX6yrGZ9PwL5RueU2AqP+iVrpVJGYT5agKgCh
 nGkQxYJ20IxxplvohwEUOxHJeIGgPHPvnFA3EPP5AlKnQOKoXpscZE4g+j8ehuOFERIW
 gZtQKa6PGmjLl61jSCFq8zrybwDiy5YUlkviVJ9foNI9MEs9Fs1lD5k6eYTVUB1NZd5/
 2fOL02xu9YzRGwbrzVf8yHnOGXJe6wtSoejpR+UJlG4OR2L/pss72dJ78GqI4wURDk2O
 cYjQ==
X-Gm-Message-State: APuU4Z+aEjX+SPCqDEnft3dBmYaJUe0KTDS9mchGbFRY3kGKOVcTvV9y
 xjYz9poan7o65bkBBpbK+HjtmIh1rg30RtjnvEreQaH24NIaJ8yAaJ7wPe7K03ZT
X-Gm-Gg: AZFdTZdsMFroQM64AFM586ZVsDN774KuLX7LzgiHMmSmVtnx8zgr7ftN6WUhfpmN/Yw
 L3C0CxPLv29LEUUenIoSzdcg4UkdS19V6XUSksaYXgDcrVeSkg5E+zZ/5fdDiBJSjoNCbEo8Xbm
 q1zf98bDfPHa0PUCGaIShx8TFMXwqQcC6xFCWQgO0HQ2anNNIgng1m3MXCoF0qNiLkN/Sl+vETH
 wh0/OtzY/8Bi8tvmrGjxy4+98pVvEBynegyxENSO8DX4sA0+ePzMgRXp8fo5DnXQ6TWTskoECt6
 F552ZChcb0PT07mZJMxORSCPu5DFzYjDerKzc8NBKnX+xm06XIpOtZL3sZv2KckNsteeTRVDayN
 c3TJCEeeU5e8NYA0fgmjvodP4hguj+uupZM5eQQdXLM9TebFfbb1OiB8+WHFzCcNkT5LBd7rzeo
 cRGQd6QckEo9QdBONw9LJvQDjAJwVetir4totb/mdgX2zRLJHLAjYt0AD9ZnlBT27aeM7EVm3DV
 HbpKEv7H93wFsZoMkJnS6xAdbL4LlH0aHoFqvmJqhl7EuT/Ibv4voL2V+Ngv38rKbP/DuwpmVRg
 VQfOgo8Q4P42rUI3K6N+X09YJOYe0dKPD1Ig2PlJXkkY6JU=
X-Received: by 2002:a05:6808:190b:b0:576:217a:6740 with SMTP id
 5614622812f47-57f205c5400mr1020492b6e.22.1796359568454; 
 Thu, 03 Dec 2026 20:46:08 -0800 (PST)
Received: from [127.0.1.1] ([2605:ad80:33:509c:73d0:9fe4:54b8:ac0b])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f66752csm815152b6e.3.2026.12.03.20.46.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 20:46:06 -0800 (PST)
From: Andrew Nguyen <xmphyr@gmail.com>
Date: Thu, 03 Dec 2026 22:44:36 -0600
Subject: [PATCH v6] hw/net: at least one TX queue and RX queue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-4729-out-of-bounds-rx-interrupt-idx-v6-1-6a0a4066fcce@gmail.com>
X-B4-Tracking: v=1; b=H4sIADNFEmsC/5XOu27DMAwF0F8JNJeFXialTv2PooNjSYmAxgrkB
 xwE/vfImQRPLjhdgji8Tzb4HP3Avk5Plv0ch5j6EvDjxLpr2188RFcyk1yiEKIBTdJCmkZIAc5
 p6t0AeYHYjz7n6T6W8wXIOLQtOaPJsSLdsw9xeX/5+S35Gocx5cf76Sy27f/8WUAZ1MYKwiZg9
 325tfHvs0s3tvmzrEypj5kSOHROGO87HRTavalq82BPtfU0ThEFrc6e701dm+aYqYvJlQ0kNJe
 WaG82lan4MbMpZkDnCNGgN64213V9Ad77L1cmAgAA
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Andrew Nguyen <xmphyr@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796359563; l=4587;
 i=xmphyr@gmail.com; s=20261115; h=from:subject:message-id;
 bh=WfFR1YXma3Nx/ksGacibbbFkd3dDsMa5UTERBQS5N4M=;
 b=zx61jWKStORQLbfLGjDowl88OIQi9gmGBkHfNWprPctljQzQrpz7sBf/a5XgJIxWyB8Lq6Sfm
 VLU5mYtzTekB+hMh3hH84NZmlmVNeOmcZuJdxbznPv6gVWFN1iCFyZ/
X-Developer-Key: i=xmphyr@gmail.com; a=ed25519;
 pk=NNmtCKBlfBcUb+tQiMXr0u4Z3W1r0gSDovSDVTzPWXE=
Received-SPF: pass client-ip=2607:f8b0:4864:20::22a;
 envelope-from=xmphyr@gmail.com; helo=mail-oi1-x22a.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
---
This is a resolution for issue #4729: 
https://gitlab.com/qemu-project/qemu/-/work_items/4729. The issue is that
a VMXNET3 configuration with 0 RX queues is loaded. When one of these RX
queues is accessed anyway, say, rxq_descr[0], it could have an invalid 
interrupt index that was never validated in the first place.

Signed-off-by: Andrew Nguyen <xmphyr@gmail.com>
---
Changes in v6:
- Moved check for active VMXNET3 device to post_load
- In post_load, if the VMXNET3 device is inactive, set some fields to 0
- Link to v5: https://lore.kernel.org/qemu-devel/20261130-4729-out-of-bounds-rx-interrupt-idx-v5-1-f6dd76686e8d@gmail.com

Changes in v5:
- Check that the number of queues is not 0
- Ensure that the VMXNET3 device is active before throwing an error
- Link to v4: https://lore.kernel.org/qemu-devel/20261128-4729-out-of-bounds-rx-interrupt-idx-v4-1-039f71402977@gmail.com

Changes in v4:
- Edited commit message to be more meaningful
- Link to v3: https://lore.kernel.org/qemu-devel/20261125-4729-out-of-bounds-rx-interrupt-idx-v3-1-18d377f43be0@gmail.com

Changes in v3:
- Deleted the v1 commit
- Link to v2: https://lore.kernel.org/qemu-devel/20261124-4729-out-of-bounds-rx-interrupt-idx-v2-0-cd18eec4f369@gmail.com/

Changes in v2:
- vmxnet3.c: undid v1
- vmxnet3.c: when validating the queues, not interrupt indexes, check for minimum of one
- Link to v1: https://lore.kernel.org/qemu-devel/20261115-4729-out-of-bounds-rx-interrupt-idx-v1-1-164891765f6c@gmail.com

Changes in v1:
- vmxnet3.c: changed the RX queue interrupt index validation for loop to a do-while loop
---
 hw/net/vmxnet3.c | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/hw/net/vmxnet3.c b/hw/net/vmxnet3.c
index 24c551a054..c5c0fdd847 100644
--- a/hw/net/vmxnet3.c
+++ b/hw/net/vmxnet3.c
@@ -1382,17 +1382,18 @@ static bool vmxnet3_validate_queues(VMXNET3State *s)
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
@@ -2405,11 +2406,21 @@ static int vmxnet3_post_load(void *opaque, int version_id)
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

---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261115-4729-out-of-bounds-rx-interrupt-idx-78d69a7d847d

Best regards,
-- 
Andrew Nguyen <xmphyr@gmail.com>


