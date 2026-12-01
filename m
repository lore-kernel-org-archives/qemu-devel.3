Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F78D606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MT7blWZq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWK7-00039T-3R; Tue, 01 Dec 2026 17:27:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJU-0002fO-DK
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:27:06 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJR-0001rS-IS
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:27:04 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so7178503f8f.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164010; x=1796768810; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X24lQNp0yCVrqCdiMJYlWVL0tzsDBTDHnSQieZUqqek=;
 b=MT7blWZqLSKAPxhvnfdlTpitV2zQ8Q3gVog0VP2BDttBQljAU2pGLwEx/WR/bKfWb2
 c5MY7vneDmN8hUCblsdo9dhKpY+QdUUTR/UOcpBEQiJm1OHOoNxPoAvGr5vhWgDEEsZk
 a94Vxz3FWnIBwV2TUCoVAwTCsewgoIDPevnhGha//OjdZ/IvFI7JhpSAma1LU/VrfwFS
 /tn7+JT4xgfvc2FEJ62GIexzt4piltS7/iSd5lDeazhTgerdsgzaLrNH6tju6DzYiL1n
 +f3XInFmX2BGLTvl4cH2vu279PJK9LRayEAQ0xKz5TUORMLP8XMrETsDDx9IElZ9fIyQ
 s9Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164010; x=1796768810;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=X24lQNp0yCVrqCdiMJYlWVL0tzsDBTDHnSQieZUqqek=;
 b=iuSSLjX2Xw4Yq7+A208uxPKLJiUe3ZknVPo+BBV41rQdUEWOPgZs3bXaMdjZP+uCJa
 xTJEnXRhr6eY92LM4hn2Hj/JTRNG7GYBRHoWFUyRrSfHI24zZ0MAUaVoptFQA2l6R6UE
 wnKCWrViwSeb1Cj56oXPcwbZeCvawHpVVgLQNsajX8JKDth1iRolhtXFH00K9bE/VIAs
 iSdxODcT14X1nWdBz/Ng+i6A95srJZmn/7xxFHorINWaSsH0ec4iO7fFH0y20l0oKlnM
 0ivhPFw7eh7qxX212uSHjowlutpkeBGbmLml84uqR81J7YkzaJbY8YMvrMme9OZtQ8Ti
 bMHw==
X-Gm-Message-State: APuU4Z+3W6cXOG4j1mt6EJs7w2mGWmmN/bSdihZJJCPeuya7kvWV+y0V
 LrECudM9jekNvG14+dukhTsV809XlwNHiKiDliqbEJFg1X6NFxOaZ2ZUAK/JJlKLi+HSUVk+4m8
 HjTiAlEY=
X-Gm-Gg: AZFdTZd8CCgYDVKgNmuCvvBDglnMskjNHyIl1nV0IMueC+CgOYxks+0lzRXwb86shd2
 hJOYjccV/gVFleYNBPCoo4imkgiPLTwKoB0Cpjwgv3dvwuUPgUtgpd6go/dJfzwHGgyalcxmJpP
 7tm3O4kETgqqPljHMLGXZwEs6gpBL1QCmYdRhrIoqqCIwBd5KEZM4YLQySUu0tlmRAIkgl0KL7S
 LXyPT50/nuqu5qeIv272UOWP8RIklWYUSwzYpCDJqs98N4RgRbojnh/fc+ZL6je/0Bnt2n/c1YD
 ATJs1PMNjYxX182XK6IqFgvN4xda9x7I11zRRNenkA9i9vfoII5SEmCCZhBkDqoIMvWy1t+r99V
 +E4FW8WFryNE0zJYj6pHzUQiDWU2Wrp8x2wScwoB39l03jrCQcgT1CHuIVLmmsg+RCIxbE/mmXE
 9qWY1dF+aqklCFKeQnbDKJ08RrzNhh6afNS6isogNnlLI4Sai8jTdPXFE2CZJ481GtyBzK/MPmV
 lIep6YNbjW1IEegAcH5zB0xI2J6v1zr1R0PvJ2y3Ac++nua2BfMPoLRY1xQyhPM0F3ahXmSZhQs
 kTsHJUJnyXh+XCpa3H8D6ZwPS2Lmv8vq0yjD1Bseqb3ZR3Yu6XkZkxUNS/238ZFnOJw9Ns4OGS5
 QiP+kNurSJCB/mzJOq0qy6x+MV+wap3ClUCOSeD3kcnMB
X-Received: by 2002:a05:6000:2f87:b0:4a7:1428:13dd with SMTP id
 ffacd0b85a97d-4abb19c173emr71411506f8f.21.1796164010048; 
 Tue, 01 Dec 2026 14:26:50 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.48
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:49 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 06/11] target/arm: translate-a64: set btype on returns
Date: Tue,  1 Dec 2026 23:25:38 +0100
Message-ID: <20261201222543.49402-7-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FEAT_BTIE introduces 0b100 as the btype on a return.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 9d365ad4e6..598349e48e 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -1949,6 +1949,13 @@ static void set_btype_for_blr(DisasContext *s)
     }
 }
 
+static void set_btype_for_ret(DisasContext *s)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        set_btype(s, 4);
+    }
+}
+
 static bool trans_BR(DisasContext *s, arg_r *a)
 {
     set_btype_for_br(s, a->rn);
@@ -1975,6 +1982,7 @@ static bool trans_RET(DisasContext *s, arg_r *a)
 {
     TCGv_i64 target = cpu_reg(s, a->rn);
 
+    set_btype_for_ret(s);
     if (s->gcs_en) {
         gen_load_check_gcs_record(s, target, GCS_IT_RET_nPauth, a->rn);
     } else {
@@ -2048,6 +2056,7 @@ static bool trans_RETA(DisasContext *s, arg_reta *a)
         return false;
     }
 
+    set_btype_for_ret(s);
     dst = auth_branch_target(s, cpu_reg(s, 30), cpu_X[31], !a->m);
     if (s->gcs_en) {
         GCSInstructionType it = a->m ? GCS_IT_RET_PauthB : GCS_IT_RET_PauthA;
-- 
2.54.0 (Apple Git-157)


