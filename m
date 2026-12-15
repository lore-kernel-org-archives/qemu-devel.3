Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59869606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I7CU7xaw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXsW-0008Jl-T2; Tue, 15 Dec 2026 14:08:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrS-0007lL-QA
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:55 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrK-0003n0-TN
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:50 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso646523f8f.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361597; x=1797966397; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xk1cqP80YobRKZs73mVymO4f3HPY9V2W9d1ytBFJivA=;
 b=I7CU7xawn9u5jShtgQMVxrI4dmN8jVJf6hume/IIltrE7E9Yj7z/oAonPZd5HSxNX0
 dl9ZPmhsQp3YKzD75TttDkD8IqnywBIhRVwqKPJ6dtocKWtANrMg6a4UNQP/NBBqz8ZX
 X+MS6850SceS7LJ3+MISv37CAXdCLnHaP/e7lE1m3kuHwHySeywGKB7LVQcMW3nFWKaL
 EL+705wzKpM6gvgAfnIwY2aTvYMT7q3cBszWqFRFm5/f0Hnfd7fGR2FwnWF6jZfyO/hN
 2Fl/I+11npA1i/r9sPpmVDIzkF+uT7v3FruBNLZMkKqxQiycSEQF7hjKsiCHTCPOZY5w
 QB6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361597; x=1797966397;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xk1cqP80YobRKZs73mVymO4f3HPY9V2W9d1ytBFJivA=;
 b=gcNin4szzYOnXX+xtSYeermfRj3Rb9Z/3018bRNR5mE/CmnQwCkmnDRGNrDxgd92gr
 EOWBsyi1YXeVLbuWmWRQUDeRvtQ1VzorfQSQT3C424nLej3ZxHOzvYnvjvuII2LcelA+
 rFLkr41Pj7jgHWjgeiHsBBJnhk530pgyoGa6x9S5NMrQvENP+JvaS8hgceXNlMlx/ulQ
 X2BLqbiKWvqxQAXrgvxHdWto8HJO+lBY1FF6hBPHK8fGdXYiVsnqlLcTQ9zx6QwEDNjV
 uzEEeh3KySG2yFlXYEZmnE+uJFiaf+qG8166DvF5C0sSdsMv92jHmYEfGDQ+PPqms27/
 Iprw==
X-Gm-Message-State: AB4q+uGB44Gy9gp8rlDn2aASIQQOyEH6zuPAPM22wuwtHdq2r0OHJFYs
 Y1g1EkBquCwEzdfSX2IlwrwUbxJkK53EDQzhVcXcsBrIeWyP89lnBiQD/md/i4TFwEJfbs6m7b1
 3vckn/z4=
X-Gm-Gg: AZFdTZfAlJ4aa/QKlHNYccZDv+m/1XkSj0QrCMP7AwsaCLdXrounz7iC8xzF99xmG02
 rmGwBpMcCGOKq06Q97/KWs+7h0gyPzfZQWYH+ritFE7wMRA2FH0tGJa16yOpPomhMYfflVQbP5W
 8Df83TZH+yqvISSH0uwW1NRfFXhtDUN1ygdYNVWOLuRa9FGGZlazkLxRy6G0AMuGYnBtMjWgJMy
 3in81h0x4DOmXny9PIK+6028qiIhcvS+S3SZZEl0hq/f1TYDcASTVBM2bxO2FI0NqhAie85gmqc
 4PujeZihQDApOW2tz2u7D7yPaEaBE6QCnyqUqjhlmSdaKhBS8UpSVPZiXBdVVpauomiSpvhGMSy
 +43I9a1FjKAiETmteEgvuH1IGzqj8xQ1FfTNxxwaM9PITbgraFh5v47Fiml+hvR/FZSeUF4JU94
 PMdtCxAMqUXQDLRe7Vx8wjEbnF8z/bWfUpvmE54dPhSFr2cyJ2qPW3L3jSdzyrjWyn747O5m9r3
 ySJvIVcq/ledtUBSOd7BbCESg1z42/agby7loEG0pyM4faSM8ZxINK5NnMkXXbIAADiFZm2/P81
 ANcHwZ82ctN26sg6LGKZA4YWq9UNZ9AY4eWjY1wppU4W4kcJEVoIqVuIedLisuoKpG/dPsWOkyn
 NvX9TPyZy/M/29CStqQu9udlY4Ob5EIkUjl/cvhJjtEc8GPFA9Gg18Tg=
X-Received: by 2002:a05:600c:4f0b:b0:4bc:67b9:d1f2 with SMTP id
 5b1f17b1804b1-4bd92cb3458mr4453295e9.1.1797361597412; 
 Tue, 15 Dec 2026 11:06:37 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:36 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 06/15] hw/net/pcnet: Use timer_new_ns_guarded()
Date: Tue, 15 Dec 2026 19:06:18 +0000
Message-ID: <20261215190627.3850482-7-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x429.google.com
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


