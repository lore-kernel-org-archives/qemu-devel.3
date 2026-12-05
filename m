Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881BD606A330
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 09:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DwbsxoHR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZmOS-0001Pe-Le; Sat, 05 Dec 2026 04:49:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZmOP-0001Ot-Gy
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 04:49:21 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZmON-0003nf-UC
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 04:49:21 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so14571085e9.2
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 01:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796464157; x=1797068957; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=jJiZnEPkhY7jRbfL4kG3vwsR0673Zx0IiB5exaiP+Ik=;
 b=DwbsxoHRjFMkjcKdMQR5uGi8o4YjL7eDNAiOCm8AXLRlAk7bjaOw5Qlf8jTKX//2dG
 QUvEJStVDaxXgDi59jkcSehy85rw2n8PyER+ywrjTrEGRJgJ1zwdFLeMlMjrMz6SjivF
 +/lxTAsEJR+J6hDRiYoTrrUupNsmqyN1xkb0qVhSgguxKXHwRmmZ8T2/dRXA5rWwX5yf
 ZSKmmLb6QM7iCVRs2EbvZiQkmI8Vdg9y/UTVMIUcmdeCZHPFD2mWelk3Ykn5D9/t+QKx
 9EdCKqplZmr/L4Oyxipjbdqz2vGFj09udMHnVWvfjCbEC2GjdRBPms1QK/GWHcmQHbE3
 RLag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796464157; x=1797068957;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jJiZnEPkhY7jRbfL4kG3vwsR0673Zx0IiB5exaiP+Ik=;
 b=bmmt82RtDrjBCHXVorOV9EhGvfk/+P/lCiS54mOPmQd4hW664EKqsjMp6FyzoHa+Cm
 NeAwUrGlIuPZqXnBtl0JJcYF4UnE4fQISHvZXtnTIJrCpVzoJS4nCrU1AzDS0RwlbQpZ
 IRkORmgBFvQENJHw1IOxWuJdhKeDmJgy2tq35GV78iPEhL/SLMYNhL8E9znlPTG3m7KP
 Gcu71YC2sr23uBi4W1GPvp95zjm62V9l2RP8QQC87hlEm7BnVLVcHEQ7TbhuxaeTdfgc
 6ein9A++RqhJcwPU8r+hohm5VnKqLFhe4YH3RE3UuTDgs1Rt9H2ntPoyOzbXHzoKiO2y
 d5XQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFmvPai9AJ6zeTgjWlLokXhHBC9OUBQ8TRs7aEJ4wC5rnE5mYE2LOoqfs3esr2SzQgfSfNnKInVWkXe@nongnu.org
X-Gm-Message-State: APuU4Z+m4HFKuSzSdPQ67WRJpXHS9wInVJOa4RMFkwHpVmOcBRrfU+Ze
 abju09NdFRqW919W3EaC5J3ud3jsq07WywNNXTGET2PFk7b+2oHwQeJDfo6y8MCHVc0=
X-Gm-Gg: AZFdTZfYLK3saMpn/fnloTWMV5W8YGbnos+F5rCyRikAtLn9hKKz4T5Um+NpBTCl8lX
 HjzTVgotH0+dQjWM8b/gzHVMUpPy7FjjFRkJYuhJYowem/6e41mAtNRAHvKCrn9Pbt2rAl+zS3p
 OQy5f9v5D4Wcu2Zrplbc/U19RNHMhOSu490D2t5kEwE+s3GIOpsYgONuF04+6hKu1EEK0CzWgbO
 GEFr4K3xPUf//lcKnaXg475QjJAKJgTIQXmJYKP818MxJgxPAHYknmd2AO5TKhm1E16WRFUrSB5
 XuovOVWw17Ul4qYFbIknvPd7EouZGTbBotZccvjma6bEyXizFEqyQ2HPJjpXBJkD+J/t41jWnSP
 fJIkCL+6dueh8RYi79nBm7MSmtvgmbTvPPPasOXabARGGxqCBV2GD54PKxSEGAvM0m4aucJFwW5
 x/f9vHqbs03yshcwBdw791tprRreUeAerYyywyQhmbCPIJ+oqhrEEzRl4BVdGn3eVifCH552mHh
 hRQjeLBoK+B/1leaXTr3N2KpmZVj4uodMmUh6VVC9QEL54sYue3nDc90k0fqal1yYLDOiZD3Nal
 mp63CAHQxG7OsOyR8StXkTZrCFRONb2pmKuYrf50oQtE8r3W4ylzd/UT4TQWgo7ul/kS6cxcJVR
 ANDQ/RAAEn3asPGVIG2kN8Vg3BcIuIr6uAzs31bMrWmBNkA8pso6MK+fVWL7+1lPJIoGihgf7m8
 aIiDat4m8+1yvnNPzbxrfA0d3zMbVhx14u7xALdrl4Q0WR0BJaVqF26Tyy+lvSXB1Mld4Z
