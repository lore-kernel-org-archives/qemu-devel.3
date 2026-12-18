Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A184606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yEO/h6jS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWg-0004HQ-Tw; Fri, 18 Dec 2026 11:09:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVK-00012r-SP
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:24 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVF-0002RK-1Z
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:20 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so16213895e9.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610095; x=1798214895; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sPGXvRclMdc6wAOgJ8jRh/4104yP7dE9mGp9cYI3YNA=;
 b=yEO/h6jSGmx+s1th3s9/d/Q1qrA0noxVygarQy2Xw0zayIFx5Ff2ituCrtIaXcr6Z+
 osmQFZ9l8ymgBs+cms5PwVeLOFnHJo8JMBuX8tr1AMp5bK9QLr1OwyNsC3cBc3hQLC/H
 HKZrFvF7i3SQkWzIgynoeID+DzyxKC3cPxIJ2QDAew2LrY3wE9BIWByiC0aUUUfQGMvd
 06EAzh+Xx/mBjY1CDeXp7EL3nf745l/zzCmkZNmgCh2UfeI7Ngs98inLC3NS20KHvyD5
 mzrJwCLr32W1XqXU7nY1MA5nt/TMAvUOAGzO1R9CvcBEEeaLCVa+CfyYy/KbkoBXgIcV
 SLwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610095; x=1798214895;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=sPGXvRclMdc6wAOgJ8jRh/4104yP7dE9mGp9cYI3YNA=;
 b=i+DWbtTuhkOJ5oS+JMVzKNtt/YVjCgYn2NZtOpg26Vf4lhCl8N2LN1BuMmoWKCUXSS
 K7e6etZJSJuNVr+opqZQZFQHxe8xI0dxiBQMQtSsE+wI1laQ2O2dbI7rM8CA6KL0pgjk
 jWS2FzneFraxr/Tm8kZIWGp7vq2C5H4r8duc154UXbnXLlyprenlkh9jghh66RcGk7Oh
 FFJVdu7Xz5UwRsrmrcVt8QC/BvKMIjm8FzIwOp9uyHI4pROwVfZS0GCqGLfjWwfdjz0v
 o8BJiWISqYvmWB3icoFGTmMp+pK+dX1uhK0a1WYMixRO2IaUT4rv45qarC63/J+q9AeK
 XCcw==
X-Gm-Message-State: AB4q+uHUjePMk7bxru52dW3hnspWPB5P5VSI7TMKM2Q4lDCJt78ESt+z
 3bQpkSLEZ0lC+0GkuR+sH5eglLgCOxCmJTMXKhqkbGcTH1uZ+JqpR0/QmVbPZzzkJRB6ckNVBdI
 hm6Bus2c=
X-Gm-Gg: AZFdTZd040rswf0uFWLhHuY7WE8kzxSZAgpXf1aUBVunGOgSjBbPflcR97Q6L9nm4hW
 0lJTuzBqWXgYNRH75gTFMkeC3aiaG7+J/CWyD0vU5msU/sNaJ/d4yByc4g636Alc/trbO7IR/A7
 NCJw8kJjgTVYXLK2s+/Hxk8+PSJf6qTuaIybAhESPAx2wHMKo+q8l3K2c87nkCwVDYz4C4gL2S1
 zNss8zP2g+13zsc0njyhjN+0mVnopZH+dx+KqWmSOH8xQZjewnMtQZLwlANuEH2prRm/arBWm3c
 tD8A/Y1X3b2yldMZ0lDmWcPihzGlt44hEdnLHNKztKozNlf04LWIU3nq2Smg5M0hKSAwHLsDM7r
 ovy07sHVtAkB9fG9dn5d4A62rr18XZiobyaXM0ZG9yNq8KPxL7S8hucVxXoFKCeqR2dPbwayBmL
 YwkpUseOA2B28ZsphIiHkelRivcdMqf3QUjoqrXvz/4TwkDcOzzFukIGmiAC2o2PeKxGdHCk80S
 MZnpFPreGDvnLD9H/E4pHMNjRDgfv6h02n6RswmK+ePxtWhO9w1iwBUaKKhLZvvZgliqrpArhSD
 Zmx/6iGaVIpwo19aM8C4hizR1ym9khRQ6Sf3C1I3TPbiJe1rH87aGr16y34rnj86AmHL1s1v3LK
 eHB19+HaxNCIWRnWYMZWmNmvBWOPDRTAbW1GDXcCmf26LN+0/Yunovac=
X-Received: by 2002:a05:600c:828a:b0:4bd:8156:d080 with SMTP id
 5b1f17b1804b1-4bd9e0b122cmr100086775e9.7.1797610095108; 
 Fri, 18 Dec 2026 08:08:15 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.14
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:14 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 39/42] hw/intc/arm_gic: Filter GICD_SGIR target CPUs by
 security group
Date: Fri, 18 Dec 2026 16:07:33 +0000
Message-ID: <20261218160736.656188-40-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x329.google.com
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

When the GIC implements the Security Extensions, writes to GICD_SGIR
must only forward the SGI to target CPUs whose configured group for
that SGI matches the write:

- A Non-secure write ignores NSATT and only forwards to target CPUs
  where the SGI is configured as Group 1.
- A Secure write forwards only to target CPUs where the SGI is
  configured as Group 0 when NSATT (bit 15) is 0, or Group 1 when
  NSATT is 1.

Mask the target CPU bitmask directly against s->irq_state[irq].group
(inverted when targeting Group 0) before setting pending state.

Cc: qemu-stable@nongnu.org
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5100
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Message-id: 20261217163238.393451-1-boxzxd@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gic.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index ae388fecb12..9d08e1f33f6 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -1521,6 +1521,22 @@ static void gic_dist_writel(void *opaque, hwaddr offset,
             mask = ALL_CPU_MASK;
             break;
         }
+        if (s->security_extn) {
+            /*
+             * With the Security Extensions implemented, a Non-secure write
+             * only forwards the SGI to target CPUs where it is configured as
+             * Group 1, and a Secure write forwards it only to target CPUs
+             * whose group matches GICD_SGIR.NSATT (bit 15).
+             */
+            bool nsatt = extract32(value, 15, 1);
+            bool want_group0 = attrs.secure && !nsatt;
+            int groupmask = s->irq_state[irq].group;
+
+            if (want_group0) {
+                groupmask = ~groupmask;
+            }
+            mask &= groupmask;
+        }
         GIC_DIST_SET_PENDING(irq, mask);
         target_cpu = ctz32(mask);
         while (target_cpu < GIC_NCPU) {
-- 
2.43.0


