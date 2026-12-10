Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01CE606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xicbIUw+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdYB-0000h9-7r; Thu, 10 Dec 2026 07:47:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdXF-0000Wv-I9
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:18 -0500
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdXC-0001rK-MX
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:08 -0500
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6b167ffd132so3719398a12.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906761; x=1797511561; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KxnK3hyFa0SOYahf2sp4xxCmHQwi5C1VjtE9oNQ7s0A=;
 b=xicbIUw+veI78PaUyys5XcyeBvAJoCZ3FqLqYPRTpJDuC9koxNyVpkCcV1okwL52NC
 FSFj4hTBnb806iz8RcFExpPkEfRcEEBUS3aAMd6U6y3yNwG9cmeQn/qYZbBI+wTpOkbx
 eLI3Tt6FMv2GBQQkKlEoyZg54y+qTHL9ILxyJGZvlvHLGy2DzLBPTyOMZrciuXIdy9AP
 JekZRZakP3xkG7ARVakqOHbMqo8ikoS5ibzb2zl65irqcesgonJHq0Tf5ou2mDI1dPqw
 7j5NJAN1KbI4ftjcPlbxeOcKzWlBub3/h6Ygz4TfVoTX/v4qgWoYbCHQ31GR+L0Yil2s
 Oe3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906761; x=1797511561;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KxnK3hyFa0SOYahf2sp4xxCmHQwi5C1VjtE9oNQ7s0A=;
 b=BYI3eRAmQ5K3LOIk5ieMU9wHxB8TtG1fksbLZYJZK9BYogxQn7LnDCrAV0PNngJEoi
 3QUfQphxRNWigYdnvozuoW4R2X8hsK7DRYfL6nVoB4vd0CLK+sQS/XbGPtkgvSgHlzkG
 YDomsMbAsdl1JgoG1oQ0/52PzlrVDlRdHwqPjinPfkBCrPgAakzSDUJcLvR08Jl3Htos
 dJGgF1KLLVLcDpC6I/8tRTXUkysu89bX8CT7p2JbeGvNj0OsVRzTpOSWms7O1Vao5Fe8
 XFboKwFGZx8WIaMeC12kk3yM8UM4nnlIIFPf7ypj1y8sIPhV+vsLzocEhoQ3dIIjUswN
 VJxg==
X-Gm-Message-State: AB4q+uHyUKTz9I7UVLATel0LxNJD8wrUPqTo/9QEUoUVzP+b7fjgCxQU
 /trQ8Wzu5n2uzrk1A4iYLmwCoy4DqAFOyANXx4eJLa/TOhh46fYJy06X49yvKaTDMNBzdQb3q0b
 RASr8uQc=
X-Gm-Gg: AZFdTZe05WO9NA3eS4rbzhGK0Qv3EwfFzOGIW/97bSSMt3D2kh4xUFXn+xAtfpMk1mW
 a32GNip+xBK4NpHpDRssCPwhaNd7jb1NZvEzKdQSHaggKpy/e9o4e150iZ1SK9EGZUe70w/4lAd
 Hrh4tKCJW/HsIwSMegGu01sgQ5NKwuOsD6Y/4U9q5Q0eMj8BEHZ+HIsE+1H8YZHAFV88mFJdq73
 tJ4FZXgyIpWctD6AJAHbwmVWBz9QCkTfP80JVUKkYjHf/ruaDqQMYAiW6qm9eMHvd6/jB5gSOZ/
 me5DhD2dzhiBWu9A90N7igveeIqF6z/dEwOHnYt9wDAOJgN/64TSxLBPx2bJ11JXjBJaz4P5tCN
 VWrUmPJA5D6AZUrW18Ih+RRXkalpG0exXj5D+bWo9cQxPrTRe14RECPzHF3EJdPdOHeUGYWzWvw
 btiXnx0gSWbJI6F7J6xLVs9H6+WS+xobwX4Dq4GtgbugrZf4ZSsqNit0zWzAlE8MBZMAOUMe1Pc
 loue7gKtDkdz5juzOCPAto/gSBR7CwDnFaBVAU0kqQETcttUKE7d3+LgAWc+tQ3dgxsuiXSzdnM
 xtqoinOBQo54BrepZNTwLW2twmkRHOh90sKU2NFQWWHvqA+JCFkpLJ0Pz5LugF9ElnNalUU3/Cn
 d7rDlpR5Nrl12G1vTLJeg2DCAzPzJC3DpGJLJ2yKtyE/vnoWWYL8lypdGutbpIA0dvg==
X-Received: by 2002:a05:6402:1f0d:b0:6bc:d93f:b587 with SMTP id
 4fb4d7f45d1cf-6be65e1a464mr3557994a12.26.1796906760533; 
 Thu, 10 Dec 2026 04:46:00 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.59
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:46:00 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 10/10] [do not merge]: hack for testing
Date: Thu, 10 Dec 2026 13:45:45 +0100
Message-ID: <20261210124545.79727-11-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x52a.google.com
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

My test environment for BTI so far has been NuttX with the MPS3 AN555 target.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 hw/arm/armsse.c  | 2 +-
 hw/arm/mps2-tz.c | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/arm/armsse.c b/hw/arm/armsse.c
index 8ea4caaef2..8717892bc1 100644
--- a/hw/arm/armsse.c
+++ b/hw/arm/armsse.c
@@ -721,7 +721,7 @@ static const ARMSSEInfo armsse_variants[] = {
     {
         .name = TYPE_SSE300,
         .sse_version = ARMSSE_SSE300,
-        .cpu_type = ARM_CPU_TYPE_NAME("cortex-m55"),
+        .cpu_type = ARM_CPU_TYPE_NAME("cortex-m85"),
         .sram_banks = 2,
         .sram_bank_base = 0x21000000,
         .num_cpus = 1,
diff --git a/hw/arm/mps2-tz.c b/hw/arm/mps2-tz.c
index 7f41a74df1..35be9bb9a2 100644
--- a/hw/arm/mps2-tz.c
+++ b/hw/arm/mps2-tz.c
@@ -1537,7 +1537,7 @@ static void mps3tz_an547_class_init(ObjectClass *oc, const void *data)
     MachineClass *mc = MACHINE_CLASS(oc);
     MPS2TZMachineClass *mmc = MPS2TZ_MACHINE_CLASS(oc);
     static const char * const valid_cpu_types[] = {
-        ARM_CPU_TYPE_NAME("cortex-m55"),
+        ARM_CPU_TYPE_NAME("cortex-m85"),
         NULL
     };
 
@@ -1546,7 +1546,7 @@ static void mps3tz_an547_class_init(ObjectClass *oc, const void *data)
     mc->min_cpus = mc->default_cpus;
     mc->max_cpus = mc->default_cpus;
     mmc->fpga_type = FPGA_AN547;
-    mc->default_cpu_type = ARM_CPU_TYPE_NAME("cortex-m55");
+    mc->default_cpu_type = ARM_CPU_TYPE_NAME("cortex-m85");
     mc->valid_cpu_types = valid_cpu_types;
     mmc->scc_id = 0x41055470;
     mmc->sysclk_frq = 32 * 1000 * 1000; /* 32MHz */
-- 
2.54.0 (Apple Git-157)


