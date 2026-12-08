Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEA5606A333
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PrE/BIB3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawft-0003Aj-M2; Tue, 08 Dec 2026 10:00:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xawfb-00035g-Vk
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:57 -0500
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xawfa-0008Sd-8D
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:55 -0500
Received: by mail-ed1-x532.google.com with SMTP id
 4fb4d7f45d1cf-6b167ffd132so6626621a12.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 06:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796741992; x=1797346792; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qhmLBlyAuroY95u4HZQVKAi29E27SiBJyLDHwKxFDzY=;
 b=PrE/BIB3kULulqvH5PDLZ2PPnOpuKNvpZf9VBterAhst7r0wDt8RkSD5kM5S9wuPPW
 mo2uIeCQ0SUxmA+zNN4H5ML92PPmvwwaxvNRgKgvvtY1POMTpeUVZMQ1GF/3Ej6OJUCT
 zFFKt/SbxZ11/Rp6z6LWJc778oM56cNgcpya9R7r0Rt8i4ehKtoxRwdYmKGEAlUgIFH8
 /byd9dc90S1CXivO8wiHtu5CWawLjCqqW95RqZR/Sam+jX6rbttVfr5V7iZ1Wf1gJ+2T
 yuw8Gqsm5lpA3QpCqfk8GRi2IAm0BZ2UyRK8uofRxFbnNiNnvfAnOZLvHnpOLWbr2d7D
 92hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796741992; x=1797346792;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qhmLBlyAuroY95u4HZQVKAi29E27SiBJyLDHwKxFDzY=;
 b=xgJ2hDEoxbTMDLAvRa8X4XseDobExw8oUyFHHCp3L3kPegDR0N2uMBE62LMeSbZx3p
 0GZFBWeu8RX1XwAmNpzZxksXO7Z/+iv11mLlgFafReG3zhOI7gqzLUbYsKQRnTkEHVlI
 itVl0gyUbYMEUPygmtKC0ule6I5IwWfFV089jUGvzOjhlLi6Q833b1ItQBnO+L+rg9hc
 EiEtxlO4PsbWoWURljPh6uwYr00sKEhB7rYykG/jtGKUARxPmU++Vk034v2SnaotOMP1
 PLfDRaAItr8Q0NNKjSFif2nmEXpcwxc/AAOETpFWFvvnjOYW1QMreQWMCdLQlBaqWXc+
 OP0A==
X-Gm-Message-State: AB4q+uG/sUczmp/59KkIZMXiFCkj8WRgQDNzu8PFi4WUb+eSA+hHT4nR
 tKnkmH3nFaVa8lFJxFcTyXabX0mNhIurZaJ8L2Shs1SbhrIN3tbvJSeFx/9cQuzn9y7VhhO2JC/
 cq63eADk=
X-Gm-Gg: AZFdTZeTqFHNf4DWkY4F4MIikgv3vxMec5PCUZyZoYJ1QEjO73yylRECy4kNFLwFYu2
 EV4OR7eA7Snf10IGiRMR4NZ7O6vTY6K/C+FWtiosn7UFc8vZLK1tRyIHb8Z/SvfPLxK5wGkLHp4
 gnaC8sCEkxk4qj4MTSND/xKWFAwXcmmqBAV9aRYz0vs+QkbV3auE6ELm/tfIfkBBkTXgegAZTmf
 oa1GKDBlStRq6DOdFJwFJSyaoP+zz8+TrmZX2ykhUC6Upj+M/VcqiY0pqnAhYY6CS7XZLRx9LRr
 w1y8+hbaYJ8s/u/qevK5bIPB45RUdzQ4zhxriFui2BjiPHvdvOnmjsK8GnMxriX+WKa7tpZWgm1
 SAXTJy0vymrUXQalYW2fOHbos1dxMVC9KyWHV8BgWHHvluNZ29JplcHyeazl1oG5gzsaGIdTcgQ
 3hZ7/+Q4iUPoiFmBJW1+kNRZxPY+cCNQ+gbg5T6+ZiVgGpFtdOGkDJBmbv6fR4QaPw7lD5LOZLq
 1hZvwk1Lw1XO4fr88PlNufd4Tr7YN66g3CQItH1zKBCaIwjVFuJNeI8/15WMukk2dodjTSRpnH8
 gnzfJGMMePSW9oMlCAtXRC0bfK2+pJBXYoP1+0EDq4TlB1GpClIqtPEmRB8+WH6/sHNrJaBFRpz
 ECYDXc8rvt4OTxaf7KucfQpCXlU+3gTHiPIJIHzI=
X-Received: by 2002:a05:6402:371a:b0:6bb:aaf:5d94 with SMTP id
 4fb4d7f45d1cf-6bcc1d0a658mr8243826a12.25.1796741992242; 
 Tue, 08 Dec 2026 06:59:52 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbc00ab54sm4214453a12.33.2026.12.08.06.59.50
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 06:59:51 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Pedro Barbuda <pbarbuda@microsoft.com>,
 Mohamed Mediouni <mohamed@unpredictable.fr>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>,
 Magnus Kulke <magnuskulke@linux.microsoft.com>
Subject: [PULL 3/3] whpx: i386: do not override CET/IBT CPUID values
Date: Tue,  8 Dec 2026 15:59:45 +0100
Message-ID: <20261208145945.56852-4-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208145945.56852-1-mohamed.mediouni@linaro.org>
References: <20261208145945.56852-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::532;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x532.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There's no need to anymore, and there's a user
ask to be able to disable it as it causes instability
on some systems.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5031
Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Reviewed-by: Magnus Kulke <magnuskulke@linux.microsoft.com>
---
 target/i386/whpx/whpx-all.c | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/target/i386/whpx/whpx-all.c b/target/i386/whpx/whpx-all.c
index 7731d672e1..1c868a010e 100644
--- a/target/i386/whpx/whpx-all.c
+++ b/target/i386/whpx/whpx-all.c
@@ -2686,19 +2686,6 @@ int whpx_vcpu_run(CPUState *cpu)
             /* Dynamic depending on XCR0 and XSS, so query DefaultResult */
             if (vcpu->exit_ctx.CpuidAccess.Rax == 0x07
                 && vcpu->exit_ctx.CpuidAccess.Rcx == 0) {
-                if (vcpu->exit_ctx.CpuidAccess.DefaultResultRdx
-                    & CPUID_7_0_EDX_CET_IBT) {
-                    reg_values[3].Reg32 |= CPUID_7_0_EDX_CET_IBT;
-                } else {
-                    reg_values[3].Reg32 &= ~CPUID_7_0_EDX_CET_IBT;
-                }
-
-                if (vcpu->exit_ctx.CpuidAccess.DefaultResultRcx
-                    & CPUID_7_0_ECX_CET_SHSTK) {
-                    reg_values[2].Reg32 |= CPUID_7_0_ECX_CET_SHSTK;
-                } else {
-                    reg_values[2].Reg32 &= ~CPUID_7_0_ECX_CET_SHSTK;
-                }
 
                 if (vcpu->exit_ctx.CpuidAccess.DefaultResultRcx
                     & CPUID_7_0_ECX_OSPKE) {
-- 
2.54.0 (Apple Git-157)


