Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C369606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O86/UgZA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXrj-0007oZ-Gx; Tue, 15 Dec 2026 14:07:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrF-0007iE-Kl
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:42 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXr7-0003lt-RQ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:36 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso946958f8f.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361590; x=1797966390; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HfSVGg0ZxDK7IIl8xR3V0vazbPy5VBNwlTfw1cajgc4=;
 b=O86/UgZAFZKV640n0K2xufrVu3fQFwZRrULvVnk6BmEdmIaNFMCJhwMZBY6YpbOgXA
 VnZIJ6abLQMemj5IFxsnfaPxxWRCnVMyZHWGS3sEqFOWUesjO8JDQvN4Ix1mQW5pvSys
 J8j35vT+acQRHA0+CxbSIy42v1mHGq5JH6EXf+Y23R9Zc5axxl0e5BhwbQyEd6yB9Czt
 MiKxdVlw3/U/zEgfSg8RPhBgCBW5IsUFaQw8ekMdJeswpzcGUpoNC2a27sh0SEE6KUcy
 1hvegV1DYNiUWR0HipDTIKlA4G71w+NnvM1b+Obew4HfDc4oL07n9702IchXga9tgmYC
 WOZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361590; x=1797966390;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HfSVGg0ZxDK7IIl8xR3V0vazbPy5VBNwlTfw1cajgc4=;
 b=UeNLh48lOE3eP4XrsdZC/L7G/bfhZUQ0nc2M5LKQcwIBIXjUPpo8lJoAG911SBzh2e
 XMtDBBqQ7nr4fkYO1td2EtOVBMQI5lB5jgaPseX7LQMWy/Dy8N90bzCG3jiySdBn7qzW
 H/9kRMlhVAaKwhHHoqhg3sNtwFOTMa9T6Fd21hI0brCuMBxCreCp2bllZDSg4ZD2ksQw
 un8i5oX89wTegDrniNQhkZzQBARHp4KCasz0mbtQ+lkGtZrSUjxuIdI+TPC6NSLNES7l
 umhPLQFpj4XnMbU1wtnC/JyvWsay6Jrox+Go+Hz5Ww6mKPu4i6kWagl/TB5g2gh8z8g0
 eEGg==
X-Gm-Message-State: AB4q+uFkdMMOj3N508S4yJ4ipIGWbh0hrEsShG6sSg+Omi8OMDjAK1Hd
 /8vd+9stUW+OV51JeBV05KihQnEdY0lXFLUFmwwP6dxnPsfYVg3Gmv72C0i65Ipy3tSXokUUo/O
 j51j5VvE=
X-Gm-Gg: AZFdTZef/droGmdYm453snE7Tao2yQaDIAtNRyKmrXXN/NN0aH+T3pDSJe63Iq/2JAO
 8txSSJqQB1S4dQZihMJXxZye/X4e3o6JYySl9aKrfZuWqiQGVCaPyPLOqlH2Hz5qW4oBUXNSK92
 oNMxmzCy3ZPCWLfrTa2QggzIzoZ2NA6hIB0Dk0f9R1GLEYgWCSeq0EiiWfVQ9RRJ91KXj22LikS
 fR/m82P4oZ4zJcb1xGLLLfFbKfpj3pTnHYtp8AmHhxUCAkwvf+Lhh5QzkT1hvGCZ8umqE5qq3cd
 zTZWd1UDHYU2gbMrRDz/5PzAfn5hrKqVJLSAimg0yBHTdgJ0jMixwIW/gCsT/tiaLmxHVDm+MyX
 MCLmFtehOvPRSTkm90kZf8oFpojEO78REKMs09uqEK29hebjZ9tDez7ZPiJP9aR1T6fONZmLf4y
 UtgbqDe/Thw3H9YZ5QMxgQ7vjLFeWrC1Sh+VtmyzMV24gImAfg6nEzhtNfTqy+ehuePkjzwctjZ
 jRrTBKkrkJjRKZ3zjQfuklBbAVZ38ok3FcN5URHIMNxbj8ZZOqkbBHlG1FwX9yYDEJriGcMlJrG
 2spCQuRnw4hvZpIH7kZIoEGi8UaiKcNNuOf/u7M5PqqMusMujITf7uTWtc8uT5nq6j0XT4yAmBu
 RCapgfbuETnmEiqkfL7hCOgusXieD7+dDzBVatXuFt1xWH/Id9caDz5U=
X-Received: by 2002:a05:6000:4284:b0:4e2:720d:e7fd with SMTP id
 ffacd0b85a97d-4ea5de09668mr307739f8f.45.1797361590566; 
 Tue, 15 Dec 2026 11:06:30 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:29 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 01/15] util/qemu-timer: Make timerlist_run_timers() file local
Date: Tue, 15 Dec 2026 19:06:13 +0000
Message-ID: <20261215190627.3850482-2-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x434.google.com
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


