Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D73606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hGc6Z3Ek
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaVl-00020E-1J; Fri, 18 Dec 2026 11:08:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVH-00012f-Dd
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:24 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVC-0002DL-Up
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:16 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so12844595e9.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610093; x=1798214893; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=G87c6KKLP5+Ap1IEvVkzK8Cf51kvZ1/iTjNejJ4kiPE=;
 b=hGc6Z3Ek/6BFs62uxz9ZViFquMHYKPFNW0tuJqANkWSSCxBU7FlLIlNyC2d8v5P3I1
 0zE8tuhScLcanpuebTSS/OhUVF6VozNafR0pVI+F5Gz4YIAtEKekoECAGNXj5CWEe+2m
 CS476wzyt7RS5tW2sGbvaYua4bzsdlZeClJoj71KPzsVlkL9Cmbg06aB+2VLfdESv66T
 Xv2uaSWyYXOL4ABw6rSbdZZCnZrIUkrLVcShPJncsjZrQtesGBAh5L9v2te2QSFRebZJ
 4/o52VT3t0OaVu0Mmt+I4W+l1mQ8nsl2agkHrLBSmXfnLCTr2jjx8zh/VGHdZBuTBP46
 cmtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610093; x=1798214893;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=G87c6KKLP5+Ap1IEvVkzK8Cf51kvZ1/iTjNejJ4kiPE=;
 b=bCJuvmGHzGpm7tOB7XA0J9IQ3ipd1sbJUzKb6G5trDpMWCMYjB7qSUsa1oYOVfB0c9
 D8GlX8fT/HQ8DSONovlTzFGbmT0mVntPEpzRZ6awSHFVdBpqMZ7sBRAr78aiTuvMzV5n
 WC9h3OeeniBigVN8zMfnYGAFxboRePYegzVkqce0VyYIv+lWSCcZDiltBvqWt7P+5xMm
 r/pBbxilZDZQqkL4HIcW5dCjypnffA0SaEh9UGwjppVXIU2xXZeBWsV8/9zPYv9gn8MV
 BYALKq8DY2ocm5WlKufUuBOE7FtVhn873dBeP33z0gZ6jTeAI7HgvRlaHb8cNZZwVBIC
 JcSA==
X-Gm-Message-State: AB4q+uEHfegHh+xB57Er3hU+mvZKruimFA9DGiA/vK1mIY2sdoxBPP24
 PDKHGO+1XSDYW1ND8u6UQyfmA5DrYUCNHUJ+fuzwXbOwH8t4SV1+pEm6TLdxOAq/+TNPSlHE5RZ
 p8F14tlk=
X-Gm-Gg: AZFdTZfZgBUsaKKLwIMbBFTzyaCdbrGCLz/FHTJNdt0bS2kyhNdyAlflhg+XlvBevFC
 uSbeYroWsK7sZGJthaC0rtsAU9cqigUguMikPd4uTYuqzRAmL4Lmsq9JEXscwKHo6usP6WnOKUn
 9Qpyw/+VMPbUQNB3I9V7Ltl47/flUwZoJJLOyi5oYsGXjOpv2Vp06v4PId0awSLJumFLAb9sUPz
 eVSjFDltZ4XNi7yK9OevUEtHOVAYxDYPSK6l8XHnXPSltA+0ZdUEbs8rFzc3WFkPmIeD3z0pS2N
 9r4qeeI9WejMfY9CYUCuMOedqw1Kpq0M9xWMjtBM4weANw1JQ3qm6oVegAz0m5DJ2xatJO7JD45
 239xWIJ8Ffb4hnHXl0zJdmXuk9SbCd8r58NdwGEVbGDlxOS5xTZOemNDV6R1+S8es7a4vd9a4Qf
 Do4IJqo3zW/muDXyRlv/PdkDBKsGIf8ofk9IiH8Re5pzngrRSbgTsAE11NRn00JnYpqzvVHwMLo
 y49AU+KiWogbueuqMR1Uns1fS8IOX/M8UGIvBJBNQV4+TDsOs69Ix97mCaPR5gnpXYa7FtjjNzD
 s41ozCHLxSiYjyqghVgS3XsnS2fhtGONLRtwfYcKHramxooRZxKbgjz8h5QvAtgD3rahu1GfQre
 qnk+xBpVJpeuin9Oxi0G2baWc9L/gj1Ulpq0WxBCw7Vn+5LXZhsKj/49BehaBcrb+A8mo+dpnYr
 eV
X-Received: by 2002:a05:600d:1c:b0:4bc:32f0:8102 with SMTP id
 5b1f17b1804b1-4bd9e0bf380mr82354465e9.17.1797610092733; 
 Fri, 18 Dec 2026 08:08:12 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.11
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:11 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 36/42] hw/net/pcnet: Use timer_new_ns_guarded()
Date: Fri, 18 Dec 2026 16:07:30 +0000
Message-ID: <20261218160736.656188-37-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32e.google.com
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

The pcnet device performs DMA from a QEMU timer callback.  To avoid
the possibility of re-entrancy to the device if the guest arranges
for this DMA to hit the device's own memory-mapped registers, use
timer_new_ns_guarded() to enable the reentrancy guard while the timer
callback is executing.

Cc: qemu-stable@nongnu.org
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4748
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Thomas Huth <thuth@redhat.com>
Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Message-id: 20261215190627.3850482-7-peter.maydell@linaro.org
Message-id: 20261204131946.2175006-7-peter.maydell@linaro.org
---
 hw/net/pcnet.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/net/pcnet.c b/hw/net/pcnet.c
index 0bd7d4314e7..cdbd5372d87 100644
--- a/hw/net/pcnet.c
+++ b/hw/net/pcnet.c
@@ -1706,7 +1706,9 @@ void pcnet_common_init(DeviceState *dev, PCNetState *s, NetClientInfo *info)
     int i;
     uint16_t checksum;
 
-    s->poll_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL, pcnet_poll_timer, s);
+    s->poll_timer = timer_new_ns_guarded(QEMU_CLOCK_VIRTUAL,
+                                         pcnet_poll_timer, s,
+                                         &dev->mem_reentrancy_guard);
 
     qemu_macaddr_default_if_unset(&s->conf.macaddr);
     s->nic = qemu_new_nic(info, &s->conf, object_get_typename(OBJECT(dev)),
-- 
2.43.0


