Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37859606A681
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=irrelevant.dk header.i=@irrelevant.dk header.a=rsa-sha256 header.s=fm3 header.b=BQ5QM+ft;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TBjeEcex
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbymV-0003eL-Mq; Fri, 11 Dec 2026 06:27:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xbymK-0003ZS-3H
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:27:09 -0500
Received: from fhigh-b1-smtp.messagingengine.com ([202.12.124.152])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xbymH-0005qq-T2
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:27:07 -0500
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfhigh.stl.internal (Postfix) with ESMTP id D4A547A0366
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 06:27:04 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-01.internal (MEProxy); Fri, 11 Dec 2026 06:27:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=irrelevant.dk;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm3;
 t=1796988424; x=1797074824; bh=ko17JaC+11ZEicj5lqIA/6wV9XX/CyCq
 mRuz/8pzbYQ=; b=BQ5QM+ftfWZjDgXmtsUyMvtd3Bd72sqtDATovaIOMJXng2Eg
 +kIAS0ulVsM7xcIkI+9vC4cfFXBNIDpsZb0AhLznVAQAXTwCFdef4DO0Yfa7FHrw
 7JwZIjJQ4XCNvWboUe2yFU1+3b8bQxvmQ1D3jklRzcIz5CZ82zO0ezGqL22veYW5
 I1knd5Rm3RB0xyRk1nU+BE6UcYKTtM0e67PieysVV7DXQeRZ2NupSKSfAPit/5Q7
 xxVtuTvvb13vBXBlGBSgk2tWVQAzORoQuwk/DH+FyeuscWJfPvsxwXpsX9jecw1e
 +7mPnpKkmRrr/+ry94QZ02j68qqWnrgooYSTlQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796988424; x=
 1797074824; bh=ko17JaC+11ZEicj5lqIA/6wV9XX/CyCqmRuz/8pzbYQ=; b=T
 BjeEcexY2SqSI4w3pLuAjmHHGyPqgFI8pOH4Hzx6LpSKu450D2TaLhVIYFmsXUs1
 4b52jsqbKhQyAAASartB8h+ok1KYnhZywhmBr2u+TWddsVqi5RepjbMJfyAf4nmM
 uZv8OSX4rEaFRSGYMXyMQEHDkVs2fN3uf2vidgNX9zw0OoFSULIsbkk8bS9jjspd
 zViuJg5NkAzMBa9/RRLUagynRhT45W9YI74h71VCmKA9nyPp0cKFSzvT9+zGG6dV
 qeRk0rt+DYIqxV0xSbGhbdQDbz/XxYW6PbkKnEbu0f2a8SVxUp2Jt4SExWRVZqnM
 8yYmbxh++R13EybynD2hA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=irrelevant.dk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796988424; d=irrelevant.dk;
 mf=PGl0c0BpcnJlbGV2YW50LmRrPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm3:rsa-sha256:GBxUQY6sbmsIkoqKSk578JSl7FcPW+t9IYpZgjXB4yfmDE0
 JELMSmXTnblEhf7UJ242bjyol+llmH/vo9QDD2xRBpMKNzVwFajPyDfNX64+6tUp
 a0oXgtiA4y/rb/f6LeLvWjesIJKVmZafOAWOTqw/2L0EkFVWm/TqBTNsiFfneufh
 PtOgPK+L/DKtIjDnhwTspzPPWDNqf02cqtkE/jIuW5L1QJUmPRZKB0Rb1AmbAg1X
 z9KUjk7Q3VRcKtdPb7nEu84GwXBxHcDg9DKHkycNgx8T1M9dB7fx06SdNAf1DS8Q
 LuiGer5bsOMAG0V87BbyzTn5cWTyoLsGEMOsWUQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:CFDVW30MP6Lso/ZfSvkJudiBY9GYIzsTkWLLC9GUjyI=:WXdO/j3e+DdNoFpuJtruGflURBDhoxVKbeG4l9pfZq0=;
X-ME-Sender: <xms:CN4ba8Vrip_C6AIw99EWbkUAqh7zYjQJxnFaRapQafnA4u3vIUl6wQ>
 <xme:CN4ba7j_jgliZde_HRp3A8mzxCel7mcWeHB4v4ZNC2J9NuAIz2UKY5h_3kGLblGpv
 jzya2eS2AkEln_ydAqOsuSG6u8nF2BEfLuC6UMjqjPwrcXVmVi3JG9s>
