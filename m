Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4BF606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=LyZQwAlb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXrdx-00079v-CZ; Sun, 29 Nov 2026 22:01:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXrdg-00077V-Eu
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:01:17 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXrdb-0002Tz-RF
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:01:11 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so11739851d50.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796007663; x=1796612463; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aT/Aex8XtBijhTgo4Umln1hnIErzV+Lwp+P+JE9QP5c=;
 b=LyZQwAlbPvYG0kjGs26D4FRJQNigie+NIFA8e8CLG5almn9pIjnbphnFMEDTTQC4Mx
 Tf7rtRh3EiEkZpKLdMF1fYPjKHPI3EdUJ0tCODG3VZwiYTy7kB519lFI2gbER7u/zUou
 keto4p3ha0MKBAzKP3a5BaJPjZyd1+SF8ihaCJq0FWIfsNmqWvJ4Ga53qee/D9bJbuEi
 Z41EQg3gm3K5hDltJOIa9JMkwweKIF8AijrY5i9ETjwCM8rim0R1hEIPrQwbCWtmYjSk
 SvSbhFfQ8/Hd4vrALFhvEpHwXVq29dCTvlwcX7fYz1Rd8olFzxwttMuOEktUxX13yrIk
 Kndg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796007663; x=1796612463;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aT/Aex8XtBijhTgo4Umln1hnIErzV+Lwp+P+JE9QP5c=;
 b=h1MgVqYzrN+BmD9D1HsDqkzXpI3f1MftAkP/3VkqvV9xWHJ/FiHXnOSqxJbd1A0l6G
 HqndTk1MDdnamgy86QlTlyp9FCWy8Mya0bAZM2k2kAU9OMB2VzNyqSDgo12mXWmUB00g
 W5ihHzAPQzzpkWeRlN+BqtGxVBCHS4UhDDnjXfB/i3G2djmiK7xv6QOecvTqX9mI9eB1
 pJYOl2Ja8+J5Vj6CIBA1ZORtGzfeBB3Pr2CnGAIdhSBdZH7OBWYCpC4yCqxnLzPMWePM
 Z17MV3VkqzD3OD6k1YekJZanHScgdRFhfUbH0P84aTvbwBx3Mrm6pgx9gQ4awhC1H6Dv
 XLXg==
X-Gm-Message-State: APuU4Z/lT6GVofQTPp5WG0ac8iYIVBoyoelw5mF/qvNkfOSowbO1kBt4
 jdpZl3eIQoEZ9+N4A6K5pOOyr48PS9JsSbH46ZIMPAFSeyMgv8i35LnZ6/EQnUkFiQs=
X-Gm-Gg: AZFdTZeCWPtqrlTWwfYy0ry8Qog2Ve3QSZRYg3TGomlAzLV9d544yTXcxAknA7NKmBB
 XOOK0fb+/d7xl+kYQu7mLPrnHKam/Y/pLugSnq6LaG69Unl5gJDw3424WlsKjdMQl2R0vygjtWV
 q1GE/6uQBFcBS3vX+RHiHE5cMyKRVSKjEeBPu9mFJOv7/nb4M50JHx1nBIBVqxoOtObwZZjL1us
 Y+ZYKJprMFUrfO6uUPwwm5nUSaS363J0oijbu4KExgBk7pJexfILLQfF8bnXOw5uupjlS675kAi
 Xx9rws/GZ0IaPoBJRaTA0yCQl94Rojelr4n4gceG+trZXwfv4FonsGm4AIZz9mYbz0azbkBqh25
 VYuEUkJifZc7BstEcWZFIhr2TQMqc8gst/gSKIj1UGYj58rFbta/SVD40ti/p92EyyvJtnrdgWi
 M3YZMElSuDmkuKK0snspTBrT5QZDQ9FzSVhLlOGDI+8FQbXX6w9ZI+5zojLKlExp0wwxemGWq91
 FzYSNEWF1PaeNQCIFtbEXSVfwjdFgGMxT1WnZdsnA9IlWAx2gZ38gXq38qsSLKvAc8gKyp5dSRX
 XuOksNtuOabD2glGYDSKUqRBNnx5ljg7SbI0x40n0xtdt17yT2m/DwI+9+/EnFwbDOGFWwF+s7y
 eUnoQGZ+U
X-Received: by 2002:a05:690e:11cd:b0:67d:f1f8:d150 with SMTP id
 956f58d0204a3-67df447fd8bmr9877136d50.112.1796007663401; 
 Sun, 29 Nov 2026 19:01:03 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:eabe:45df:5245:bacb])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67e6aeb61d7sm4305038d50.3.2026.11.29.19.01.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:01:03 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sun, 29 Nov 2026 21:00:35 -0600
