Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E7E606A68A
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gxOwHmEV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVf-0001Wq-B2; Fri, 18 Dec 2026 11:08:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUz-0000ur-4Y
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:01 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUw-0000uF-B2
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:59 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so15274595e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610075; x=1798214875; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/4x++rjG9zsStCDzvJ4kbfRBpndbldXn10oKw/8AzN4=;
 b=gxOwHmEVcPFZjyt2+R4xrfnSQF1JkDiTtOboTC6LKmIRrgCGxRhj/09CS7SFGiVcyc
 WtmDDC2jzJCUBQiwc/l8ofiH+xm+vkH43927EPy9p7nHkNnviawH9NMkA3Q7r1wQRON8
 OBNS0ZkbuQVgnJaB9cLHz35Hs+BmryoJabPTXPvqp4ZBEN6DnO86lMbAsQ4fSHltb5Qa
 LndZTKErrRYS4I6OZXB6xn7D5HetjgtEYHhzVBJUIo8M1fBqyWTnWUp0IpOgxN6gLa44
 dtGmReTHyTpbANQBZ4xsA4CQfZHtcMfmoGmbvmZknEqWtDEbkXEmiFKewOJ5K6HlKUeG
 UIwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610075; x=1798214875;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/4x++rjG9zsStCDzvJ4kbfRBpndbldXn10oKw/8AzN4=;
 b=w6EgNTWxp/Jd/vmf9z/yPssLut7BRyqlLZy3aP3Xek3sAVqS448Yowlv0zIys7M/DF
 cMULBVDiDyFxy8YVFO/VssJoVxPn1w39+BLTp1zDfQO/PA6i3qLNSdvcRfadFT4V6cA9
 fVRoX959qIcK+Dl6mwTlwkn2E03VCcedv9VV8WV/LD2jODIp2QcMRxQw4xe2Zx671r9P
 LJNOh5EZ7fTmdbDtanUsOWmk4jfmb0u8laqjwadm19WO3TAPQfiGVPkPl9NwoULMj9S8
 6czZDiHEZnR6z0uSYAS3WdENceoJXBYe2K/F3Zy8TSJdn2lOlIy7J7ZFYVlAYYaUHPR2
 XeJg==
X-Gm-Message-State: AB4q+uFkdsGtSguL5qr/icpxGIyZpkC5CFoSu5ycT5IWAjXZ9N7gLrsa
 6hZ/BRai8sfRhajeZmq1TNdFdtV4MKQGeR76cPYc0yTzvV6Bdc/2X4TDdJi9i9YDhATeEJ8NgpB
 g9yZeeVU=
X-Gm-Gg: AZFdTZfw1vkiYaTxE1z8+FsKSZKTRvjmAVGvz1mZvn8gSApbUHyq9mon/Suw0hs/mT9
 yZ/ARoZhniAytVummJcY19BPzpNf1a9Y/70Ukm4JsWw+E111olBp/CK7XecYEFwdoR6l1ThDmh/
 XB47eWuexmQNzUjLqD48C85Ia7BoyGdkt+WA3YtXrQZDWqXL8aUVl59Xie7t31/ZEocVKi2XU1z
 Deuiu3bn/ISDUciCSCnj9yjUDhuk5etJRyAAVQxLyy2sIo0E2l4+OeB8mxrfBaXhkLUx7RaR+AQ
 aZLnxhCF9hsN+lvZq7Z9yzpi78oPM/Y3J6zDJKjqb3Sd0FhbD5j/+6lZQemWrbL72PQsiXBs/ma
 Ts+Ocm2W5nntCVpTbrHgb8ItJgJIqPPiFzSb12xFUwPqVUoNfFJc9e3AUbvydo2qIt0mWoKy098
 rBtpB1nB4X+ieLYVMj3pmAOXJVsiEtu37MtJy8lKFhGxNCSDkn2uj15IZkdBW8dhy/qY0lSrAAG
 +bLgjAEfqIPIAbSkif0rvYY9G9Cvi0aj1reuJrALUIZyMjAudNSesE60Yl9jGfGl3KjE6dPfbR7
 yLY44fMgEL/WyEIXb6TRG/B/GOIlilU7Ie9o8uXNq637WTPHFx6w5ihXjheMPJJfVgUSC7PLwb+
 lbTDaY3J2iMmxNYC9cwmvOn3MoXhGolLHV92ygOFNcft0N5f+MRP2SiU=
X-Received: by 2002:a05:600c:34d2:b0:4bc:32b9:c413 with SMTP id
 5b1f17b1804b1-4bd9df4bc2cmr101317805e9.1.1797610075449; 
 Fri, 18 Dec 2026 08:07:55 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.53
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:54 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 18/42] hw/sd/omap_mmc: Remove omap_mmc_init() prototype leftover
Date: Fri, 18 Dec 2026 16:07:12 +0000
Message-ID: <20261218160736.656188-19-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x333.google.com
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Last omap_mmc_init() caller was removed in commit c2fce87fc52
("hw/arm/omap1: Inline creation of MMC"), remove the prototype.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-id: 20261216142901.61930-2-philmd@oss.qualcomm.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/arm/omap.h | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/include/hw/arm/omap.h b/include/hw/arm/omap.h
index 2675d064f25..86438166cea 100644
--- a/include/hw/arm/omap.h
+++ b/include/hw/arm/omap.h
@@ -306,9 +306,6 @@ struct omap_lcd_panel_s *omap_lcdc_init(MemoryRegion *sysmem,
 #define TYPE_OMAP_MMC "omap-mmc"
 OBJECT_DECLARE_SIMPLE_TYPE(OMAPMMCState, OMAP_MMC)
 
-DeviceState *omap_mmc_init(hwaddr base,
-                           MemoryRegion *sysmem,
-                           qemu_irq irq, qemu_irq dma[], omap_clk clk);
 /* TODO: clock framework (see above) */
 void omap_mmc_set_clk(DeviceState *dev, omap_clk clk);
 
-- 
2.43.0