X-ME-Received: <xmr:CN4ba_anSufgdIbbttPYJ-8RLsBaN17d9qdgMR0ZaMWkdg2MOA6gCFj5auiw5IC9klHNHmh2TowShXlmb1JueOJcJly0FQCuGMqkwSfqT-Gw9rBsdxLOjzsIRA>
X-ME-Proxy-Cause: dmFkZTGMdjGy2k/HX3I85QSMNjWHtLxFgrmr1+9suuPfFN5jCumBAVrwZ244ujkyDvBGw0
 ns3x9K4SIikKIO8aoJBdRYrFk0HsxY1U3jF8KhOBxrahOsKchluEvQcZOXB+VGA9b5mKyw
 2sGqiE6BZhCO9d/JaUJJDXgNRlUoCY+ygu6f5azqfCTkDoE276FjIPhgzmCJX9qgVPoSEk
 bI9C79hQr2LMkSYhrFL9QngP78DEyXWtZ0r2h9iFmWyBjIEoSLnepkwpMiHwvB8btWKCjv
 x2Sc4lv71el0LgmruRXE5iOBxV11w7vzF9b6wQL+HAbv3SzeqodI+BbG6qrBBMFfgTcrdy
 USI6Fzc016W2dGA0grZXNiaHK6FU55d6dgihq8yroq1K4s6LGWD6kHUS0eG338RKPidrKX
 Qcy1W9uXBnmQW80qm7lF8/PAUyFybw0q4cEjW7GWuBuKSOvYrewTYZdblTtO5hv2JdQzHF
 bWP4eRlqm/L5aW+Q3hJsGL27ctpueIpNoOGeLsFM9/QJ58PcROFBX59OFyO70TR16XeVT5
 LfacHHXbBWwGsqK1v10sK4+H0nFIndvPn1JJPca+MfYfIXW0Gdrf46430linOsm4MKQdeM
 img6B48rMLrW5wokZCi9PHs35IEgIPnZotbYn+jm4VDzAVefF/eGgYm3In2A
X-ME-Proxy: <xmx:CN4bawqMRrcASfe7Hv8qKllP8rbFo9vGM48fb-iHawLY3YKcXkdEEw>
 <xmx:CN4ba0N4Vhv62fb5lTY0JztJOUU-S5xCJxNPnip0CTGL8EF_m0wycA>
 <xmx:CN4ba7rUUNpA4Cl34HAtFiaHyd47ExE0aWxOqfk9CwbVXZrCNcFdCQ>
 <xmx:CN4ba5eDtkLK2hTHu80t7qyWN8AtyakMRWXxWJhI7FKJybOwaKUNKg>
 <xmx:CN4ba1Ap4UVkqylP9dvu8rMb00dkDHqqjS9yJEcvwEOYU-CbXtOwv3jB>
Feedback-ID: idc91472f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 06:27:03 -0500 (EST)
From: Klaus Jensen <its@irrelevant.dk>
Date: Fri, 11 Dec 2026 12:26:46 +0100
Subject: [PATCH 5/5] hw/nvme: reject a copy reading from a formatting
 source
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-fix-format-race-v1-5-7d2ee57bb459@samsung.com>
References: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
In-Reply-To: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
To: qemu-devel@nongnu.org, Keith Busch <kbusch@kernel.org>, 
 Klaus Jensen <its@irrelevant.dk>, Jesper Devantier <foss@defmacro.it>, 
 qemu-block@nongnu.org
Cc: Klaus Jensen <k.jensen@samsung.com>, qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3095; i=k.jensen@samsung.com; 
 h=from:subject:message-id;
 bh=vTorqzafYtB7HetDdfQiZJaomEzPGGvljfX3QT9kUno=; 
 b=LS0tLS1CRUdJTiBQR1AgTUVTU0FHRS0tLS0tCgpvd0o0bkFGdEFaTCtrQTBEQUFvQlRlR3ZNV
 zFQRGVrQnl5WmlBR3NiM2ZqbUVYTG0yZGdZa0Z6eW9leXRxMmpJClF0UFo1Y2MwT0RmRjRZMTVi
 MWhoWFlrQk13UUFBUW9BSFJZaEJGSW9NNnAxNHR6bW9rZG13RTNocnpGdFR3M3AKQlFKckc5MzR
 BQW9KRUUzaHJ6RnRUdzNwUFJRSC9qZndIU1ZDV3llS0ZLS3JFSzlrQkg5amdUcXI4SlEzT1paRQ
 pRc3Qxa3V5TUtZTVhMZEw3WmkyUTdzdVBDekw1VDRvdmpKM21rUEQ4MS94dHk3MURubzJFSmZTR
 GQ2aGpGeWp1CmJwZ3VKeWhWS1pRWVpnd1hRaDJONi93d2hMcEYzUS81R0p4OFZIZmhUalMwelps
 OXlScXBPa3k2NTVqc05teEEKdUU5OUNtc1BMV2ViMGN3MXBnUDlUNkErZDNMZlVOM3FERW5yYjQ
 2eU9JMThGSVZpaHRpVnhDOFd0a29pLzFlTwo2eGFmMnpyYytJODljSHNwQ1F4UFl5NW9mYWkrc1
 pUMTVYbjQ0UWhXbzlhR0NrSGdPT1ljZG14b0tUcDZZZW0xCkhkbDJ6cnVaWXV3V2RETU9aNVRVa
 UxLb0RQSE5JM2tzWS9DUFcrWjh6M3RHQ3YxcStNZ3pkNnRNCj05ajByCi0tLS0tRU5EIFBHUCBN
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

