Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71DD606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QDcWcpyj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdfQ-0006fs-LR; Thu, 10 Dec 2026 07:54:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfB-0006dc-1w
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:54:26 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdf8-0006Mq-S5
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:54:20 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso4457470eec.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796907254; x=1797512054; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1/JvVwWUyYYFriBGXhddDwoOBQsceuBlLOvPrNQ1STo=;
 b=QDcWcpyj5+ImbHDYVf0yfHW4b/6Ybpr2d6mu/hKAKmp5ZavOJ+nXN3raShULQKLh3c
 DR41XqcPE8kUH8raWeDZNnwImTuSE6XLif8zroPi1vq995/wXNXP6yfc6KjgRW8ePg+R
 U7cpojoMBuSLTUeKguHQUPNM2cCOehSAweiLRDSAvFYnWItFQMsuBJIfu2qxF86hFDzR
 ICkC5rLMk7YV0L4tHhOOyhGaYz+cptzWgYnPd5OA/ZOBZLs3R2TBCL9pZ/+Yd+fRvNOl
 R/AZaAxTcMgYos6fDe9SJhrhP8xS4AiPcD/2NXh7xQB0ljLpQJ4l7SEB9GdiT0IkdhDI
 9wYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796907254; x=1797512054;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1/JvVwWUyYYFriBGXhddDwoOBQsceuBlLOvPrNQ1STo=;
 b=tMQrHzMa0OgMODU0Ciw+epVKOq4VTUQGeJrVIAHRYZL0C40zXlJKAALYCQGd6yeOum
 JWWmpVT5O7obRMaOLJTmPwSFG760SV/gWUfq132p4EKdRrYZun5ZXvd48X5Nm8T85gCD
 d9yK0S1LXa1hF6XAmcr6F4pyBlFMPgXkmulLGdFteCuXTzHNOdy8kTF1kcrlFl7nwxos
 Blwlias6/jqOr6bhFZ1t70VHNUxpLzfhGry+TTcT8c9dPgdiYL07C2KvH2GD9qdGvfZI
 wHamo1dd77diRDCHuiRROq59pUHaIpnIRE1kmzxP+vtWDaCofRIbCOw8bOgZprCLf5lZ
 pv5g==
X-Gm-Message-State: AB4q+uHVNSGPCfWyMGom6xtAsJpNVEIhp4+XThZI4aNl8pcFD4gIog3a
 zMcHW51CimLJwtATQaV+P6c1krmw+ZyHzr9Ys7SlpUtt2vSMwb2K1Y4gPvsdpIdH31Y=
X-Gm-Gg: AZFdTZe6ta1waJRZXH6M195uIt3lykAZ9fzp/s9iM46G8eWGin+Q9IRStnhdeRxn5mc
 qpuvzUqH7loQOjyxxmq3hSKJPN3OHJcD5LxGlr5GEVlskIJZs6ILyHhtdEa+ZeWDvLQNB0ZTWgY
 hJMCDVSZheIha2PjACEBFz1zskGBCL9bIJcS//xS2+dj1k7oY91T8xZa9nVWQAt+jCNI4hPLGqp
 iNZjaPdtroNutuLQZdiFfeFgQ7lCvbVF27A+HHTSUwcvyK7e2DgtYPU2Fh6D5V5kbfJEebp+7Hj
 YoF6kACCbEZjmfcJ82KYt1OuUwqBdbFpuDQ1VHLsWpPTPZDLA9hdWC4266GdQJcYdis+11x77wa
 GxyjJVLpMZO74PrZPPlOnQFg5+3EmZuGJoDiPKDpz9tpN/EFetDoOrIFxjDCWIxxRvKV7pHlHrF
 bvmC1asegSQVpdJ1DOPJQZHb6caPf90FnWZW/fUSIZZIjWE9Lk630FqIadD1ZFmmp03MPeg9IVU
 m1EfeTJnjryN8VuoFUY9DkLwFyh4U2g5uRvWmhsEBT77gzy0Z04XBJ7qvygTrdCo8IMSUfbocZu
 zWgS4oKkNevF0lGPZwZ9ZXhLDHzXz1sfc813Axmp6/eQenrbvc9Hl+6i+P09tbLs4cvB4Kipww4
 7KGsulV2DoPxmYW0M+In3V58SKgnXxHA9qNhc+IX4deFG0q9Ld7XRH1axaoLI6FeTASLytlkMTF
 lwr1XRO4Uz32IR1EZ92B/QfySt8bRGXqXD68HJPXMgQNG54hy0rAjZWEOD29uZkDOGh4yiZjZWs
 Js=
X-Received: by 2002:a05:7301:78a:b0:386:bc42:b5bd with SMTP id
 5a478bee46e88-389bc5998bbmr5663680eec.25.1796907254283; 
 Thu, 10 Dec 2026 04:54:14 -0800 (PST)
Received: from localhost.localdomain ([2405:201:c40a:d06d:1455:d45:64e8:2744])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23c2fsm20404220eec.7.2026.12.10.04.54.10
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:54:13 -0800 (PST)
From: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>,
 Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>,
 Jiri Novak <jnovak@fel.cvut.cz>,
 Jan Charvat <jancharvat.charvat@gmail.com>,
 Michal Lenc <michallenc7@gmail.com>, Ondrej Ille <ondrej.ille@gmail.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH v5 0/4] hw/net/can/ctucan: qtest that waits for the result,
 three RX fixes
