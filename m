Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4217606A335
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=irrelevant.dk header.i=@irrelevant.dk header.a=rsa-sha256 header.s=fm3 header.b=RSTNccnL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ngCvImnb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbymG-0003Xs-GA; Fri, 11 Dec 2026 06:27:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xbymB-0003X2-BW
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:26:59 -0500
Received: from fout-b2-smtp.messagingengine.com ([202.12.124.145])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <its@irrelevant.dk>) id 1xbym7-0005nT-68
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:26:58 -0500
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
 by mailfout.stl.internal (Postfix) with ESMTP id F11371D00315
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 06:26:53 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-10.internal (MEProxy); Fri, 11 Dec 2026 06:26:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=irrelevant.dk;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm3;
 t=1796988413; x=1797074813; bh=tLyzhY5u1LEDE6XSFHjX5mCpCM61k5G2
 TumVCKU/swg=; b=RSTNccnLD3ef4RQHRYjpbTZEpIwDAh0H+ylx61wR8nbbVqKH
 j4WUwX76J/3/GfX3qYDhuMIiaSTdO/iAybcrCrKrYpbdRJMrtupcOCSmdsMaSTmr
 CyaR0c3JTOoEkBnRJLkPUEjUpAlvnRk71hZ9Fyguu91kATPJYsA/WA3CUgQqmr/o
 zVHVjj2ee3isb3hrhTO9fovPUAqvmnJz2d7QClSSGgrL/5l18DoF45I6g0wUlrhT
 umzQ+N5PVqY26UgZlyfu3tYaTnUzzvAXQ2xouf1zeLdIuazFqtiTpPSC/BKLk8fk
 +E9biNoQHflcQ9x5Afos+fCK3lyf8cUgrzdSIA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796988413; x=
 1797074813; bh=tLyzhY5u1LEDE6XSFHjX5mCpCM61k5G2TumVCKU/swg=; b=n
 gCvImnb24fLgkDNqAaG/W0D7FJPB0UGQzLZGY1yiOau0oUEq1Zzwdlg3hvUOMewF
 eT8UvW38i9fjNB5+3RMqKJNnwTbNExLGAm1n1KXZBw4CsRMns5O4E3w29lYg4nS4
 G3f5OE7GHffkKyevNzoVDv0xZRNauJA786k4emwYVMURQey6xQ/pOkiLvZr1Z4jv
 rZE58ex2fRyIs0xHi5kqIkO8qYlNxdBKs54jph13KCsEUMQcqm9sRq0GzxfbR3ZW
 evXUkVlT78+itOvlhGLWgzWDiKsCIIbNppi5H7UjnryMW/e9Ha868R0w4l2Cd3cc
 LqwWlJmY2yc/8ICuwlhow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=irrelevant.dk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796988413; d=irrelevant.dk;
 mf=PGl0c0BpcnJlbGV2YW50LmRrPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm3:rsa-sha256:rJT4VmQ9RRfFzmTQF62bAjM+jsylVreUWH0gFNSLAlQGLBH
 dXa7HSh2jXLuv3HljMqyvxKmPdUIk3MfafVCuYsdb6aUYLkNpgeU1E3upA4Wo85P
 QKCdEfiXKqm/mTXbwpd3hGLLT2x67RreD5xmewAjpUTxgPe9M+LQKJEx1rAO3rRF
 mxM9FnXEzKOHSuLFIpVeNYIu24yFa0kiVHGfKHvBddi3biXbefJzM3eGJ7r3k+Pn
 CYUI+Nyjl/Tt9DD5x+3GjBfInLbvAfLopwbqX7YfSyuYhSoHjv1o07eLN6hy2ki7
 JONcCnPsLS0s1R+8oxhjGDnKrPOIyAOi7R9cCug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:OEOg9vSdHugrv+Hd+CFK0rjZ+FmYIY2WX1loL2E2sGo=:eogaP3L4MleHTDmNgBLJJwLBEEsn24mJGGt9X8P85wo=;
X-ME-Sender: <xms:_d0ba6vHXG-AZnZ9LVp_KI5WuUiJi2uUDqTU9E-HhKHA3oNPaXZUqg>
 <xme:_d0ba20ckS9LFNeF8hkEpZ27YrpbZ03jAp2HPNrkz4NL1Do7j6sorybEOG8LBKXpM
 NNx_IDxvleMvspWfUzA2JrdmkkZsiIfdVXy1tRvoU8nYA-dKYHicyPioQ>
X-ME-Received: <xmr:_d0ba7UMnVlOLqu8q2KaA7RGTUuvcmSNf345g4ICyCF9gsOvcCeL97EoJwheukFxlZ_MoXtt9S3KULYXiizj36bIZvhXwewYYazQG2Lm99Azu3RVJlZPrt8DxA>
X-ME-Proxy-Cause: dmFkZTF4EQAxn90fc+UTJyzmgXhTEY0lnOBec6W0SbXfSwi/JxTE/kVA1KMSLxN83kaKZ/
 iq/jUOk28m2UMv3SRzXk4CRYRjvLs9iS7uLY8dm1L9hIroUMi76GXjr+4L1/Xs2hpXSGfO
 SRpuJA3qsiTfiEKV8v8BzQmbcZ+WZsFJQr8IroGwgAZvVB+8l/0GW9u7U7pN2u8fMbV8jf
 S7sWdmgPG/Xx7W6PvIqap7F43UPUBf9HAJlbwruOgO+Vc/1kt5Yza6vpt8BFrU13t9xzDt
 sMaMhv8lAVyQyQsfweWmWFkg2h20oQsM74kSJuOJXUnRX5QCr4fa1c9xUfuXA7eYaduzbr
 L0fSasgt6LzfBVX9ZxSi1ixP+Ahi7x1Pzx7p/8WMYv5uTb7ZN1ytja1ZPYOGVfPkz+nlgG
 6shjKuJK6vp+c0shAHFkCnceH7uRJxBH1rSgi2DJ3tq+LZhIzzxnm/KwSxWqYQpbXhXNYA
 pLxl4G8QrXHf471uctYNIhXZK/djasSSctWjldeBlZvBhfoX8Y9WrpncTJ2Zbrh0G1tQ3G
 tCx7HG1dk6MwZUIuoVq/7UHTImeM1wOfPy8a6NS7uH4JLiWO3kQjnNoO4g45Cr9vLoU8Ue
 3OfvAI1p+P2MpzxZrLDKVYnEUab5U7YueaEQZxpdq0ZMbifYvn0QuasG5fGA