The "namespace is busy" check depends on the io_outstanding counter
being incremented for the namespace indicated in the NSID field of the
SQE.

A cross-namespace copy command may also affect a number of source
namespaces. Account for that as well so a format command cannot launch
underneat and mess with the namespace geometry.

Cc: qemu-stable@nongnu.org
Fixes: 3bcf26d3d619 ("hw/nvme: reimplement format nvm to allow cancellation")
Link: https://gitlab.com/qemu-project/qemu/-/work_items/4520
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4641
AI-used-for: code (prototype)
Signed-off-by: Klaus Jensen <k.jensen@samsung.com>
---
 hw/nvme/ctrl.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
index 49c9594b26f7..8ac2d33b6a0f 100644
--- a/hw/nvme/ctrl.c
+++ b/hw/nvme/ctrl.c
@@ -3256,6 +3256,11 @@ static void nvme_do_copy(NvmeCopyAIOCB *iocb)
     uint32_t dnsid = le32_to_cpu(req->cmd.nsid);
     uint32_t snsid = dnsid;
 
+    if (iocb->sns) {
+        iocb->sns->io_outstanding--;
+        iocb->sns = NULL;
+    }
+
     if (iocb->ret < 0) {
         goto done;
     }
@@ -3273,13 +3278,18 @@ static void nvme_do_copy(NvmeCopyAIOCB *iocb)
                 status = NVME_INVALID_NSID | NVME_DNR;
                 goto invalid;
             }
-            iocb->sns = nvme_ns(iocb->n, snsid);
-            if (unlikely(!iocb->sns)) {
+            sns = nvme_ns(iocb->n, snsid);
+            if (unlikely(!sns)) {
                 status = NVME_INVALID_FIELD | NVME_DNR;
                 goto invalid;
             }
+
+            if (sns->format) {
+                status = NVME_FORMAT_IN_PROGRESS;
+                goto invalid;
+            }
         } else {
-            iocb->sns = dns;
+            sns = dns;
 
             if (((slba + nlb) > iocb->slba) &&
                 ((slba + nlb) < (iocb->slba + iocb->tcl))) {
@@ -3290,9 +3300,9 @@ static void nvme_do_copy(NvmeCopyAIOCB *iocb)
     } else {
         nvme_copy_source_range_parse(iocb->ranges, iocb->idx, iocb->format,
                                      &slba, &nlb, NULL, NULL, NULL, NULL);
+        sns = dns;
     }
 
-    sns = iocb->sns;
     if ((snsid == dnsid) && NVME_ID_NS_DPS_TYPE(sns->id_ns.dps) &&
         ((prinfor & NVME_PRINFO_PRACT) != (prinfow & NVME_PRINFO_PRACT))) {
         status = NVME_INVALID_FIELD | NVME_DNR;
@@ -3388,6 +3398,9 @@ static void nvme_do_copy(NvmeCopyAIOCB *iocb)
     assert(len <= blen);
     qemu_iovec_add(&iocb->iov, iocb->bounce, len);
 
+    sns->io_outstanding++;
+    iocb->sns = sns;
+
     block_acct_start(blk_get_stats(sns->blkconf.blk), &iocb->acct.read, len,
                      BLOCK_ACCT_READ);
 
@@ -3479,7 +3492,7 @@ static uint16_t nvme_copy(NvmeCtrl *n, NvmeRequest *req)
     qemu_iovec_init(&iocb->iov, 1);
 
     req->aiocb = &iocb->common;
-    iocb->sns = req->ns;
+    iocb->sns = NULL;
     iocb->n = n;
     iocb->bounce = NULL;
     nvme_do_copy(iocb);

-- 
2.53.0