Date: Thu, 10 Dec 2026 18:24:03 +0530
Message-ID: <20261210125407.8581-1-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dy1-x132a.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

this is v5 of the qtest for the ctucan_pci device. The priority 0 fix
of v4 is in master as d639f909a0, so it is no longer part of the
series. This series is meant for the time after the 11.2 release.

Pavel Pisa pointed out in his review of v3 2/2 that the test relies
on a frame that is sent inside the TX_COMMAND write. v4 only added
comments at those places. v5 waits for the result there. A wait reads
the state, and while the state is not there it moves the virtual
clock by 10 us and reads again, up to 100 ms for each frame. The test
waits for its TXT buffers first and for the receiving core second.
With the model as it is today, no wait takes a step.

I also added seven tests. Some of the new checks failed on master. I
compared the model with the hardware sources, and I think that the
model is wrong in three places of the receive path. I may have
misread the sources, so each fix is a patch of its own.

  1/4  INT_STAT[RXFI] is never set. Set it while the RX buffer is
       full.
  2/4  STATUS[RXNE] stays 1 after COMMAND[RRB]. Clear it.
  3/4  The qtest, 12 tests.
  4/4  A frame that is dropped on RX overrun is not counted in
       RX_FR_CTR and does not set INT_STAT[RXI]. Do both, and add
       the two checks to the test.

What each fix rests on:

  - 1/4 and 4/4: the RTL of CTU CAN FD at the tags v2.2 (cf6a3c19fd)
    and v2.7 (b76a8888ec) of
    https://github.com/Logic-Design-Services/CTU-CAN-FD. The commit
    messages give the files and lines.
  - 2/4: the datasheet v2.7.0 only. I did not read the RTL for RXNE.

I am least sure of 4/4. The datasheet does not describe that case, so
the patch rests on my reading of the RTL alone. It is last, so it can
be dropped without a change to the test patch.

Results on master 1774f2209b91, the same for x86_64 and i386:

  master + 3/4          10 of 12 pass. The two rx_fifo_full tests
                        fail: "after frame 512 of 512, RXFI is 0".
  master + 1/4 + 3/4    11 of 12 pass. rx_fifo_full_overrun fails:
                        RXNE reads 1 after RRB.
  master + 1/4 to 3/4   12 of 12 pass.
  the same + the test
  part of 4/4           rx_fifo_full_overrun fails: RXI reads 0
                        after the dropped frame.
  master + 1/4 to 4/4   12 of 12 pass.

The series applies without change on master 7223ad1c9b (11.2-rc4).
There 12 of 12 pass on x86_64 and i386 as well.

With the whole series I also ran:

  - the suites qtest-x86_64 (68 ok, 0 failed, 4 skipped) and
    qtest-i386 (69 ok, 0 failed, 3 skipped), and flexcan-test on arm
  - a big-endian host: an s390x container under user-mode emulation,
    x86_64-softmmu target only, 12 of 12
  - checkpatch: 0 errors, 0 warnings on the four patches

Not run: a big-endian machine that is not emulated, the q35 machine,
a real CTU CAN FD core. The test reads INT_STAT only and does not
check the interrupt line. It does not write BTR and BTR_FD, because
the model drops those writes.

One question. When the bus model takes time one day, will it run on
QEMU_CLOCK_VIRTUAL? The waits step that clock. As a check I ran both
versions of the test on a private experiment in which a frame takes
its bit time on the virtual clock: v4 passes 0 of 5 tests there, v5
passes 12 of 12. That experiment is no proposal for the bus.

The test code changed, so I did not carry Pavel's Tested-by and
Acked-by from v4 2/2.

Thank you for the review of the earlier versions.

Yashaswin

v5: Wait for the result at the places that Pavel Pisa marked. Seven
    new tests. Three fixes that the new tests led to. Drop the
    priority 0 fix, which is merged. Drop Pavel's tags from the test
    patch because the test changed.
v4: Comments in patch 2 about the time on the bus (Pavel Pisa). Add
    Tested-by and Acked-by from Pavel Pisa to both patches.
v3: Add the qtest as patch 2. No change to patch 1.
v2: Use the unset buffer index to recognize the first candidate and
    leave the priority types unchanged (Pavel Pisa).

v4: https://lore.kernel.org/qemu-devel/20261130143015.98626-1-puranikyashaswinsharma@gmail.com/
v3: https://lore.kernel.org/qemu-devel/20261130111155.17021-1-puranikyashaswinsharma@gmail.com/
v2: https://lists.gnu.org/archive/html/qemu-devel/2026-11/msg05510.html
v1: https://lists.gnu.org/archive/html/qemu-devel/2026-11/msg05509.html

Yashaswin Sharma Puranik (4):
  hw/net/can/ctucan: set RXFI while the RX buffer is full
  hw/net/can/ctucan: clear RXNE when the RX buffer is released
  tests/qtest: add a test for the CTU CAN FD PCI device
  hw/net/can/ctucan: count a frame dropped on RX overrun and set RXI

 MAINTAINERS               |   1 +
 hw/net/can/ctucan_core.c  |   9 +-
 tests/qtest/ctucan-test.c | 948 ++++++++++++++++++++++++++++++++++++++
 tests/qtest/meson.build   |   1 +
 4 files changed, 956 insertions(+), 3 deletions(-)
 create mode 100644 tests/qtest/ctucan-test.c


base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
-- 
2.56.1


