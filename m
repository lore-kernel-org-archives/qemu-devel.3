Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAA8606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 21:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCjsr3WR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZao7-00020D-FD; Fri, 04 Dec 2026 16:27:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nicksampanis@gmail.com>)
 id 1xZans-0001yW-MR
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 16:26:59 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nicksampanis@gmail.com>)
 id 1xZanq-0006LB-Jj
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 16:26:51 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so1109365f8f.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 13:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796419607; x=1797024407; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=y/903YtoJa7qCCX4gaFmdODlT1Lf0Me8Mbh52vAo+0c=;
 b=XCjsr3WRMprOtJ3WRj6mPYkQzH7pXQBA9p8DK7PqOxPSCjEN4GMrRN6XC+iLFAxpU/
 nk/XWjPmnFU4P+eEJ8qdaQhCPRBBCGpq+z8MlPpfpWJS5RFNd1J58VKkkjXwwuSWJnNx
 TXYfxX2sng/ga+QQSJ6f6MfX2N9eL1PzCR4ZQ38EPwxYDl4Mybh3V50Tc/qOPWc1HHPx
 3TSUoTMNPC/rejGnvQUO2HcabxkkY5O8WvlQFML1XE59KTRueKbDOnOMGyfg2cbdv8TL
 GkL+BYKwQgPMagH8y1ArujfYxfaRj3UsyG9hVlqxaOZbDN9D48Ze0wobTRzl1VNS51w1
 xa4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796419607; x=1797024407;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y/903YtoJa7qCCX4gaFmdODlT1Lf0Me8Mbh52vAo+0c=;
 b=wSKfZqnv0JRgdXhxV9tnNGKdwoQKaKYjEbfCSymsJl2+dg3e/IbytePUcNvZ90DshZ
 mPqPQ0fCbBjJVwldDdFkJiCSCnK0VB3Qsb6pTEmC2vV2i/1501iDlOapc45P7SzbqcUh
 ++VsjQfuikTHVhLGYozJ4it9ZwlJ/TS1ybknhYrPRVIwvduJZo0Csc5uPdPfyORuXLWR
 Vv3Re0D4armZ9EUY0CLm7SDk8drUffVgCUh16av64IOoWI2cOCNFrokI11o2aqujznhD
 V+OUFd60WZXdmqu9yxY2NoSlmBsk1bbRBwDjZ5ryspmppQSWUriZVHPIL6MB/xWc197i
 kdVA==
X-Gm-Message-State: AB4q+uH65t2pBslzu+VZpOHw1ywYzNKfYTPf7cpX9vlv2HYjC4QTepCw
 RhNQEgCuY67lGhu7fXueIvxJfsa0CEI5/SYbu7ZSWgmZiu/8QxRR/1XV+QOvgkESOQk=
X-Gm-Gg: AZFdTZduM3C+xveELYsFlpFkFyW7UXTCF1+1blUgeUc3fbPEWdWTzt61UnFa86zwJ07
 dHUUUqLh5x8JyIOsdY2pwuHENGAh2dCciHx3qTtyBeSzQrOjxD/EzFGT58FXEY6IOOVNMUbldCl
 5nLZDtBT09vwL/1QD6x+jnuMU6o8DBiCEhA2+lXwnh59y6N/PP9xHLe/JRvQoUHCyC+aB1QDYSy
 seliGY8JIm9o0h1aAhgbJ4wwzIFlZBlf+xGx5d72ox7EVxErH+9I5sMb72DmW5ZtCixTrGxSU/E
 eCa10a1CAd8ka0dkrslzcEsW0rkw8b8jrDg3i7IaK0nMg07ZX/on/c7SInGiECezx1CfHG8S0Re
 UD6aQtvXc+Yyhy8THpWnxbeieOYVLy6JWUNCqLZx3B51HC0it0NIYlRw/byQkNtf5j7l0gkgkSC
 Bgv+6s4PLpBV4XeZ2ApLhnut2X8VcUB2SvoScKYjYla7xIc3b/GiItPmDunpSp1GYfmF9Z2zrp3
 uQa2X3+ErharxrGlv9ySuMRCs+BUsiGhCWMGKyxng/dK/Dtj/26DOZ0Xcy1q6Jsi7YoWcI4Fu2q
 z+IRL6uJoB8nzdU+Y11EdStMMIB1xfnjcdTylktsTUkOJYaZsDC3T65dmEK0b+8dX7hpAoCM/k6
 9GscM
X-Received: by 2002:a05:6000:2c0a:b0:4aa:2afc:e63c with SMTP id
 ffacd0b85a97d-4d1ebab68e4mr6616468f8f.38.1796419607419; 
 Fri, 04 Dec 2026 13:26:47 -0800 (PST)
Received: from DESKTOP-ECOGLG7 (ppp079166142084.access.hol.gr. [79.166.142.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ab8sm7469726f8f.20.2026.12.04.13.26.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 13:26:46 -0800 (PST)
From: Nick Sampanis <nicksampanis@gmail.com>
X-Google-Original-From: Nick Sampanis <Nicksampanis@gmail.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Nick Sampanis <Nicksampanis@gmail.com>
Subject: [PATCH 0/3] target/i386: seg_helper fixes for segment, TSS,
 and EXT behavior
Date: Fri,  4 Dec 2026 23:26:37 +0200
Message-ID: <20261204212641.2770-1-Nicksampanis@gmail.com>
X-Mailer: git-send-email 2.51.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=nicksampanis@gmail.com; helo=mail-wr1-x42e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series makes three fixes in target/i386/tcg/seg_helper.c where
TCG segment, TSS, and exception error-code behavior diverges from
real hardware. They came up while running hypervisors under TCG when
guest-visible state did not match what hardware produces.

- Patch 1: sets the accessed bit on CS/SS segment loads and
  task-switch segment loads.
- Patch 2: keeps the busy bit set in the hidden TR cache, relaxes TR
  type checks so state from older QEMU versions with type 9 is still
  accepted, and updates check_io().
- Patch 3: sets the EXT error-code bit during event delivery with
  Intel and AMD vendor differences handled.

The changes are logically independent, though patch 3 applies on top
of patches 1 and 2.

Nick Sampanis (3):
  target/i386/tcg: Set accessed bit on CS, SS and TSS segment loads
  target/i386/tcg: Keep busy TSS type in TR hidden state
  target/i386/tcg: Set EXT bit in error codes during event delivery

 target/i386/tcg/seg_helper.c        | 214 +++++++++++++++++-----------
 target/i386/tcg/system/seg_helper.c |   2 +-
 2 files changed, 131 insertions(+), 85 deletions(-)

-- 
2.51.0.windows.2


