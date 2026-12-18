Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A0F606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nVGCKotA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWB-00038X-Ui; Fri, 18 Dec 2026 11:09:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUp-0000t7-FC
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:52 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUn-0000DE-Mg
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:51 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so15273655e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610068; x=1798214868; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Uyo4NjTl4rcJff8W242OupeJLQ5zeeRED52htIsEaac=;
 b=nVGCKotAEXv8QW5XpCMfV3ViFBQiWGEDzDt0H9mhsvu9gKdOv2D+Op3TcW0iZ+hG+5
 l20tZKU3hU9ousTnDZcUJ+lNaEaNEpzHgcnvxTj4pSB3pGDHpdtlNCYZONhNsFm3Vtl8
 Cci1R04b6pzIR/WZt053qV4qsLnkQLGloP1eNwP/ZpuuvIOgWQFY0Pc2a1Zek4qHFQPs
 DA58cM1EL2xaqUHPJn8Z6m8XwowzIXfoe8//z05Vw8Xw9IVjmrjhCKryHvs5jZL6jCDt
 yCjPGbCfdBlUofVtIV18XP6chcKzSVsWcM0185Sy4FINmGFd/m1ZfYbBV1UE/oiyINqN
 0a/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610068; x=1798214868;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Uyo4NjTl4rcJff8W242OupeJLQ5zeeRED52htIsEaac=;
 b=hlFPbOQ8WMuRPp9jqfG2o3uCksfP/oFkBkDA5SpNAgCSe04/4ZQXDBJ+W05nuaZ7k/
 FTtRTQWPj/RISvWo5hS65f80N0+TO9SHDo4moxKHjUov83A+jd2bVuI9M//VRpqei/7M
 Mim9qAEd3AMPUjRR3xRf9t9VfJBojN2rsY6WtBwmeT0Si1j7Q7aAsNCBRp7VMCYwgsqG
 SVlSSAoSu2fhliqakRAA2mgtV3/zBUl84G/OuT7IQgFXXmdoEA96BGE0nqOSWFUqFUjU
 7b7cm+qfCqm9U2qXtbvdBaet1Zd30PrhGHB20OX3A2pL9u544bli/IZzJFJFBJ/q5efM
 /MIQ==
X-Gm-Message-State: AB4q+uH188GCcBdzpv7rCTXNC/fZ24PUGiO3Q/uCcEDV2CA82M6R0//s
 Djem+tLIjFtQEcOJHIjeHTZ9yULepS8n9ke7ox1zWnmWOaqdBMHI4khpWshS+ubJGa320bQCSZ5
 Oq2n20ZQ=
X-Gm-Gg: AZFdTZc1Eq3OwMy51WxpqIbG3MXmKIrtrVbFtjOYb0nRRxNE23w3Kfv1KtIbQtg9TiL
 DAqFScNGsNmZ7DDOhZlTNfSnzd/eUSxdB0krJg6D8Ill7mgKWBwm7BbSCGy0ai50w3off6K0hRA
 +bNZp3zQNC9+hojkKiq5Z9OSYGgIcQCQUWMIXeDMAMTnYRRw78KQQ0fyxMqnQeQnuOWH/Up/wA3
 m4aomBBYViOk8FrsdsfgRn0YJR5U2cG3g2EwEACxHufOfPyt+owIw60sZgHMZ1v60mR+BbN+0RU
 x/zQctwcawpOZzZzRpNGCx7f+kgXk3joKJ/LSyiFLowBftuodhNykuooO1gyz7GQI94fWWIGZCR
 +7yt/wkPD4wZipbrM3CbLaoeBD4XN9yi6r91Wfun+j1u5LyfHRT1zvxf81WlEMkNKwbNLu5GWcf
 p2hjVCKb14IGPJuVyqQzT8lSx7u5EXOVI+kKWiguPjfIL79xV4SEsS7uU4tqcrL47a+DbamzxCK
 v0wbX9uXfIPLngONgWR5dhvkkU4UfvUU5+w+vBQrm0bDy5PeU4AIcUHGX7xuZxW3UGIAi3+WdsL
 bzSMQ1mapwUtoXb4OxiDv1gqI86DPGy2wPO19J1/nSfkeGgcbJjehHxKWJQHvSK3hGFWSLkv2JE
 3D2tR5aCl9bCLm3CbbEYH4D3AmwHJ6v5BiGzhuDVqRJqHhH0z7F4zZpxU
X-Received: by 2002:a05:600c:4ecd:b0:4bc:1dce:fa57 with SMTP id
 5b1f17b1804b1-4bd9e0eeb4emr108116825e9.35.1797610068036; 
 Fri, 18 Dec 2026 08:07:48 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.47
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:47 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 11/42] qtest/arm-cpu-features: Replace __builtin_clzll with
 clz64
Date: Fri, 18 Dec 2026 16:07:05 +0000
Message-ID: <20261218160736.656188-12-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x336.google.com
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

From: Khushit Shah <khushit.shah@nutanix.com>

__builtin_clzll(0) is UB, which happens when only a single SVE vector
length is supported (e.g., vls=1 and max_vq=1). This leads to a test
failure on GCC 15.2. Fix it by replacing __builtin_clzll() with clz64().

Cc: qemu-stable@nongnu.org
Fixes: 6fa8a37949d9 ("target/arm/cpu64: max cpu: Support sve properties with KVM")
Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
Message-id: 20261209143039.644003-1-khushit.shah@nutanix.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 tests/qtest/arm-cpu-features.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tests/qtest/arm-cpu-features.c b/tests/qtest/arm-cpu-features.c
index 7348fb8d28b..98c83661ed0 100644
--- a/tests/qtest/arm-cpu-features.c
+++ b/tests/qtest/arm-cpu-features.c
@@ -572,14 +572,14 @@ static void test_query_cpu_model_expansion_kvm(const void *data)
             g_autofree const char *name = NULL;
 
             g_assert(vls != 0);
-            max_vq = 64 - __builtin_clzll(vls);
+            max_vq = 64 - clz64(vls);
             max_name = g_strdup_printf("sve%u", max_vq * 128);
 
             /* Enabling a supported length is of course fine. */
             assert_sve_vls(qts, "host", vls, "{ %s: true }", max_name);
 
             /* Get the next supported length smaller than max-vq. */
-            vq = 64 - __builtin_clzll(vls & ~BIT_ULL(max_vq - 1));
+            vq = 64 - clz64(vls & ~BIT_ULL(max_vq - 1));
             if (vq) {
                 g_autofree const char *name2 =
                     g_strdup_printf("sve%u", vq * 128);
-- 
2.43.0


