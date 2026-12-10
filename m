Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95752606A325
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2Cn7vAL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbe2o-0007fw-2R; Thu, 10 Dec 2026 08:18:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xbajv-0007X7-8o
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:47:04 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xbajp-00065S-HI
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:47:01 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-389abda70cbso2586557eec.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 01:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796896012; x=1797500812; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uf01orQ04tqcHIT6cYPxBp/rJwdoFrCqcgC5tarH9K0=;
 b=p2Cn7vALudAr8oIv4vjoRbsgjLG8xS4QjR+OfOGKVyvD6Nd8wUVPVlr2P9RznCsW6n
 drDSzGB3z8WnRyni6HN2YFamYbXEsUos/iLoLUNQApUCtbTtWV5pzOJtsdM6/xV5oMZu
 pFUp5zhLMd4BpJF/QrerM82dK8LI3DmEpZ2Qxh8xAj8jWfUk9EOOabzBxPEPz4OFWepD
 xiLQJccGVrfWZ1broTBvBANgTZGB1V3FtcbnnNm8kf9GgDZWqZW2teHAGa8gA1t4xyoG
 HeC+jYossewPFFMsAdWlFXdVuLfvCY5gsXZ2rjv6CW7g3CunPh+DpeaWimdPNZh+nlYq
 9TfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796896012; x=1797500812;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uf01orQ04tqcHIT6cYPxBp/rJwdoFrCqcgC5tarH9K0=;
 b=t6BcnMDsK5q/UoB74+yf7llwOLa9FRO6ixRnRcZUSYBcqUqClg+8Dfpk3fJWdZUnL9
 xwQ8jhSw4pNwR0q7Oz8FReJqbRn6KtVL91XX9vr1gbLFZEqeiCTwf5NGfGpf11XfHy3k
 T4CcRlCrmU/in+6l0OwqFssjnvv9RqQnhzey3V4P5uy/1FW6u+osqzJyJNLbgKH4dRzX
 yRDg5JTbv/ggjEcjT6vq+QheU10p4BcLnsDUI4UoqvFEtNwbbcgo1SBcEreZCBiuHa17
 D0cqF7Zt4rJ02Be0wbablcmpLlaPI2YXZB/qbhBeXxbKSRNjavLgBwcGbpundOSqZ0ei
 0U7A==
X-Gm-Message-State: AB4q+uFsyx0pZW7ietGQYPl2VnKTCZXRiXHbeHOg7AETLcFsNRpKhCTn
 R2rcGFaHU9sEvZK0FJTb7SfksSQKAOhLH7frjNHg4TquTDDb0JsFjKh/u+DwgwQK
X-Gm-Gg: AZFdTZdY3hbbE9WrIV1Sz79Grkx8u0ne1Eaa89Wkx/Hiz30HOoZqDLt+8JGiksSwO/9
 2ixyLjmCyf/+sQUQ2J0/RqApS6ftRObgd0zWiSPx/2QXJSN58A/lAAhKSgEfV8o4hSakG23ik+d
 AHr6Da0VqeNe4BtpH6JX+KQ/bs2/5zOYMecEj8qRgD4cmeu5vV5HDRzs/5dTevlLAgjeI+3pgvA
 uGdzM+DLNLH3Tos/J+2S8BdYrehWZXZsVYah1PLDSa3xaNGHPfWp4HHRp4TKjHPQk8mpWsk2UBh
 f47D23BLSnOcaWhD2GgTEH21q6qBwp4sTRDuKgnfGIUBY1otodjuYosMs2mbXLDv+I3VKgba/MG
 BTHPpJO017+o/eqH+YDbsZ110muFAkcINB0E/7pDyeoDkcbOHQNpQJatHQZmcuc/c6H4MBib0fn
 UcVVWw8UcbIIZab+7hf+3ovJZ0/kZjfSVUKiVLkRZokIOwEby8Ct6hPGz7vrv7OrmepQIlIsbNY
 tBoibadceCTizk/b1eLV3itlQki+WN9pZlujw62xQ/PUClbphqFGMntfw/mqcVR565PjpLl+2ZO
 zCn6bWD3TMqTxUY6CyojS316fUlhiryQUZTu4N4/uKrihi+4dYiB
X-Received: by 2002:a05:7301:908:b0:372:32a1:b384 with SMTP id
 5a478bee46e88-389bc63d25fmr4913289eec.33.1796896011882; 
 Thu, 10 Dec 2026 01:46:51 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befc5d03sm16632350eec.25.2026.12.10.01.46.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:46:51 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org
Subject: [PATCH RESEND] hw/intc/arm_gicv3_redist: Fix LPI bounds check in
 gicv3_redist_mov_lpi()
Date: Thu, 10 Dec 2026 09:46:49 +0000
Message-ID: <20261210094649.5121-1-q1969730106@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=q1969730106@gmail.com; helo=mail-dy1-x1333.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 08:18:42 -0500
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pendt_size in gicv3_redist_mov_lpi() is computed as 1ULL << (idbits + 1),
which is already the upper bound on supported LPI INTIDs rather than a
byte count. Dividing irq by 8 before comparing against pendt_size
accepts out-of-range LPI IDs up to 8 * pendt_size - 1, causing ITS MOVI
to read and modify guest memory past the source and destination LPI
pending tables and signal out-of-range LPIs.

Reject INTIDs below GICV3_LPI_INTID_START or >= pendt_size, matching
gicv3_redist_lpi_pending().

Fixes: 961b4912c133 ("hw/intc/arm_gicv3_its: Implement MOVI")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5121
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
Note: Resending from Gmail because earlier attempts from 126.com timed
out against nongnu.org and never reached qemu-devel/qemu-arm.
Omitting direct maintainer Cc to avoid duplicate noise.

 hw/intc/arm_gicv3_redist.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
index 90b238f..0ec5a1f 100644
--- a/hw/intc/arm_gicv3_redist.c
+++ b/hw/intc/arm_gicv3_redist.c
@@ -946,7 +946,7 @@ void gicv3_redist_mov_lpi(GICv3CPUState *src, GICv3CPUState *dest, int irq)
                  idbits);
 
     pendt_size = 1ULL << (idbits + 1);
-    if ((irq / 8) >= pendt_size) {
+    if (irq < GICV3_LPI_INTID_START || (uint32_t)irq >= pendt_size) {
         return;
     }
 

