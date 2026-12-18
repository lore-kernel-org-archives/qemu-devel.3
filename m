Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C49606A687
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MMl5LcY4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWV-0003rx-A7; Fri, 18 Dec 2026 11:09:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVO-00015Q-ER
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:26 -0500
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVL-00033Z-Dj
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:26 -0500
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-6b47c1a3c74so2866843a12.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610102; x=1798214902; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qU2+VYwG/KVie918fC3NyYQqBgQHuZDdCe0xsuzdlsk=;
 b=MMl5LcY4/1fXBrjPezqJMp5IyRC3fbRycGakQHXGXI8Q4tKBT/cPNb1aZv0pfPfKRo
 7g7UxSOD7IOjFzjCXiWJ1mahDpiwFmLeJj7jMaODFLxybegL5zn9u5OlRMAP6Oxbt1Gg
 IqeYgpH+ATdBXMTzmONAkBgCMNVWzjc9ggTbiqHnwVQJ6by7earoRhPbNxLnZhhwxmIe
 mCn4lmUFkg+TmgHHs2lTpKdeca3ui9WZRekuWc7eMJgMs0teeDzme/RrO8BbYJ8mBCJ0
 zckPldq/RN6AYAo2/4BQnKw7DZBNPJ+fHkbnXZ5MCdncFYnI/l5y+M3crE8Amw0rKHOd
 sh4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610102; x=1798214902;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=qU2+VYwG/KVie918fC3NyYQqBgQHuZDdCe0xsuzdlsk=;
 b=UJMga5Jh2HzbdTAa6azIAtWer+/GDdu8Mdss2qy+HiFUSIvrCxwg0QQyVYNQV1Q5TH
 /ZVCJ0WvYNDO8RgrmNgKJJOU++VjdDE0vuTv940qxWI6w78s5BJ/0o/WqpWRXyy8P6C2
 ++ehwdmqoH8rw87n8/3fOcrdILhd3lq9+9UYfrY+oz8k4iNz/ddtfI9mEvukYTQIJeFA
 nbcfPS6yJ+V8fSJzjICUJGjB4YeTy7UHBM152iXjbKcrWTPKcEQf9kG6sT8nsGpITiEp
 ZDFHlEpJN00WgJHmHtG6OfdHMPuCnjHBzk793A4kgGASrljVY5CIf1x0Qqwr+5kmQBY2
 BVpA==
X-Gm-Message-State: AB4q+uHEDmVfPmJ/iuAcauFT5hFxyzcoPrcWlq1lK29zddEq35w3fQGQ
 v1JirjVfG68GHy0DYrgLqOmGQh3bokRnWmFoZGA0IaRrEcw26yQNGDp1D7L7HYJWj7/Dysli/99
 ydR0KS0k=
X-Gm-Gg: AZFdTZeCfn5RtrK9oz03qmlWX2B0rdsDxexfgHPCSVxoYOQ2+xmavVqkGtDzfABqGBe
 cXwe+r+5mDAT+Q5PcmS7YZcqE8j+0SCXyYHtX+RbjPb/hwyIlJSwEuAxoy7msd2eF4gBcrWBNfG
 2AJhksKlfUTRpLxJqGtXnwnIsyWuST91MIICXZn2s0pWUOrMN0nxVdRmxkkQkoXtV6SjkSlSSnS
 zc/On3em/bc6NHmmeY0AvObQmSK5frmd9VmGYT7vN9Ik5+Y2iuguq7qv08Wo4nzHbZ5NNbkpvYU
 KErcM/qD9Hq6jezhp7R0Iynl/WCkDBUqDIKtsg2CdgL9NOQGjDPW1JnJURt/hMcYIbsXCKRAlQU
 8dKtzF95MSdAJ3gyHWC8GAzW0sqSTAZDvlKSg++3GPF4OASUpPhAf926Re6myC1oaYGACckE07I
 5xsaLgTiS9vMhpjQ2EDceRh966gGpWK9Q4RTle73DES5YuqvQQH27J8L8b4sAQFFAJHNDkTFEMs
 ue952OFJm6+jdCIMiDCPw0A3cUOmpkQPi3m7EHvam9CZxxaUOvrMv3jyRGIZEmXtJGvTYekXBpa
 bDJR05OUjPbh/Bc7F5B26tSmW+xWa7xYqNoLod1HFH/748AYxqcN8erpYMSb/JOFGJQ398Rs6tn
 ezeJVoNNoIKy2MfkVoxInbRvlacHSJd83nVH+EpvLACffRHmg0mas460=
X-Received: by 2002:a05:600c:4e16:b0:4bc:28aa:96bf with SMTP id
 5b1f17b1804b1-4bd9e116a79mr138249115e9.23.1797610090637; 
 Fri, 18 Dec 2026 08:08:10 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.09
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:10 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 34/42] util/qemu_timer: Add timer_new_ns_guarded()
Date: Fri, 18 Dec 2026 16:07:28 +0000
Message-ID: <20261218160736.656188-35-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=peter.maydell@linaro.org; helo=mail-ed1-x531.google.com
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

Add a timer_new_ns_guarded() function which is the same as
timer_new_ns() but takes a MemReentrancyGuard.

There are a lot of different sub-flavours of timer_new() and
timer_init() wrappers which could have _guarded() versions added;
rather than adding half a dozen functions which have no callers,
start with just the one we need right now.

Cc: qemu-stable@nongnu.org
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Thomas Huth <thuth@redhat.com>
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Message-id: 20261215190627.3850482-5-peter.maydell@linaro.org
Message-id: 20261204131946.2175006-5-peter.maydell@linaro.org
---
 include/qemu/timer.h | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/include/qemu/timer.h b/include/qemu/timer.h
index 52f835a362b..20978e0f2e0 100644
--- a/include/qemu/timer.h
+++ b/include/qemu/timer.h
@@ -562,6 +562,34 @@ static inline QEMUTimer *timer_new_ns(QEMUClockType type, QEMUTimerCB *cb,
     return timer_new(type, SCALE_NS, cb, opaque);
 }
 
+/**
+ * timer_new_ns_guarded:
+ * @type: the clock type to associate with the timer
+ * @cb: the callback to call when the timer expires
+ * @opaque: the opaque pointer to pass to the callback
+ * @reentrancy_guard: A guard set when entering @cb to prevent
+ *    device-reentrancy issues
+ *
+ * Create a new timer with nanosecond scale on the default timer list
+ * associated with the clock, and a reentrancy guard.
+ * See timer_new_full for details.
+ *
+ * The timer returned must be freed using timer_free().
+ *
+ * The guard is optional, but if you aren't specifying it then
+ * you can just use timer_new_ns() instead.
+ *
+ * Returns: a pointer to the newly created timer
+ */
+static inline QEMUTimer *timer_new_ns_guarded(QEMUClockType type,
+                                              QEMUTimerCB *cb,
+                                              void *opaque,
+                                              MemReentrancyGuard *reentrancy_guard)
+{
+    return timer_new_full(NULL, type, SCALE_NS, 0, cb, opaque,
+                          reentrancy_guard);
+}
+
 /**
  * timer_new_us:
  * @type: the clock type to associate with the timer
-- 
2.43.0


