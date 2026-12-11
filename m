Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6681606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=irrelevant.dk header.i=@irrelevant.dk header.a=rsa-sha256 header.s=fm3 header.b=KXFlH4NZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0txt80r2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbymS-0003bt-5a; Fri, 11 Dec 2026 06:27:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xbymG-0003Y7-Oi
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:27:05 -0500
Received: from fout-b2-smtp.messagingengine.com ([202.12.124.145])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xbymB-0005oh-Ne
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:27:01 -0500
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
 by mailfout.stl.internal (Postfix) with ESMTP id 366F21D002D5
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 06:26:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-09.internal (MEProxy); Fri, 11 Dec 2026 06:26:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=irrelevant.dk;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm3;
 t=1796988417; x=1797074817; bh=7If1lNfNn+2vj824I1qmZIUGiACg4IRS
 bIynNTBYMDE=; b=KXFlH4NZou1WfEW0ad+izAPOCGpXncm6GyvsEOXjUwx+pnRI
 97wTYoAUmKRSSE2pa69C3UKPZFEuluvuiZCOmkMZoYlTiSQIaY5zqnB7TIcL+Mx3
 ksik0akW54x5Yi5v3wMoQm2D9paVvlGwsrRJ457NGWyUxJWodRfiwIlGhY8vLcsl
 69PE3TkadAdZPGXutCRoXuuizt1EXZNPaUlSVu1xAHC5mtInVs0eICDcx/+0RvZb
 T/7I7LnVoEY7a2VVw4m4wO7wZcPGc/Cqc2+dfVsYJr9Q6sJMvrCXB8O9czusBPWH
 Lxdf+V78MGy+GeC9JiAYkBlVTTHngB2cl3opgw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796988417; x=
 1797074817; bh=7If1lNfNn+2vj824I1qmZIUGiACg4IRSbIynNTBYMDE=; b=0
 txt80r2kGKCcKY37W2Ey3zq1Ybl1oNbFdqE+9jiIrnoDIkk51G7AauUt1iQFb5OQ
 mX5v1/2q/g9/kAtwhq7DqyzhkxQI3DZoZJ5+eAA0VRgvaipBXrXY933YlfkwQ6ys
 aN/2klkmwULGPqsejQ2olvnI6HHn4gZmNswstgECK8O2BCmG+v4JIydK5nmg1Kld
 fAtX9Y2jO0t6Jg89OZXVb6mx2rK3b1lIXvhymXInOgZ8FUxSbgD8v6LU/Bdw/44w
 TiBrKao2t3MUmVpBOOuUnIxeBBBclaRyEBLuqkfN84VfTrXPEFMSPfJekqP9zuCV
 bxHPU152dQASTJ6yOB1qg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=irrelevant.dk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796988417; d=irrelevant.dk;
 mf=PGl0c0BpcnJlbGV2YW50LmRrPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm3:rsa-sha256:jmZO+5nt7CzlrWAMWV9L0MsCFuA5KKEevQwwIfJUXgi16l0
 k1VirPbP175KQXrgoLFgI53O1o7zjC8fr0TCCEEBG1hHCKNmO9mYr+E87q93UGJH
 wi8/ZM9yW+/quW50n52i0VBtu4wDlYzSKcwWzyKnawrf/h3+YtIYvJDbBPjJ3ERD
 uNNYL0Oia1aanRQ4FE9/bHuJPzhO6Pa3unRPqic95HQI7eTzvJrZ01Ua71cainpX
 CQCAUJshaxUSUDUdiGDMCtpHbmUJ3EWCtvgDShMqXzc/VCIrToUK+LJJ+KTe5bxP
 9hNI9OlA8I1kP6igL/RGzKX53ObZSmYhqPnFUlg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:KVt+kZq7iRkmtETLdR9YPhJ4563lJtXuoWy0JXQ/EMo=:vbFm+AlfZO028Jbc1G7ljq/hYhQL6ybxtfIWshSh2uY=;
X-ME-Sender: <xms:AN4ba3g5v2ZmAbKBXbe4Dd7S-G739I2d5Y-_AUKVnxMnEcaGD03tXw>
 <xme:AN4ba-9m3SYgA2vRLgUkKLbJTmRihM0nVbgNg7sVRpX2Xi8wiSLVxw96cNtN1hg7d
 Ys3jPOhurIDAjpLyrrM0xnJ-uDkFxOb3oP-FpqjRyzB4VIXOedmyF9GEA>
X-ME-Received: <xmr:AN4ba2EEHKs3POvza8A4RFmAmD5S7aZpcZsQZoCbxRQDVQg9nMpSaXIM0Righjp0cDeJwBkwxwhL2nwsspsFeWWxa3MwlWRiQ-xfJrLiZlSikhpuTNnfs1nNvg>
X-ME-Proxy-Cause: dmFkZTGMdjGy2k/HX3I85QSMNjWHtLxFgrmr1+9suuPfFN5jCumBAVrwZ244ujkyDvBGw0
 ns3x9K4SIikKIO8aoJBdRYrFk0HsxY1U3jF8KhOBxrahOsKchluEvQcZOXB+VGA9b5mKyw
 2sGqiE6BZhCO9d/JaUJJDXgNRlUoCY+ygu6f5azqfCTkDoE276FjIPhgzmCJX9qgVPoSEk
 bI9C79hQr2LMkSYhrFL9QngP78DEyXWtZ0r2h9iFmWyBjIEoSLnepkwpMiHwvB8btWKCjv
 x2Sc4lv71el0LgmruRXE5iOBxV11w7vzF9b6wQL+HAbv3SzeqodI+BbG6qrBBMFfgTcrcR
 JrGPqOkQYFkq2OcZtHsq2FQ58tEIGC/PPozPPzN4CLwB+noWLDt1wtHgluwWa9tdbkIrUO
 F23hnZIUpd9nwZy1yd/mfuHz0PmtYWs8sABTYGNJ6o1joHTU9E4HtqEuRoQvErd/I+vqlK
 MIvyyFkXP5FJmIMlItbJyhRPjnrPqPCYH+FSNhhkK/obgrb5t9PuGjK0LPW8WCOqUh9p0w
 eQmIiUxjAyYE1UI88ctAI9oWPBUNNCYZmuYSQIsFitwVEioCGZ0xdv3AEBplpNo0FZ4tgX
 6nkwRGXVYdOYN9mnYwYvC5sHFiI1dPZd9sGfhy4qgQyvUHURYb7Z5LJ5z3bQ
