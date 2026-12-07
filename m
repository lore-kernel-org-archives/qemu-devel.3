Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF91606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KRFGVVUD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaavA-0000kQ-FZ; Mon, 07 Dec 2026 10:46:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauz-0000gX-A0
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:21 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauw-0000XX-Uf
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 10:46:20 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c553eed3da8so217144866b.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 07:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658377; x=1797263177; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SMY+S4rGSOGyXY8j+lsLJTMgN/dW0XYZ/LwrBEsRi/g=;
 b=KRFGVVUDyVSyAlMRbG25p7ijZlBCuS4RSGG4Esmjl59p2mIo16+sX3KJZiS2tG6UN9
 KlNLZYVOLmgm1IfxuW6RSSNbPzzC9pXydmEk00BB60W2LqA8R5IZ2XH93AcEU6+OgzNG
 jn6xNXeAJCwMPPSCytPrQba8GTcdj5vQPONkuyfTwjqu2A0fn+Wy3gYaXkauFRuMji8D
 0EcY4+ddyJbIt3h6ly9EhenpRbLsPhsVkIudSl+0jAmnu2RicEObEsQa8YAAB1tWFkAA
 d0fMsDFIvYhxIGYUOzSh2h5L9LbcRCXkNxFxHUK1d3y5Zcs5smgLrl2O0xXVCCFGbuGb
 rCuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658377; x=1797263177;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SMY+S4rGSOGyXY8j+lsLJTMgN/dW0XYZ/LwrBEsRi/g=;
 b=aWWQDqhNVB1EEBmYwLEIltwADIbkdDdU654ii7UYuMftjJ7EXcz62MZZrwzXSCSj2N
 NMHirO+NK0+cbEKE0Fz9MulIK4LsjiSVkYsRHgJsd0Ia45DQ56SxsnpSMm0bV4L8mrx3
 PgKN74yVed9VOOSxCouMU22A/HtlH7URbI+YMP+l5Yn7IQ6YL7kgYpNviNSZrcnQAikf
 OMTPAOGDXE5azjN/6n4EhmSgnI4uEIjgZyer1cnF3a+zzNZUcrzd8KjyPwnczF2EYKKR
 p3h0C1EmnI4YKu3GWhgxffozX6dr3fBBJZ5n/JXbco5H2ImJ63tklGw8/HUXeqgPC0B+
 ggXA==
X-Gm-Message-State: APuU4Z+ELT+G3IPTc5aMrWEouqqB8izR5+H+9TQBW3i0REIOmmdc50Z4
 hfaiWpjP7tlb45b7ctYvSVI6z7s4MWHcVXFF9IHEFsIS+at9H489vkaPHre8vb167VyHAflzdz6
 pJaFvqbo=
X-Gm-Gg: AZFdTZddCMo0qWuDbhIHrdUYA/wIb8jdipjk+rCnDn3dzq5hwSqzb56uWkEmbB1wMYZ
 b4aueVJu4uac/W+TP/lZmu34cU3OacFKFthHQZM4oVaFbWZYkDFtV4ToRA2e+jQVF1Sy8uOO1Se
 atYGq62LYgwKlKqEcDMh/FTiOyanNgJn5tEe3hh9JRmaOhXd/dB+X+/0WYj9hX3egzKE211j+gU
 vtJrbmQlnhTYU9pQc9AlVQFenIyGDbnIjM+XLoeH5NEL1VMuCgzbJqpYs4o7Y3qOFWO0lGLL+3i
 P4rgo4zgtrWCZfE+jWzG7ETMvN3Hgfw+O3tI92w6BTpVMXYuT1u1R5RqV/ZnokBHNZ8HpBKg5Pt
 0ZZLx6URDv6nzNUdIZvrjLTYPlsCehtsg+Qhr/wLfFGw/JVG2QQ6cBIX5OYqSIaVS5PUFsRY4a9
 uRi+uuOhQLnjqLKgzKAVv+rwf6AB1JWI87GAJjFh2xT34dpfsOl++pM2qdMKZTGPFIFiKUN8bBu
 nujlxElznrAkP3fKi5mwU2GgRDtG1oubMKlkTNKJxtg4hTP0VQKUt+1zQjE+yjkfSIjgejBnw6r
 r4KsHi173uw78oGOCGSEXrzuxbhN1/+Mll0UefSXRIaEk/MRrv5jQ5J2SsEPUMeDnWBwoDK6K6g
 jHO0/WXT7Ic1pAC/kP+a4gd+kpig1Id6jb4i26PDs05yq
X-Received: by 2002:a17:907:8e08:b0:c55:5db6:a65d with SMTP id
 a640c23a62f3a-c555db6a796mr246950866b.41.1796658377019; 
 Mon, 07 Dec 2026 07:46:17 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.16
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:16 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 08/10] target/arm: translate-a64: set BTYPE for an always
 taken B.cond
Date: Mon,  7 Dec 2026 16:46:05 +0100
Message-ID: <20261207154607.18329-9-mohamed.mediouni@linaro.org>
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

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index bed377a6c5..624b12c786 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -1942,6 +1942,7 @@ static bool trans_B_cond(DisasContext *s, arg_B_cond *a)
         return gen_cbranch(s, &c, a->imm);
     }
     /* 0xe and 0xf are both "always" conditions */
+    set_btype_for_cond_taken(s, a->imm);
     return gen_direct_branch(s, a->imm);
 }
 
-- 
2.54.0 (Apple Git-157)


