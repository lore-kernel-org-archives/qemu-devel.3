Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84FA606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aHgF2hA7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4m7-0003Nf-PN; Thu, 03 Dec 2026 06:14:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jw-0004VZ-9T
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:40 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jp-00023Y-QI
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so126621165e9.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296352; x=1796901152; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fdi5P6x76B/gSB7ScPQPLde5Q0el2DhasSfpyGuBjbA=;
 b=aHgF2hA7t1msedozjwbaDaWcvdznkFnxIXiYJUXk0bQjHrm4cIkEClACuLaqxfdyPx
 86+EvHZfcAaQr4hNiGsoOaj/X4I5xccDyAfQ9EJpGRbEODErRYM1ZtEFmZj02czTP2p/
 zTvJI4A+wgdi2cNskNeQoVFypI/0BJ+hltXc6ve+vLMBDt8QF4DPnmS4c+W65z5NgmqO
 g4fd3QkTmye8VgmwXv55mHoOax7mKLn/W3/5BdOeenqVDUXpG/eHF1HH4cl9QSV6AhMb
 T8Z+Y7jeoIjDRehNC/PdJOONrYdvgjAQDBSnPjKD8J8VzZ4HbhKnttyLiX5qaTAqv5uO
 snHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296352; x=1796901152;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fdi5P6x76B/gSB7ScPQPLde5Q0el2DhasSfpyGuBjbA=;
 b=RMHZ2SlykVsH9iXqWs8cwPVMTVaA18z1v/gKZ7cJpI5/6hXLBrHG52HqKSvjjGItKB
 12EH5GCEHs/bY0hb9jFTh6DxuuFzk4wow5E0SrLjTC5S2C/bdXUjlitt+IUG24xgoUam
 nZolhWP8JZi8TLIRBQmUBTdNWJinLIGMi/roj/6F4hbvwlQ3iF7t6vSsqhvLIVYGwQJK
 k9jRVwnetP7rW0yGzyqRj1O844ABLiHzmn7Vg6wxt5B+KrL6K5LG8v0okMq0G1xdmeeq
 tOnWdVk5CuOCm+M7fMvluWmWvTWn+JsAY9e4/5yYNj8XRtTxubB+1uvqhyxHx3ea+F0t
 Li7w==
X-Forwarded-Encrypted: i=1;
 AL+hErFyW+YYqzmUVF9eCkqtNGd9e92E4ZIDPBknNoVvAeo4ldYzrfBNC7rvy/SBbFzmw6s2M7gXHlQy5snl@nongnu.org
X-Gm-Message-State: APuU4Z9SaoNmE8ruSr5LsCx0RgUMTFAoCTzLpJXqOsU0EGCfG49gpKo5
 Z/yjj5KhVW1fWZ32BJXmvaG43ITdPVoV3ymkDgo/dl+6Y2QF9kVRoNPrt1MhERp4Ol8=
X-Gm-Gg: AZFdTZdLywm3gW7s5lQ5y9lsZUAcNtIwh+zowlX98EMAgbqnSKZTjHahVaw+z3F/SdZ
 t/vai/F+gfFKqlWXqU4aTLYZVORChHB6reg3SigEUh3nRxSL31Bh6cYOF78revclesKMA7ZPgzy
 crYu/fdy+PcKnC7rhS8ayFz4q9GxXYp5iP9NyNGLFVc/f0XP+//IvygzQFZWpQEkt+sU3p74mTS
 4JcfI5WvKTp6oeU7UPNCdLtIm3Szz1+yBlRBsMbcz+nlAx5db2ZrBh/WRepk9EJjihcZ1PS/efM
 p6meI/0y+15GoffgAoAxysiIB3coaRW1nKZb3YIq8I4Uaw3bJYcOJjVDyxN3dVA+hGpKWLL41EX
 C9AJOW4dMFEwql987WNjbjfqhBApvwB0b4frES0RHhVAANFHpHnoPCeyknHSgaWsZ2HIbv9RvQV
 dL43gNZVCE+WFsBW63DGzNLuNWZCOJ+5JjcLpDeqwOPL47YhQzbvO5bIg6z5UKvmnydCBmnLYd0
 LuRzNF0R/BqSutK+FD7v21rgb9knB4hvSYJsLNcuRxTjWMwqQiAvLfNp1tdnO2RpOC9dZMUsCw2
 J9Purxuro2mhSvmuejddo9FPUf62x/gVNe0NCnWe4pYPXoz96szRj4FIUSQqw9hD74RcuQhqWse
 EQNJZRAJfdMrVYR0I+i6XfzMdMHCDlvkq/SA=
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id
 5b1f17b1804b1-4bb88817f77mr829687675e9.24.1796296352141; 
 Thu, 03 Dec 2026 03:12:32 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:31 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 70/77] hw/intc/arm_gicv5: Add virtual support to
 gicv5_get_hppi()
Date: Thu,  3 Dec 2026 11:11:11 +0000
Message-ID: <20261203111118.1380524-71-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32d.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a CPU asks for the virtual HPPI for its resident VPE, return it.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 3aae9357cef..af00c099be5 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -349,11 +349,13 @@ GICv5PendingIrq gicv5_get_hppi(GICv5Common *cs, GICv5Domain domain,
     assert(cpuidx < cs->num_cpus);
 
     if (virtual) {
-        /*
-         * Until we implement virtualization there is never
-         * an available virtual HPPI candidate.
-         */
-         return GICV5_PENDING_IRQ_NONE;
+        VPE *vpe = s->res_vpe[cpuidx];
+
+        if (!vpe || vpe->vmte->domain != domain) {
+            return GICV5_PENDING_IRQ_NONE;
+        }
+
+        return vpe->vhppi;
     }
     return s->hppi[domain][cpuidx];
 }
-- 
2.43.0


