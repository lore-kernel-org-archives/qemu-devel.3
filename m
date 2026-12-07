Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C7B606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SpMLFY8k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaav5-0000iC-Mb; Mon, 07 Dec 2026 10:46:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaux-0000f2-4v
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:19 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaut-0000FQ-S5
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:17 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c5545be0390so52319066b.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658373; x=1797263173; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NtquZlqTTeeByfaT2uKvxXI1QxEcpiu7ef28Gqzkecg=;
 b=SpMLFY8kCDV8hEFx3RXnhegx/XtUvWvUBafkNx5O2TxADTBMoIgYe3/U9kSbCyx75y
 teGdfs2Ei3kPj1Nt02xAti0hiruD0FU1pzwOUHwX6kyQdT+Nm8YZIZGwGOdukaGNEJnM
 KDfxv29uEJWOM4I8s4/g2qktuo2u9aSlgnElPgdFOtlAa6ZRVkAOCR2oFqpxilwTLik5
 BEqq1cxn/rAaBuXkLQq04ZuyQhtKxT/xJTkbVymGjurX69S2ukbukK+YLOKD9cNhLb3L
 rGdqQKmMVf0oPBiTfz/8t8XOh66PzVfn7tJw9LfqeCAVGJJXIso4NB5gqs2vJ4LUy7gw
 41IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658373; x=1797263173;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NtquZlqTTeeByfaT2uKvxXI1QxEcpiu7ef28Gqzkecg=;
 b=0MrStTybGSbADLA8r4HKTXlLnRi2ufhd7SP+iBJO1aFJBgixoe1A++wRhK69o4Tqyp
 veiVb+lpsSfPfkesy0O6slMb8hXomosaGS+rR7XV8g26pElaK1arFsvzm8UtaGX4/fYm
 Z9Feh87skcuoZ+6mOSMiSheYkdrKMysnekBSuHeOvRRTvt8vTECc/En5IWInUj0UirsI
 +8Nxi2A12INBcyc33CaCWSLtZ7be/xnnXG6TlniLuW9tiAhvVlcwtiDwuybHig3MbuCt
 nxeonHJm9caisQKSsPdajQLR2I5Zj5YxNmDmu9E7ZRWXnYdO50RLB6Msy28ErgCBBLQD
 PWHg==
X-Gm-Message-State: APuU4Z/yIReQszL1yJrMPaYTxvSPlI9KaZrNr2ov/VBBPo4MXlZtCBQf
 fNpHd64zd3gC59eQj1hKznbkajrmxygncZzJDrKAXv6yV700p5SU/RBYiP5r4L/QyGx1GD+x5Z9
 a9NXSGVQ=
X-Gm-Gg: AZFdTZfsA4lkWJr61Cn3QuZ/1heJnQ/OuQM2wl9Sninolk0rbQsazCHz7s8OHD/q3kr
 97vwGu73VCLaExEUg1IBL8Bh8kQrstOYdVMYfIoLINAoztiySN/iYaoIFSd2qcJtFjTHX4RyYH4
 HWmREwx2VNPdDdZctS7ReqOsHFpRuH0BpG+QbXNMEXtO2547xNMCraAwBPpqO7y6EsXbrO7Jcxd
 MCbyxUDzZc+bfg/ex5YUmiXFSe0pvlBn3DTqC9rZb9DIXf1xALLcy1BtdJUSprEqprKSkEO0RA+
 vSJOKHnVAzj8+iLcCCv1CWw9B7pP9s8mB7QxBx4TP7JpLXa5feNAhwJ2Cfhv2SU06im7hwF6KlA
 L3uWZakM/GKz74i9C/MOZHPQmIQncZzhcrjL1w0NO6bFHGcWNtpuFssmctsdN7Bnn8o6SKhhCb4
 QM9K1zoyDXnI++ZggkR/gzCd2mFONcFP5d5aa+H71sn+XTlJrVkdGgeLXju89yxNAw/2I+CoMdS
 vYX6NmqTZA/x+ykkpMAXi/J6EK6oSj4fDRiKMma90o/xFH3lrx7EnRt2sLkPV+SOAdZBOgHRzm0
 NHxBbHmBmePQ3HP7Bn+23JUaAHlNZI/fnu6JaVf8gAtOuV4Jlb5zHgjqMRLyYtKX2r8M4NpAdWX
 gRFOi+mPEwLtAFGv2i38FyAoHzk10ZD8XODLyrX20CEKh
X-Received: by 2002:a17:907:fd17:b0:c46:6a50:40c2 with SMTP id
 a640c23a62f3a-c52624b710amr697452066b.39.1796658372861; 
 Mon, 07 Dec 2026 07:46:12 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.12
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:12 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 03/10] target/arm: translate-a64: implementing
 btype_destination_ok for BTIE
Date: Mon,  7 Dec 2026 16:46:00 +0100
Message-ID: <20261207154607.18329-4-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x632.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 79e10bec28..851dbb7817 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -10983,6 +10983,34 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
     return true;
 }
 
+/* BTIE variant of btype_destination_ok */
+static bool btype_destination_ok_btie(uint32_t insn, int btype)
+{
+    if ((insn & 0xfffff01fu) == 0xd503201fu) {
+        /* HINT space */
+        switch (extract32(insn, 5, 7)) {
+        case 0b011001: /* PACIASP */
+        case 0b011011: /* PACIBSP */
+        case 0b100010: /* BTI c */
+            return btype == 0b110 || btype == 0b010;
+        case 0b100000: /* BTI r */
+            return btype == 0b100;
+        case 0b100100: /* BTI j */
+            return btype == 0b011 || btype == 0b101 || btype == 0b001;
+        case 0b100110: /* BTI jc */
+            return btype == 0b101 || btype == 0b110 || btype < 0b100;
+        }
+    } else {
+        switch (insn & 0xffe0001fu) {
+        case 0xd4200000u: /* BRK */
+        case 0xd4400000u: /* HLT */
+            /* Give priority to the breakpoint exception.  */
+            return true;
+        }
+    }
+    return false;
+}
+
 /**
  * btype_destination_ok:
  * @insn: The instruction at the branch destination
-- 
2.54.0 (Apple Git-157)


