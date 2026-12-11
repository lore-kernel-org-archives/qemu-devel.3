Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92983606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=irrelevant.dk header.i=@irrelevant.dk header.a=rsa-sha256 header.s=fm3 header.b=hZCjGw+e;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZXFj7K2R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbymW-0003ed-7w; Fri, 11 Dec 2026 06:27:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xbymJ-0003ZM-Oy
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:27:08 -0500
Received: from fhigh-b1-smtp.messagingengine.com ([202.12.124.152])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xbymG-0005q0-EQ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:27:07 -0500
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 66EC97A035A
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 06:27:02 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-12.internal (MEProxy); Fri, 11 Dec 2026 06:27:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=irrelevant.dk;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm3;
 t=1796988422; x=1797074822; bh=Ol4GN/fDrxjvjDTC8R9m9BBHfcRqdDrM
 5ogZSlYGFXw=; b=hZCjGw+evn28X2mUyIBa5Zv08jyZ218mCaWT+1H7uNloTN6O
 tPw/zf2VGu0Je3XTBwfwnZ0BvOPgEcsVRGzn+2ecYPioCGr14pQ1r7ZR9ew2AREs
 Putsc1Yx2w/P5FTef+nshCmyhqWWnM6qjeXBUwiXg9rUfIjUD2yKhpEZj7cdxFZ8
 wTxle4Zpae/h1LzmpQ6umTpNX8SXIWjgUlbCxZNd9NOGozTLHh1Phqudsiq7Ej92
 Dj6RJwrguUb7zMdhcztJKQz5u/e1CsKQTQjH9qX4E50mRlXoEp6Exr0AQYgjZYk8
 LsanMWwOSvecLLDYzvOQT592xkGRo2QeuU0hyg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796988422; x=
 1797074822; bh=Ol4GN/fDrxjvjDTC8R9m9BBHfcRqdDrM5ogZSlYGFXw=; b=Z
 XFj7K2R/dFNUsA0E6rg3Y8N2QXWKZiOrPyaO4sb5qIF5ZyqliBdpq7L1U/MsiEZC
 ula4led6ZLHmfdEAP/2FXjgz1qDB1+XMkIWlgh86lE7u2E09JM9VMmrdZWKLYYMl
 gr2SDLkA3Pwxou73ePyQRzPHHqqtOFy5hyP9t8dHUyM7TYOQXWmaierSu4n/x6wU
 nD+h3J2qw5/pEhEEA2OTLLB7aAmiaAkpS8ALGWNDh1TCtmc+C+/3ARStYuvNUA01
 xVSm1TpjlAOl9MIHrMGNLOYi4zkf1h98u0Q5o0RErIFPvXMPKiChr35cBQvUZ8em
 0yOM4+HHtlMgQq5le45dg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=irrelevant.dk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796988422; d=irrelevant.dk;
 mf=PGl0c0BpcnJlbGV2YW50LmRrPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm3:rsa-sha256:OOAHRJ3mS54V4rf+khJGrXDkgP92s4oHOJX1AoaQy7ot5ll
 +3uDKQ8zvdKwHnTFHttmzRGVhbJ5p6l29lr1eIzdQhZ+tYH8Lbcc82kR2Z6Vor6O
 BdRtA5XIWzH262DQ+Z1y+b6OSeO0ne8Ph1NQ8ONAB0remhpiB8lq9VIEmwVv8bZR
 tiU1pa2XXwhM1wr1N+wKQX38PAETBgLRGkugPOWNrMjlNkU/7LzpUjn7KeZWibKT
 RwRwADiZKpNHMK/3uJ7j6n14ohXPKwRjfI5xbK5cU7HV6KOXa6WZGqQnZ8zMESpR
 pkMEzKqEQedWzy71sm6ufg12RlcMIdHbQRFDctQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:/FYnAjvVI0v+NtlGm8vIlRsX+Fx+qVOQRjY6ACVslCM=:dVX7IaSGxwfafG2XtCrBjqOJtBCMKl0OL9yqOyfQ0u0=;
X-ME-Sender: <xms:Bd4ba8UAvfEHRbo1tZDkC1Go8R1gHSwH6Hu_cuarSOC8HHHPCbVZNw>
 <xme:Bd4ba7hw9tZvC8a6wZvjRemCY6URk2nBU9tsjGmV-GL7Ej0y-NFkx51dBx_VsCaCY
 hqJX3JZ74xs6cIX0D5rtcfMC_iMXkAuGFKSZPd3dso5PBnWiWhpV0SL>
