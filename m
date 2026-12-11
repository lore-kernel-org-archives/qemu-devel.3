Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2890D606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=irrelevant.dk header.i=@irrelevant.dk header.a=rsa-sha256 header.s=fm3 header.b=Gv7YsjBp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lJncDkbu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbymO-0003b8-IU; Fri, 11 Dec 2026 06:27:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xbymG-0003Y4-MJ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:27:04 -0500
Received: from fhigh-b1-smtp.messagingengine.com ([202.12.124.152])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xbymC-0005pG-LF
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:27:03 -0500
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
 by mailfhigh.stl.internal (Postfix) with ESMTP id B12507A0366
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 06:26:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-12.internal (MEProxy); Fri, 11 Dec 2026 06:26:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=irrelevant.dk;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm3;
 t=1796988419; x=1797074819; bh=m9LD7A9CS6BRG3kM3yR63pdOtLU9l5Oa
 Nx/JDeFLvGU=; b=Gv7YsjBprBl1rwavlJV1suiyB6+HMgVIlaZ4dua79dM6Jk8S
 6zTiG14EaZov0WUk0laiqbLmbBMhxxBux0eyy3ERKIZPPutuQLXbT7eGTmx6D0an
 GhCvuQQLMs8Wfty/CR1quHSDfhuVMu2tkDrBe2RqvFu8XP66ggReahD48UiP5HB4
 86aibaGajgnMipy5ojRgPd/ZowhbV+y4oL7UCqFKuPkZsQGfz3FqqXjngPThKOMo
 OBOk1weipUXX635O5uzupFwQvORiHsaJV2GVweq4Td0UJtQvMxndmXlfPM4n2XZl
 AIbkiQRvrb0m4H72nQPIYUIXaaO9W3wKv4bbog==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796988419; x=
 1797074819; bh=m9LD7A9CS6BRG3kM3yR63pdOtLU9l5OaNx/JDeFLvGU=; b=l
 JncDkbuTDJbafVyQRhGR6tufhEXfCZfrrUVUvQ/EFS2UIHcMYm71ky/FAfTMrDDU
 UWhU9lArisVIC7VU3yQtUPOXgudcWln7FYZI0UBb5ZccRkkYYFKjh+TPwkVSA5zJ
 RaHOZTJqy0yWy6W90PVuFZqBbg5ICnwGx2nwnTC0TOJCjh37ZylOuZTgmdVkzOOe
 70LyX2ihwAx67MEQXv4ggCM8b/YeP27G5a9oIFHhrWAoPT3vKpuE0FOCsI/jCc7C
 smxjAReKT5x6UsFcZNRxUn+AZCjENz4EtLAy4EHGa4vc5evC2Aq8M5Xw6zTWPRsa
 MrE0gpA/TjK3/JYHXDN0Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=irrelevant.dk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796988419; d=irrelevant.dk;
 mf=PGl0c0BpcnJlbGV2YW50LmRrPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm3:rsa-sha256:A+HbB3jDcIlyljqEUcIFy9NZw2ZJdBCUVWD1d/TPWCGsZUG
 c3SMZTMc8DWltvcd3k/ASlS+0Sb2rs03c0VS9rJ3oLiIIulRXguJXbB0c5z7lMBM
 bEvhJHsFM26jOx10wCsihjKpP0D89lYrjnA7plaU0zuzG8BlV+YpXyydGLOG7Cll
 MegxLwS6tm8y9ldptMYOnRB/THIhTM2CDt8uu+fsZzTaPOIFzJZ0SjoQMUQ3DTdn
 bMRDMMAJKHg01xSkobD4Ua/Fu04WFz0HeW/3ujbkTkYQGnQAJcGA3XTDv+jyS5Hu
 EKw2RR9ubfVPkaUr/FRyRKsQThIXCGALRjXmgyg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:QTv6sKRjxDu+lteKh146qMkG0OrqzaGziRqgxeN5R2A=:AZBVUszZbZpb5fvZyajkUvPD7XscFZhc8z4FXjboGUQ=;
X-ME-Sender: <xms:A94ba6NMt7c3M8cyAgFEPbW7rINPUrWPrfbuIchDGTQRTDbE-xZM3w>
 <xme:A94baz4yWnfRjBMGVA6bjps88FNbyK7kkiBKwbD757T79BsfrNYv0NhVWHSf0sz8n
 mt9FGJYqef8ob3AvnhjDV7hnHAJxfE0tFS1UENtR7P5U0NLDdO3AKAzIA>
