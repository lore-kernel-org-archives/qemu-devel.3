Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B841D606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=BCJQyks7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXrdv-00078Z-GG; Sun, 29 Nov 2026 22:01:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXrdd-00077M-QI
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:01:17 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXrdb-0002Tp-Ki
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:01:09 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67df3b1ca06so11014651d50.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796007663; x=1796612463; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3t/lBj8c6dBCrvxAUIG7TpH9geouTj9mFrzsChPyXj4=;
 b=BCJQyks7v3fIfc8sbklCW9xtgHa+e0Ufoyq5wVj+pXOfNCzj+0FyX82VVXZAaKHK8F
 ipOHP8aS8831hoP/Fg8LxOSB6OnyorKqHIj85FBYyQOjfSK1EXBens4vkpGDMDGWSNbc
 xigJcNQ6miGcgCqLxvmZXF4YqcR5SnT8/H98Nd1UkOaR/y/sz8guWA31dVkcmVaZKPRC
 yWR+KmRiyOL9zkiHeh3tKfmqbKNIMewNqOMyMTyibjD4hOTWAuZBPJ+3UL8HgfobgMAc
 I0/aG7mZnlRNX74f2RKDCrVXPniZwycw/1uvlQPU/J/WmsoSI6Gqe4IsGWpvozTtcqWF
 G6rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796007663; x=1796612463;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3t/lBj8c6dBCrvxAUIG7TpH9geouTj9mFrzsChPyXj4=;
 b=CNtjO5pqJ4E0iBNcrCzKdj033OYX2ywxH2JM99KPaI3NXUruXjPJIkw6ZOy4F26cPj
 n/efbGXJcU1aprdq0Iye9AEQtM4aYj2ZcTm7SrNSD+b6MUJID7LbQujk0HW1TZimbQ9m
 +iwQnY9A6n9FYo8SqWfMb8+B4Trh/vKoS5HO4wFA7V2oDlHEn+08RfKLSHHVZfz0D6sB
 2Z3SQ5naS/kxOWZ0kFa72aZGtMV0pnS9rSeULU/sBfA1Sg0paShcPJswp+cfBH7RkeK7
 LFb8Quha25wujkQjYUqFbrj8L/dzGugwAtDW/J5eiXAWVRhnT5IzumT2zyL2Bom4IGHR
 OMfQ==
X-Gm-Message-State: APuU4Z+8eZ45Jb2zsXLmkM3rAsk7LGH6zzQNpsUA9YOEVTd3MxMX79c0
 Zo5dccmL29XHnVGI20Het/k+8trIi4bSmBd9htJ/2jrYcFR+jGh+xC0N87oeaKHeY72DFHFwxev
 qG8cBjR4=
X-Gm-Gg: AZFdTZdUUak06Czs4cPlaM41v79kioGZ+u4CTlbSDe2LSJpA7gP1A5oRevbJNzPz4Wt
 KCjU5+2Orhh2Hygs033IXZkzxFh6mkhNJygwosFjaTXMpoxHhDdsThsnSmQWsw9/jM/tw/HAyqY
 wY+k2hQWjTWfz26UkYXwlfaYSz+5w30cda2nwqqnecBCUF7D04ScZi66wGImAM9qKopZsA2vj5s
 pz+qjSjIZ38qP4+gWJAKD5LdfjnTwWaEBL9vLtLKaiwpIjRFz0huUBktnwqlTj8frlsCKkDxOH7
 oA5gy4iDzK8Jz91zPCTMGXSPmK1AibxhMHV4IlfkfOp/7azGEwnKZsgFclMcUQ39Niz6tTmbU3Y
 8kz4euQq90rXjF8/42bMSIbvdIwk7WqtsJfSY4nGeT3scAWcHV/niPw8qFssgZLC6m1ndLKpuKJ
 xMGfkzF9xWCkbXzVH2j3jqVpEJ1WLoxahopBmlgjc+teTeHDAbN2dz6H0A1mQjrZJ8Sg3pBRB8u
 2TnD5vVqBv4ewoP4dGeHXghhup5+9eLYKeIMBdTQtfo5blacIibskvMYSe8HGpkZW/9huIP1hEH
 vPjkPTHEQDFV7vUuLKAFkSmlS3xYZ8kI7nlg4RiAJHXHw+Pzzt0oz9hWE0vGlFKqtjbVsX0SxV3
 EgnV+f5g+eA==
X-Received: by 2002:a05:690e:4594:10b0:67b:eedc:481d with SMTP id
 956f58d0204a3-67df43f6dccmr9162806d50.35.1796007662522; 
 Sun, 29 Nov 2026 19:01:02 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:eabe:45df:5245:bacb])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67e6aeb61d7sm4305038d50.3.2026.11.29.19.01.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:01:02 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sun, 29 Nov 2026 21:00:34 -0600
Subject: [PATCH 1/2] hw/ufs: Make num rx/tx lanes reported to the guest
 configurable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-ufs_fixes-v1-1-cd67a74b1ae3@oss.tenstorrent.com>
References: <20261129-ufs_fixes-v1-0-cd67a74b1ae3@oss.tenstorrent.com>
In-Reply-To: <20261129-ufs_fixes-v1-0-cd67a74b1ae3@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Jeuk Kim <jeuk20.kim@samsung.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 qemu-block@nongnu.org, mps@arvanta.net, tgamblin@baylibre.com, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb136.google.com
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

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 docs/system/devices/ufs.rst |  3 +++
 hw/ufs/ufs-pci.c            |  1 +
 hw/ufs/ufs-sysbus.c         |  1 +
 hw/ufs/ufs.c                | 17 ++++++++++++-----
 hw/ufs/ufs.h                |  1 +
 5 files changed, 18 insertions(+), 5 deletions(-)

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
index 3de67831ea..4a5b07b102 100644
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
@@ -3042,6 +3043,12 @@ static bool ufs_check_constraints(UfsHc *u, Error **errp)
         return false;
     }
 
+    if (u->params.num_lanes > UFS_MAX_NUM_LANES) {
+        error_setg(errp, "num-lanes must be less than or equal to %d",
+                   UFS_MAX_NUM_LANES);
+        return false;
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