X-ME-Received: <xmr:Bd4ba_bE23dRHIcCMbPAoKbXk8dIz7w9blrUNbylJ494WgCtUm4VjArlUDW8kgXFkX7m_0M009vtCwdBXgoz3judDaFNxq-FeY73_5RCxZvr-uM0pv-uTiw2bQ>
X-ME-Proxy-Cause: dmFkZTGMdjGy2k/HX3I85QSMNjWHtLxFgrmr1+9suuPfFN5jCumBAVrwZ244ujkyDvBGw0
 ns3x9K4SIikKIO8aoJBdRYrFk0HsxY1U3jF8KhOBxrahOsKchluEvQcZOXB+VGA9b5mKyw
 2sGqiE6BZhCO9d/JaUJJDXgNRlUoCY+ygu6f5azqfCTkDoE276FjIPhgzmCJX9qgVPoSEk
 bI9C79hQr2LMkSYhrFL9QngP78DEyXWtZ0r2h9iFmWyBjIEoSLnepkwpMiHwvB8btWKCjv
 x2Sc4lv71el0LgmruRXE5iOBxV11w7vzF9b6wQL+HAbv3SzeqodI+BbG6qrBBMFfgTcrdn
 Du7VFebL0AO2DW7vpXZZwk4Mj2kN3uoBVAAptH9kl/GTCbLXY+3fPit6JHaF/kWYZtGqPM
 QX4IsT6GnL+lLcYx04yvAQk7Lt4rCzcYLi6U9LENfE+ZOs1nbiftovY2gUJ5zLjBhxtP0J
 jpXQ4wTI60+ZYAsDfR95t1SbfftsaBykQy7g3r8WZP4AZ65ZaD4KrOWW0JSEbA2T3Wkx0r
 BOuPI3E8Z2gHGJbtpjcLR5DmFcMU9cxjYsG0MwLB6qj2Talm1efraHIco2kPkbNsykVdDj
 YNBZsRglvofSAPxG7MW/id4igicQbxi4sQryqIWKJOvMyE8D5NZKpmKfP2Tw
X-ME-Proxy: <xmx:Bd4bawrlHWH33WBAluPlW8JtitfHliT2TQWL1bNzn2aUAITfsWDJDA>
 <xmx:Bt4ba0Nd_fEzN4LKXMHY5bzRG3Dib7GIK-_9wxChzSElz0PTx8RdSw>
 <xmx:Bt4ba7pVHk1xjFlzH65G7L0wAOcVq5w0rAUsgXAZZfMtMhEbTsvgHQ>
 <xmx:Bt4ba5dwHLLbIRJxuB2tI4Gcb8lrcs43zVf9MAzC4XotcxNFCj7tPg>
 <xmx:Bt4ba1BiiyWnjeM36XnyqmC8NcvgVgTAPBpFgLJcY4fpnS09FUol2K5y>
Feedback-ID: idc91472f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 06:27:00 -0500 (EST)
From: Klaus Jensen <its@irrelevant.dk>
Date: Fri, 11 Dec 2026 12:26:45 +0100
Subject: [PATCH 4/5] hw/nvme: reject formatting if commands are outstanding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-fix-format-race-v1-4-7d2ee57bb459@samsung.com>
References: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
In-Reply-To: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
To: qemu-devel@nongnu.org, Keith Busch <kbusch@kernel.org>, 
 Klaus Jensen <its@irrelevant.dk>, Jesper Devantier <foss@defmacro.it>, 
 qemu-block@nongnu.org