X-ME-Received: <xmr:A94bawSPu_2NM2gHIZ0Rgp0EpJnbYrvjcNmqwNlFY69G8DTIwRnjqbqg2wooE45R3NitySyp4bmwhQ-UqSJSwv0gp0O22kG2KHrfPpzejxOPbGXmKOuMivjn7w>
X-ME-Proxy-Cause: dmFkZTGMdjGy2k/HX3I85QSMNjWHtLxFgrmr1+9suuPfFN5jCumBAVrwZ244ujkyDvBGw0
 ns3x9K4SIikKIO8aoJBdRYrFk0HsxY1U3jF8KhOBxrahOsKchluEvQcZOXB+VGA9b5mKyw
 2sGqiE6BZhCO9d/JaUJJDXgNRlUoCY+ygu6f5azqfCTkDoE276FjIPhgzmCJX9qgVPoSEk
 bI9C79hQr2LMkSYhrFL9QngP78DEyXWtZ0r2h9iFmWyBjIEoSLnepkwpMiHwvB8btWKCjv
 x2Sc4lv71el0LgmruRXE5iOBxV11w7vzF9b6wQL+HAbv3SzeqodI+BbG6qrBBMFfgTcrIV
 /KMLqemjp37v7Sfwi36Ecfbp985Z/wY6VDgCIjq93/aUGBCU0TYAtVrpCC4bz/982XGvP6
 QkA8UKWC4B2Q4XQitbu0xbbpDyKPVIna0GtxVpxLihIUXwv00Vme30mJnNxEFuRcAjh737
 IpJmsX4eOKoziWV3DmIwXb+zBhZjX3cLW6wySJahNiGXrgQOwmP1gCc/Lizw1iAgxMj+xG
 SJJKKQdgtvLtVLUb8OzM5/W6ChXhQbWKEVbzZ3Gzplpx/OOggvdyPyVU6rNSI3jd9sJMC8
 4Q+hf3XeNIMRR/ThGDRY9yCFkg8RuDUKOroUCcBlXqge3abJbrG2b1zjwo0Q
X-ME-Proxy: <xmx:A94bawCB19l_TV6XWkwrGh1yjHrm90tpVo_epwU2J93hDTraXr9cOA>
 <xmx:A94bawHJ6zWDpP4UBbSE_w5ws7Q0Vn_rFnqJxSM2nhE2JXu9LjKKag>
 <xmx:A94ba6DploV_iLyG2gKRxuB-U__rxza8JYE6e3-JCkMbryzHxqt1Zw>
 <xmx:A94ba4UNXN5ePGHSCvGvsb2PZSB3ajoRqhmVcIX8iVXYR7EFP76l0w>
 <xmx:A94ba4Yz-F8hZLmCPGON2Bn0eXVc54qHwPWJLLjiiv-JmriK4whgX3oo>
Feedback-ID: idc91472f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 06:26:58 -0500 (EST)
From: Klaus Jensen <its@irrelevant.dk>
Date: Fri, 11 Dec 2026 12:26:44 +0100
Subject: [PATCH 3/5] hw/nvme: fix namespaces stuck in format-in-progress
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-fix-format-race-v1-3-7d2ee57bb459@samsung.com>
References: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
In-Reply-To: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
To: qemu-devel@nongnu.org, Keith Busch <kbusch@kernel.org>, 
 Klaus Jensen <its@irrelevant.dk>, Jesper Devantier <foss@defmacro.it>, 
 qemu-block@nongnu.org