X-Received: by 2002:a05:600c:4692:b0:4bb:a5e1:7257 with SMTP id
 5b1f17b1804b1-4bbeb8d0d50mr81993085e9.33.1796464157032; 
 Sat, 05 Dec 2026 01:49:17 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a2e7sm120215295e9.2.2026.12.05.01.49.16
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Sat, 05 Dec 2026 01:49:16 -0800 (PST)
Date: Sat, 05 Dec 2026 11:48:37 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 Marc-Andr=?UTF-8?B?w6k=?= Lureau <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-rust@nongnu.org
Subject: Re: [PATCH 1/6] util/qemu-timer: Make timerlist_run_timers() file
 local
User-Agent: meli/0.9.0
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <20261204131946.2175006-2-peter.maydell@linaro.org>
In-Reply-To: <20261204131946.2175006-2-peter.maydell@linaro.org>
Message-ID: <tpkgm3.2zs8naqcd4h04@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x335.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 15:19, Peter Maydell <peter.maydell@linaro.org> wrote:
>The timerlist_run_timers() function is called only from other
>functions in qemu-timer.c, so it doesn't need to be global.  Make it
>file-local instead.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> include/qemu/timer.h | 10 ----------
> util/qemu-timer.c    | 10 +++++++++-
> 2 files changed, 9 insertions(+), 11 deletions(-)
>
>diff --git a/include/qemu/timer.h b/include/qemu/timer.h
>index 9a62ac8cded..8e7c217306b 100644
>--- a/include/qemu/timer.h
>+++ b/include/qemu/timer.h
>@@ -317,16 +317,6 @@ bool timerlist_expired(QEMUTimerList *timer_list);
>  */
> int64_t timerlist_deadline_ns(QEMUTimerList *timer_list);
> 
>-/**
>- * timerlist_run_timers:
>- * @timer_list: the timer list to use
>- *
>- * Call all expired timers associated with the timer list.
>- *
>- * Returns: true if any timer expired
>- */
>-bool timerlist_run_timers(QEMUTimerList *timer_list);
>-
> /**
>  * timerlist_notify:
>  * @timer_list: the timer list to use
>diff --git a/util/qemu-timer.c b/util/qemu-timer.c
>index d93a020064f..f7920130854 100644
>--- a/util/qemu-timer.c
>+++ b/util/qemu-timer.c
>@@ -515,7 +515,15 @@ bool timer_expired(const QEMUTimer *timer_head, int64_t current_time)
>     return timer_expired_ns(timer_head, current_time * timer_head->scale);
> }
> 
>-bool timerlist_run_timers(QEMUTimerList *timer_list)
>+/**
>+ * timerlist_run_timers:
>+ * @timer_list: the timer list to use
>+ *
>+ * Call all expired timers associated with the timer list.
>+ *
>+ * Returns: true if any timer expired
>+ */
>+static bool timerlist_run_timers(QEMUTimerList *timer_list)
> {
>     QEMUTimer *ts;
>     int64_t current_time;
>-- 
>2.43.0
>

