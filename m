Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E1A606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=RCt7ynNZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc47R-0006UG-05; Fri, 11 Dec 2026 12:09:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xc47M-0006Qh-G9
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:09:12 -0500
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xc47J-0004D4-3u
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:09:12 -0500
Received: by mail-yw1-x1134.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so11785187b3.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797008948; x=1797613748; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l7xr8fblKJJ0GXYd15urX7ST36PC0t+EByGH3lfpg84=;
 b=RCt7ynNZR9U0Vi8d68J3C5ehD9ns/Demont3x+3s85/KNZDiBsVIokfDqldANcbhA1
 IenvVZFQjEAw1oRHoUPyHBO74LPGNHUMDbgipgps3ou6lBFxjlQCvOC09xV07BQF4zVi
 fSeREtmiAEinu0SIbutsIlqRGToRNWY4IWIouciZqg+D+dej8o8u1iPmn/097JVF0YNd
 7tniKGmtnaJ05gGXRoiyyNrq5dVQJfWyZqs61Syr6CKQMRtNNQnEWlh4wrhAOHsornT6
 UBUubMMraMSiQFc8H9OGPpzpb9Vig1XPTa9QPMsJHgoxdgf5k2YWjD6C5Kn64otyi7Wl
 6qcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008948; x=1797613748;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=l7xr8fblKJJ0GXYd15urX7ST36PC0t+EByGH3lfpg84=;
 b=qLbm66Urv/txrGn6cT2ontBsKFXcHfI4HoWqHw8v+srrRlj3HUm2Lmt4CL5viFyjnc
 GME/I1zRcLQf15ozaJjBU1cf2mg3MF9nnrxmGZuwws6gMccyb+DlKvT2YFucQJfS8hZA
 Be8ehGlu+pAWakQf4O/v2BpsLAGTksCW7tWJ3IXmJBKqHnp254Prm3/txLU9kuSjV6ew
 dHlRGWagnsy4e9u+ppYmpmqG9LkF3u09FcON/2c5Cj/cz0+f+UGpM8g4P3B8j7NLtPQS
 0B1KzohnHL4hiV7oT9gMyJw6lgpfSwwbplud0JI/4TdNXKcIMXEhD/Yv8c64LsROsYLs
 w2Uw==
X-Gm-Message-State: AB4q+uGetRJ+MO8+3g/aci5mrivuX6sPuYMAT8kfQSeWbLJ/JgMgIjqC
 kBo7th+3F7Tg7OvgJcVLpJIhmbjp6TTl3EY73MtDV+FR03AzQu9oL5FZRcHXExJS/LM=
X-Gm-Gg: AZFdTZcsY/FUFdKHLALXWXjoI6L1aqJS0th1Bcu6RvviYAhxdGA/tYlMLOMElSMg7FE
 54tGhaBMTWZXfZaNjIcufRMmVUeYc1/mDa/MfaCrkB19OVTuFH2o9mB6SthX51K+qvkVAIX+Ztm
 PD/Y1prrnD/yoRUU9gXIeBeaVcS2p0hP/IzKx4UtUzd3Koeq9aSnHRTGpk5EvNxM9Bh9IBkHrSc
 w+YQSsk+KRIH+cfzZQPy8+9BXBlwP7n2E9SbYWeqOaFPK6KiVOUuWCN4XE2CanhrlHQkr1BqG2H
 OQBzNe8mr5JVShw1zClndk7gWdjwgmLGh0aVFnPzumDoVaEfKpv0mukvBDpN/g/HpEfP04z1rbq
 YaH9bXZB0FTIFop6mWXxKKpO9AuD8mxLcEEH/J6hFU69NmIJBuDGdd4xC9x26xqLCQaJoTVCLtu
 aSuaJXLtsvSJfcdB8MmCfDgh6RCB2SYGOUa6qcCWnj/2fhGngW7fan8X23QIgWYDJ94/nJSXSNk
 gaP9t84fPK0pWTsPxW0c/Dr1j0pjoA5WL+Yof7h55zNIZ0E7DOTiU3Wt30Ee7bC/oSyVkK/q2fB
 LqCfVCNXd2WeeXP+70qSmRG7jmG5sP3GLXTzgpW/XyCx7FuvDnhHFsBwVNjzGEnbNPig5Cg8j57
 vRTzvBFql
