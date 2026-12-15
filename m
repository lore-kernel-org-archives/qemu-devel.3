Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64912606A326
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=foISxA6I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTLf-00044A-Re; Tue, 15 Dec 2026 09:17:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLZ-00042R-Uh
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:42 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLX-0005Bs-HB
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:17:41 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so7555615e9.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344257; x=1797949057; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DwfsXO5OK+1nWcYgePK5wgf/OI88VvfVIYKiGTYBPsI=;
 b=foISxA6IikvOHBHCD3PaefabKEr5qRz1v1n8RU5uAgo7gWijeTmk0i8x6E7cs1DjxN
 TBKQL65qBCsENwd5p/MUzSzHH+WUE2K/7WGEhvpls6qPjHFa1haccG0ylbMS8JVr096z
 himEbdfdcqaIE95qAKieX47GmYP2fz5Y0rNqt1MGtcgsSHELgCuVm1JacuRheLPSWwNT
 uHWl1JFwUgz8pG3+RIOzfQpvDvcHt/Fl31Y42O3cksTznHi1eXbUWuQa+KAWw9SsUYB9
 ndus+rHUxZy0Ikycj7r7g/kzyZ02GOTDwlU/4gSfXxqx3Cq18rkLw+27Wfrg4mU9G0Eq
 6hoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344257; x=1797949057;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DwfsXO5OK+1nWcYgePK5wgf/OI88VvfVIYKiGTYBPsI=;
 b=1Gej9kDxwFJ/3312dh/nXYpHx7HFhYXERiQy9DC1QLR8Qofg5J5FYHXO6OyyDXETkb
 QCHjy8p7KhsvPNqfAeVwP+3HBPpJyxelfxEPIcAFvWwBTsajxEsA/RJQtCs/esgJEFJP
 XF96+8VcIhm8qZxYNzvYRBUQaWJt7necOCdUNv3jOHxWmNqBQt4vfw1BSWds/LDYDsz2
 OYRB43NlFH7xOcy4duuBBtNNNPaF3XqxhmbIPNDy5KII8Z3Jm47rXVWbhrGgfUzmXBm7
 IMNqbfWDzZu0uZyUs0NaUiF6xEQJxUjsDuflYZ9N03TH1fBOuLc3xP4JHsKrZP9i2JFT
 hzBA==
X-Gm-Message-State: AB4q+uERNOc0l8Lx8kFahmKjYPY/shDZ8rbZB5Ymcw/NDfDEGdgj6rKR
 6FoP0xMGKb9FM1Ext9dJBvgkW15zcuE6qsxMDY5BYmvM5JhCsihppAHIzXPEuCZqKTfPuALVYJK
 RL20WacA=
X-Gm-Gg: AZFdTZeOYLY8ULI3fdOUgG54UgK19JIMhT4RBXCM1JZHCewzVIW/RrbfnjtXg11K8JX
 J+uojpQKGHJWKZQ6kbIWX2w7AtuUyH8XfMjmFV4D+iQ0AMm/JK5SZSM0X3AJMguF/7JppB8W7Hz
 AFaIXUEEYqcHHPms8/kDC7TWiIqM8FYzYSrkeYKySGpowzRYU4WAH/LaWulk0djAJFeY7vmEeZP
 yrjJOmu/vrZM6UjrU2EF6mrYSyhsnE4hWufcUsFnH9wvkf0mUp0Hnqs4M02LsHqgKK+H2rVNJf8
 2fMuXnEjMgQEM5Zcb7z2ffotRF2r007lCrymRw02t7D2jZk5kXs7L/DaS0fO5ddRi8sPISGJXBK
 RIA6Y9EFoa8Qh9QBvjLuDjKJKDBIkusCnZl73bCMnKS1Wo+vH5SidCPcvZRaEC83FIPinXs5Hvj
 frUVIF7RSGRQuHo3812y5h4QvEO/+ApS9nLCbxpDKBNuGsDWYtqcWZZhUFmPLamllRgHgvd8vpR
 b384uDwtb7YLHZ2QFW/rQ7FOiO2g8ozLOoIwklfmOaKUbmQnkn2pp85ZRCXSbHFx3ouWL13NtCW
 Rx8LL86KSlgD2qsbV4ndGHmkDmHkQL1da+361RKUdTcA7F7YfjQDm0Ce3BHZ3QPAuy6V8Kvbebf
 3tSfzAdgo4+rwCVs0dKKkOCW7D09+zuLwn/MBQZWttIY+bedAwVZ1xwjLYbHLySFAlxjF+hGHXh
 BpPjYqSM+e4DJwMhUrrW5bRSnl6AfiFNR5z8Nd6AyjfJKFvV7zodg=
