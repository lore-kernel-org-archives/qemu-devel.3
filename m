Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AD5606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K8Ip5JGa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVTr-0001gV-Kx; Sun, 20 Dec 2026 23:58:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVTp-0001fi-KE
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:37 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVTo-0000e0-27
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:37 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38ab8092b33so1116708eec.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829115; x=1798433915; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QuLMNVZqnld+FvwduE7rgP/c34Qt5qx3b2XamEFMVf8=;
 b=K8Ip5JGafx7NhwoZyQ94QiZFk85UYIvHsmgpBAA7l0BCiIFR/UtpceNQ1zhRNpOF7w
 ohmtoByw3abZ2XTicPB3N1Icull6faFEwwXXYeCQUn6Q1ylmkjJ7IStYFN9Hkf8n9Z4g
 AeWOvv3PH1Q2U6PAV9COEMASOs2Inc6QBfRkaxMQnEZIx3dFt0jbMmUlcW8RmUh7j7Bs
 oWPuRVhOpwSvz7kzQfOQXyJp0fUWF8MIkAjNGnESfalrCIQwD6wP5jncd/wKGWVxwzI/
 ZXyR0oikGAEqLtNwKn6vIzzaT9OHiQEYfClecahdp5gP3mABhWKkopj3RJ13h2aEMlww
 EQQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829115; x=1798433915;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QuLMNVZqnld+FvwduE7rgP/c34Qt5qx3b2XamEFMVf8=;
 b=jo6MqZr0DM3z5/WzqF84Rx/krIzKPf27mDxS2Fse7r9I7DzAWUVRqeN2iWfgek97i+
 0T0SbXIc4QRr7Gt/AsVpaHBrDRhFgSTVfnfhOehVLAK/kBXiExCOn4olU5PIAwcNCzLO
 JB4NDQiUkr9lUIloHQAvknp5WxIIH/A7NP5KiKyIZ0r3ItUipnlGKu6UeLUqWh8rlycM
 ANtVmEec3SpKMp7O48dXnPb9PpmI2yogQ1hj6oWAa+DQ8bfsyTAjHZoMxc1SKY56QcbR
 631jmkUmRKXUZ0BXwbjkqIEdB4UMe6UVjNJBwqKRKvJx+BN9IB0wFaxIk3tm51+jwf++
 s/0g==
X-Gm-Message-State: AB4q+uEg6vDgcLESHMMNxEvN05yea8gkMkYWtS/aQvgDLWT+n/7oPLFG
 6VUoGvN4pP6ozS5Cte9+4V2DNk6D1j8uhZMhWzi5Z3jM+nywBgKOne/uGmelEEXJW/Tm1JF+fUf
 IuznWmcs=
X-Gm-Gg: AZFdTZfsjZvcODZ2T7JgJLeR+ZIL/Ze8URPc9V76FINbpzv9097kxK8fIwNjdmaY5d5
 vTaxCsQTyMpxpDsnqrD8zs8+TRwgdOcWOcleXjHt9uRbet9PQjFmT1D9uJh7GMmob1BLEqkI/+G
 2YhqOK1i8dPq3xH7ASWkNyoMuzF8wdW8gijOxCUpdpdPcizq+YKvL8xma+1Fzhxhippg/5Giqa8
 UjoQ4Ilbdlq0I9JFYHKP7vcObQDvnHMdMPULIKLPsS0HpelPEvfd+mgRouIh3Exa0sspE10mZH2
 RNOJhBUVLXeE4PoYMEyHuBn0KCHqRzq23rSxeZtmG+jDk87DIs4YPL2GTiQgqV0NfoU6ec+7pD6
 XPYbxYMknutK4nACngnCK9NSOeDhdt7VVJbeZc9nKy+GAPc8AvF/Yb65GCKumPALyRXZYuNzRZT
 ndXr6+sU+FO5J4bHCfiMUk18jLnwqmD653aTxak/jZCeagn/kts5wFkGdDlslIodBz9bMyToZhf
 SRDD+3/UzjqeE10pVVmqwC+7e6i89lyf7WRtgNvKHGetzkDOGIKkhmS5+n1CEDYhNnr3CoMChVX
 t5IyFT6crmpmdF8RBITIbNfbMr6RcUDA1e4+fpZQxEshKsCf9fo5BbN3Mo6H6PRofQOiXbZ3
X-Received: by 2002:a05:7300:508:b0:386:ab5a:d3f6 with SMTP id
 5a478bee46e88-38a9cfbda0cmr8423688eec.19.1797829114521; 
 Sun, 20 Dec 2026 20:58:34 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:34 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PULL 04/16] target/alpha: Check FEN for FTOIT and FTOIS
Date: Mon, 21 Dec 2026 15:58:05 +1100
Message-ID: <20261221045817.3069207-5-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1332.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Showta Ishizaki <zakinko@snowrabbit.org>

FTOIT and FTOIS read a floating-point register, and with FEN clear any
floating-point instruction raises a floating disabled fault (Alpha
Architecture Reference Manual, 4th ed., 4.7.2).  These two were the
only ones left without REQUIRE_FEN, as ITOFT and ITOFS already have it.

On an OS that loads the FPU state lazily, a process whose first
floating-point instruction is FTOIT read the register of the last
process that used the FPU.

Fixes: 9d14a0428012 ("target/alpha: Honor the FEN bit")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261211062733.680CFC92FE@bambi.snowrabbit.org>
---
 target/alpha/translate.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/target/alpha/translate.c b/target/alpha/translate.c
index 6b014ebf8e..605f9a2b79 100644
--- a/target/alpha/translate.c
+++ b/target/alpha/translate.c
@@ -2434,6 +2434,7 @@ static DisasJumpType translate_one(DisasContext *ctx, uint32_t insn)
             /* FTOIT */
             REQUIRE_AMASK(FIX);
             REQUIRE_REG_31(rb);
+            REQUIRE_FEN;
             va = load_fpr(ctx, ra);
             tcg_gen_mov_i64(vc, va);
             break;
@@ -2441,6 +2442,7 @@ static DisasJumpType translate_one(DisasContext *ctx, uint32_t insn)
             /* FTOIS */
             REQUIRE_AMASK(FIX);
             REQUIRE_REG_31(rb);
+            REQUIRE_FEN;
             t32 = tcg_temp_new_i32();
             va = load_fpr(ctx, ra);
             gen_helper_s_to_memory(t32, va);
-- 
2.53.0


