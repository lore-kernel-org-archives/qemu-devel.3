Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0892606A334
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uD2zEGhD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYO5Y-000242-D8; Tue, 01 Dec 2026 08:40:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYO5W-00023n-PL
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:40:06 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYO5U-0008V4-Vs
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:40:06 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so9101642f8f.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796132401; x=1796737201; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=feDwFFPvHec0xRFU1RDfM2b9w8I+VUtYI3C4tROOX5U=;
 b=uD2zEGhDNQF+00B7vFjRThPAoCMWL6pM2QgiJBGlZxsH3jfaMMlvzPXQQO2v9sIr9T
 kgiL1bWd7GzEZ0MRXrU/nLTTVhCuZDAims7Z6H+IulJ22bhRaiH+nkwl/UBpvQ33lZpX
 aY0P4tw57qLCmgs6MeBasVSZIzt/8htLZ/EpVVuQnsC1dcTkDLcYoof1Aq9Pyc78ummJ
 xg4LVtaMU8/XqCv8VhozP5Usahg+yHSMoqvzl73CR3qdJ8AkBdBIVSvNOFCZrhUZTbCl
 pQk3Clx4ukb/9DCdodDKQAP2MW3qKYbeHsW+95+aZoGazmYnbCH46SmaWQVReaUbBVB9
 cn7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132401; x=1796737201;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=feDwFFPvHec0xRFU1RDfM2b9w8I+VUtYI3C4tROOX5U=;
 b=ke6uy7G0mi4nO5a+bw6hSdZxodxJ3XxniOgmyWpreu5m6alk+FGwreMRwWklP7tpfo
 WQZ6RWmcUfpnBvop3DANiKEkemKE/+xD6QyaLBdMhk4IuXt7J+enIX3sZjlT9X1Kn9Fv
 V1weU5QBYT6vrMBgnHZcs86v9mYNwfejXm1fDbLkixJhH1w1ZmQtMw087l8+2RMyr0Pb
 uZta3KB+ox4yqvSB3EoOXIfGwH+eeh0h+udLKQTiA8Yenqs+azCk4rLpidmwNVIgCYFE
 9IHLU016DN0wdCWHZnt++wUcfrmZFJbkRkMkTEkfWiO2iMRHJdCiBns2uCWlsi07FQIv
 jSDQ==
X-Gm-Message-State: APuU4Z/R3N+7nN2eqdBMbnuSXwNA408BtLfmaKGdtdBkIV420rYuoIjE
 a1tL/MSHH1RL4bcfCu06xjlTKRkqsuysELLs8prRahKrfvNyQeSRiOVOVgGz4Y79JwBB7qFB6KK
 vXycN
X-Gm-Gg: AZFdTZdNdIMEbzfL6mqF8G2tMjUDToy1yTbhIxnDvPHhD992aXSbSwhLN01yDkWnggF
 zPRYTqaT67ReykOTPc06tbgNr7xrn7T/JyBAYE/aEdPD6rMmD3gRzL7qrPFgJLQd9HPDlxDRzm7
 aaybr2fvb0j9/tcmnWPoAXQPhTyLYBLFBBiDNyrUN0bvdtxh4PIIMMRtnWJmm3hz2C/eAM9pztR
 RmLJaAin950OyaDOtmCp5R1c0l3Vo+wlcQnMR3A1CKICsU7ofuxcix0FMwpNBs0pt7TRKqqMMNz
 oFM/CNoThx+6loFZ3AfWwsvBDxcIVFJzD68n3hz3916uYrgpD0EF6etQUaNKf6DKhgSoABi+9fb
 jYNl5CjJuzfi6m1ONwbMeETQ3LbbCcEMoGzBlycvUK6TraUiyq+mMY6U68d08JaF7JsXpfcrWG/
 9rg9vcsl17tnCbAAQxYXiVWOU5VOgerz4OwEmKIOwslsYLhQae4Y1ym0c4i0r2UIVgqB1SnKBCp
 /xHgxjACop/LPH3EGgh2C9QivYgrBOeE+/Y8MkbXnrJpJi4M1q8KsPUNW9MNtu1PlJVCyklY/Ac
 jQDsPPQH7E9pH8oNb1v256um/c5tUVCinOQprKfXi7hcNKTHJnKMU7ZR6usnKKDOCwC4v/7SUwc
 VGJ317KEz2niBCCoLo05emurI6lt6yL8VAQ==
X-Received: by 2002:a05:6000:4812:b0:48d:b650:69aa with SMTP id
 ffacd0b85a97d-4abb55185e4mr70891195f8f.50.1796132401265; 
 Tue, 01 Dec 2026 05:40:01 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4abbd84e661sm66144094f8f.18.2026.12.01.05.40.00
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:40:00 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 0/2] target-arm queue
Date: Tue,  1 Dec 2026 13:39:57 +0000
Message-ID: <20261201133959.1091637-1-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42d.google.com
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi; here's a target-arm pull for this week's RC. Just one bug fix
(plus its test case), which fixes hangs due to WFE not being woken
up when used in a common load/store-exclusive lock pattern.

thanks
-- PMM

The following changes since commit fae886567b48c672977acde6b775dd7e2d2121c1:

  Merge tag 'hw-misc-20261130' of https://github.com/philmd/qemu into staging (2026-11-30 14:02:58 -0800)

are available in the Git repository at:

  https://gitlab.com/pm215/qemu.git tags/pull-target-arm-20261201-1

for you to fetch changes up to 7341f17fe3377b25984cd68909ba5e0a22fa88ec:

  tests/tcg/aarch64: test WFE after a failed store-exclusive (2026-12-01 13:38:09 +0000)

----------------------------------------------------------------
target-arm queue:
 * target/arm: set the event register on a failed store-exclusive

----------------------------------------------------------------
Frank Mehnert (2):
      target/arm: set the event register on a failed store-exclusive
      tests/tcg/aarch64: test WFE after a failed store-exclusive

 target/arm/tcg/translate-a64.c       |  11 +++-
 target/arm/tcg/translate.c           |  11 +++-
 tests/tcg/aarch64/system/wfxt.c      | 103 ++++++++++++++++++++++++++++++++++-
 tests/tcg/aarch64/system/meson.build |   2 +-
 4 files changed, 123 insertions(+), 4 deletions(-)