Subject: [PATCH 2/2] hw/ufs: Add minimal model for M-PHY TX/RX FSM states
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-ufs_fixes-v1-2-cd67a74b1ae3@oss.tenstorrent.com>
References: <20261129-ufs_fixes-v1-0-cd67a74b1ae3@oss.tenstorrent.com>
In-Reply-To: <20261129-ufs_fixes-v1-0-cd67a74b1ae3@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Jeuk Kim <jeuk20.kim@samsung.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 qemu-block@nongnu.org, mps@arvanta.net, tgamblin@baylibre.com, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb132.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a minimal model to track the M-PHY TX/RX_FSM_State so DME reads of
it return a value other than 0 (DISABLED). The following 3 states (along
with transitions between then) are modelled: DISABLED, HIBERN8 and SLEEP.

Some Linux drivers poll TX_FSM_STATE regularly (before/after
hibernation) and expect to see something other than DISABLED. This
spams the dmesg logs with prints like this. This patch gets rid of these
prints.

[   25.827278] ufshcd-spacemit c0e00000.ufshc: ufs_spacemit_check_hibern8: invalid TX_FSM_STATE, lane0 = 0, lane1 = 0
[   25.827327] ufshcd-spacemit c0e00000.ufshc: ufs_spacemit_check_hibern8 error

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 docs/system/devices/ufs.rst |  8 +++++---
 hw/ufs/ufs.c                | 14 ++++++++++++--
 hw/ufs/ufs.h                |  1 +
 include/block/ufs.h         | 10 ++++++++++
 4 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/docs/system/devices/ufs.rst b/docs/system/devices/ufs.rst
index c493806d53..7f3dc0e5ff 100644
--- a/docs/system/devices/ufs.rst
+++ b/docs/system/devices/ufs.rst
@@ -80,9 +80,11 @@ Limitations
 ===========
 
 * UniPro and M-PHY are not modelled. Only the UIC commands needed for
-  link startup, DME attribute access and hibernation are handled; DME
-  reads return fixed values, and DME writes, power mode changes and
-  hibernation do not change any link state.
+  link startup, DME attribute access and hibernation are handled. Most
+  DME reads return fixed values; and DME writes, power mode changes do
+  not change any link state. M-PHY FSM state is modelled with 3 simple
+  states (DISABLED, HIBERN8 or SLEEP) and DME reads for this return
+  the current state.
 * Only the ``QUERY TASK`` and ``ABORT TASK`` UTP task management
   requests are supported; other task management functions such as
   ``LOGICAL UNIT RESET`` return ``TASK MANAGEMENT FUNCTION NOT
