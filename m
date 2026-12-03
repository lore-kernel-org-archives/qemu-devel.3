Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C1E606A333
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Dmpzz2zd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4mB-0003e4-2p; Thu, 03 Dec 2026 06:14:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jw-0004Zr-TT
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:41 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jp-0001t0-Ql
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:40 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so9529650f8f.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296348; x=1796901148; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ljjvDik1vrL5YpV24vGR8L8IDImZ7OwMV1clvlOtG1M=;
 b=Dmpzz2zd5bEPklGJLwLT1C7tfmJxEly/a35y3s1Jjj6xZMy0z/hcTHF83DQjEpAJcA
 YuX8q2mIbuPzxHHg0bLdhAKlkPnZf8lXGEPiT4prLc64HQRtBu58UUSai4RgQABUOSpO
 vBLxvXz1fpPW1wKZBhGJ2xsYLUe40J27/ugFzdYFLdEtXaXJzLwzgFgsB7XzNnQxAVi4
 nIbEGLsaPr0QUGA0plxMOTi+s3era7Cy1Dp03UUj6BIiiQJG3YMmPqFEi2AOUTzrZWiq
 u9wJfdADvo9QSKpYlZqatYIDBUTiiv+fy4Tfk+185LBnP60cpPbmAERhHvLoQP8w9djt
 zehQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296348; x=1796901148;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ljjvDik1vrL5YpV24vGR8L8IDImZ7OwMV1clvlOtG1M=;
 b=s/aEL39KP3VtTdNJ2hGb+5t+0RyDf7Jii+RtPZQF5Bc7GtU3Zjep6/8UhCw67PkwL+
 Ip8v/7wHPHQadF1kV1VJloPpk0Hw5PEq6oNBIQXsoXgH2Q/PjsaZhvbUqhmSmZ++oXRa
 5wXDOHmKegXdJ8Rrl6aiP4mzCOQauKhGaFFcHQTqqBx9TzaT3eCLybvhi18GWZcpeF5l
 feOk+Went6WENRF6jR4SSN+SnbIrLDYYf/y6f8WSYCMTJk0cTByjtyHGDiWgC/lBSP4J
 nk5hx0yErYWjhrh0fKy8XP++5Yffbh4S+XAvEjNHx5NCzAIrBCjuuupUO+skjPu7fsju
 b6sQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHqqpDZTW13RXwkhIlgHFScqSOxGiyOraps8Qdb7XTdulE0yvz+cwkYzSro0krK4+q1hZ8RIU3q/FrF@nongnu.org
X-Gm-Message-State: APuU4Z+OZa4dweHjESpFq2hsMGCeUeUu3pingimBNOZ0w/uY+jl7efJl
 zCs088hJVlwENmwiL6UhRtnGcTPzlZI5pPTR4JEDRJ3yxZR55Z/RszarIKn2D0FOja4=
X-Gm-Gg: AZFdTZdcbjZeYYJTfXjmFjlt0mKVx9dhbts8ffw6H7v4hZwr3Im32G2fnb3MuKN6wNq
 +qm3f//YodbemYL/BGsmw1AVS0IwcJFxOi7O3/UyeuHGReA6L/TVgZ5VJNG2fanHeUPHNqMv7B8
 nTNNexbI9Lk7wz7EqwTDzrf0+2i61NEFnjVpu6fY5GS1n/vvCT6s0ThJKH9a2o9EC81VwPyYZ4Y
 /oLKW6HQCr8xKb1Lo4Y5czZSeQt2jbh3W0MuaI264qo6i9CTlFNqq6LvFIDnzHgqPfAPXLLzdkO
 yuF2yeMEYRWWrZWYoNZFizSx+wigtKvGDMnutinxo+hlPkClrlfNlcnHZAVGRUWaPmEQxLL3wmK
 l5+X9r62k5f9amnvFb/W+snDJexqvy5EmlOGPPK9HU5fzVuYXE3WES6cQvvg238Y8B/bxkqlhZf
 bcjbwb/dv2aLsgZ12Q1qgfUp28M6dVZ2PGFV3eQ+OH9MtSA8s5N1XXCwvIxzNPR6TZjsn0w7rh3
 +ohez15Kr1ADvRyr9RNEUq5L+b8dOVASKkdehiD7CsfwiXO3/7chhRMoJfW/UXns5NVe3/zX+AK
 y8BOu8UG8+oUrDt8KNxu7fKHlhnou+AsreiSd2v/Auc+mvtd7aVFCVTQNTFh283fPZ15qWcOgMG
 oR9ogMXMgBNFAQb7myQJLAIyjCUKLjF3V7g==
X-Received: by 2002:a5d:5f4b:0:b0:4c9:845e:7722 with SMTP id
 ffacd0b85a97d-4c9845e7738mr15498118f8f.3.1796296348166; 
 Thu, 03 Dec 2026 03:12:28 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:27 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 67/77] hw/intc/arm_gicv5: Handle virtual=true in
 gicv5_request_config()
Date: Thu,  3 Dec 2026 11:11:08 +0000
Message-ID: <20261203111118.1380524-68-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Support returning the config of a virtual interrupt; as with all the
config-setting functions, virtual interrupts can be dealt with
similarly to physical LPIs, just searching in a different IST.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index f72a354cae1..f75c9ce0f8f 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -988,9 +988,19 @@ uint64_t gicv5_request_config(GICv5Common *cs, uint32_t id, GICv5Domain domain,
     uint64_t icsr;
 
     if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_request_config: tried to "
-                      "read config of a virtual interrupt\n");
-        return R_ICSR_F_MASK;
+        const GICv5ISTConfig *cfg = ist_for_vint(s, cs, domain, type, cpuidx);
+
+        if (!cfg) {
+            qemu_log_mask(LOG_GUEST_ERROR, "gicv5_request_config: tried to "
+                          "read config of unreachable virtual %s %d\n",
+                          inttype_name(type), id);
+            return R_ICSR_F_MASK;
+        }
+
+        icsr = l2_iste_to_icsr(cs, cfg, id);
+        trace_gicv5_request_config(domain_name[domain], inttype_name(type),
+                                   virtual, id, icsr);
+        return icsr;
     }
 
     switch (type) {
-- 
2.43.0


