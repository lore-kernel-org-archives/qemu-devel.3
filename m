Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CDF606A338
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eihV0zKN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZTCg-0002HP-Mc; Fri, 04 Dec 2026 08:19:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZTCf-0002GD-4W
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:19:57 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZTCd-0004vB-Dh
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:19:56 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so785534f8f.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 05:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796390394; x=1796995194; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mbeoq4vZ38+ydjEIHdZKrkUgiW/WFmPHpvqkxY30Eg0=;
 b=eihV0zKNJRwOmReE9jaXp2ZkB40p+aKYR8DNNQL7cIdxLXxq4fDQB+9q8lrNX95JLG
 CpE18mvcn9bPeswK0WCth6t+Js5xt0Tr7f03YwS3JcGE7FsEoYmNGXRMWp9wUMMe6k+F
 UbQgFaVlakIr3qJq0owcTwQr88Sx2FLtUMEZHZdkHm6G+SpysmvA8yrNsB4PaxUdTlvR
 kez5/mm4302oE/TCj2WBjvf81VxRC6gA4Wnks8aPoPUqxRLCCi5VIQyLSY/VVWYezuFD
 i1c0dK1yVgLakd/LgfRDFtMJdBDjLAQ5vQLsmEuTM8L1jSakqTcJonQai36mPwFAsxgz
 dvKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796390394; x=1796995194;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Mbeoq4vZ38+ydjEIHdZKrkUgiW/WFmPHpvqkxY30Eg0=;
 b=xdsSEq6sIM3IR5ptk21w5QBxcDsXsb1RMAzKpZow8OvFzNFiTVhlm0uOq3sjNOxVOK
 irX6loBey7fiOYX4TZxnKX90ZT3xBZdLHfKtxkuEa0Y5OcdMkDMHRK5Bi85n+eQDrVgq
 KU7nQJqnYlyhSLS2j/+TFJsldRU7N053y57x2I9EdvcCzYy4dBpm6zg32SidekuUNjQD
 ldheOBIBSZ02Zcguiy7i88+L5cOOI+3NZ0Y8Qg2LzW1scxxfZzcvl0y0LNsBjGRxJQMH
 xxHRu4KPgdYMfLeaExADeDAdG6Nn05KFELCxU0EW4m5/tWRR8fyg1ZCPTiQrneNA5F8f
 bO+Q==
X-Gm-Message-State: APuU4Z+KzelBrZcrWphZI3aGFxHR2+/Vs2qB8ZLPhDhx7OBfWMvY1K5s
 iFvRd8w0XgoBt3B5wzt0owAmuaN5yZJ8paLrsJXCAfgqfrJfKprYsxmuvsp2rLFPvd/zTfPaLD4
 Ih6lo
X-Gm-Gg: AZFdTZf2UatNfmt8KSyrEiVjGh+QYHTWwxc45WdjBJftdl/yc/jDNaf4BwTee2FFIY9
 kTUz6gEq/6WqGhQWLiTWEnZGhPEVLxUDGlYt7YJM8G8ao/8S3kZb4rX0GlhnwyGl+PrWOOARZmU
 JPx/u3HQxJOeX6QK8SAtLJKiGGC6e2tw8Zhj8UZqz3f/5vsljD5wkulHg61Qa16j6KOZpCRMwMw
 bSF7yA4MqYG53UKRan7PpVA35y3pH+3wmlUJFCJdWoNDSNNl/LJWIGw2nwDpOvhE5GGwSdzMYrI
 QaOt1pgEYSwd0JT5sF5OqIYw5YleSn2dBFnl1HyjFAt1Agm0B408V7FzjO5XxXxGO65W8XGUgPY
 l76n5zuGH/R+/IjdMgvZMwvX/WlltkYuefgtcDlqWYlQnDhXR09LTxS1c9tXQpSvPavl4pm5lu2
 VvBMHiO4nDOUbvXCiRRsSIFBVaiNqut+FIKi6dlV/Qvz2IXRBXEQsQ32jliasClyLqu9e3UCSTq
 cRsaHwJV+h2cQh9NZ48RomLrXQkLpKUEu121v5zAkDppv+LJVx+TlVi0QsBRPbdoZa9BYtEmkk0
 kLdBzi8UMetG/al/lq8Excr3cf/8xS1wNUWmg0tqiStjcUsTFHYzV7Igq9NGcbcKiqWMGJ2ozWD
 AYuvlggG1cAk9T9IX743nGB7TjoIfY2M6hg==
X-Received: by 2002:a05:600c:8b23:b0:4bb:d8fc:22f7 with SMTP id
 5b1f17b1804b1-4bbeb6ca9f5mr35250015e9.4.1796390394038; 
 Fri, 04 Dec 2026 05:19:54 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb80sm5342097f8f.36.2026.12.04.05.19.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:19:53 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-rust@nongnu.org
Subject: [PATCH 6/6] hw/net/pcnet: Use timer_new_ns_guarded()
Date: Fri,  4 Dec 2026 13:19:46 +0000
Message-ID: <20261204131946.2175006-7-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204131946.2175006-1-peter.maydell@linaro.org>
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42c.google.com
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
	autolearn=unavailable autolearn_force=no version=4.0.1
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