X-ME-Proxy: <xmx:_d0baxLjaNnHESUOcQhKCaakuOJ3kUXFZkG-Ay49RFBCQuR5GPZi8w>
 <xmx:_d0ba91I8kwoTQBHjDdKSICbPFmTh_AgmxVbiTf2gkYak4Y6Fe2CKw>
 <xmx:_d0ba35oEIpo1aTkAjTyaYrdXbjQtjV3Dd15Upco-kjyzVXw8eOluw>
 <xmx:_d0ba28RU3FW4pkaQjFsyD_A-Tq8h7ABZre_PeCPZKInEijFbNk5VA>
 <xmx:_d0ba6UEne1cqk1_OQ0Ym7WIMqENJINyWUPXlPxn2OMLTgNL694jAfDT>
Feedback-ID: idc91472f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 06:26:52 -0500 (EST)
From: Klaus Jensen <its@irrelevant.dk>
Date: Fri, 11 Dec 2026 12:26:42 +0100
Subject: [PATCH 1/5] hw/nvme: fix stale source namespace in copy
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-fix-format-race-v1-1-7d2ee57bb459@samsung.com>
References: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
In-Reply-To: <20261211-fix-format-race-v1-0-7d2ee57bb459@samsung.com>
To: qemu-devel@nongnu.org, Keith Busch <kbusch@kernel.org>, 
 Klaus Jensen <its@irrelevant.dk>, Jesper Devantier <foss@defmacro.it>, 
 qemu-block@nongnu.org
Cc: Klaus Jensen <k.jensen@samsung.com>, qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1049; i=k.jensen@samsung.com; 
 h=from:subject:message-id;
 bh=31Za5bUeEji/0nsVMOX+wCJgvRBzjdzdJ/9MSxzTxAI=; 
 b=LS0tLS1CRUdJTiBQR1AgTUVTU0FHRS0tLS0tCgpvd0o0bkFGdEFaTCtrQTBEQUFvQlRlR3ZNV
 zFQRGVrQnl5WmlBR3NiM2ZqS3kwT0hlbjM4TVI4am9PaDVuQzdjCnVXVGtadVppOE9lM2drd0Fq
 YWVWSm9rQk13UUFBUW9BSFJZaEJGSW9NNnAxNHR6bW9rZG13RTNocnpGdFR3M3AKQlFKckc5MzR
 BQW9KRUUzaHJ6RnRUdzNwSFBjSC8zZzkxa3BmNUtNVTZ6aHZzd29WeTNNN2d1d1Q2NEI2d01vTQ
 owSi9ENGYwNHdMZWhHVG5HVHJkdVJIVFJHUUxCSndaQkY3ZGJHQWRBM3BLaGt0SlJFVkF6R1poW
 kxMelZTS25HCk4vUk9DM0xVWjczTXdlNHVnUjN5SWM1UmxDU0hXSkpqK25UWnFKNEFXcitBU0sz
 bk80a1NzbXNQcDVvZTBUWVAKVkFCRThpNmRDM2hOdFZpNmtEVzh3WVVrOHMvMStxSHUwNkV4VWV
 NN0JUcXFmWEp1RGFacHQvbUdIby9ITTRUZQpabUEyWmtOZDJ2QXE3RzFGWDYvTnh1MXNtQWNscW
 lIcDg2RXFIZUdYTlh3eVU3R0U4UkY1VDJ0YXk1a3N2b1ljCmVpaWlvc3RFR2dPS1FKKzhHYjF4W
 WtPTkFyUERPZzRhWGFKaTBiZmN6YnBHMnhqeHc0NHhuNm5UCj1FM0tuCi0tLS0tRU5EIFBHUCBN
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Klaus Jensen <k.jensen@samsung.com>

For cross-namespace copies, the source namespace is only resolved for
ranges naming a different namespace than the destination. A range
specifying the destination namespace as its source carried the source of
the previous range over, causing the read part of the Copy operation to
be issued on the wrong namespace (and data corruption).

Cc: qemu-stable@nongnu.org
Fixes: d522aef88d42 ("hw/nvme: add cross namespace copy support")
Signed-off-by: Klaus Jensen <k.jensen@samsung.com>
---
 hw/nvme/ctrl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
index 5755aad1fa72..e01a7f9ea911 100644
--- a/hw/nvme/ctrl.c
+++ b/hw/nvme/ctrl.c
@@ -3275,6 +3275,8 @@ static void nvme_do_copy(NvmeCopyAIOCB *iocb)
                 goto invalid;
             }
         } else {
+            iocb->sns = dns;
+
             if (((slba + nlb) > iocb->slba) &&
                 ((slba + nlb) < (iocb->slba + iocb->tcl))) {
                 status = NVME_CMD_OVERLAP_IO_RANGE | NVME_DNR;

-- 
2.53.0


