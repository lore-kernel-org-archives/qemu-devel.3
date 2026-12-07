Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EC4606A321
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hlg5DQSf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaavK-0000oI-Fg; Mon, 07 Dec 2026 10:46:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaux-0000f9-LE
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:20 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauu-0000N2-LX
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:18 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c527383d51eso386708266b.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658374; x=1797263174; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dA9BzgmVtI7bWAUyx7mpARhY57JZi4ERbrr2SBGDNk4=;
 b=hlg5DQSfuyRN8XaZG/6VDkN81rvkcA/Ts3RjzHwPqDENoTwD5OzFIimck61lDLAF9K
 tnTAsFkJZOHbGLJrmObiRJQpS9YRNDBsV5Yewu3nXaB6bsUrJHBeMOBLNUMz79DnD9Jk
 ui4t9GySRH/iWDay92aVpBkWICALhYql/pyxNs5HS1Xv20ehUpKlthDMbJel543K/p4A
 R086G66OtY5dkp9hwTSAepXTxIgCASJ+eQb2UYYTBM8sNOtElR7efniyWx1JPp3IdZ18
 XGzWiYYaYGToQMbIRYZrWyY6oc8BlsK6y1Qtmm3EOFf7+hpI3uxWSX0R1k+Oo9VqaZru
 UuOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658374; x=1797263174;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dA9BzgmVtI7bWAUyx7mpARhY57JZi4ERbrr2SBGDNk4=;
 b=SGbxsHlfIBWd6pvhhrBxXu4qSMGVuoYkdiJyfl5EWLIxi9WVVCLvcDOTWtG9pea/ok
 J5yj+vCP17q6s078IaDym0pV8/rTtntTsfwQl31+lugH+imYqfcQGkq1IHTFzwTJGE2v
 NF4QyXOeS0iWmg4SGvvISLHhS4zQOKZmu2eBrg/jGFLP0sjqgOhV2ZPKLcsIn4teI/FI
 FiuuNpGwY2x1KGSiAG0WHp691xwfUs9FuB3js0pDZmjIgGamDf+A54Xl9Wl80NKvkoVb
 D96p0jpN8muj7DsPZsvHDYL1rwyIVY165OS6Vszdp0jCeW1TYVVRPmAVUMSIaFLzcS8P
 SZ1Q==
X-Gm-Message-State: APuU4Z+ggQA2CHnXfrQQ1pE2/qOlyRP5e5oz/qvqE2V4SDmqv3hsVkiM
 35AZjtSnp76WMc4CpWa0u/e3P0dmVUPjAlgNcn5enC/O9NOy4AY8ML6rK3OsYvXFquk37E8kjqR
 XgjwbnYg=
X-Gm-Gg: AZFdTZcuM/mHvr/Zx9UMJaEdvbwIDjl5glq2i/UQJ+53nzY9jS4h6EuBKYO4IAjwtTP
 V8IGRcrBEF8z5sboEfo6qxeqWROMcrwFH77/Xe2QaxOx6FxLih4QtyazOwZL8wRjljaOLN2wX9Z
 j0z2ybBu2WLOptb+qCvKpDfpEwFL2wUKV1/JN/pkifDr3JL54Or3jogpJGxcVOXZjep2aBHLeIq
 tyWfqPWDb751sEBQyKlVDeX9PqbOG5eHDgn1V5j/UBsnsVWsD3hRgbPbpXKsRZDWY+JSMBPfhiq
 5Noa89veGqu8ddcrRmX3aysYCtkI6nB9AmVuXnYVhWwQVrLPRxZaRd89LemV2VCNM64V1vzdnoX
 40arr03/HSqGGNdG2reVUER+/Pt2ZpNMWUiNeAr3fFGJTA/hjQyAht7u73iSxCA6eWOwvnxjYCi
 o+XuzDj1xT75AsbcIfT1ONcWhtCq/jZZVu8ZOk/t5YtKAeXXTquRIrGRE9Jxn007nUPocasJkah
 QJfbsd/J7lHyw2LV+Gd39g90T8LgmvJ34PPtHDKGDt6YaNOIs4AjfpX9XUeXODALem/jZD/Z6nl
 jNE09zUwEdoAzM8xBSGwYyOFzV6VkX+O+jDB7hP6r2qB76WeQgAmpnB8W/zl4wQfjpEIlP7AoLJ
 tGkYfw3QXLnihVI+LGCtSCSTQIeJAxqcsy26brgerok63
X-Received: by 2002:a17:907:5ca:b0:c42:bc58:f21 with SMTP id
 a640c23a62f3a-c52622437ecmr726199166b.15.1796658374545; 
 Mon, 07 Dec 2026 07:46:14 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.13
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:14 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 05/10] target/arm: translate-a64: set btype on returns
Date: Mon,  7 Dec 2026 16:46:02 +0100
Message-ID: <20261207154607.18329-6-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x631.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
index 4c222e4128..ac1066ea00 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -1943,6 +1943,13 @@ static void set_btype_for_blr(DisasContext *s)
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
@@ -1969,6 +1976,7 @@ static bool trans_RET(DisasContext *s, arg_r *a)
 {
     TCGv_i64 target = cpu_reg(s, a->rn);
 
+    set_btype_for_ret(s);
     if (s->gcs_en) {
         gen_load_check_gcs_record(s, target, GCS_IT_RET_nPauth, a->rn);
     } else {
@@ -2042,6 +2050,7 @@ static bool trans_RETA(DisasContext *s, arg_reta *a)
         return false;
     }
 
+    set_btype_for_ret(s);
     dst = auth_branch_target(s, cpu_reg(s, 30), cpu_X[31], !a->m);
     if (s->gcs_en) {
         GCSInstructionType it = a->m ? GCS_IT_RET_PauthB : GCS_IT_RET_PauthA;
-- 
2.54.0 (Apple Git-157)


