Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E648F606A334
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=k0flZefW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVe-0001Sr-VU; Fri, 18 Dec 2026 11:08:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUt-0000tl-NO
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:58 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUs-0000fl-2H
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:55 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so16475805e9.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610073; x=1798214873; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ga5uEgS51qoASw1QldVLf3TSYRNzxLw2cvkOGcQXISE=;
 b=k0flZefWEikjpPAW83TwbA+pxHTWoT8p3c977U6t0uxyMagipMXRRDF1yFzgl61o1k
 MP9rtMN9697Xh0NWO+CzIfu0O/JPhJRR0TZLZPKdbVf1VxTcpVmqmZYZ38lZiur96ROR
 ZRq4f+qgI5aPi3fEWn3AnPXkeodNODJMgBwBBnSpvda/uBxeP6NhS07KbQEuzIhgfbaE
 N+aP41vZe0JjmdXzt7zb5+IVggiHt1lvpluILRBn10fwagqb29feA73YIaHC3be5H5By
 oh33BahfV1YVIhBK2pLruZKEsA0eHhS0d0+Vfdb/4wp8DNPI96Z/FTBYUu9Clpggb96p
 ALww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610073; x=1798214873;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ga5uEgS51qoASw1QldVLf3TSYRNzxLw2cvkOGcQXISE=;
 b=WL+GVeyD/qyEp2z7h483ru1vxJIRSw36VDVGulU8hEonxhXCTNYxFZutmRuAOoVC2W
 Sy87zMCfDZOUOvx6d0oyUVdjbDc8lC7xGj9WQbBgRrm/Lad47AUVQvFnMXNX4HuuYiEL
 V4DfTLfTFsdaguW/aF7ZF7TLMqC7WFzU1UE4qc/Df97Q3hBH7cK1nlQGGCYx5PNuHcRK
 1JmZdk1W1tA+UAXl/97bESZR8VY8durk6RrlpM5H6az+1ybCpXEC6ryy7HL/5XzqhOpp
 CqzJyiNIl4RTCh2unfHwcpxnyEqYIsRRqhs6qoG1GYMzzpQ1crYpR/G3oLKw1WwZVQLN
 KvLA==
X-Gm-Message-State: AB4q+uH6aDb0hDEYG2o5VAl15hZtfB8851Bxyx67zrMOgHHtHdL5fuzw
 Ga3jS7n0jd3zV1cdwoXoB7VqY4bjQH/F0mgX0KLAY0ZP+lQ+FxgNyAglt8lS9qOHssJPvrw6hDD
 2/UNwZxg=
X-Gm-Gg: AZFdTZfTbg6ZlZo0NM3XjaR8/1+e7msdcoLsu2N6n4YaIkIBrdgWLKHKpvhUK3Sr9dT
 P/nynnlwJeZBrvIcX8+nGIehpciylXkN6rM1udYKZ7RzGTrYlNDu8y8LOzJ3L8TI4FonI+N0k9C
 1uUFseDYW/nb5TzpRV5RPCinXLbjZtBs95w8mpmOIXkq30kBXlyAb1fSLbzfMeuKvp5Kb4Wqv0x
 iOGn4d226qzA9fcxy4KDf7u0ytBMyWRxoS2FWsEmBMsBq5lK6dp1gNJ2EGWsTVrivSwLeolANIw
 o45xuvuGX4QnL9p81eokTil59LogEWmsz7LI6gd2tdgfc6qBPIEbGI/B90HTIh38sKY7aRT1B0E
 7jgTwAm2PO2s2zZO9z27JQ8xl+ZpEAc7X9n0BotNknfPMgJI8+FPhSrqA1SxzQwBDhzNmyVZkb7
 uXs4qxFSDyd1rQoOemrpkQe5d00Q16SCTwncRbWzTiTE6QzhvNt5wuOxEWPjLdkj/VhkiNS0QdX
 OBdlrizUrNOsAbDcfvj209iWZGFLGAybEOsaYVYVCABvjQkA/3mBjDiAPoGgdiaaKUl6McWAoVy
 zC8UdnesV79t4TxJCcRl6GU1o4YkNuW2+4/oFT+pf6mWk5jF3cwOSJNU6fj4Um0+ac8fdnxhAiK
 jny9AO+ePCTZrV8rOJZafAIDlbRNfgcVdk0DAFyFzf+ZRWhcP8r0FzNM=
X-Received: by 2002:a05:600c:3b0e:b0:4bb:7987:fbc4 with SMTP id
 5b1f17b1804b1-4bd9e0cb2a2mr110220995e9.19.1797610072626; 
 Fri, 18 Dec 2026 08:07:52 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.51
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:52 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 16/42] hw/arm/armv7m: Register reset handler for all CPUs in
 armv7m_load_kernel
Date: Fri, 18 Dec 2026 16:07:10 +0000
Message-ID: <20261218160736.656188-17-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x331.google.com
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

armv7m_load_kernel() previously registered armv7m_reset() only for the
single CPU passed in, which left secondary CPUs on dual-core SSE-200 /
Musca boards without a system reset handler when SWRESET.SWRESETREQ is
triggered.

Follow A-profile's arm_load_kernel() convention and loop over all CPUs
with CPU_FOREACH() to register armv7m_reset().

Cc: qemu-stable@nongnu.org
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5090
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Message-id: 20261204173333.2007543-1-boxzxd@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/arm/armv7m.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/arm/armv7m.c b/hw/arm/armv7m.c
index 68a1cbd6316..5bdf3b6caaa 100644
--- a/hw/arm/armv7m.c
+++ b/hw/arm/armv7m.c
@@ -639,7 +639,9 @@ void armv7m_load_kernel(ARMCPU *cpu, const char *kernel_filename,
      * way A-profile does it. Note that this means that every M profile
      * board must call this function!
      */
-    qemu_register_reset(armv7m_reset, cpu);
+    CPU_FOREACH(cs) {
+        qemu_register_reset(armv7m_reset, ARM_CPU(cs));
+    }
 }
 
 static const Property bitband_properties[] = {
-- 
2.43.0


