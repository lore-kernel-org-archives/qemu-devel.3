Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7659606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SfLVztMj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZTCd-0002EQ-0x; Fri, 04 Dec 2026 08:19:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZTCa-0002DP-Ql
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:19:52 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZTCY-0004ta-3e
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:19:52 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so565595f8f.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 05:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796390388; x=1796995188; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YpvkdfTJAAEmAG7xI7C5LOceQmabsrgmwkqFMBrriZo=;
 b=SfLVztMj+bIlX9GbqtyEDZPkkMA+GBWLWfCJ9Tjx9gxn1QqYUdJauk7kOC+5TpCex0
 23jEDhP8+qZHa0PAs7jXx/40tsB8geQu3MoQNgjgZZhO3ngs9YOLeUe941t5fH5OYjV6
 4Ip5x0fpbfsEM5RNWolbl5S55dIM9QaGWQqt2Dhze1bkaBTrYD3r2kM3P8+Yp/WUB0il
 qJgTTc9rVrSrA4eFZU8Nq/qH0hSmJlQa0K/KLL0WYEc8ukjGutGKwU3hmyYEPXlwLSNF
 /mpzra0s9c6cchM99zOyTvD4CuEs3h39lhUXNh6/uQk/FfuWwooFj1CwQJPN/K8vl5qX
 K+oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796390388; x=1796995188;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YpvkdfTJAAEmAG7xI7C5LOceQmabsrgmwkqFMBrriZo=;
 b=lepRfUJfAbajjxKQENk3CAdr682HjDr4Lhf0fxrtKBDF8zhn0EOEeBOoj4GReBx5gN
 voDI9szFIAxOLGSj3UHFWxbciX46PedYlnbNSK+EtlFWIkBgBMQEKcV2m1bqTsnEZ/xN
 WvLCNPqfGr0XSWWISGOrCmjCKcjXnb4vABlZWgK7o9BKyRoaLriZYz+Qxuy37jfKCTSn
 7WF877c1H95X2xRcy+V1VGFQQyxOvmQs+jhViKq+oQ5gr2yDykzI34kweJGzDAYvAZaw
 2X0u43fwzWUKLgK/jYGb6hGJnBAD8wymGSsylspUcFGhfH1yrhV9bFYHMQT8VX+cDcQm
 4ExA==
X-Gm-Message-State: AB4q+uGx9t4GrUqTi1f69aMXkyOIfeTEScdQaPB0fixX+0V1q8Jwih7g
 7NZLWW5uYIy3rkjdDi1Muy/mYxxSHHjvedcLZPmwO/4BFuU9X3G8y9GpJguMONS0IA0KPklC2fK
 ZaMew
X-Gm-Gg: AZFdTZeiIfQhfr1ZorSs/jEbMp7zSuID2r30xyYng4yK6jNm9D+Atn2RlKeEcEtlg23
 +NREKspn9MVll5inoYpNQLSwL+BLVsdrTSGH0ZJ/iWiG2DRcn35SX56V7w2g6GWnK891gsCuSsm
 BnL+Dzm9g0H3lxl02Wgucq8en/5Dl9tFdoCnJSTF+8GoGys54BP2OF50ZPStLSYuLAacvgaMKiE
 dN39GJMT8hCWNzQckG0l9YFTpYUMqbSv1E0RvNVHHnOrrRrPLN3cRyVFlzM4RCk9iITwux6d/8b
 LfHNg6m4Hn0cwp1WJRE14TLkQuQBT1ohdK5JeQ7kurbmnQKyyWYDq9JzouNGObQKNwkwIayPN+N
 lI7uKt24Bt//Ue0VaD9AhHMUDFuO1VXoaz8aEUeQIZLM3SNZ3kitEoj6ZPmJ1mGf3KMnTDhWpze
 SQMR1GaWerd/0lEBKLJQOJC96QrwcHf4KDYqqVhgLt6ja3FCUaafx/f7o299xNjUCUsqO8vgHLM
 DuM3pLEjeu7JcLlJwclQwO1fmmyjR1mArentPdfXPzhnq6UBFiITei5wEN84rr/Lkq+SrsbCtGi
 bJt7IG96H3ktJ9Ykz+lmyiKtwXTWwJiQEUKzP/3dqd4j9/SKn6k9ERIdSE28vzeh/VgfH50ITds
 r1GGLmJ+uMSb2Lu+qxbsTWp6MKn9R1I6HSA==
X-Received: by 2002:a05:6000:990:b0:4a6:b87:d77f with SMTP id
 ffacd0b85a97d-4d1e851d92cmr4133558f8f.12.1796390388571; 
 Fri, 04 Dec 2026 05:19:48 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb80sm5342097f8f.36.2026.12.04.05.19.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:19:48 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-rust@nongnu.org
Subject: [PATCH 1/6] util/qemu-timer: Make timerlist_run_timers() file local
Date: Fri,  4 Dec 2026 13:19:41 +0000
Message-ID: <20261204131946.2175006-2-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204131946.2175006-1-peter.maydell@linaro.org>
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42f.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The timerlist_run_timers() function is called only from other
functions in qemu-timer.c, so it doesn't need to be global.  Make it
file-local instead.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/qemu/timer.h | 10 ----------
 util/qemu-timer.c    | 10 +++++++++-
 2 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/include/qemu/timer.h b/include/qemu/timer.h
index 9a62ac8cded..8e7c217306b 100644
--- a/include/qemu/timer.h
+++ b/include/qemu/timer.h
@@ -317,16 +317,6 @@ bool timerlist_expired(QEMUTimerList *timer_list);
  */
 int64_t timerlist_deadline_ns(QEMUTimerList *timer_list);
 
-/**
- * timerlist_run_timers:
- * @timer_list: the timer list to use
- *
- * Call all expired timers associated with the timer list.
- *
- * Returns: true if any timer expired
- */
-bool timerlist_run_timers(QEMUTimerList *timer_list);
-
 /**
  * timerlist_notify:
  * @timer_list: the timer list to use
diff --git a/util/qemu-timer.c b/util/qemu-timer.c
index d93a020064f..f7920130854 100644
--- a/util/qemu-timer.c
+++ b/util/qemu-timer.c
@@ -515,7 +515,15 @@ bool timer_expired(const QEMUTimer *timer_head, int64_t current_time)
     return timer_expired_ns(timer_head, current_time * timer_head->scale);
 }
 
-bool timerlist_run_timers(QEMUTimerList *timer_list)
+/**
+ * timerlist_run_timers:
+ * @timer_list: the timer list to use
+ *
+ * Call all expired timers associated with the timer list.
+ *
+ * Returns: true if any timer expired
+ */
+static bool timerlist_run_timers(QEMUTimerList *timer_list)
 {
     QEMUTimer *ts;
     int64_t current_time;
-- 
2.43.0


