Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29722606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uPCBY7jm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZO8K-0000Xh-6S; Fri, 04 Dec 2026 02:55:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZO8H-0000Sm-DL
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 02:55:05 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZO8F-00075F-Mp
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 02:55:05 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so1954495e9.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 23:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796370902; x=1796975702; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=si0ldMjyL7163VZwAn1PuHsK/7W9MNnVUYUYOX59/8E=;
 b=uPCBY7jmPtvbYuipvpwU95RJAXLrpyKv87u1WDRSz8hCkSoXYdFt/RW4JEDQAmB+Nv
 U1OLlEFrs+Fmg46UPy8GlyUn29tzsbnju5xdRd1dwUTWARDmCG6Vfys85tw4ze3Oi8jm
 Ufw+77xP9HVKGpcLECSSd+D2p7K3MUOGgK/EBkrSLmA0oXueWA2pGs8B9dyWwc0/ur0D
 eepkuwz9SJFTzJtVOUkCzXrRjIUfJhKChU9o2nQKTd/fGNKkueCgbVV/xIBO/UTewRhH
 OtiPk4OUPuqHcRbPcpBIN4hyVTxTyfliR6l0jn9O8IeSZt2jpJAQROUKKZk5PrxHEJeJ
 2xtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796370902; x=1796975702;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=si0ldMjyL7163VZwAn1PuHsK/7W9MNnVUYUYOX59/8E=;
 b=2bBAUi0TheHpLODN2bM2J04ghOYen86g4ebcdz6fjv1HGfcF2E01bgjQgI8v0cceCX
 2UnIgAPAe0qRdnWZc+AU9Z4JCY+CGim4LXrv4ya24Bs8UqQIFYP3z2kKBNs6usntzwvI
 hSE2s9AOzCbHOdY7c4oL/HZ0fO/d1zpaQeFq92Pzf784Y8TluUal2xT/IHGWNLA7seZ8
 V3p4Vk348HGG87tAHrUZCgMhZWE8FZSxB5LAub6fkSbjO2j/Takf/Qnsc3N6doAbKBZW
 8hVpfSdKLdYBK9zNKpdSb/X3sz5129wAT7Mf1hjq5Aa63fFoesf9edSSY7z8i/f3VqsI
 AyGA==
X-Forwarded-Encrypted: i=1;
 AL+hErH73OExmx8ONoHiuFjpnxJvm9tbtOJyuMRU9wz4k60hjE+EyuudPWpbMZLpa7WX6+yAjJXgZY4hicN+@nongnu.org
X-Gm-Message-State: APuU4Z8YcWfdDJ8iBYYbN1DR1c9w9VAFdWkLroTQuwhiEvq6Dgg1YN3/
 29W0RTrRl7eLj/OBWNyhE+sPNu+oS0tvSCSbSboNmqp5vaa4eS9WHDr8egJT9hbNPuU=
X-Gm-Gg: AZFdTZf9UwJH/g2ndrNKQQHYQElTC7jjAMU5LTihdX2AI/JlhNV0qHReqCsiCWBYShT
 fEM2oixZpbzrRKBNzfmEFBIJSiOmgZEbKnCJrG4tIAocfPwZLrMcti9Mw4zRa2T8ZdeDOK3lNDE
 7u++AAWe44UOWqB2pwTY+lymS9Rtw/rm8T6g5yXuVZoOShQyN77u+5XsaHe1/NTFK3M+EDbHTkW
 ERQISFtxNJ7WfGtfgq9AthCEoDzWOQFFrilBkgCnj+noUpEqV4UrqVSWUKZSngbYAaNQ8gomNuW
 bXHl5znxNVynykGUEvmiZIbBe3+1FZK66cHmzGf5bgwbsgNl3ECaB18AFkfBSjqhyS4yNy1ETHd
 NuWdjQZg/b5YNEtibL6nYzdEqkrvQeXvKtKnPtwjBBHXTlVU0msNFolmRnlaPm7X+lx2PJz34NW
 9OqS3Tz8Gxw3dfjbWaQKbVMXsID7hhijNCSEdhlBiLTv5iypp3IV1Y7vHs+HQlFNO36Mwblsmg8
 f0BnUGkg4nk8qbMj9acOOBauBq5R56WtKaqbujF8jfBSYpDZui6RWO0SXZqMdGwApJ+t9QC5Dou
 JyI/jOGjej7e+rhwYSrVicKM70ZhewU9MZISzmOAOtW7rD93RVcu1Ne93F3w0Nm8XEAprinmjfM
 ++ioquOydB5Qlzoch8TeL5Ut1PDEuMPfP38yqL12lKEy4UpeAUXhGUPEo5IGncVTSu7SLeewP6A
 zQuCgU7fOF1fADLtv3Lo8mt2r8akdVFtuETp01R4MOjwalR2g7eFoTTTunRT142Upj9ElHoQ==
X-Received: by 2002:a05:600c:628b:b0:4bb:6814:738c with SMTP id
 5b1f17b1804b1-4bbeb8d6bbemr19917155e9.22.1796370901903; 
 Thu, 03 Dec 2026 23:55:01 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00daf7fsm145993045e9.13.2026.12.03.23.55.01
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 23:55:01 -0800 (PST)
Date: Fri, 04 Dec 2026 09:53:50 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 41/77] hw/intc/arm_gicv5: Correct offset for
 IRS_VMT_STATUSR
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-42-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-42-peter.maydell@linaro.org>
Message-ID: <tpigno.1c3xdddjleomb@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x329.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>A typo in the definition of IRS_VMT_STATUSR made its offset 0x124
>instead of the correct 0x214. This was harmless for our initial
>EL1-only GICv5, where the register doesn't exist, but needs to be
>fixed for virtualization support.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

(You could move this patch at the start of the series and merge it 
earlier if you want like you did with the previous revision)

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> include/hw/intc/arm_gicv5_regs.h | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
>
>diff --git a/include/hw/intc/arm_gicv5_regs.h b/include/hw/intc/arm_gicv5_regs.h
>index c504d8642d7..997444a0195 100644
>--- a/include/hw/intc/arm_gicv5_regs.h
>+++ b/include/hw/intc/arm_gicv5_regs.h
>@@ -149,7 +149,7 @@ REG32(IRS_VMT_CFGR, 0x210)
>     FIELD(IRS_VMT_CFGR, VM_ID_BITS, 0, 5)
>     FIELD(IRS_VMT_CFGR, STRUCTURE, 16, 1)
> 
>-REG32(IRS_VMT_STATUSR, 0x124)
>+REG32(IRS_VMT_STATUSR, 0x214)
>     FIELD(IRS_VMT_STATUSR, IDLE, 0, 1)
> 
> REG64(IRS_VPE_SELR, 0x240)
>-- 
>2.43.0
>