X-ME-Proxy: <xmx:AN4ba5kHFy37UMOdMNQ_v5keNnPTASwX57g51NVehv5Nsi7UFzrt6g>
 <xmx:AN4bayaO8X2eq4odkAFpyx-08mSkogOWr6McWDWYmbSzlVOASTzzdw>
 <xmx:AN4ba2EYRzMUwIsbKD9cp1RacK4f-_iLc4hNvV1MvAa71xeBqJaLZQ>
 <xmx:AN4ba7JbTZRxJJ01a0VWLNcwGUebyAgIt9LLz6oSW2S4wzyKK0yagw>
 <xmx:Ad4ba_8kpT-RQ_hx5byN7mWf8vTL3SyNca7DsPfjYuF2Dp3bj9Zk1LWI>
Feedback-ID: idc91472f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 06:26:55 -0500 (EST)
From: Klaus Jensen <its@irrelevant.dk>
Date: Fri, 11 Dec 2026 12:26:43 +0100
Subject: [PATCH 2/5] hw/nvme: reject Namespace Attachment of a formatting
 namespace
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-fix-format-race-v1-2-7d2ee57bb459@samsung.com>
References: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
In-Reply-To: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
To: qemu-devel@nongnu.org, Keith Busch <kbusch@kernel.org>, 
 Klaus Jensen <its@irrelevant.dk>, Jesper Devantier <foss@defmacro.it>, 
 qemu-block@nongnu.org
Cc: Klaus Jensen <k.jensen@samsung.com>, qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=812; i=k.jensen@samsung.com;
 h=from:subject:message-id; bh=FH+tWRIY71U2mpzf1KYIk6m8avEPAeXUuhfdU0Kw87c=;
 b=LS0tLS1CRUdJTiBQR1AgTUVTU0FHRS0tLS0tCgpvd0o0bkFGdEFaTCtrQTBEQUFvQlRlR3ZNV
 zFQRGVrQnl5WmlBR3NiM2ZoVWNZaURna1ArNUszZVRYcHVxb3JQCmF2emVGck4rTzdnUjZDNFMv
 WlBHSllrQk13UUFBUW9BSFJZaEJGSW9NNnAxNHR6bW9rZG13RTNocnpGdFR3M3AKQlFKckc5MzR
 BQW9KRUUzaHJ6RnRUdzNwUmxZSUFJTTlhT0I3czdRd2RRV0JOa3pjYjdDS05lY3RsY21xdDNNNA
 p4dk5lOGMyT0Z6SHRNbW4zR1BqYUtLT0RlTmNtaEJBMTRlTmlIM1ZUS0JES0g4WFVyOEN3enQwS
 kw0SlpQYlAyCkhhT0NrU3VQUytiWTNmN1hzQ1JjRG1Oc1dNYWRQelJwbjlyTnRuVDBzU1V3UmdI
 WjVsUG1tVkJxV3k0T2E3RU8KeG84QTVVTW5pTzVMZ3FqalhSR3owb0ZEMHlyZzZONGpXQkpjZTl
 BbFBURzRaa0Q3VUgva2w0bXAyeW1kOHpkcQpCUWZvWHlOV3lQRTk4WWNKb3dYV1NrVjE4OFlFeU
 QzS0gvV1Y0U1VPcmVUbENCOXJWR0J6RGJBOERMdVZmdVl5CnluOTRiVHplekM3RE5Ddm1sd0w3V
 3grK2ZMMVJtd3Z1bWRNTGg4eWR4cnMzTDE4bDZNbFpHcXZ4Cj1BdkJkCi0tLS0tRU5EIFBHUCBN
 RVNTQUdFLS0tLS0K
X-Developer-Key: i=k.jensen@samsung.com; a=openpgp;
 fpr=DDCA4D9C9EF931CC3468427263D56FC5E55DA838
Received-SPF: pass client-ip=202.12.124.145; envelope-from=its@irrelevant.dk;
 helo=fout-b2-smtp.messagingengine.com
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

Reject Namespace Attachment for namespaces with a format in progress.

Cc: qemu-stable@nongnu.org
Fixes: 3bcf26d3d619 ("hw/nvme: reimplement format nvm to allow cancellation")
Link: https://gitlab.com/qemu-project/qemu/-/work_items/4520
Signed-off-by: Klaus Jensen <k.jensen@samsung.com>
---
 hw/nvme/ctrl.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
index e01a7f9ea911..5cbd8bcc59b3 100644
--- a/hw/nvme/ctrl.c
+++ b/hw/nvme/ctrl.c
@@ -7015,6 +7015,10 @@ static uint16_t nvme_ns_attachment(NvmeCtrl *n, NvmeRequest *req)
         return NVME_INVALID_FIELD | NVME_DNR;
     }
 
+    if (ns->status) {
+        return ns->status;
+    }
+
     ret = nvme_h2c(n, (uint8_t *)list, 4096, req);
     if (ret) {
         return ret;

-- 
2.53.0


