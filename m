Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527E9606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=IHCfw1Vn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQIw-0007Z8-1D; Tue, 01 Dec 2026 11:02:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIW-0007Lz-LO
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:41 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xYQIU-0000MH-Gt
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:01:40 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so104371465ad.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796140897; x=1796745697; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aFieVq3xnkmQsDy0W1DA4tfXxXrH5k5OXBgo2b43Pb8=;
 b=IHCfw1VnaZkaCQcY3dhX+Nj6STVsAbp//gXOx6jf60jUhCWYGVaO6xHSFP8H9mHbKN
 euHtGpu34YRQc9N+IjU1/rvDhj+8GLz34gnDL1wqKnsdI5/fOwYsXCgi+/ruJ8F1MH/i
 f4gMtq/OqIRepKF7CJ/ZgqO80+RP2vRiqs6Be4zVc1KZP1trEHKATP7fApJma5ac8v88
 BX/CT2LwQhSnacCA7mbp+y4cGsnIKbvrzjFEq9G1HB2aarhjgs+/1J4L8NsRc4VUIMqE
 fOCHw7o0KMrIuuzwKV3/bEJmuIzgpWMvCd8f0MvMThq4FAPrxUoIXxwVoje99VoRnWlK
 nx7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796140897; x=1796745697;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aFieVq3xnkmQsDy0W1DA4tfXxXrH5k5OXBgo2b43Pb8=;
 b=xj4od3+ym7QU6yoGwPDqncci2r9SX57r2ZbOsmypQp4tulQVeE09YpEEOVxlY9fYIw
 2xiU/UjSt+rFjF+wPMn4pWT64xr+rLRkDXUB8xjWIg4tkIugDBFJXh/lmaVr1UEC0eqw
 MW0oRRAKv8JI5e/ZIcqgZw+RmqXYSTDHBSiQwCsFYJ1Z+XvpQ74LpP1mF36K8wqV1wz0
 44VBcNEetBvr6b1lb/WVoPPD4xttqftzcx7ox/+8+NPzAwX1irTtWaRKL0OdpZ2lA/tA
 lADR4U2SkTp2LB/9VH5GCtGgndfpxKzmVsYO8bJxjoFmFsV+m8yCPDi/1+A1gkQ1GpLP
 8sqQ==
X-Gm-Message-State: APuU4Z/Eoq1WdyWOGQur1n5P5KopUATXU1h+5mglOBtSnZH1unjypUUS
 OBvk8I21KcT6Q2U8utAJ42Eue/dB503F2DVtUP6ReufIfREibnxTlI/WPGFNYO5GgLf0HA8Ip74
 5galWZla7LHU18FkOQUb3kUF5KJzm3DV5iKw1Daa11F41dDRK14k8/cRIwuZczAUUDDUi2rol4x
 pzr1oq1yOh2QqBBGVcBxhLvY7GenB6nOXVRmBLtGU=
X-Gm-Gg: AZFdTZdOl8vsF61fp2sNzcIYuC4YmqzrvhVMAtEXLxJH+JU9EzJYhAd8ne8yJzOJTxo
 rXfWfc47LqZMd2tGkkBlWVFCXxkp8auqGID4ZV6slBtXVrpJu+omGtBY72Wv+Kkxi32WURsGxL7
 hdl+zhu1e4IY3RRqkyaIXE7Lr7ruJcD5nkZEGRy0O7XUX4n5lBUE6AtzaF1NTPLCHLPzMLZmQMY
 39wlZOVtDB0yZEdLFz8G24NmSaRh1922u6cPBf+DpNlele4EwlAbhGLf1azuLOWvhlIn4TbU06y
 8dKGMEp2EYTBF5V6BDPWVOXjklKmz8fyTqri5lIIFG0M4gJPdI/kuPByYt8vkIaHQfLkVaOwnmz
 2AtTwP/eFfRQxQUvD0hYoeytT2YgfXbBf9TN5ZJb2iTFhuXkxCAbCEps1Q+NDtqmaL9l4NLlnKU
 WBjyB3oCrBbWOVFxdyoGeib0N/tpUtNG2V23lNgVgGoJub3i9Ob4QDnohaQYMHjiKemHSSc43Sy
 QW1E+TwK8GaNShiQMR8hwLafahos6Q9eifPEqWY2FrDpNAemPw9kaO+zu/ghcUQSnfwSDIlnFhq
 5GgbQAc2Y0pE8WkLmIDNJily4bkajq6oIsz/2RaYoHLq8Z6Mo3Ccx3sBpNHmTSqa2MKQjhiTq9G
 QSXp3wmaOnssQVjcvOToA1g10z7hVw1UH92R+qa+eMmQkIZbt21ocJsp/9T2SZwsAFWPaoloJnt
 fBXNWQTPqjXBusgg==
X-Received: by 2002:a17:902:f545:b0:2f0:3123:8995 with SMTP id
 d9443c01a7336-2f03f1e856dmr452409025ad.22.1796140897084; 
 Tue, 01 Dec 2026 08:01:37 -0800 (PST)
Received: from duncan.localdomain (114-35-142-126.hinet-ip.hinet.net.
 [114.35.142.126]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08d73dfe0sm149803225ad.69.2026.12.01.08.01.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:01:36 -0800 (PST)
From: Max Chou <max.chou@sifive.com>
To: qemu-devel@nongnu.org,
	qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <Alistair.Francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Weiwei Li <liwei1518@gmail.com>, Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Max Chou <max.chou@sifive.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PATCH v1 09/38] target/riscv: Add Zvqwdota16i dependency imply rule
Date: Wed,  2 Dec 2026 00:00:29 +0800
Message-ID: <20261201160100.1911581-10-max.chou@sifive.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201160100.1911581-1-max.chou@sifive.com>
References: <20261201160100.1911581-1-max.chou@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=max.chou@sifive.com; helo=mail-pl1-x62f.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

According to the Zvbdota isa spec, Zvqwdota16i requires Zve64x.

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Tested-by: Chao Liu <chao.liu@processmission.com>
Signed-off-by: Max Chou <max.chou@sifive.com>
---
 target/riscv/cpu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 2edaeabf3c9..652e508f12f 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -2876,6 +2876,15 @@ static RISCVCPUImpliedExtsRule ZVFHMIN_IMPLIED = {
     },
 };
 
+static RISCVCPUImpliedExtsRule ZVQWDOTA16I_IMPLIED = {
+    .ext = CPU_CFG_OFFSET(ext_zvqwdota16i),
+    .implied_multi_exts = {
+        CPU_CFG_OFFSET(ext_zve64x),
+
+        RISCV_IMPLIED_EXTS_RULE_END
+    },
+};
+
 static RISCVCPUImpliedExtsRule ZVQWDOTA8I_IMPLIED = {
     .ext = CPU_CFG_OFFSET(ext_zvqwdota8i),
     .implied_multi_exts = {
@@ -3089,6 +3098,7 @@ RISCVCPUImpliedExtsRule *riscv_multi_ext_implied_rules[] = {
     &ZVKS_IMPLIED,
     &ZVKSC_IMPLIED,
     &ZVKSG_IMPLIED,
+    &ZVQWDOTA16I_IMPLIED,
     &ZVQWDOTA8I_IMPLIED,
     &SHA_IMPLIED,
     &SSCFG_IMPLIED,
-- 
2.43.0


