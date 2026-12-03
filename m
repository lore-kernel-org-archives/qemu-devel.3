Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E238606A32F
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Yr3sx4s4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ586-0003B5-UQ; Thu, 03 Dec 2026 06:37:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ581-0003AW-02
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:37:36 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ57z-00067v-D5
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:37:32 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so123158765e9.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796297849; x=1796902649; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=rwE4G3G/9JXV8NZSyhn9B3Nos8aoN4GeLn7dH4w2GNE=;
 b=Yr3sx4s4nfpMdlCnFSKdm9azS3pTi6TlP02X8IsR0EYf+Eggz5HG1KeTeToe3cudVF
 Oqt4utdOHhs3fUfV0FweAPVjdaGTOiPY6iEtzX0cK8rRCQuFrgpqanV7qBkTUr30pMn7
 Yk0OgVy5mu5W9ORcF966RbFWxXExc33vSevCY/S/7ueyoXPnALUrtMx9Oua/lIUZqkoO
 X71+fkFZ0nFJMeWpCVp8A5Lb++lJEOPs7xG0bM/goYJzv2Ao4DxbtDRFfdcSnI1sQZtm
 Oo5KZujtupi/r5OMQiU5q08RkcIMTVChP3Vpe+XUUUDxJjimglYNzZ47sN8wevT7Kbmm
 1KCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796297849; x=1796902649;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rwE4G3G/9JXV8NZSyhn9B3Nos8aoN4GeLn7dH4w2GNE=;
 b=1hgf1agfSHwqac47dZCaU8NEZuzfJktziuTzw1JeuDyNNZrc4jK9/9i7zPWlqY4xmu
 AxmwACsMc6UrYasOkTHq9CZo+0YEwtkpTptEEEJ4nDzF8c+XPWEYaDfBbAqZisIhY1/Y
 36hevsELzibM7F69cq34dXGTVpI0QXs0on0QSjTZAMeV0sj4vC/oSulv7ARYstiQy6Xb
 zbCFW4/yixMAWmpva6bsF6wywwAg5QSmL7zzy2oWGJ12zjCcHnWhQuISzYPpjB6X29yE
 NY57q5HSJd5s1uY+RHznlag+9zLFhf6Ox0tuF96sP7Zfb6k+EItAxZ2b4R885vOtkQTd
 LRJw==
X-Forwarded-Encrypted: i=1;
 AL+hErGynMHkEhfa115CmTy4UnzcdeaOe2lRX/V/QUUAvd8TOGmGp5lOSugQzMo6NNi1p+k5vqf913lrM4Vn@nongnu.org
X-Gm-Message-State: APuU4Z9wyunL21cDSZ/QvfOROgIwGZMMxNz2EVdxyaOOi31lj+zdEJYX
 JaYYQ9C6abjTA3naf/Q368T3YOO72h90gP2ULeX+fBF2j/ngMlcDtTAHa46+JwInoKY=
X-Gm-Gg: AZFdTZewt4b8wODK3mBmB4iHhl4a8fVr7SdBHAMDv+K+4YZANvDuorJVzGdo3gzkU6k
 +hehKd3kNeH4JnHiXydp6E/CRAeDmycdNqsbH4weaAzVQFdiMD2dMihVTspJsaoEhNMZcchE1jb
 8ZjevDFkK1G6avV2bwzqW/SHnz5sZsKdhzlyCclwTh4AiA4Hus4DW/O/xwVrFRdUQzX2OaeqMEU
 /DOZToJ44AR4pHQD1Zf+eh8V0eMy7jUzKUoXheDjfCOOUgNmJSk2kxr2ouPrGF0COHTLfFB7P55
 e7ka8Aw+3u5ptX/Ov5OfLsfMdd4LSraqGrVByB+7LREscbawI4QPs1c85YKRITbUS7LkVJc3Bo/
 sVCGrTc84HUyaNNGENXiB9i1BaA98txi7wNW7/PiGW8pdJ00YN5IMKqtOL8k7HEXXoOoCFki6V2
 N3yInOugHB2d1BCEBeQJSP66l4THaJU3w/4xHv9fsgMNNH9KKeMvBMRKeCwcP8nxvihQICbO+ah
 DuR7A44O8TSE++9HkCRXxhUllGx7zomckIZ9MezlSh7KUb9oZB7VOq9uV8dDnGgf9WRlhzHdw/o
 536awE+UN7gOYVyLl6VVzK7/s0IeGaqXfFM863JM9MicAulu3+PN/IC/ZaxbGnIAuDGzj6nP/Ou
 DA+JT9WEQ3x8a6fhasf5pYBC3lfMNesE6wmNexQ8yt1ebHhfcPr+c72OgXV8OTnMcCtckLsct9D
 Dd82cOO+cIqDAKtAze/Dbim8SaBVQ1S+imgVk7vsbAS7iX3R66DsQdLS2+wWW/zeyrHmkAtQDMk
 Ru329HjB3+VSH3KHA==
