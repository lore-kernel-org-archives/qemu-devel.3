Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0C7606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OCJ9FCko
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWD-0003I5-6E; Fri, 18 Dec 2026 11:09:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV6-00010S-Ux
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:17 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV5-0001aJ-4E
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:08 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so17796685e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610084; x=1798214884; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hsaACLxtwNPFhWGivRpMPLHZkBwOZ11fNLe0/tDxFJ0=;
 b=OCJ9FCko7KrboWpW9tEThg/EZNHEiCkzSM0raVehFlSjOXJhcOzWtceC9kwrmizXST
 SGCaDzPOTkRr7aamwbwQ5oauYlwM31EBLIUHKrn42pYBGzmPm+iQmxKfORZqc4odqbKz
 Wm0xf9N//bf+edloesCj/njTngdq18FMNXcHh8L+eVXmHu6CfCDqWxX02rTeaxBAogSQ
 8g+YshsXXt/BYC0cOlXdYf2OlZMQovqQev7RwaGdGkRY+0xJqurhZSR637eo6mx+C24l
 zWC3XuPPZ8I78HR3JD1bfg273gn2YjASVAxJa9jFew6BY3sWHymq8efSCu0o9MK2o/ZF
 SLWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610084; x=1798214884;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=hsaACLxtwNPFhWGivRpMPLHZkBwOZ11fNLe0/tDxFJ0=;
 b=MoEcUNdwPWVaziCMRYCuS2yxysaZ2Adguu0R7gvbjvvmzK12JZYOgyqebSguVbsDoA
 refkqJ8nmjHc1GtsdjTNZ+gZ4qshpPs09E4zedknOxjLJA17PpwtIZOImCIWwlfFEAOo
 aBlwKdQKXWMYaLRCOizEj7HukwI1PqZphEYZd9cGn7Jj/AfeK/sf7ufKxHQJTrS2puAZ
 mE2K0hK5S6YD64Sw9sCRW+RDQYQtCNyPBmARhvI6z977EDVhSo5hSUNwqCMhwuKJdk9I
 xrbQ7q4FDvf//APZbf/Gp7zuRRabnU4gGp5Vg2tR41SDbRBOrWmXxJQfgVDdPknybpDN
 xW+w==
X-Gm-Message-State: AB4q+uEpRioV8B2fstWrAqmBBO8OLjLO9O2MZSuuVxjH59hl4l94ns2N
 S28Y5s2bgAwkVwnTRMxcYqN53jOxNhIYYdR5DGWHPYCM56JnZyBAfNASeKJ6kDqBo3U1NuTRLZJ
 1mvkYnCI=
X-Gm-Gg: AZFdTZd0WL76VMsfHShUUHBpihRL9po7Dbk8rXPbrk3VYrzNV7ggqV70vSAL7ByTil/
 CyiSA0hsag5TTiP1w9gumejJ4e0HZqvwkl7LvF/Zx8yfdVUjihAu+4trCXD/gWvIifJDyOQPi3a
 2aUTHLUFn64TpyRjiem3OMeL897QKrLG0vTpNuQPfKC3KN8DRrHocr6/vY0LZOXT1WausZUCUwi
 lZCDIT+DOYAQS1PmdN/+Di4FI5fQ2xScfh56RwCvDG3Nal8EI5zXGw6sohTC10IaxRiR7fGkxIZ
 HOPOD7MSpmNGB3wfKNWFSKsXUBbBPirJetPOUrS3QzqMZB2jo9Epqv5D8AhiRB4igBKwk1Zm9Kh
 3wybHNPsWSzMbvhlb+5gesjVOe305sGqtti69Adc6gPBoNEMVAZD92DVYtXyyROEjXeMeMJWLYj
 eYHXgzMvFgoWkY0tEZP9WOzxtFinLM2vGQvfOMPNyV2C3EomRovANrydS2VUYPXaprryTPAsw8P
 8faqYf1vWbbaKNODf9wYDUXjRUwhz0F8SByj0DcDT0r1gRkW3K98GVIBN2Jdzha/MWWxE/GGb1l
 07w/mvzIond7M6QlwDZGv+tYgyIiTqeo1XKtcdboW99e9/c1nDQncmtm4f1bu+H3R1cyVTqPGk4
 8bI40eMaUSJPY+caXl4nxY2JaflGFAUnJgbK0DmlAu0hJM4Fb+EnI/PggQzfDbv7eBtP4czCcJU
 S+
X-Received: by 2002:a05:600c:4e93:b0:4bd:972f:d350 with SMTP id
 5b1f17b1804b1-4bd9e0ad2f1mr107606075e9.8.1797610083800; 
 Fri, 18 Dec 2026 08:08:03 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.02
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:02 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 27/42] hw/arm/smmuv3: Ignore CR2 writes while the SMMU is
 enabled
Date: Fri, 18 Dec 2026 16:07:21 +0000
Message-ID: <20261218160736.656188-28-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32a.google.com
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

From: Tao Tang <tangtao1634@phytium.com.cn>

CR2 writes currently update the register even when the SMMU is enabled.
CR2 is read-only once the SMMUEN update to one completes. SMMUv3.2
and later also require writes during the update to be ignored.

The model acknowledges SMMUEN synchronously, so checking smmu_enabled()
is sufficient. Retain writes while the SMMU is disabled.

Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Reviewed-by: Mostafa Saleh <smostafa@google.com>
Reviewed-by: Eric Auger <eric.auger@redhat.com>
Message-id: 20261215034315.2845346-4-tangtao1634@phytium.com.cn
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/arm/smmuv3.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
index 212632177f2..d50f1deb39d 100644
--- a/hw/arm/smmuv3.c
+++ b/hw/arm/smmuv3.c
@@ -1664,7 +1664,10 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
         s->cr[1] = data;
         break;
     case A_CR2:
-        s->cr[2] = data;
+        if (!smmu_enabled(s)) {
+            /* SMMUEN is acknowledged synchronously in this model. */
+            s->cr[2] = data;
+        }
         break;
     case A_IRQ_CTRL:
         s->irq_ctrl = data;
-- 
2.43.0


