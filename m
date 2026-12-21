Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F050606A335
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kExhEhYb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfWGz-0000zU-Cb; Mon, 21 Dec 2026 00:49:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xfWGw-0000z5-LT
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 00:49:22 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jeuk20.kim@gmail.com>)
 id 1xfWGu-0000vK-Ky
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 00:49:22 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-387486ad5abso6904834eec.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 21:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797832159; x=1798436959; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=St5Dhlx6MdCNAdCIVyoV8z2PwX/wX//Ws5OK5jJzEwg=;
 b=kExhEhYbQZ4Ie8uW7TPyBrV1D4u8grhk/Eu2x0wyZfmQYDYBc5WFioN+lPmoHqy5Rc
 jPFLThYMIJZN1q4RV4t529zepUqTnXf3kmN8bW0yTVRqEB9w8M0xppDCA6fZQfSt44Z2
 7sy/a1MytaqICd2KhotyVyVZuQMxC38EJPz3Zu8xuh9LML1MmQhRYmyE4mujX8mz44ov
 3gAgKy3qqB1fqR+e3sMFA7yxkqFCiAgpx5/e8Sd2Z43Wy6gIl7C+jPSKztgXqknzEDDg
 eN841pZtWVSMCe1f9hwDzy6PB7G7AOgT+nvGdyVPaIzvmU2f9Aby+KibMgd0dcGa8ayP
 z72g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797832159; x=1798436959;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=St5Dhlx6MdCNAdCIVyoV8z2PwX/wX//Ws5OK5jJzEwg=;
 b=Oa1tGir8C+9sH9bTDWFzRxhMWhn8E9tO5rnxOMeePtxsOROlPehU0qHg+VaCSeKiml
 7zjRtom6VxQ07rnidB/yS7GV5rfu1c5n6tRDSDHxoQzMb6VKrbcgmvUdzbVbx83ZU6KW
 Rb/qKVq914q2Yg72bIR/mjt3APk2qEGJnsLKMAzXBkvB1B3ikXhKxaKwJkt2dlGuRgvP
 T0A1Wivvg4WrgYrLdwKP/M16TqjxcGJSKJjQxiJjTLZF9A7sVz9Qp6W4vOn6BgfbvhuV
 h2lkJ9bzOjVxj2SlpkZ1OqObzz1IssZLrwXCwK/k5LI3pZV71TCJfO5i9amSxV8iVIXO
 cYZQ==
X-Gm-Message-State: AB4q+uFqjmv18QMUrNxexMp7OR54Q1mifmb4ta/utj+qJ5WtWCgcD7gu
 k4p2hPOfFJ2ifvk/26EcfcX35/xELH6sBNasuzibnG/BRtrDJgI61fkvSCgurA==
X-Gm-Gg: AZFdTZd3UWo7UkjazeXyTk2PiMJN5xgb/Qb14xJsTthm5K4o654q5B1iSWRn0htENhT
 YZtN3wE/HLW5IK8crcl3nB/vdMd15srShA7UJ76J/y4QRvgbIhzp5bonuR6rd40PZ3H58enPJBK
 kJohZbRYLMuOJqn3XHj86J7Y1iUzpGqdjnYcPXCRisdHUwl2W5qII01sVBzEfDKrXC+rco9qa7M
 WYwYu6PYGI+PIG+UcSNXTs6Ox13N4kNaRlQRqZc2l+XIxX4e/bIFXkrgi2Ep/byjsj4zQGk2Br3
 +F99l9HGZNx2w807u/gL5M1rt7GZ9hMzoM5ReWb3oElRwamcCMkBqUwUSsxDkNl74HGz3HcDHXk
 5GP7antO4P/baFbzGXmHP4UL4J8sQPHh25MSLcrFILDRBTXRL9UWK6mfKsvwO7uoUVDSCEw5q5T
 e+n3foImx3jc9exvf67+k3PhueI4kwRajS9jdxaDVURbz7yG5R3ZCJLpI2ubP95ORb053pyk3s4
 T/Iz6oyOswbfzE9M41VL655W+RkQO+6NJsH+K5wMXTWYnAy4wTHjLtfW4n998Hm+FXLxIYYNg3N
 oss+i9hh1OFoGziAoaCfld/sjVdv+YfuhpvTY3fGcBBs66C0SNObLgy9Qb9s4CH4b97ZqzpDMQR
 8Rogk21FKpnI=
X-Received: by 2002:a05:7300:214b:b0:389:a95f:28ed with SMTP id
 5a478bee46e88-38a9a38e5ddmr8929907eec.11.1797832158641; 
 Sun, 20 Dec 2026 21:49:18 -0800 (PST)
Received: from jeuk-MS-7D42.. ([211.226.54.223])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a363e7csm21192017eec.17.2026.12.20.21.49.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 21:49:18 -0800 (PST)
From: Jeuk Kim <jeuk20.kim@gmail.com>
To: qemu-devel@nongnu.org,
	richard.henderson@linaro.org
Cc: qemu-block@nongnu.org, pierrick.bouvier@oss.qualcomm.com, kwolf@redhat.com,
 hreitz@redhat.com, pbonzini@redhat.com, asrinivasan@oss.tenstorrent.com,
 jeuk20.kim@samsung.com, j-young.choi@samsung.com
Subject: [PULL 0/2] ufs queue
Date: Mon, 21 Dec 2026 14:49:10 +0900
Message-ID: <cover.1797832033.git.jeuk20.kim@samsung.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=jeuk20.kim@gmail.com; helo=mail-dy1-x1329.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jeuk Kim <jeuk20.kim@samsung.com>

The following changes since commit e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49:

  Merge tag 'mkulke-pull-20261218' of https://github.com/mkulke/qemu into staging (2026-12-20 13:22:04 +1100)

are available in the Git repository at:

  https://gitlab.com/jeuk20.kim/qemu.git tags/pull-ufs-20261221

for you to fetch changes up to 370059d1bcc8209bc4f705d0edd40017708249fc:

  hw/ufs: Add minimal model for M-PHY TX/RX FSM states (2026-12-21 14:45:21 +0900)

----------------------------------------------------------------
UFS lane configuration and M-PHY state emulation

- Make the number of TX/RX lanes advertised to the guest configurable
- Model M-PHY TX/RX FSM states for link startup and hibernation

----------------------------------------------------------------
Anirudh Srinivasan (2):
      hw/ufs: Make num rx/tx lanes reported to the guest configurable
      hw/ufs: Add minimal model for M-PHY TX/RX FSM states

 docs/system/devices/ufs.rst | 11 ++++++++---
 hw/ufs/ufs-pci.c            |  1 +
 hw/ufs/ufs-sysbus.c         |  1 +
 hw/ufs/ufs.c                | 28 +++++++++++++++++++++++-----
 hw/ufs/ufs.h                |  2 ++
 include/block/ufs.h         | 10 ++++++++++
 6 files changed, 45 insertions(+), 8 deletions(-)

