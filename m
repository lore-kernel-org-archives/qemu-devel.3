Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A16E606A329
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=roPI0l/j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSJt-0003mY-7b; Tue, 15 Dec 2026 08:11:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJo-0003kg-KM
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:48 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJm-0002H9-LL
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 08:11:48 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso6974655e9.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 05:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340304; x=1797945104; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kXz0BmQ1/G+SEj2BSzASwRONThAKid6jtC84wdVQGjI=;
 b=roPI0l/jca6ck6LVRIyCAi17i/sS72k6mYqGN1N3tq5Stkf8yL9hD9ruMHbNaGSLfk
 TASCvuvR++DuM2zJwfA+TXtMXb//x1vjuoJLlPTaejQP6ecEtRuO3ALwiNMwcvr7zJfy
 KDpfSnQVv3IlhpZwOX9KyxYpu3OZC+wsvb+ZggiaSG4K94mkBXG9IT2VM6SjA4EfwZ+M
 mEoYqsNkvuq37neeuqRShW98kPY0yY5EB/qZDse294uuPqKuwLXl09vbwSt/GCyDhRBg
 FYDWoEHe2J0AHM/+oinNn0fk60pxIU31RpkGMwze8+hSTuF5M0YUaNmISbhmZ7Co9sbR
 NJ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340304; x=1797945104;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kXz0BmQ1/G+SEj2BSzASwRONThAKid6jtC84wdVQGjI=;
 b=v8xyNeBge7+J2H8tAtgFXcAexYpclVyd8aa1QnUwtD2WzahLxZJkZiFPb3gvyhxAgx
 u2DzZvisCgdit4HAtoIGvnOAQ14MJv0eJ5+aTHI3l7sasxW4QlYTwQ81c08QSTX1kvCX
 N7c0X6qDtGisVhbYHnNKR19jqSBxqPgWmTnzF0AthuaKcA6ybtwLcHq4kB56ZWd+/o3t
 A5pOX0buEqVOYDeFe16W1xM5jUfsB8qrcNKc4JEWM0LxZwmcVTrDAfsltys16HuqmS4Q
 OJdvIeUmFvGhixwceSeSO7lBGnW8WZ4kFOSNzUTk8ELShEFckRwVpP2Mp7pFgaXh3OqN
 6Fpw==
X-Gm-Message-State: AB4q+uEXR31qtoykTqrgAYkHorB0a6G/3QLLzfPDb9nojNHt0zdxzj1q
 zPFEqAWP4YOJKdbAiaM1pAFirCtHn31PDu9i76vXd8GZv0WTdsshdfDNSkQr4KdV5El6snK3DUz
 UzXUiUSs=
X-Gm-Gg: AZFdTZebN5Imt2J5U3cnv+Nwq+d2bDK4gAJFbPapuXl23GT/2NseieJ4nDOI7HlmlEO
 kVdMJh9uc8NhOi2Tp/nB71svVcNBeHmDiLXyLlv5xMA7ZpLk5kFy7FKdXJnqa466t1BMnZyHL0h
 u/AzM5DOSANF/hgB1/a8qLY2PHrLN4mPZI+zudTFlfFlHWbAQ8FigX4C/h8tgtYyBTRnHBnZdSx
 bTcWihH6Gp5PEPWVmacb3GR7hANd6rHWFss006qqDebOm+rngbSBPRbndncECVBdxbca+q7oJUM
 NIxQ05mwH1so+/vp4AoP/J5NiR083AciIGH8k84Nw9C0ImeKv2/XMnk20WjLiqIdvjAS+m2MZdw
 g7Easl403now9b7rDIgXug3L8TsNSM68EVDW2BjLP/ocNtAwiKLlBQua4xu6CAPBaleEb4/XLPw
 uuzRyLfTWXn64cVW44q7eWUuqAs0hI8IuvSd9xzHtMZuFNpmtJKqrmgCJIuN3l0QjdYXLrHdWMh
 vQVPWr3L1WCnjjZZ+FoaWEMCpmVndM11lMI8vkXV1MH+sG2NY8XyNXisI0uwR30wEEZ214l6V85
 41F3R1a5JZ5C5puND7Am9dYUPPd5lT6d9AXEWuyt6Nd9af4yVY47k6CmcntrocX2UumS8avYQbr
 xCfWmWOGOds51TVXJSAoN6bTDfrBCEiBnJ0nZUwOq2eKmgeEO9aK+PkWNPROKi+eGo+t/pQ1tqO
 HcpAunX3kxv/KFnwpyvaOfk1xBDnFK8gnfpCFxiABGuTzEh0w2ROQ=
X-Received: by 2002:a05:600c:4e16:b0:4bb:7347:d5df with SMTP id
 5b1f17b1804b1-4bd8c2de040mr33864665e9.13.1797340304358; 
 Tue, 15 Dec 2026 05:11:44 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:43 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 0/8] hw/char/pl011: Implement TX (async) FIFO to avoid
 blocking the main loop
Date: Tue, 15 Dec 2026 14:11:33 +0100
Message-ID: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x32d.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is picking up again Philippe Mathieu-Daudé's previous series at:
https://patchew.org/QEMU/20250310012825.79614-1-philmd@linaro.org/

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

Mohamed Mediouni (1):
  chardev: qemu_chr_write_buffer: return 0 on EAGAIN

Philippe Mathieu-Daudé (7):
  hw/char/pl011: Add transmit FIFO to PL011State
  hw/char/pl011: Introduce pl011_xmit()
  hw/char/pl011: Factor pl011_xmit_cb() out as GSource
  hw/char/pl011: Trace FIFO enablement
  hw/char/pl011: Consider TX FIFO overrun error
  hw/char/pl011: Drain TX FIFO when no backend connected
  hw/char/pl011: Implement TX FIFO

 chardev/char.c          |  18 +++++
 hw/char/pl011.c         | 162 +++++++++++++++++++++++++++++++++++++---
 hw/char/trace-events    |   8 ++
 include/hw/char/pl011.h |   3 +
 4 files changed, 181 insertions(+), 10 deletions(-)

-- 
2.54.0 (Apple Git-157)


