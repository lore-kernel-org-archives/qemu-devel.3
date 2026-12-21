Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FD9606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJz/JbES
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfWH5-00011g-7y; Mon, 21 Dec 2026 00:49:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xfWH2-000112-Oh
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 00:49:28 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xfWH0-0001RG-IE
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 00:49:28 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-386bd881d39so8235332eec.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 21:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797832165; x=1798436965; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SLTZedwHXSUXEYMPhKnHJdzpJi98wVoqVk8NUDC5klA=;
 b=yJz/JbESHKoJlx7kvzcwAKuI1jn8y2qq2fAe3PKcKA6iRiykETQArv0so4UD7rFLlG
 5sBQFjxXvgJkjpjUc4SlFOM/ZqCXEUHgtPyioz+aox0AzpbN81enh+ogEgA9PTJKDdm+
 qjcHXnpEGaW97NnjarQWCN9v4kQryqegzuEcPBB5RvmAX8aPKrkEr/JztMPpuvKkQ6ai
 fFK70oZA7yoLhCbGE1Bz9jw8Dh6tCkX0LJKxWUUPpvKDqeN1AweS2AylPX7uG0TY/WLt
 3Deu5GlTZzZB7BWwmT81tKiLlC4Rn9B/vN66e42/RgFIeyHQQVC+LfKTo3nOgbQiOasO
 vfOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797832165; x=1798436965;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SLTZedwHXSUXEYMPhKnHJdzpJi98wVoqVk8NUDC5klA=;
 b=yepWFre7Ji5lWJqNCXFbi7HSQBmoc4ejI4ceYH29tQXGNwwlrmH127/x4kuTPW+3a1
 7kgxkrNWEFF+Ah0lNIXuc/KvW1S/RymN0PK41P1rO6UVFjN9DOj6njWU+kVnl/RyjRhT
 lrmofl5P64XAIKDH9yjehBsTCuxCnuV3rvfMFHe7HEmgptnIKwnq2ytmKa9JTZ0K1e8f
 slzGTr7Or2J+ktETDQw84bpIkPgK4DaIdKMGTkXotpR77HaQRFwNQJA0wno4mtWSzndf
 0byCTCaYz22e/q4+e4Kywy7QOkOGLAe3gimdlNiy5KdOj6WgdxFclKJ4ALHx+FaLkbH4
 9feA==
X-Gm-Message-State: AB4q+uGCgAjmmWTZ/+1xEW8Tol54z8b6tlIsbp33U8eBaed0wIz4oPew
 jkAPNr1Aq9ZsKpsL0FFU6SiqcDl5t0197A7hAEA+Hi5hcWLubaLsJew0DOVnaA==
X-Gm-Gg: AZFdTZfOQj7vF2Jt/9EkRlu4AdQOs2KPRenf1AZti+JL3h6V85bf2kgnrQVAJsDE3iE
 QNuJ93k2Xmg9JivSn1SLhqKauLAMhpEBoqMM/2tqMBrugPALBVyZfjyHfTSzF8J4bq0KPa7sbjS
 jAOyNv1mZZX3lsYgHE8UUENu9kry1LYqa8L5TP4HOzOLFI3YWt/9Hf36wXR6YsLd71AtRz2eF0U
 g9Lmb3/8Wzpac9+Rb9+aO8h0BZFZLQsbj/v1R4+jIHvde/d8LnBlzex5AhKy10nSbGHkOVMk35r
 ueANen82DVKyKURFO1swgn5lNQCoALQtAD0y4wq8kf75Y5IVoz6c84dtcfWVp5RseR3o9SgfEyW
 9csR1GWf8RSalX5sKiT+5al6RhFCPyHY5lbERnAtkQyEyn7seMKiMN2+Q6QW7YLPoMbDF3bQM/D
 AeFsHUCFFeaCEKL8EikkMiM2jhsKR/+BY4mFlFyG9/5M16cw2oF+ZOwaNpp8I8Cv8Im3VH8XjGJ
 4t6XG/DtOkHbzxyTWbBFlF0ZX+CCRt+wv0u51xwxCnL4ZuKJqDPszLy+hfF9mOkFQKuVI7WRPM8
 mwBxV+UNkb+veORGfPYVDl8RIlmyEESt+H3F1Gzg1815XOl16wg3CjUgv3kc5xMjnOdRR/prMcb
 +/8oby+Mgu9g=
X-Received: by 2002:a05:7300:372b:b0:387:4cfc:7ea0 with SMTP id
 5a478bee46e88-38a9cd80bc4mr9098047eec.2.1797832164692; 
 Sun, 20 Dec 2026 21:49:24 -0800 (PST)
Received: from jeuk-MS-7D42.. ([211.226.54.223])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a363e7csm21192017eec.17.2026.12.20.21.49.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 21:49:24 -0800 (PST)
From: Jeuk Kim <jeuk20.kim@gmail.com>
To: qemu-devel@nongnu.org,
	richard.henderson@linaro.org
Cc: qemu-block@nongnu.org, pierrick.bouvier@oss.qualcomm.com, kwolf@redhat.com,
 hreitz@redhat.com, pbonzini@redhat.com, asrinivasan@oss.tenstorrent.com,
 jeuk20.kim@samsung.com, j-young.choi@samsung.com,
 =?UTF-8?q?Milan=20P=20=2E=20Stani=C4=87?= <mps@arvanta.net>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: [PULL 2/2] hw/ufs: Add minimal model for M-PHY TX/RX FSM states
Date: Mon, 21 Dec 2026 14:49:12 +0900
Message-ID: <370059d1bcc8209bc4f705d0edd40017708249fc.1797832033.git.jeuk20.kim@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797832033.git.jeuk20.kim@samsung.com>
References: <cover.1797832033.git.jeuk20.kim@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=jeuk20.kim@gmail.com; helo=mail-dy1-x132e.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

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
Reviewed-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Jeuk Kim <jeuk20.kim@samsung.com>
Signed-off-by: Jeuk Kim <jeuk20.kim@samsung.com>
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
index b59ead9405..33c827fdff 100644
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
@@ -3126,6 +3135,7 @@ static void ufs_init_hc(UfsHc *u)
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