X-Received: by 2002:a05:690c:e1e:b0:8b5:72aa:4033 with SMTP id
 00721157ae682-8b7626abc74mr13043397b3.16.1797008948041; 
 Fri, 11 Dec 2026 09:09:08 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:56e6:da5d:515b:6300])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b75ebffd57sm12885477b3.38.2026.12.11.09.09.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:09:07 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Fri, 11 Dec 2026 11:08:49 -0600
Subject: [PATCH v2 1/2] hw/ufs: Make num rx/tx lanes reported to the guest
 configurable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-ufs_fixes-v2-1-ca94b09a3f76@oss.tenstorrent.com>
References: <20261211-ufs_fixes-v2-0-ca94b09a3f76@oss.tenstorrent.com>
In-Reply-To: <20261211-ufs_fixes-v2-0-ca94b09a3f76@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Jeuk Kim <jeuk20.kim@samsung.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 qemu-block@nongnu.org, mps@arvanta.net, tgamblin@baylibre.com, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1134;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1134.google.com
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some SoCs have UFS controllers that support more than 1 Tx/Rx
lane. A property in the DT node for the UFS controller
"lanes-per-direction" specifies the value, and Linux checks value
against what the controller returns. This check errors out in QEMU
because the UFS implementation always returns 1.

[    1.644609] scsi host0: ufshcd
[    1.656590] ufshcd-spacemit c0e00000.ufshc: Tx lane mismatch [config,reported] [2,1]
[    1.657073] ufshcd-spacemit c0e00000.ufshc: link startup failed -67
[    1.660505] ufshcd-spacemit c0e00000.ufshc: error -ENOLINK: Initialization failed with error -67
[    1.661176] ufshcd-spacemit c0e00000.ufshc: probe with driver ufshcd-spacemit failed with error -67

Add a "num-lanes" qdev property to the ufs controller to make this value
configurable.

Suggested-by: Trevor Gamblin <tgamblin@baylibre.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 docs/system/devices/ufs.rst |  3 +++
 hw/ufs/ufs-pci.c            |  1 +
 hw/ufs/ufs-sysbus.c         |  1 +
 hw/ufs/ufs.c                | 18 +++++++++++++-----
 hw/ufs/ufs.h                |  1 +
 5 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/docs/system/devices/ufs.rst b/docs/system/devices/ufs.rst
index 7e1fa671ab..c493806d53 100644
--- a/docs/system/devices/ufs.rst
+++ b/docs/system/devices/ufs.rst
@@ -63,6 +63,9 @@ Host Controller Properties
   Maximum and minimum WriteBooster buffer size, in allocation units.
   ``wb-min-size`` must not exceed ``wb-max-size``.
 
+``num-lanes`` (default 1, maximum 2)
+  Number of Rx/Tx lanes supported by the controller advertised to the guest.
+
 Logical Unit Properties
 =======================
 
diff --git a/hw/ufs/ufs-pci.c b/hw/ufs/ufs-pci.c
index 8a2268f11f..f582b9baf4 100644
--- a/hw/ufs/ufs-pci.c
+++ b/hw/ufs/ufs-pci.c
@@ -79,6 +79,7 @@ static const Property ufs_pci_props[] = {
                        ufs.params.fault_inject_mode,
                        UFS_FAULT_INJECT_ABORT_SUCCESS,
                        ufs_prop_fault_inject_mode, UfsFaultInjectMode),
