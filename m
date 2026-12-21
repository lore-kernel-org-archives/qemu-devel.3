Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCBE606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeHdxYwi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfWH1-00010t-KG; Mon, 21 Dec 2026 00:49:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xfWGz-0000zV-7C
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 00:49:25 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xfWGx-00019e-4S
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 00:49:24 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso2352492eec.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 21:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797832162; x=1798436962; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tCmvHDceyzZsK3N90MaebIyiv6GXYnPWVavj9aQ9R7k=;
 b=xeHdxYwifTr9qv+Xuy2EygHHsYsKuyCEK5tSgyvKd8gVl5ASwVO/4ovXSoJ/QdZPG7
 ZTtlNRPlTeZ8e+9jXYBfM5VitO92acZrx5ZgpTnbnhd1Unbn172c40BuYZ+aXBH5jnvh
 HCSmbEaePJh9JYQdYgVPrui7GRq6Uy3rrg3JmXFgHQMqH/NiLjOHAu/ZBp4z5dpFRYEM
 1OGe/5yjrqhFtgJNpTebV1IOgPD+UnKXyGn4gqnQNV8C3Y2oNhdLPdU6TnPYptoqSnGP
 mV8n3QOa2/od2+FEhFawpacDVX3KWI0rdzuyQB6iox3EF1P2faQ/4KPqwUuRrKS3/h4A
 ydoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797832162; x=1798436962;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tCmvHDceyzZsK3N90MaebIyiv6GXYnPWVavj9aQ9R7k=;
 b=jpBGSkeQCb68sCdZ++ZaKHCyBg2deocJTcY5al3nfDupcISdQe0GA0+0f+F/PLtmrv
 GzAlF9z8QXk3X+Hulhxfxi8dsttWIsP1nDM0wLLimpmrBE0jBrswRDYRZTUR/c65zhVe
 XoDvpJD0zAi8c7xfCTwNJxnvycb5vmAHDR5QfAeTJehmrBZ6693enRHKuP59w0gC7WZ9
 XpaDWPbqnjBE6BrceornYG7u6NCoZgXEZTg+PIPcuy9Iu0p3RxO44SLSSVTSk1TaKah5
 fVDtunnf6yBNlBik5ngDcPgiwz98cW9oVDcJzzZ9z5FaKTIyysWc9i82BH8XMP/yQgrj
 +njw==
X-Gm-Message-State: AB4q+uGcKQVRpXq0bvth9HnWQPFC7kIHwW98+oPfLULhguOaVf1kS252
 kTnrwNO5V+tjuMBXTywIcQVKFYAK1W/iUGAH6kW3MLo/jx2uH2lBGPnvHU3Mbg==
X-Gm-Gg: AZFdTZf0VUcp1ADP5tOWQOqe2/e4Tp/jCWQfa1HtFVcxFwJ+amynRi5uCniNdU6eKJY
 zTIY//mXC5XpqdW22w85QY6oFqja38kNq/OhlUK5rwonrj5m+WjMvVPA+XdE+68Spz+VDrc7ab0
 yEpF0CWJJDMVvsSLNiahltcUNmA/PukwcUmNDwOeirVDqqsbKOXX+cgcwUNyr1eoSVnU5tYgCqE
 kYvINw/qGvumv1Xc0xKNGdrZc/lXJdU3EN3yRbK0lOecDTE3UyBC3G/9gaVu1Gu8LijnVf+BdsS
 EoiBKbAY6NJCcsXpsPHxd9ijgYq/SSD60T8I/D3mdVPPZme8T/y6gIfWk/awdCu1wzcecj2QFJV
 hRdujm/3YUrcnkwmQncEKgnOVUCDigDjQip3s6cZcXIJir3NP25KatHwSzLCmeoEzj2Ia7pSsaz
 WMX+jgAJ/oiRcZ4glB94HPTCX2ui51EerzX8TZ7GbbiIp7KGWnUpvkmXg0r68d3ebb4AzOOaSMk
 XLuCV2TWmCkepV/BdCi0afBZYxWVmAnMwhvFgwghuLGIFoWGGkLrCQrhIkcOnTmfOU4bbMAxuKs
 anfGLRxlrvCjOOQG6TMjEJ3nzxqUhgDV6er/0A8tCK9vCmmOeAfVTrXVaMe5ywTRPBpGW4oSHmQ
 eRpx60njybSA=
X-Received: by 2002:a05:7300:1907:b0:387:435c:c223 with SMTP id
 5a478bee46e88-38a9a3900d2mr9644366eec.32.1797832161439; 
 Sun, 20 Dec 2026 21:49:21 -0800 (PST)
Received: from jeuk-MS-7D42.. ([211.226.54.223])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a363e7csm21192017eec.17.2026.12.20.21.49.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 21:49:21 -0800 (PST)
From: Jeuk Kim <jeuk20.kim@gmail.com>
To: qemu-devel@nongnu.org,
	richard.henderson@linaro.org
Cc: qemu-block@nongnu.org, pierrick.bouvier@oss.qualcomm.com, kwolf@redhat.com,
 hreitz@redhat.com, pbonzini@redhat.com, asrinivasan@oss.tenstorrent.com,
 jeuk20.kim@samsung.com, j-young.choi@samsung.com,
 Trevor Gamblin <tgamblin@baylibre.com>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>, 
 =?UTF-8?q?Milan=20P=20=2E=20Stani=C4=87?= <mps@arvanta.net>
Subject: [PULL 1/2] hw/ufs: Make num rx/tx lanes reported to the guest
 configurable
Date: Mon, 21 Dec 2026 14:49:11 +0900
Message-ID: <f4e1d07454fc8843896a17b8bb51f0ccb47e4ba6.1797832033.git.jeuk20.kim@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797832033.git.jeuk20.kim@samsung.com>
References: <cover.1797832033.git.jeuk20.kim@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=jeuk20.kim@gmail.com; helo=mail-dy1-x1332.google.com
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
Reviewed-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Jeuk Kim <jeuk20.kim@samsung.com>
Tested-by: Milan P. Stanić <mps@arvanta.net>
Signed-off-by: Jeuk Kim <jeuk20.kim@samsung.com>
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
index 6e441b0c85..b59ead9405 100644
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
@@ -3039,6 +3040,13 @@ static bool ufs_check_constraints(UfsHc *u, Error **errp)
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