diff --git a/hw/ufs/ufs.c b/hw/ufs/ufs.c
index 4a5b07b102..cfb449cf7a 100644
--- a/hw/ufs/ufs.c
+++ b/hw/ufs/ufs.c
@@ -394,12 +394,16 @@ static void ufs_process_db(UfsHc *u, uint32_t val)
 }
 
 /*
- * Return canned PA layer attribute values. The emulated link has no PHY, so
- * these are purely declarative: u->params.num_lanes in HS-Gear 4, FAST_MODE.
+ * Return canned PA layer attribute values, except for M-PHY FSM state
+ * which is tracked by u->mphy_fsm_state. The emulated link has no PHY,
+ * so these are purely declarative: u->params.num_lanes in HS-Gear 4, FAST_MODE.
  */
 static uint32_t ufs_uic_dme_get_value(UfsHc *u, uint16_t attr_id)
 {
     switch (attr_id) {
+    case UFS_ATTR_MPHY_TX_FSM_STATE:
+    case UFS_ATTR_MPHY_RX_FSM_STATE:
+        return u->mphy_fsm_state;
     case UFS_ATTR_PA_AVAILTXDATALANES:
     case UFS_ATTR_PA_AVAILRXDATALANES:
     case UFS_ATTR_PA_CONNECTEDTXDATALANES:
@@ -430,6 +434,7 @@ static void ufs_process_uiccmd(UfsHc *u, uint32_t val)
         u->reg.hcs = FIELD_DP32(u->reg.hcs, HCS, DP, 1);
         u->reg.hcs = FIELD_DP32(u->reg.hcs, HCS, UTRLRDY, 1);
         u->reg.hcs = FIELD_DP32(u->reg.hcs, HCS, UTMRLRDY, 1);
+        u->mphy_fsm_state = UFS_MPHY_FSM_SLEEP;
         u->reg.ucmdarg2 = UFS_UIC_CMD_RESULT_SUCCESS;
         break;
     case UFS_UIC_CMD_DME_GET:
@@ -457,11 +462,13 @@ static void ufs_process_uiccmd(UfsHc *u, uint32_t val)
     case UFS_UIC_CMD_DME_HIBER_ENTER:
         u->reg.is = FIELD_DP32(u->reg.is, IS, UHES, 1);
         u->reg.hcs = FIELD_DP32(u->reg.hcs, HCS, UPMCRS, UFS_PWR_LOCAL);
+        u->mphy_fsm_state = UFS_MPHY_FSM_HIBERN8;
         u->reg.ucmdarg2 = UFS_UIC_CMD_RESULT_SUCCESS;
         break;
     case UFS_UIC_CMD_DME_HIBER_EXIT:
         u->reg.is = FIELD_DP32(u->reg.is, IS, UHXS, 1);
         u->reg.hcs = FIELD_DP32(u->reg.hcs, HCS, UPMCRS, UFS_PWR_LOCAL);
+        u->mphy_fsm_state = UFS_MPHY_FSM_SLEEP;
         u->reg.ucmdarg2 = UFS_UIC_CMD_RESULT_SUCCESS;
         break;
     default:
@@ -1154,11 +1161,13 @@ static void ufs_write_reg(UfsHc *u, hwaddr offset, uint32_t data, unsigned size)
         if (!FIELD_EX32(u->reg.hce, HCE, HCE) && FIELD_EX32(data, HCE, HCE)) {
             u->reg.hcs = FIELD_DP32(u->reg.hcs, HCS, UCRDY, 1);
             u->reg.hce = FIELD_DP32(u->reg.hce, HCE, HCE, 1);
+            u->mphy_fsm_state = UFS_MPHY_FSM_HIBERN8;
         } else if (FIELD_EX32(u->reg.hce, HCE, HCE) &&
                    !FIELD_EX32(data, HCE, HCE)) {
             ufs_hce_reset(u);
             u->reg.hcs = 0;
             u->reg.hce = FIELD_DP32(u->reg.hce, HCE, HCE, 0);
+            u->mphy_fsm_state = UFS_MPHY_FSM_DISABLED;
         }
         break;
     case A_UTRLBA:
@@ -3128,6 +3137,7 @@ static void ufs_init_hc(UfsHc *u)
     memset(&u->reg, 0, sizeof(u->reg));
     memset(&u->mcq_reg, 0, sizeof(u->mcq_reg));
     memset(&u->mcq_op_reg, 0, sizeof(u->mcq_op_reg));
+    u->mphy_fsm_state = UFS_MPHY_FSM_DISABLED;
     cap = FIELD_DP32(cap, CAP, NUTRS, (u->params.nutrs - 1));
     cap = FIELD_DP32(cap, CAP, RTT, 2);
     cap = FIELD_DP32(cap, CAP, NUTMRS, (u->params.nutmrs - 1));
diff --git a/hw/ufs/ufs.h b/hw/ufs/ufs.h
index 592a428d7f..0dcd9b00f0 100644
--- a/hw/ufs/ufs.h
+++ b/hw/ufs/ufs.h
@@ -181,6 +181,7 @@ typedef struct UfsHc {
     UfsParams params;
     uint32_t reg_size;
     UfsRequest *req_list;
+    uint8_t mphy_fsm_state; /* Tracks M-PHY FSM State */
 
     UfsLu *lus[UFS_MAX_LUS];
     UfsLu report_wlu;
diff --git a/include/block/ufs.h b/include/block/ufs.h
index f4a3371bce..bf20898a17 100644
--- a/include/block/ufs.h
+++ b/include/block/ufs.h
@@ -656,6 +656,16 @@ enum {
 #define UFS_ATTR_PA_MAXRXPWMGEAR 0x1586
 #define UFS_ATTR_PA_MAXRXHSGEAR 0x1587
 
+/*
+ * MIPI M-PHY status attribute IDs accessed via DME_GET
+ */
+#define UFS_ATTR_MPHY_TX_FSM_STATE 0x41
+#define UFS_ATTR_MPHY_RX_FSM_STATE 0xC1
+
+#define UFS_MPHY_FSM_DISABLED 0
+#define UFS_MPHY_FSM_HIBERN8 1
+#define UFS_MPHY_FSM_SLEEP 2
+
 /*
  * Request Descriptor Definitions
  */

-- 
2.43.0