+    DEFINE_PROP_UINT8("num-lanes", UfsPciState, ufs.params.num_lanes, 1),
 };
 
 static const VMStateDescription ufs_pci_vmstate = {
diff --git a/hw/ufs/ufs-sysbus.c b/hw/ufs/ufs-sysbus.c
index 7e85d8fc4c..1554cf1cc6 100644
--- a/hw/ufs/ufs-sysbus.c
+++ b/hw/ufs/ufs-sysbus.c
@@ -52,6 +52,7 @@ static const Property ufs_sysbus_props[] = {
                        ufs.params.fault_inject_mode,
                        UFS_FAULT_INJECT_ABORT_SUCCESS,
                        ufs_prop_fault_inject_mode, UfsFaultInjectMode),
+    DEFINE_PROP_UINT8("num-lanes", SysbusUfsState, ufs.params.num_lanes, 1),
 };
 
 static const VMStateDescription ufs_sysbus_vmstate = {
diff --git a/hw/ufs/ufs.c b/hw/ufs/ufs.c
index 3de67831ea..357f0d14df 100644
--- a/hw/ufs/ufs.c
+++ b/hw/ufs/ufs.c
@@ -28,6 +28,7 @@
 #define UFS_MAX_NUTRS 32
 #define UFS_MAX_NUTMRS 8
 #define UFS_MCQ_QCFGPTR 2
+#define UFS_MAX_NUM_LANES 2
 
 /* Each value represents the temperature in celsius as (value - 80) */
 #define UFS_TEMPERATURE 120
@@ -393,17 +394,17 @@ static void ufs_process_db(UfsHc *u, uint32_t val)
 }
 
 /*
- * Return canned PA layer attribute values. The emulated link has no PHY,
- * so these are purely declarative: a single lane in HS-Gear 4, FAST_MODE.
+ * Return canned PA layer attribute values. The emulated link has no PHY, so
+ * these are purely declarative: u->params.num_lanes in HS-Gear 4, FAST_MODE.
  */
-static uint32_t ufs_uic_dme_get_value(uint16_t attr_id)
+static uint32_t ufs_uic_dme_get_value(UfsHc *u, uint16_t attr_id)
 {
     switch (attr_id) {
     case UFS_ATTR_PA_AVAILTXDATALANES:
     case UFS_ATTR_PA_AVAILRXDATALANES:
     case UFS_ATTR_PA_CONNECTEDTXDATALANES:
     case UFS_ATTR_PA_CONNECTEDRXDATALANES:
-        return 1;
+        return u->params.num_lanes;
     case UFS_ATTR_PA_MAXRXHSGEAR:
     case UFS_ATTR_PA_MAXRXPWMGEAR:
         return 4;
@@ -434,7 +435,7 @@ static void ufs_process_uiccmd(UfsHc *u, uint32_t val)
     case UFS_UIC_CMD_DME_GET:
     case UFS_UIC_CMD_DME_PEER_GET:
         attr_id = (u->reg.ucmdarg1 >> 16) & 0xFFFF;
-        u->reg.ucmdarg3 = ufs_uic_dme_get_value(attr_id);
+        u->reg.ucmdarg3 = ufs_uic_dme_get_value(u, attr_id);
         u->reg.ucmdarg2 = UFS_UIC_CMD_RESULT_SUCCESS;
         break;
     case UFS_UIC_CMD_DME_SET:
@@ -3042,6 +3043,13 @@ static bool ufs_check_constraints(UfsHc *u, Error **errp)
         return false;
     }
 
+    if (u->params.num_lanes > UFS_MAX_NUM_LANES || u->params.num_lanes == 0) {
+        error_setg(
+          errp, "num-lanes must be less than or equal to %d and not equal to 0",
+          UFS_MAX_NUM_LANES);
+      return false;
+    }
+
     return true;
 }
 
diff --git a/hw/ufs/ufs.h b/hw/ufs/ufs.h
index 0014978322..592a428d7f 100644
--- a/hw/ufs/ufs.h
+++ b/hw/ufs/ufs.h
@@ -122,6 +122,7 @@ typedef struct UfsParams {
     uint32_t wb_min_size; /* WB Minimum allocation units */
     uint32_t fault_inject_tag;
     UfsFaultInjectMode fault_inject_mode;
+    uint8_t num_lanes; /* Num Tx/Rx lanes reported to the host */
 } UfsParams;
 
 /*

-- 
2.43.0


