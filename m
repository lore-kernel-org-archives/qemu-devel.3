Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88191606A336
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iHtN1Y7O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWF-0003Ws-7R; Fri, 18 Dec 2026 11:09:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVA-00010f-Sn
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:19 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV6-0001nX-TT
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:11 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so14418545e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610087; x=1798214887; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K7uskmx++Siy2xPgEJlOW/tHymOHV5Qr/KxZlxsbt3o=;
 b=iHtN1Y7OswIHBJiJ32CPX8/0XPHrMRCthsUhWGp1ZAhZp3O126rElck532x+A2460A
 Ji/OBZyJzONB3RPmQRpvG65WyGIrS7SA9MHB+jordns8g2uyvxj99xOlYX7Q0skq+VqL
 +6MvAsIrlvE24HkLvnLj4rPQnSx0LGNSwR6Q8/otwGMOurTPsMnZKc5T0eAPJzyvVjfG
 y3KGvNW5ZtnZkfKEtP0erYqIYg0qyoVEdGpZOleEYJoDMytBBiuZPC0DvQDGA66yoyI/
 DcLo27rvZ+Dj0PBT4CBEFtDX1+v0zVnjEj6iaP0lhCn4lVVR/OGJ5n3qwl0ZAkWjoD0M
 qGKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610087; x=1798214887;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K7uskmx++Siy2xPgEJlOW/tHymOHV5Qr/KxZlxsbt3o=;
 b=fJsv5PD18bqwhng3XfpHlArljEgrdVMe5VkVjKR2TnZ15sV/F//sh8Dff0oykxlVrw
 zJO/fC5icLNrAHZfUpaLAOtbbViGZ9FlCa9un2Y+2QkXgULbs/ZYum54nAsWZX8Edwdy
 HJlImBwmuSXLtuqjCK1ezPFhoTjX146OEz+f9QbrV1YnQzS3C1KudXG3Fw8zt52SxtP3
 6djKhydP8lk8YQ0J72F5EW9c95B0n6kAf/BXBx85EKOLNyjG2b1wXaZLT28PTa73Whhh
 ktVkrdbIPagggpTjYpX+fmxtGmZXTsYrUDny3TeLsxQMfaDyTeM6L+Jy07qnTd2kiJNp
 V7nA==
X-Gm-Message-State: AB4q+uG8zuiG5WOBjAD7Qy0CjWMvPdElkBV95sq/YUWcDaMg01Z0c241
 HGV3SpFCI99rfJCSpN9+qBNc/5OQ+Pu7aXhOaHMakoJl7xLCnVePE9vNyIB/cDK4tBYd3ViVU0Z
 ClY3S3KI=
X-Gm-Gg: AZFdTZesybTmG9EKM90UD8O/VnedsvFKJG2vJCauCYxLLDze9VDsnF3JVzH9QhsOavu
 20MXwPNqlij+sjTPAQbY93cIpuSHNugqX0qzf9mvsWu2KSqn0nApjm5jHGCK7PIC/XIyhL4zrfl
 /63QIZRwO1A+NH6U94+0RAx/q/jzMCpqM5VBD0m7+jA/xqtEgpWvwXyvFJ349bsHbERk2A3vJTb
 T1QDKS75+Wz8XaUp6ENEuVF+8ClU7F6FOn7orvjIHYTvMNXxfT0jWUAWYABaB9+yU8+NY6zSUaO
 J+tSJ1cHa62Qh/TpSFG8DwmTjJyt7xNJWt9wK8r1an7OlSSq4zlMCQ416DfJRBXTdzB7sIBfJT7
 Fhq3FbP6nxUA8kUay4lb+ud41b9O2Rjplm8xAC/0KkOtVMbkMuY/R/cMNZQfwAeEwQfSK9nDiGV
 S+Dorys7cvb5ePIMwc0YmIEaKlodA236v+fRdSiJfym5ZoebfsPTw+T8Wyxuo2ACATrNWgdFSHE
 54id3U86UsfwopW2cBpD/u8I5uX0V/iCft2RzWg9DXQRmFaUKqM17NqWHXV+h1sSxJYnO5QZ+59
 5QBpmc3UoXSh542EJkC58pqGDr/GfMeupD0PMa73MmmzSKbQVcU/BoaWG/VlOpkqBSGQTlrRyk1
 iA2MaHYuY2iKIs3xKX/eFzBVxG7XZBM9IOdrth8mseFx19Fkys/eK4HfoPJ/yjh31I/c9Lc1dFG
 um
X-Received: by 2002:a05:600c:37c9:b0:4bc:8888:bef1 with SMTP id
 5b1f17b1804b1-4bd9e0bbad7mr93175555e9.17.1797610087463; 
 Fri, 18 Dec 2026 08:08:07 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.06
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:06 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 31/42] util/qemu-timer: Make timerlist_run_timers() file local
Date: Fri, 18 Dec 2026 16:07:25 +0000
Message-ID: <20261218160736.656188-32-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x335.google.com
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

The timerlist_run_timers() function is called only from other
functions in qemu-timer.c, so it doesn't need to be global.  Make it
file-local instead.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Thomas Huth <thuth@redhat.com>
Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Message-id: 20261215190627.3850482-2-peter.maydell@linaro.org
Message-id: 20261204131946.2175006-2-peter.maydell@linaro.org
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