X-Received: by 2002:a05:600c:3ba4:b0:4ba:493b:3401 with SMTP id
 5b1f17b1804b1-4bb8880abafmr1024459815e9.9.1796297849344; 
 Thu, 03 Dec 2026 03:37:29 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0032c82sm74794265e9.1.2026.12.03.03.37.29
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 03:37:29 -0800 (PST)
Date: Thu, 03 Dec 2026 13:34:04 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 03/77] hw/intc/arm_gicv5: Fix various errors in
 register definitions
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-4-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-4-peter.maydell@linaro.org>
Message-ID: <tpgwag.quwmu0caabac@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x334.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>The register definitions for the GIC IRS have some mistakes.  Luckily
>these are all in definitions for registers we don't currently
>implement, so the errors are currently harmless.  Correct them now,
>before we try to make use of them.

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---
> hw/intc/arm_gicv5.c | 14 +++++++-------
> 1 file changed, 7 insertions(+), 7 deletions(-)
>
>diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
>index 28ef3e71e3f..bbe141da1a3 100644
>--- a/hw/intc/arm_gicv5.c
>+++ b/hw/intc/arm_gicv5.c
>@@ -198,7 +198,7 @@ REG64(IRS_VPE_DBR, 0x248)
>     FIELD(IRS_VPE_DBR, REQ_DB, 62, 1)
>     FIELD(IRS_VPE_DBR, DBV, 63, 1)
> 
>-REG32(IRS_VPE_HPPIR, 0x250)
>+REG64(IRS_VPE_HPPIR, 0x250)
>     FIELD(IRS_VPE_HPPIR, ID, 0, 24)
>     FIELD(IRS_VPE_HPPIR, TYPE, 29, 3)
>     FIELD(IRS_VPE_HPPIR, HPPIV, 32, 1)
>@@ -260,7 +260,7 @@ REG32(IRS_MEC_IDR, 0x340)
>     FIELD(IRS_MEC_IDR, MECIDSIZE, 0, 4)
> 
> REG32(IRS_MEC_MECID_R, 0x344)
>-    FIELD(IRS_MEC_MICID_R, MECID, 0, 16)
>+    FIELD(IRS_MEC_MECID_R, MECID, 0, 16)
> 
> REG32(IRS_MPAM_IDR, 0x380)
>     FIELD(IRS_MPAM_IDR, PARTID_MAX, 0, 16)
>@@ -268,10 +268,10 @@ REG32(IRS_MPAM_IDR, 0x380)
>     FIELD(IRS_MPAM_IDR, HAS_MPAM_SP, 24, 1)
> 
> REG32(IRS_MPAM_PARTID_R, 0x384)
>-    FIELD(IRS_MPAM_IDR, PARTID, 0, 16)
>-    FIELD(IRS_MPAM_IDR, PMG, 16, 8)
>-    FIELD(IRS_MPAM_IDR, MPAM_SP, 24, 2)
>-    FIELD(IRS_MPAM_IDR, IDLE, 31, 1)
>+    FIELD(IRS_MPAM_PARTID, PARTID, 0, 16)
>+    FIELD(IRS_MPAM_PARTID, PMG, 16, 8)
>+    FIELD(IRS_MPAM_PARTID, MPAM_SP, 24, 2)
>+    FIELD(IRS_MPAM_PARTID, IDLE, 31, 1)
> 
> REG64(IRS_SWERR_STATUSR, 0x3c0)
>     FIELD(IRS_SWERR_STATUSR, V, 0, 1)
>@@ -288,7 +288,7 @@ REG64(IRS_SWERR_SYNDROMER0, 0x3c8)
>     FIELD(IRS_SWERR_SYNDROMER0, VIRTUAL, 63, 1)
> 
> REG64(IRS_SWERR_SYNDROMER1, 0x3d0)
>-    FIELD(IRS_SWERR_SYNDROMER2, ADDR, 3, 53)
>+    FIELD(IRS_SWERR_SYNDROMER1, ADDR, 3, 53)
> 
> REG32(IRS_IDREGS, 0xffd0)
> REG32(IRS_DEVARCH, 0xffbc)
>-- 
>2.43.0
>

