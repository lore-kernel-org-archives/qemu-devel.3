Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55381606A683
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yvLBKVoM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4m1-0002yD-7N; Thu, 03 Dec 2026 06:14:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ji-00049p-A7
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:30 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jX-0001F0-J9
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:24 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-491846221ffso12365630f8f.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296334; x=1796901134; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Rksz+xlvvLj097i1Ueck6NBzdkdtOWDS1N/4Bn+HaPI=;
 b=yvLBKVoMRrtNcE8IhitNpFdz87DRDcdH0xkm7ZDyFdg3K6vuIo4rEcHxUgSppi5qj4
 CkmJkz0gTKjsKUwa4LZPWOKnMoJqu5e9Ndq0NneA644KC4Brd2jZFklpGqS3Q5BcplsW
 OoN9SRCm6hhEHw/8rDaQcehRN82UksAxOSJwYZJOZkq7S7uxYfo0QXBN8wisS3RE/Y/x
 cMl6nOwWYgxS9Qm5IC32dy+tnY4RHwW+hF0abn/8AB6VA827/oza8iG2RpebmAM8Dndl
 V2D0fA1vIi/ZahHdJd+pMMZThXxlpLZH+qgoaqwnMdAxqaITUXjlYnM2s/QHhH6EIMXY
 PfmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296334; x=1796901134;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Rksz+xlvvLj097i1Ueck6NBzdkdtOWDS1N/4Bn+HaPI=;
 b=b1dijggt+gfLz/hpDQ9rlbGLCFFsRO3ae0gPMy/MlzZ0odknbkDHrJ8WkMNpNPOVHg
 XbV5qy6OsB/edMHP4z1R1DlTMesbHwRTO+1mJ+9EH2aVMtkriTqSO8EHe4PgAdKKPiW0
 FTaCPBCH494uYqSfdMUCn4rYHWskjNy1uTeOCGgQl94NCrIHHMMIm1pvi5av0Ss++tWn
 8wh5/yGTwIAFAfGiJ7ALCnOSosU2/YBS3YXQ8kj/W87DdPhyiyC5UiOYWaKd/VIvS+mv
 6w+Av5smZwUOh4f1ltw2V7uX48L065ME3ZgT8z6vS7O4OQe2FSnpXpNF3PAdPBAGyypU
 HL/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHLQHSh+6wW/OKqW+6nwqa2ikegYscvMs40WCtID+mqbFaeW9a0L4ykrQdqS+4L2iGIGdPsdeHAA9g9@nongnu.org
X-Gm-Message-State: APuU4Z/uVG9rMe4DYuRy6bB5/wT4OmA7kUn/yS3UU3cyqPSyM2xlKwD2
 DqPxCt0RnVyxd2yyKx4bbinVcJSEDZx+zQWLmWsRqz7DFCEXC24J2c/JVT74Zx8DARQ=
X-Gm-Gg: AZFdTZf7H9sx+bb3fYBjE15aIgfomDIR6NgSUHFJtO8iK1vw5cyxWxFz53D8UY3fZL7
 wZcYQ0ocJPYJzR4gp81lUUCgGUJdjAY/q2TDFhUf+4UomYMD5hamFN7XLvOwMjk6oRMMvmIQVOt
 asX1n7O52SJEzjO9HWRwf7BqiqEETl4Mp3oUArFxFxOCUZ7wqOGtmNO691nUiHmOiHsVNNQe6yg
 KJ0XViIxBN3ijnh0dxNjOKhqQCD+fFOmAiRjM3sREJFjcON1jlWZMw0hvSx0mPdzoVEwgpdVR0w
 xahSiWOlRSodtGMYs7j6wVu8YKeknkjQ/jsGnroeukzAixPYd+VBeQf93GZj75GtoFJbWiILAf8
 BsymhkzO4obiljSJofuvRRWmIBCkV3MUl5FJ+hNxmMO3qMS75DbIDGSYk3+zv/jiLaxMKDayYQi
 lnioZKTVtuqXCKlrc2OE183JeHcTFnlLBOLDBsJ2n+8UmzSQ0paDQl1m2pPFZAAAQzv1yaJ0+E8
 oTBqnewNxnEOTcszJkgK3++FHofCN18KgAwfy2F16zUNDLxobMBpagGTtmBkGtIGljtnyEUraE/
 mWm7jiD5QYne8i1mocNV7PR/sGcZc6rlgvEkJVEz9h5e3rHTJwsP5h8QIOPpW4/rlMw+gKz9n2p
 yI0Fyn9NF1t3ZHCaCGAhUgD3oiDFr1UzFmrLTI3ORozAqM1y37y/mhi0=
X-Received: by 2002:a05:6000:200f:b0:4c3:5e14:c4 with SMTP id
 ffacd0b85a97d-4c35e14011amr29879979f8f.11.1796296333892; 
 Thu, 03 Dec 2026 03:12:13 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:13 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 52/77] hw/intc/arm_gicv5: Factor out "make an L2 IST valid"
 function
Date: Thu,  3 Dec 2026 11:10:53 +0000
Message-ID: <20261203111118.1380524-53-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x434.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

irs_map_l2_istr_write() makes the L2 IST for a specified interrupt
valid by finding the L1 ISTE and setting its valid bit. For
virtualization, we want to do something similar for the ISTs
used for virtual LPIs and SPIs. Factor out the "do the work"
part of the function from the specifics of the IRS_MAP_L2_ISTR
register.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 37114b30620..2b0ab78acff 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -1090,11 +1090,8 @@ static void initialize_ist_config(GICv5Common *cs, GICv5Domain domain,
     cfg->valid = true;
 }
 
-static void irs_map_l2_istr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
+static void map_l2_istr(GICv5Common *cs, GICv5ISTConfig *cfg, uint32_t intid)
 {
-    GICv5Common *cs = ARM_GICV5_COMMON(s);
-    GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-    uint32_t intid = FIELD_EX32(value, IRS_MAP_L2_ISTR, ID);
     hwaddr l1_addr;
     uint64_t l1_iste;
     MemTxResult res;
@@ -1132,6 +1129,15 @@ txfail:
                   "physical address 0x" HWADDR_FMT_plx "\n", intid, l1_addr);
 }
 
+static void irs_map_l2_istr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
+{
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+    GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
+    uint32_t intid = FIELD_EX32(value, IRS_MAP_L2_ISTR, ID);
+
+    map_l2_istr(cs, cfg, intid);
+}
+
 bool gicv5_set_resident(GICv5Common *cs, GICv5Domain domain, bool valid,
                         uint32_t vpeid, bool db, uint8_t dbpm, uint32_t vmid,
                         uint32_t cpuidx)
-- 
2.43.0


