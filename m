Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29FD606A325
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=RxfJ0Wz8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc47R-0006UO-JS; Fri, 11 Dec 2026 12:09:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xc47N-0006Ra-Pv
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:09:13 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xc47K-0004DG-1e
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:09:13 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b0dba37a7fso9914547b3.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797008949; x=1797613749; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=00sFS8z0WDBWalxBKILbNloP1OWfLQfCvHptsq0+kZU=;
 b=RxfJ0Wz8ycB+b9gVLSV6cgVb1P5FOAnMK/X/Tz/wmiZGJICGh9MKMNatMeHmGT0ELo
 StMNXC37lm+w4yJkcu05qiw429klXDsmam0CxX7TwTiYUgVrg8t+UtsvRWqNhNxnRBfr
 neHVzImC2XPTHxh3PX9yUG9EujHZFJysjBTjOyEMO/ewxHpjgSI9VToAdIOqKXDnk28v
 MJIlf/HhWgXj0BD5Ne0Jso9iPDYH5pdVmnuve1urBmLfmcwEofwvBVH+bTAPJu5kpnDS
 w4xTPaFyqW6wMpSO2liuvqL+qDYANpJyxOfkGCZ/QoBxZUC89cq1mYtYFQbAWRwNl2kf
 tXmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008949; x=1797613749;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=00sFS8z0WDBWalxBKILbNloP1OWfLQfCvHptsq0+kZU=;
 b=IiLabDfVnQAHhdPANA5SrdB2su2EFOaZQhHqyIlWunNBk2Qhvy0q0sIeseMIHDzQvA
 IiXhr/pXixiPROzqe9D+HXRkb0ObGz6IyAlCOD1ULg03nO8pR8KcPx8cgkKCi8s2/3BO
 2v7IzFPVaUViMd00yHJUj/P2neelbpLSt+slWTROaTvIT3I8CMHsXxqBvW1XiDeFBRX6
 YLcilSGTyoYJUrm42FLEVQJYF5yJXsNCFcIqxiYxNUmAJYjRgGLNTJGp1R1usEsfOW8K
 yC6+Vd3arT2P3esjUDkkBpbel/p7L7ag3KWpTtNjsVw/gLvq/7q1s7+R70ojzVX5+AAo
 VYYg==
X-Gm-Message-State: AB4q+uGAJo9b0l8C4w7OL/JoEYwHszJcD+NchK8mw6CxaxYfvYY37zG9
 u0aKAgv4hVUfmv/2c8VsbFcBYpmZEOwhjQ0Gb9+hTV2MslB71v5B3QHOILGjBWgoLpM=
X-Gm-Gg: AZFdTZeMVOZLalsvfcWjyNmHZOJL/nDdG5orGEfWzqn0Caf/mzbCLJoJKyHx7dz6NBr
 BDxmMejv8W1Ml8IG3bf+ZCB03xoMnX2nshUGAiVNBblNdFioDqOgVbg+1x8q1AslHLc6/B1ezKq
 DzgamEPJXF7gZSYJPke9+IzlJIB139mv6TKliwKjpSDdu5Z6nvRVXrSY4BYNZuUksCmHq+pHZV7
 v8UZ4hZ3jZr4EeNPRxko61XRehnCMGQ+yLuWQCQ7B8B28t+HX6avjAv4IOschAH7f6OblHJ0j8b
 RvjgZTBBaTIehx46Vsr1Yy7cJwOHdabgOR87b5rg3WtZhq2T7ZDGnNJYlFlgEHu6O3vyegIWY0Z
 dqvmenvcEYA3431QWnnrdxjaKn2KUxqBUbWk/PKrl+fxWutzOv2gyDUqXxqQrvwg2ICstpLZECm
 anwfBxZPWOq2fUKKaBI7R9F7F0rhEFEyZZIO//JpAVkd47DUlhC20+/VIsF2omLw4DMvGSHpMrf
 9+hFu0eCJ+bV9LJShEwhci0FNDNF6p7Mb35+K1+cspj+OxYzUYaJLzOxDhYfh8/OMGoB2jTKHfz
 5gPHAL+dl4f0KKCPYHiEVSVw0S248Wafkrxt2juCFOiYS7BhcQCFvBntFpMlHHIIuvMVclYmJS+
 x3sOWF0Kd
X-Received: by 2002:a05:690c:6d84:b0:8b4:fae5:191 with SMTP id
 00721157ae682-8b75eb08554mr14849937b3.56.1797008948778; 
 Fri, 11 Dec 2026 09:09:08 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:56e6:da5d:515b:6300])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b75ebffd57sm12885477b3.38.2026.12.11.09.09.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:09:08 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Fri, 11 Dec 2026 11:08:50 -0600
Subject: [PATCH v2 2/2] hw/ufs: Add minimal model for M-PHY TX/RX FSM
 states
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-ufs_fixes-v2-2-ca94b09a3f76@oss.tenstorrent.com>
References: <20261211-ufs_fixes-v2-0-ca94b09a3f76@oss.tenstorrent.com>
In-Reply-To: <20261211-ufs_fixes-v2-0-ca94b09a3f76@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Jeuk Kim <jeuk20.kim@samsung.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 qemu-block@nongnu.org, mps@arvanta.net, tgamblin@baylibre.com, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112f.google.com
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

Add a minimal model to track the M-PHY TX/RX_FSM_State so DME reads of
it return a value other than 0 (DISABLED). The following 3 states (along
with transitions between then) are modelled: DISABLED, HIBERN8 and STALL.

Some Linux drivers poll TX_FSM_STATE regularly (before/after
hibernation) and expect to see something other than DISABLED. This
spams the dmesg logs with prints like this. This patch gets rid of these
prints.

[   25.827278] ufshcd-spacemit c0e00000.ufshc: ufs_spacemit_check_hibern8: invalid TX_FSM_STATE, lane0 = 0, lane1 = 0
[   25.827327] ufshcd-spacemit c0e00000.ufshc: ufs_spacemit_check_hibern8 error

Tested-by: Milan P. Stanić <mps@arvanta.net>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 docs/system/devices/ufs.rst |  8 +++++---
 hw/ufs/ufs.c                | 14 ++++++++++++--
 hw/ufs/ufs.h                |  1 +
 include/block/ufs.h         | 10 ++++++++++
 4 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/docs/system/devices/ufs.rst b/docs/system/devices/ufs.rst
index c493806d53..56478e536a 100644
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
+  states (DISABLED, HIBERN8 or STALL) and DME reads for this return
+  the current state.
 * Only the ``QUERY TASK`` and ``ABORT TASK`` UTP task management
   requests are supported; other task management functions such as
   ``LOGICAL UNIT RESET`` return ``TASK MANAGEMENT FUNCTION NOT
diff --git a/hw/ufs/ufs.c b/hw/ufs/ufs.c
index 357f0d14df..d8371c65cf 100644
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
+        u->mphy_fsm_state = UFS_MPHY_FSM_STALL;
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
+        u->mphy_fsm_state = UFS_MPHY_FSM_STALL;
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
@@ -3129,6 +3138,7 @@ static void ufs_init_hc(UfsHc *u)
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
index f4a3371bce..5713b7283a 100644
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
+#define UFS_MPHY_FSM_STALL 3
+
 /*
  * Request Descriptor Definitions
  */

-- 
2.43.0