Cc: Klaus Jensen <k.jensen@samsung.com>, qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2378; i=k.jensen@samsung.com; 
 h=from:subject:message-id;
 bh=CoHKkXA3FImeWZgLt+t7xKU960MfHyVAJASgnsK5REQ=; 
 b=LS0tLS1CRUdJTiBQR1AgTUVTU0FHRS0tLS0tCgpvd0o0bkFGdEFaTCtrQTBEQUFvQlRlR3ZNV
 zFQRGVrQnl5WmlBR3NiM2ZoMHlnYS9NUjZpb0tDMHNLSWFzajJxCnBURnk1ZEU2T2pIRGdlTkVK
 RFh3aFlrQk13UUFBUW9BSFJZaEJGSW9NNnAxNHR6bW9rZG13RTNocnpGdFR3M3AKQlFKckc5MzR
 BQW9KRUUzaHJ6RnRUdzNwakowSC9pRngzbnhWWFVIYW9LTHh0c3d6b29YZWdQY2QxYzJEczI0Rw
 p6UEozMU41U3l3WWZzbFBBb0Zwa3VkRzNOdWlvQkJJd3NabWk1OW5rczdCSU05YVdTK2ZTa214L
 0NEYi9jV2c1CkNQaU0zajBxNWdzY1dNWGt6RDVXOUlWcWlCR0ErVmUvTE14cGV2QjNmYkQ2T1Jh
 ZUp0Q1BSUWJkQ2hyMjk0aHUKTWRQVUtYZTRQY2xIUFlDSWp5YTVGSDZoM2k3d0lsdkNmb3MzSmF
 ubEY3ZkV0RXBQVFVhOUtHQ2hLWHl3UElqawpTVlN5bXhxRW9kZ05qTWEyUUxNSUxLM2M4cDhJcV
 owZkVpMkFPcVA0NzZtL2ZFemNtMTNrUndld1RKY3crVUplClg1YVV2bkNFT3dzOUIvTUNOczFjb
 FJTYUhXMFVqNGN6bk5FemNySkdFa3hpUVdQZnphLzdpNnVpCj0wZ1hLCi0tLS0tRU5EIFBHUCBN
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
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

The namespace format indicator ensures that new I/O commands are
rejected if a progress is in progress. However, nothing stops a format
from starting while I/O is in progress.

Simply draining affected namespaces are not sufficient because the drain
itself can cause progress that issues new I/O towards other namespaces
(i.e., cross-namespace copy).

Instead, track if namespaces are busy with a counter that increments
when an I/O SQE is consumed and decremented when the corresponding CQE
is produced.

Cc: qemu-stable@nongnu.org
Fixes: 3bcf26d3d619 ("hw/nvme: reimplement format nvm to allow cancellation")
Link: https://gitlab.com/qemu-project/qemu/-/work_items/4520
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4698
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4837
AI-used-for: code (prototype)
Signed-off-by: Klaus Jensen <k.jensen@samsung.com>
---
 hw/nvme/ctrl.c | 9 +++++++++
 hw/nvme/nvme.h | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
index 254ad24e9eb4..49c9594b26f7 100644
--- a/hw/nvme/ctrl.c
+++ b/hw/nvme/ctrl.c
@@ -1599,6 +1599,10 @@ static void nvme_enqueue_req_completion(NvmeCQueue *cq, NvmeRequest *req)
                                       req->status, req->cmd.opcode);
     }
 
+    if (req->ns) {
+        req->ns->io_outstanding--;
+    }
+
     nvme_sg_unmap(&req->sg);
 
     QTAILQ_REMOVE(&req->sq->out_req_list, req, entry);
@@ -4798,6 +4802,7 @@ static uint16_t nvme_io_cmd(NvmeCtrl *n, NvmeRequest *req)
     }
 
     req->ns = ns;
+    ns->io_outstanding++;
 
     switch (ns->csi) {
     case NVME_CSI_NVM:
@@ -7182,6 +7187,10 @@ static uint16_t nvme_format_check(NvmeNamespace *ns, uint8_t lbaf, uint8_t pi)
         return NVME_FORMAT_IN_PROGRESS;
     }
 
+    if (ns->io_outstanding) {
+        return NVME_CMD_SEQ_ERROR;
+    }
+
     if (ns->params.zoned) {
         return NVME_INVALID_FORMAT | NVME_DNR;
     }
diff --git a/hw/nvme/nvme.h b/hw/nvme/nvme.h
index c47f6184a690..808f5c2134fe 100644
--- a/hw/nvme/nvme.h
+++ b/hw/nvme/nvme.h
@@ -265,6 +265,8 @@ typedef struct NvmeNamespace {
     /* non-NULL if namespace is being formatted */
     struct NvmeFormatAIOCB *format;
 
+    unsigned int io_outstanding;
+
     struct {
         uint16_t zrwas;
         uint16_t zrwafg;

-- 
2.53.0


