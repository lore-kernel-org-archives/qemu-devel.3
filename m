Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C37606A339
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ya3dyUQj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSK7-0003yF-5r; Tue, 15 Dec 2026 08:12:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJs-0003ne-Ce
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:52 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJq-0002I8-JR
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:52 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bc287e4799so7442305e9.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340309; x=1797945109; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=o62oaupqWrnbk7KpRG0UiOvqJe2N4rZm2xBc7bEbsIg=;
 b=ya3dyUQj16mWAXRWPhWM9e7/UDNYEmMfyHL7DbEs0WlDH53r3OHWJhSM2VME2LKmDh
 4hTEsv2bpVTOdrJikE4v5B1wf183cci4YqlzEdlng8pV6aD1HIbiNGHFNh24GY5Ly36c
 O4iDWisb2GpRXyG/W0+7TLxsTSQqFOMPQjErgarWO40Xi/1QuYmFp2CvM8NNpgnzkx9X
 wgTkOuLIWYr0cTG0E9esMChbBxo6mCuBfHRuhjM69dWPd+IN1Ev4WzwVR1BZSivcsA76
 w332MfxAlnueVbU2Dmve0yFYGLiasvMP2dy1CsoOVqGJFLQFbntpfUq0jLLGek3vRDGC
 A8ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340309; x=1797945109;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o62oaupqWrnbk7KpRG0UiOvqJe2N4rZm2xBc7bEbsIg=;
 b=Dx2SEyf7Zy6E0lDQccSF+evVeVNw5Y91+m+3mtUyIKzUE5BdyAeD9cm/IZ+qJZ9wXB
 /hM8KS99ISGFsAMYyH/EIth8Pv3PuWBw4KrjdZpIpnUXto7ylniUEYB/Ww4naN1hkNEH
 yZuObLHM4vECFjGmNDC9jCzEfRnhDqNyTrfTrPrw7O2SlpP9q+7+7FK/L+58e9LVLNul
 9NS5NzlkEY1M0ahjs+bQIvhim1PkQH37utpHisMsoJk9NMQKCy7uyPtRfITTDByvgE+v
 qFJ8eyoNZhk+eXrSOEnnoNlno7IfwEGpYngJth3W5wq2pvGOcu+QaF2gDnpZ7iBGpfLg
 kqUA==
X-Gm-Message-State: AB4q+uE0C+jqIrJDwt+ytA9LzCawYZ9aKkvHdgtHHpn/aV5/WILUVN69
 hZO2heRVK3pYO2CJklX9KgGpLA3A6q+FVcIWhCkr/DsK9gd9qegcq780AnGs3j5z6rbd5/xAqrl
 2tHTCeRQ=
X-Gm-Gg: AZFdTZe69YmKgAqk93viLX5eWvcMiFu96PlfYGL1VM6z+nN7EaVQrNzVqqdtodJe26S
 Bx5fVNprCiE1jJI+RfsuCS9o90hbxlRVlbiLEKG1DUGY4ltLRWAjcLFH0VWK9tKoXsghrMXLwTo
 OkrFFHZ/JiJ9wS1t2SU2Y5mRirYVV1iBgY7EI5VhtfSFus1yNEGCZj4yGvCJre9jCEAfTc5vVdA
 Co5N+T0uvzqybk9gA4vtZlssrCz2g/4A6femWNG1YK7j8kcZxsqn6FWmqKfex6Rd8cAFsooONZ6
 zDQss2jdEvOGT2yMPt2zLjFExO83jpLwDFfawMOyIOHgVJzQ6iOWz+zZjzFyKZpxVnawFf5IY5b
 gZUJBL5E2F9vEQ1n2XfuINla4YstTXClMWpiu/HjztHNIzSJou42mD7j50j5DoRKbuhK0zk/Sc7
 wyJmn7ePoO4zgO/g9AFaB3gO20rlQA+WSGquJxXobFqw/OacM+Vj5VrWYeCuE/RkF1xhxJ1b3gN
 LW9iDOGirxGlCtgnS3WAm4ZqpjNUr/CYKEao+vbZceCGD0QsPy5897i/0vgzJb54tfxyxlMcocB
 3hXc9+BJbEmPLMb6rBahUr/EJU11dYwah3JFN5qR4jC03LMZvA1c6I5pdGW0PrvRAQsK+tZ6/B3
 Quje35UXJgPcKK/bXWnXdyiwwjyg0b/FAC1upXINp+nu56ZmUyJsfnb2OCBgOd0Yx43NlyDx2Wj
 5J0RvBp64zovrvR9B57U1miWS8HSt/NlTpsGg4pkNjxdwH9fk8TGuRuc5GoS2HAol7VteKz8kt
X-Received: by 2002:a05:600c:8012:b0:4bc:2e89:8cfb with SMTP id
 5b1f17b1804b1-4bc36817ef5mr179566355e9.2.1797340308943; 
 Tue, 15 Dec 2026 05:11:48 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.48
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:48 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH 5/8] hw/char/pl011: Trace FIFO enablement
Date: Tue, 15 Dec 2026 14:11:38 +0100
Message-ID: <20261215131141.45430-6-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x334.google.com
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

From: Philippe Mathieu-Daudé <philmd@linaro.org>

Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/char/pl011.c      | 3 ++-
 hw/char/trace-events | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index 2bc7d1fb06..7afca32f60 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -500,8 +500,9 @@ static void pl011_write(void *opaque, hwaddr offset,
         pl011_trace_baudrate_change(s);
         break;
     case 11: /* UARTLCR_H */
-        /* Reset the FIFO state on FIFO enable or disable */
         if ((s->lcr ^ value) & LCR_FEN) {
+            /* Reset the FIFO state on FIFO enable or disable */
+            trace_pl011_fifo_enable(value & LCR_FEN);
             pl011_reset_rx_fifo(s);
             pl011_reset_tx_fifo(s);
         }
diff --git a/hw/char/trace-events b/hw/char/trace-events
index 449834eb59..e17622e69d 100644
--- a/hw/char/trace-events
+++ b/hw/char/trace-events
@@ -64,6 +64,7 @@ pl011_read(uint64_t addr, uint32_t value, const char *regname) "addr 0x%03" PRIx
 pl011_read_fifo(unsigned rx_fifo_used, unsigned rx_fifo_depth) "RX FIFO read, used %u/%u"
 pl011_write(uint64_t addr, uint32_t value, const char *regname) "addr 0x%03" PRIx64 " value 0x%08x reg %s"
 pl011_can_receive(uint32_t lcr, unsigned rx_fifo_used, unsigned rx_fifo_depth, unsigned rx_fifo_available) "LCR 0x%02x, RX FIFO used %u/%u, can_receive %u chars"
+pl011_fifo_enable(bool enable) "enable:%u"
 pl011_fifo_rx_put(uint32_t c, unsigned read_count, unsigned rx_fifo_depth) "RX FIFO push char [0x%02x] %d/%u depth used"
 pl011_fifo_rx_full(void) "RX FIFO now full, RXFF set"
 pl011_fifo_tx_put(uint8_t byte) "TX FIFO push char [0x%02x]"
-- 
2.54.0 (Apple Git-157)


