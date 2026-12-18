Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E0A606A689
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yOWaP024
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWC-0003BM-Bf; Fri, 18 Dec 2026 11:09:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUt-0000tj-4W
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:58 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUq-0000X7-Cz
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:54 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so18644955e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610071; x=1798214871; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MQVML+dSDSIDci02rc+HS7S7TrR7EUg9w+jY71yGRBo=;
 b=yOWaP024bxKMI5xMYqssJfl9pqIhqm8NH4rVFAWVdx1MbzhahubRBKuTzTvbhwYZTX
 Po199SFQSu7gLbg6r0/Dunq4P8YzG3aO3fxCyKdgIkAbn+0LElh+sS6EWDeEaYtkSaLU
 0VizJ5VX4pY+JFsdbJExr5SE7Z59uW84lRRLVfyf/OoB1TOSNbkFfkk11bwojfueXDTp
 bs09l3PRBncviMLwcVKjaH8aTFSqTKdQ3FMbM/MFNM7Vyl/AE/1fukaCNCyUaUVyypFW
 tbnZTRaghLFxRUhtWY6DSZkwAPz+2rJF1eQH8KWAgQnTDUJS1ZQ2SaedFtN2ebieS8dU
 lNPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610071; x=1798214871;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MQVML+dSDSIDci02rc+HS7S7TrR7EUg9w+jY71yGRBo=;
 b=OoOu/XyIzbBNfplan3RjMPYjlrEGuji/y4HcX9ek6LQyMNjRXgRrQsmpNISfjyhChI
 A0sPK+JsupWHVErCkTTjaMxKW2y2gvxhTQO9Pgiit0J0tt9JrxrgnqCUfcJupuKNnEU0
 REcY9fHYIrWLTnMKaE7lc4dAbCkpF4V4zfwBg0Nqoo5EiWxXULYilonxj2W0FhjSBb68
 OhM9wU0b7i+yjuyyu4yFUcC/UXgORop8czGrAcV4C9i4mAt7kYWh3Ua3jetG82T8ItxQ
 rCcO/6LAjgU8qn0qYfDeozMKwioJ1uJKRHSo2IjF7nzaqjtwUioOiUVNORaNWLQT3xnp
 jG6A==
X-Gm-Message-State: AB4q+uFONoJ3d7hhchLpnI7QNCrx4Mp/s3OBAEWZAzK4hp6OhgSFBES7
 39uJTQW28YXV5cMXXGBqAUat/rD0SFYZOuEUtvqSNuBCAjARhf4AndLkrsL4Q3jt5OVN9DsoM5a
 RiLINMoo=
X-Gm-Gg: AZFdTZdqEnVOnPgosOnBQzb+QPsOboSyjI7wKAHguXA1z+ie55w3VR5jhCQNud4pEB1
 1uHrp7fiJr2IQ3qVfRzIMnnwVwiB97elA3a15qX+5rXMd6EVFxXYmp/dXW6SymHjTOVR2I1wabF
 cnzSCwszlwGwPF6R9M2zwU9PvZ98gyF5j7AO2+S0wjktrvStmiJyLR7psOAj9qu8dKU4BpdbzP4
 lMR70M4ccuXEzBs3jYYjpnpmsRRaS6GqA+8NQK1gifR8MFgP3zK9ZXa5JbKEvJEDOPMjCUr9D8s
 2DNFVvhQrt5kzXNs2gps8ygRuNTWfvpVmzIg09bduFBruC/yCkCXCPPV1Ax8i4S3CSQ45zxLzEJ
 qTOFScoTItea4RcFE12BccbrsL9T9wqk0PRlSgIfWhDL7vGU5jyaNl7FP4dlX1BqF2GnDAql/cF
 84pssslz9De8xNnyWEBbE6VECZrBwlM5afH5vkXbw72A7nvSd+npwS/+IQw1lrd6C3ICYBufeJ2
 +BSClqapwu24KWyfrbsUENfACgCPJN9orTycA5haZNov6R0AtgSWutlutMyA0quRwVWkD+rEfxI
 +UQBqX5eV/+RGWpapfWP1VcUS43Kzoc82xyrEvyt6ntHNExO/eqKSd3pf1eHkZTjnvPwKgSWQaU
 M5yfg5WI2vfRgIuw92gno0PdC7Swy4lQHtAa70i3CHTaLX/JedKgUBp+eld7GFK702Lkuh9KFbP
 te
X-Received: by 2002:a05:600c:698d:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bd9df451f0mr98279185e9.1.1797610071023; 
 Fri, 18 Dec 2026 08:07:51 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.50
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:50 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 14/42] hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure
 GICR_WAKER accesses when DS=0
Date: Fri, 18 Dec 2026 16:07:08 +0000
Message-ID: <20261218160736.656188-15-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x330.google.com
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

From: Xudong Zhang <boxzxd@gmail.com>

Guard `GICR_WAKER` reads and writes in `hw/intc/arm_gicv3_redist.c` so
Non-secure accesses are RAZ/WI when `GICD_CTLR.DS == 0`, as required by Arm
IHI 0069B §8.11.26 (Arm IHI 0069H.b §12.11.42).

Reproducer: https://gist.github.com/canxin121/dfd77677accc15c852d8e8a69c03919c
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5098
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Message-id: 20261203174507.165714-1-boxzxd@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv3_redist.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
index 90b238fac0b..23a2f8a9b12 100644
--- a/hw/intc/arm_gicv3_redist.c
+++ b/hw/intc/arm_gicv3_redist.c
@@ -367,6 +367,10 @@ static MemTxResult gicr_readl(GICv3CPUState *cs, hwaddr offset,
         *data = 0;
         return MEMTX_OK;
     case GICR_WAKER:
+        if (!attrs.secure && !(cs->gic->gicd_ctlr & GICD_CTLR_DS)) {
+            *data = 0;
+            return MEMTX_OK;
+        }
         *data = cs->gicr_waker;
         return MEMTX_OK;
     case GICR_PROPBASER:
@@ -507,6 +511,9 @@ static MemTxResult gicr_writel(GICv3CPUState *cs, hwaddr offset,
         /* RAZ/WI for our implementation */
         return MEMTX_OK;
     case GICR_WAKER:
+        if (!attrs.secure && !(cs->gic->gicd_ctlr & GICD_CTLR_DS)) {
+            return MEMTX_OK;
+        }
         /* Only the ProcessorSleep bit is writable. When the guest sets
          * it, it requests that we transition the channel between the
          * redistributor and the cpu interface to quiescent, and that
-- 
2.43.0