Cc: Klaus Jensen <k.jensen@samsung.com>, qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5828; i=k.jensen@samsung.com; 
 h=from:subject:message-id;
 bh=mmmxpiPlpixzGKOXck78nUBqM9cXcgmtHj12WlZlAtU=; 
 b=LS0tLS1CRUdJTiBQR1AgTUVTU0FHRS0tLS0tCgpvd0o0bkFGdEFaTCtrQTBEQUFvQlRlR3ZNV
 zFQRGVrQnl5WmlBR3NiM2ZpZmlVWWlpNjVsOFlyeml5Tm54RHVDClJzYnZjaFlyRmNTQloreHVJ
 UGVIZDRrQk13UUFBUW9BSFJZaEJGSW9NNnAxNHR6bW9rZG13RTNocnpGdFR3M3AKQlFKckc5MzR
 BQW9KRUUzaHJ6RnRUdzNwQU5RSC9qbVJiQldnNUNGbitFRklZQXFlK0dFYTB6cktadHVoTmx5RQ
 p0Y0d6ZDAyQnV1eGtkYlNsZVNWblFzdEd2bVhvN2JTL2VUaWFWWm9YVlZGN2tsaWJJdGkvaUFHY
 3dyZEpNNmRFCjlIckFaeGRvMHpDbmQ5R0ZXdUVJSnBqQis2S0t1bkMzcXFPTyszOGkydTZZc3ho
 bFdLL2FuYjI2QmJHckh3V2EKYmpnRFVTWnl6Qjh3aVJNQ2ZtWHZWaEJUQ09mS1VUbFAvQmU2UHp
 YQjZpaG1vKzN3aUM1QUl5Qk54dEREQmN6dApQSEhPaGpVYWxEb0xhb2Y0TnR6cHZlNjI2YkpKam
 Vsa2t0M0s2ZCt6OHhLcnlISW1mdXE2clcyQysxSDhQaldtCk9wWVh0WkJIcWNwcitNRnc0bVZwW
 TNkTFV0TGxvZzdLT3NjaUo1RlVGOUprMGg2U3B6UVFQNjYxCj1GM1ZVCi0tLS0tRU5EIFBHUCBN
 RVNTQUdFLS0tLS0K
X-Developer-Key: i=k.jensen@samsung.com; a=openpgp;
 fpr=DDCA4D9C9EF931CC3468427263D56FC5E55DA838
Received-SPF: pass client-ip=202.12.124.152; envelope-from=its@irrelevant.dk;
 helo=fhigh-b1-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

From: Klaus Jensen <k.jensen@samsung.com>

The status indicator on namespaces is intended to keep hosts from
issuing commands against it while a format is in progress. If the format
is broadcast, the namespaces are only validated when the format
progresses from namespace to namespace. This implies that the format can
be aborted mid-way. In that case, the status indicator is never cleared
for already formatted namespaces.

Fix this by validating all affected namespaces upfront and marking them
as being formatted and only those namespaces marked will be affected.
The fix makes the status indicator obsolete by replacing it with a
reference to the format AIOCB that is formatting the namespace. The
status indicator is kept for migration compatibility.

Cc: qemu-stable@nongnu.org
Fixes: 3bcf26d3d619 ("hw/nvme: reimplement format nvm to allow cancellation")
Link: https://gitlab.com/qemu-project/qemu/-/work_items/4520
AI-used-for: code (prototype)
Signed-off-by: Klaus Jensen <k.jensen@samsung.com>
---
 hw/nvme/ctrl.c | 72 +++++++++++++++++++++++++++++++++++++++++++---------------
 hw/nvme/ns.c   |  2 +-
 hw/nvme/nvme.h |  5 ++++
 3 files changed, 60 insertions(+), 19 deletions(-)

diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
index 5cbd8bcc59b3..254ad24e9eb4 100644
--- a/hw/nvme/ctrl.c
+++ b/hw/nvme/ctrl.c
@@ -4789,8 +4789,8 @@ static uint16_t nvme_io_cmd(NvmeCtrl *n, NvmeRequest *req)
         return NVME_INVALID_FIELD | NVME_DNR;
     }
 
