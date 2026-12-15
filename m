Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BE2606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X6PXFxXY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXsC-0007wN-UP; Tue, 15 Dec 2026 14:07:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrK-0007iV-U9
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:48 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrF-0003mU-Cf
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:44 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso7280775e9.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361595; x=1797966395; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OXAfUHRnudFc7u3s6nWnJUFJV9ypMi/2SlhBZ3NlX6E=;
 b=X6PXFxXYNmTSZ9nhjVM7vk54jUwfQ1TnzKexvDpFHZlAmv0wKRaK94j2lZR90hpKYq
 XvKQfqT8ob8Pms4dx92HgxVzElhuNFho+HbV20/ZFwFZ/6IgJ0+vcPcKPG0aDxe8tl/N
 Ay08K40vbfxAYOYCA8TTyIy/idosvdpCP/64AzNPYBQBL4esIMd6d3L8aov6iUMw+8KE
 q9tj9XMim/02Cc0RFhOZqQdmEl/0QFMAUhicsKz+Yo8PpXgin4ep0Z1IvpJKrBGkJayv
 VtCc/UabFj+AklzRScKURpOimfAjCTEc84eZpc39+ioBkHCgYj5XWnLH7krQ5kmx/B1B
 bSLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361595; x=1797966395;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OXAfUHRnudFc7u3s6nWnJUFJV9ypMi/2SlhBZ3NlX6E=;
 b=IaDVA5+nF83BzbQaosEr34xOBl//TAT6Io4vE34+jmLK3JsHxPjG8AtLLxacRx+baJ
 rGgAyeZGTOwUYsG1/o2eO7OLDokzHrBkw20l4CBQ3M5/6PRGj8vFxuvbxY2miVzKWgQg
 CubkdbcC9dX4P/AX90rTvMrwMQ3veTJp2Dot8d2QWt4Hcg/wL1ckxFQAarputQdJGEux
 4L4vWo3X/q2ETT+9y7wn40m5dclXpJ0rkoP8HaiOlyfB7+O0vmjhXK5K02xdSiHvOX+f
 J3LAd8YL8YcXXmSKjcgedaeOsFSIYv0Oew1q1813wdR/j5xVCoxHVDoMURFvcvYpi1Iu
 NZUw==
X-Gm-Message-State: AB4q+uFYToEUZ1wj+gffPRSVDDdKhUt4IB2nGlKHW6HtI6Ts/5yGC82+
 ZjQ5qqkuUpPDRlbhTFmt3W5wj/08micbN1ayCIYFKGMKFwux7JL8AxmU3YI1blZaNmQ1pGaID0P
 gr5RF7PA=
X-Gm-Gg: AZFdTZdb5YkKacDHJ7lIbguYoYSJPqW+EL0PvmU+jphbSrzT/rHjfgBCC2iHatd07Ux
 pKX/lR5NqvjGnmq3EB21YSuoxqSGKt181JtJw5homuqgC7OT/lK+tSRlUyx5QNXgkCryUBoE1yy
 MJpXDqlQYM63HhVe2gdHPG1FZdbiN3uXAFdq458fspEjEz6ErXCjdeDzYuFjmtFhrme3i1/5Map
 jG5z0GpT5rEL0Mf4TCuBcrONO8NKMz5/6WEUF0/FPlM7l5XsARvIx8kzxb5jqDHlmI7SmiZiWEK
 ni0K01rMuFDoA++qnxdhiTStYhly7GgSpuWv337RBHGoPBQBJoSiJOOgJ3aKawvarX5+7eTztRF
 wm6kKKo7MMkTcC5Krvpj0VqPXtumd+t4NjN6jC8NL4shodTPujrfHxV23xI6VyJQ+ZsxIq4wuME
 tIZOY4MeRP2UOc8Pqt8VXHtX8X9dN+PQiNQ2QsXayHpkPfQja7EQd7u0sE2jjiBkWuihOqt5YX0
 xHrz2d7WlhVsM1CYJEWhpUnWEGbsOxs2Z9GzCcyLBpZNfBSFjH1qaAii6+BTGW10CJoFap3EIid
 s93cAOchDwTJganS7ajjisUSB9TjrWGWGItapNbyk+6l9r08jNOnmEoexKjeBayZpOaE/W1eZ5C
 I6ay0xPRLgNY+jupubOXgrkVxwi8h6jblk+t3iHYGa6VMMaaarweFxPw=
X-Received: by 2002:a05:600c:4e14:b0:4bd:83a7:2ff4 with SMTP id
 5b1f17b1804b1-4bd92cfd228mr3746135e9.11.1797361595399; 
 Tue, 15 Dec 2026 11:06:35 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:34 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 04/15] util/qemu_timer: Add timer_new_ns_guarded()
Date: Tue, 15 Dec 2026 19:06:16 +0000
Message-ID: <20261215190627.3850482-5-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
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


