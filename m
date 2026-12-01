Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5BD606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 05:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPiamtO8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYGbg-0008R5-H3; Tue, 01 Dec 2026 00:40:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xmphyr@gmail.com>) id 1xYGbf-0008Qx-0t
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 00:40:47 -0500
Received: from mail-oo1-xc31.google.com ([2607:f8b0:4864:20::c31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xmphyr@gmail.com>) id 1xYGbd-0002xp-8N
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 00:40:46 -0500
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-716d052dc23so5535694eaf.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796103643; x=1796708443; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WqzvFqoxUugqag2w/vV3GzjChJqWjrJNBAxKFWXPPYg=;
 b=YPiamtO8TrZm2kEbH94qC5ySFK0a89zHXVgwdRT0bv6sT0M0Hn6XrBjqMpX2s0T4am
 hzt8vu4DAujfY5YfFKRR1t+Osb0b5cXEQ5dwKUHkwjqoaL1Zt60e1UbKpEuwVXDDgUan
 sZpNdLYiq+Hpa4roWN43IQd0HS5Y188s4UnoGsRlTYDd2/SfjPnhlXIuzplPAza3Zbeo
 Nth2X4rdSHkIKs+Gnxy2JfbtyuJbbj/EO1JMnXp0dhNdwfX1CtNUFE2uo4AlKY/S9ET8
 Zit+R8vyoKDarN0OUj+Ty+wpcXtLyo00Vrjt82tkURUfzTY90yn5c4ic084q0Kg3PJ0u
 VzEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796103643; x=1796708443;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=WqzvFqoxUugqag2w/vV3GzjChJqWjrJNBAxKFWXPPYg=;
 b=0xVkrGrA8kkTKZ9pJxywjPImx2KlXUtezGGlhHcBpSXsNCMcVjMI3mCgMkQ2k7L73l
 v2eDh03wAdBlEiFQex3QvgfT5vtegkM9/YDTKHmkzIsGC+zrKxplQuTZQ5tnydG8SM1c
 J0UT066OO2p0pLa/dGvAIUs6IEx24ERj9oMovGWp609RAtwOMfAvWwSIGIlJ8OlYhNW+
 dH+PGvfenGxxO4MvppSix68ovXtioUr8ycOqW9ssyDs7wgrv5tdyrJrHy2z9U8DlQ3rS
 eYVrpcWw0B3+6IJWniHeyoViTlVyo1P/Z8/BFBFJ/yoiRzlIEkD01h88i66bRbgi1+bB
 FCvw==
X-Gm-Message-State: APuU4Z+NsZ2WvuzsT/flk+Ieat3ZuHmdUCFCSfi9sRRveWkKVLsc4JyB
 YRrNzNQCe5qe9ebzQgaICced0+A+MRQ3+kqiB3LxYWp+x8xTgdF3+nRy/L9v5cdW
X-Gm-Gg: AZFdTZfZDJMPEIL1iPcwZGq9l07sUvzyUPdoA9zjHV0M1p+RSqkHCN4zn4ZAP/B7uoH
 J6kTj/2iiHsI/cgAF0UBu/BKZOKAdqUo2GJg3dmfqET/NT+cUHdTh/KFYjff88XMPWWHTLjP54m
 dC+HID71C8OjwV/Rra4TqdJFAzwP/0KlmhaLmAMtgzbuJtoRWDrz/8h7hRxoWsa8d09JaHrsNHm
 uLPIKRYHjmdoZ4p7peX13X0cVfh25M/BfMRdEndprnCsIN6QixuXnjHtL/Maa/RbPJNiwgKYW9E
 91MwbNIduBfxbUf7P4HG711DCgb+pVCS2nqJC+ymg3LXJrPMXwB+oKkHz8u84r8vuwQGX0PmgbM
 P0x26O/RQYsXXvyi6BslWyzlyrrpNnDM9C5oIjSnyD7skIGXkA5wpWjBdeRkjhLv13K6aSWdDf7
 RQQxX4hzAirXhPai/ipqD0P6fRNbQzBdzEnphaubiTeLOYxJ611KuOO3/ZbYLIA0vP6p0vMVczg
 IHRnoXPPZLGdLgQiaM52DmnjWw07UPl4yr+MHPVzRaeCHHR6+Nk+pzaECy/SY2kSHkI9PJJw3dP
 PQkNPbjUqe+nfzM7H84KxXyr7g==
X-Received: by 2002:a05:6820:2488:b0:70a:347e:4e9f with SMTP id
 006d021491bc7-71b3952cb48mr24745002eaf.59.1796103643402; 
 Mon, 30 Nov 2026 21:40:43 -0800 (PST)
Received: from [127.0.1.1] ([2605:ad80:33:509c:e6d4:f0e7:1076:e7c8])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168c1bc5sm24274869a34.6.2026.11.30.21.40.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 21:40:42 -0800 (PST)
From: Andrew Nguyen <xmphyr@gmail.com>
Date: Mon, 30 Nov 2026 23:40:24 -0600
Subject: [PATCH v5] hw/net: at least one TX queue and RX queue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-4729-out-of-bounds-rx-interrupt-idx-v5-1-f6dd76686e8d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMddDmsC/5XOPW7DMAwF4KsEmstCfxalTr1H0cGRqERAYwWSb
 bgIfPfKmYxMLjg9gvj4HqxSSVTZx+nBCs2ppjy00L2dmL/2w4UghZaZ5NIIITrQKB3kaYQc4Zy
 nIVQoC6RhpFKm+9jOF0AbjOsxWI2BNeleKKbl+eXru+VrqmMuv8+ns9i2//NnAW2Mtk6g6aLxn
 5dbn37efb6xzZ/lzpT6mCmBgw/CEnkdlXGvptqbB3uqracNCjFqdSb+auq9aY+ZuplcuYhCc+k
 Q9+a6rn/8RaNJ0gEAAA==
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Andrew Nguyen <xmphyr@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796103641; l=3565;
 i=xmphyr@gmail.com; s=20261115; h=from:subject:message-id;
 bh=cUQ/FTTECsXV0BoJbEN4oHE/uJEVkz7Aew/q4JhVDrA=;
 b=rqW+kxr9cNI5iNU0yfoW+BSJvXUAk+ha30BjnxO24V9TQA5F0yechmVnOqi8fWXdXLpH4v9q/
 kOPTihR6UuaAyAoFKYdoJFLytyXcA7Xz/Fm8/zPL9VUsYomxj+QYP9o
X-Developer-Key: i=xmphyr@gmail.com; a=ed25519;
 pk=NNmtCKBlfBcUb+tQiMXr0u4Z3W1r0gSDovSDVTzPWXE=
Received-SPF: pass client-ip=2607:f8b0:4864:20::c31;
 envelope-from=xmphyr@gmail.com; helo=mail-oo1-xc31.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
 hw/net/vmxnet3.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/hw/net/vmxnet3.c b/hw/net/vmxnet3.c
index 24c551a054..5e3e7efccd 100644
--- a/hw/net/vmxnet3.c
+++ b/hw/net/vmxnet3.c
@@ -1382,17 +1382,20 @@ static bool vmxnet3_validate_queues(VMXNET3State *s)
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
+    if ((s->device_active && !s->txq_num) ||
+        s->txq_num > VMXNET3_DEVICE_MAX_TX_QUEUES) {
         qemu_log_mask(LOG_GUEST_ERROR, "vmxnet3: Bad TX queues number: %d\n",
                       s->txq_num);
         return false;
     }
 
-    if (s->rxq_num > VMXNET3_DEVICE_MAX_RX_QUEUES) {
+    if ((s->device_active && !s->rxq_num) ||
+        s->rxq_num > VMXNET3_DEVICE_MAX_RX_QUEUES) {
         qemu_log_mask(LOG_GUEST_ERROR, "vmxnet3: Bad RX queues number: %d\n",
                       s->rxq_num);
         return false;

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261115-4729-out-of-bounds-rx-interrupt-idx-78d69a7d847d

Best regards,
-- 
Andrew Nguyen <xmphyr@gmail.com>