-    if (ns->status) {
-        return ns->status;
+    if (ns->format) {
+        return NVME_FORMAT_IN_PROGRESS;
     }
 
     if (NVME_CMD_FLAGS_FUSE(req->cmd.flags)) {
@@ -7015,8 +7015,8 @@ static uint16_t nvme_ns_attachment(NvmeCtrl *n, NvmeRequest *req)
         return NVME_INVALID_FIELD | NVME_DNR;
     }
 
-    if (ns->status) {
-        return ns->status;
+    if (ns->format) {
+        return NVME_FORMAT_IN_PROGRESS;
     }
 
     ret = nvme_h2c(n, (uint8_t *)list, 4096, req);
@@ -7168,7 +7168,7 @@ static void nvme_format_ns_cb(void *opaque, int ret)
     }
 
     nvme_format_set(ns, iocb->lbaf, iocb->mset, iocb->pi, iocb->pil);
-    ns->status = 0x0;
+    ns->format = NULL;
     iocb->ns = NULL;
     iocb->offset = 0;
 
@@ -7178,6 +7178,10 @@ done:
 
 static uint16_t nvme_format_check(NvmeNamespace *ns, uint8_t lbaf, uint8_t pi)
 {
+    if (ns->format) {
+        return NVME_FORMAT_IN_PROGRESS;
+    }
+
     if (ns->params.zoned) {
         return NVME_INVALID_FORMAT | NVME_DNR;
     }
@@ -7201,10 +7205,7 @@ static void nvme_do_format(NvmeFormatAIOCB *iocb)
 {
     NvmeRequest *req = iocb->req;
     NvmeCtrl *n = nvme_ctrl(req);
-    uint32_t dw10 = le32_to_cpu(req->cmd.cdw10);
-    uint8_t lbaf = dw10 & 0xf;
-    uint8_t pi = (dw10 >> 5) & 0x7;
-    uint16_t status;
+    NvmeNamespace *ns;
     int i;
 
     if (iocb->ret < 0) {
@@ -7213,8 +7214,9 @@ static void nvme_do_format(NvmeFormatAIOCB *iocb)
 
     if (iocb->broadcast) {
         for (i = iocb->nsid + 1; i <= NVME_MAX_NAMESPACES; i++) {
-            iocb->ns = nvme_ns(n, i);
-            if (iocb->ns) {
+            ns = nvme_ns(n, i);
+            if (ns && ns->format == iocb) {
+                iocb->ns = ns;
                 iocb->nsid = i;
                 break;
             }
@@ -7225,17 +7227,21 @@ static void nvme_do_format(NvmeFormatAIOCB *iocb)
         goto done;
     }
 
-    status = nvme_format_check(iocb->ns, lbaf, pi);
-    if (status) {
-        req->status = status;
-        goto done;
-    }
-
-    iocb->ns->status = NVME_FORMAT_IN_PROGRESS;
     nvme_format_ns_cb(iocb, 0);
     return;
 
 done:
+    for (i = 1; i <= NVME_MAX_NAMESPACES; i++) {
+        ns = nvme_ns(n, i);
+        if (!ns) {
+            continue;
+        }
+
+        if (ns->format == iocb) {
+            ns->format = NULL;
+        }
+    }
+
     iocb->common.cb(iocb->common.opaque, iocb->ret);
     qemu_aio_unref(iocb);
 }
@@ -7280,6 +7286,36 @@ static uint16_t nvme_format(NvmeCtrl *n, NvmeRequest *req)
             status = NVME_INVALID_FIELD | NVME_DNR;
             goto out;
         }
+
+        status = nvme_format_check(iocb->ns, lbaf, pi);
+        if (status) {
+            goto out;
+        }
+
+        iocb->ns->format = iocb;
+    } else {
+        NvmeNamespace *ns;
+
+        for (nsid = 1; nsid <= NVME_MAX_NAMESPACES; nsid++) {
+            ns = nvme_ns(n, nsid);
+            if (!ns) {
+                continue;
+            }
+
+            status = nvme_format_check(ns, lbaf, pi);
+            if (status) {
+                goto out;
+            }
+        }
+
+        for (nsid = 1; nsid <= NVME_MAX_NAMESPACES; nsid++) {
+            ns = nvme_ns(n, nsid);
+            if (!ns) {
+                continue;
+            }
+
+            ns->format = iocb;
+        }
     }
 
     req->aiocb = &iocb->common;
diff --git a/hw/nvme/ns.c b/hw/nvme/ns.c
index b18fcab43b44..f352c9079596 100644
--- a/hw/nvme/ns.c
+++ b/hw/nvme/ns.c
@@ -74,7 +74,7 @@ static int nvme_ns_init(NvmeNamespace *ns, Error **errp)
     int i;
 
     ns->csi = NVME_CSI_NVM;
-    ns->status = 0x0;
+    ns->format = NULL;
 
     ns->id_ns.dlfeat = 0x9;
 
diff --git a/hw/nvme/nvme.h b/hw/nvme/nvme.h
index 1bfe85c10de0..c47f6184a690 100644
--- a/hw/nvme/nvme.h
+++ b/hw/nvme/nvme.h
@@ -256,10 +256,15 @@ typedef struct NvmeNamespace {
     unsigned int nlbaf;
     size_t       lbasz;
     uint8_t      csi;
+
+    /* unused; kept for migration compatibility */
     uint16_t     status;
     int          attached;
     uint8_t      pif;
 
+    /* non-NULL if namespace is being formatted */
+    struct NvmeFormatAIOCB *format;
+
     struct {
         uint16_t zrwas;
         uint16_t zrwafg;

-- 
2.53.0