X-Received: by 2002:a05:600c:3b04:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bc3689ec10mr172751485e9.20.1797344257189; 
 Tue, 15 Dec 2026 06:17:37 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.36
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:36 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 00/10] hw/char/pl011: Implement TX (async) FIFO to avoid
 blocking the main loop
Date: Tue, 15 Dec 2026 15:17:24 +0100
Message-ID: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x335.google.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is picking up again Philippe Mathieu-Daudé's previous series at:
https://patchew.org/QEMU/20250310012825.79614-1-philmd@linaro.org/

v2:
- update the test too
- for char-hub:

accept res == 0 in qemu_chr_write_buffer for retries
and change the char-hub handling for retries to not
depend on EAGAIN

with some changes:
- adding a patch to return 0 on EGAIN for qemu_chr_write_buffer
- changing the TX FIFO implementation to create a watch callback
dynamically when it doesn't succeed the first time

--
original cover letter:

Hi,

This series add support for (async) FIFO on the transmit path
of the PL011 UART.

Since v6:
- Incorporated Peter's fixes in corresponding patches

Since v5:
- Rebased (few patches already merged)
- Do not forbid disabled UART/receiver (Peter)
- Use fifo8_peek API for wrapped buffer (Mark)

Since v4:
- Rebased (loopback)
- Addressed Richard & Juan migration comments
- Split in smaller patches

Since v3:
- Document migration bits (Alex, Richard)
- Just check FIFO is not empty in pl011_xmit_fifo_state_needed (rth)
- In pl011_xmit check TX enabled first, and ignore < 8-bit TX (rth)

Since v2:
- Added R-b tags
- Addressed Richard comments on migration

Since v1:
- Restrict pl011_ops[] impl access_size,
- Do not check transmitter is enabled (Peter),
- Addressed Alex's review comments,
- Simplified migration trying to care about backward compat,
  but still unsure...

Mohamed Mediouni (3):
  chardev: char-hub: also consider r == 0 as an error
  chardev: qemu_chr_write_buffer: return 0 on EAGAIN
  hw/serial: char: clean up qemu_chr_fe_write test

Philippe Mathieu-Daudé (7):
  hw/char/pl011: Add transmit FIFO to PL011State
  hw/char/pl011: Introduce pl011_xmit()
  hw/char/pl011: Factor pl011_xmit_cb() out as GSource
  hw/char/pl011: Trace FIFO enablement
  hw/char/pl011: Consider TX FIFO overrun error
  hw/char/pl011: Drain TX FIFO when no backend connected
  hw/char/pl011: Implement TX FIFO

 chardev/char-hub.c      |   4 +-
 chardev/char.c          |  20 ++++-
 hw/char/pl011.c         | 162 +++++++++++++++++++++++++++++++++++++---
 hw/char/serial.c        |   4 +-
 hw/char/trace-events    |   8 ++
 include/hw/char/pl011.h |   3 +
 tests/unit/test-char.c  |  11 ++-
 7 files changed, 190 insertions(+), 22 deletions(-)

-- 
2.54.0 (Apple Git-157)


