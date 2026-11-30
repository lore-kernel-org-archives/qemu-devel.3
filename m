Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46636606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBOg8Pwn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzIo-0007Va-F7; Mon, 30 Nov 2026 06:12:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xXzIn-0007Un-1O
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:12:09 -0500
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xXzIl-0000kv-3P
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:12:08 -0500
Received: by mail-dl1-x1231.google.com with SMTP id
 a92af1059eb24-1b5b910c838so17974c88.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796037125; x=1796641925; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0CzbuaSNzrOPNNkRb+A+7LLQdh3sprI6Hku7iRBnUmI=;
 b=rBOg8PwnkiocW9uReuwji50uYTZcA9iZ+xzrSgv1DFuzpCvFXTAZOHuza+udqBKeIy
 XwFSS+g33s+xYFnO3udFlXlX7HC0G1fjQCwgKPqqv1tgsyd+MvCEvEjVrXAGJDPLM8+6
 0YuFPF3pgjRcwJS0jyFaw/SoYP5UYxtJ+jK3RoQeWziQyDMhctvOwCBT5MOkpH7Ic/9L
 aB+RIlEnBXqdI+uF1NME1RLSH4iHS3NkY0K2XCBbGKK+ZDKpmpDo3EjsYjN0uSzBmGeo
 ADOadvwyYqiZ+K8bKWzMBUYv4uC6tzX8drdlMMDuvhouU6NOlS7hTASXETvbRJE1TRQk
 T8Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037125; x=1796641925;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0CzbuaSNzrOPNNkRb+A+7LLQdh3sprI6Hku7iRBnUmI=;
 b=BlvHnuIWkzPC1raVJ12XyxCbni6zn6dOK/uW1SU/2RXuOGgLck8OnqMWK0AbKsrS5K
 SOIUXJaQ/IBJRIbU3q9IiF72lz5Wei6mTWuL6LZk+UQwKGcuovujljRqpXMuQVUgANZw
 I72DMBHJjYua7MScbqHyGdOgaG9gyvnGDQcXKJw5sR1IWp2TuDpJxQI3rWh9SRi1Jt73
 +lvtxKzztb2EENzHmsaSXXDP90aVDMLmKfQDr1ZaRLoxKF+VNAMOoXcGmUIqMBvjnxVa
 6fmRAt/FMS6xkLF9HBMvUaeRDhj6aNACbr5fuw8+0CedinjXYfkclLPWEXLjaACHlcPX
 ofvQ==
X-Gm-Message-State: APuU4Z9Vn1FLAZnGGs5is59gStqDLhMw/M5os51vBQj0jAgRu5uJ+96w
 3kCdrO5d91H8syW93aseRXESslchv4UO4s1OPMLaw9OExdKmw8y7UnRrV919Cmen91U=
X-Gm-Gg: AZFdTZdG3cF4kL4VVHlm43VPeuqj6f/klKLUNhta8Q6tOgVpNiv2RnC0SHrZdLa3Hes
 8+CTgG3SoIK06sZz+/xWhCJkYpGEnLY1SVLOdXlwCK+N8tVx5CjIMC7FRoFfaVFLRPutOr9V0zr
 4u1M6tWo0FmOlj2OvWuqIu5Px6tIIjcq2tpcIIhwaQWXbQ4xmWfdq5xJbCw/fY4Q5hmnYZjEyTK
 FdJUdjaGUZNzzvaTglndBy/nlGiL9mOectUY13ttehmmutYgf9wYhbkv2Ch19VnEXGaoTxYlY0I
 EOZz9s31vsr8G+e9dbpt+mhiaed4x03ci8/tXYSxA8dgiNyGN2sF9GC4ajLelTigpWtMwjSRx1q
 KP9qlfa8mPKoVB9CfHTOhn05pKRAOEouEpiNTaKeCOddtagWCpWWLeMsEfUHkGPiZUMGPa0kfnS
 XhWMUGXjee0sYLiJgCxN5/Pmtf2hywhjnYJ5BdtgM+8CTrSjNAGmLqtz71jzzo39hUyptwuI7B/
 B94v7TiyxbVD5zdgvbszoWLR9xrd9ger71aSfh4mfWu+W4jhPKO7N/sk8qqmV1iXCKp26UDZNjf
 kbo93boZtcYiaHl+FhegRmkR8/lGwzzW4VuGBvJWzNkTLoDxyuy4HSMU7m5qUa/AjQd0N32gA9Q
 UD0P5aPBkngkReRJFqDoGZhQHVGJcDADnc8l0EpRvGk9HEfiChxG33gxcRLFOkAyCBY/3BoXG5E
 HU1BbnYF1dkooXwJEhxvYvPq7FI5KcvDOJzxnR04xrJ7+4H0BiFTGpIIZGQwo=
X-Received: by 2002:a05:7301:1a02:b0:376:b957:c08 with SMTP id
 5a478bee46e88-3856fe5acd0mr31655900eec.9.1796037124970; 
 Mon, 30 Nov 2026 03:12:04 -0800 (PST)
Received: from localhost.localdomain ([182.156.3.86])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386d605c894sm41886305eec.2.2026.11.30.03.11.59
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 03:12:04 -0800 (PST)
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
Subject: [PATCH v3 0/2] hw/net/can/ctucan: send priority 0 TXT buffers,
 add a qtest
Date: Mon, 30 Nov 2026 16:41:53 +0530
Message-ID: <20261130111155.17021-1-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1231;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dl1-x1231.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The CTU CAN FD model never sends a Ready TXT buffer that has priority 0.
Patch 1 fixes this. It is the same as v2.

Patch 2 adds a qtest for the ctucan_pci device. There is no test for
this model yet. Both cores of one device are connected to the same
can-bus object, so core 0 sends and core 1 receives. One test sends a
frame with 8 data bytes and checks it on core 1. Four tests make one
or four TXT buffers Ready with one TX_COMMAND write and check the order
in which the frames arrive.

The test comes with the fix because three of its tests fail without
it. I ran it on master 9751c6235807 with the x86_64 target:

  without patch 1:  tx_rx_basic and tx_prio_order pass.
                    tx_prio0_single, tx_prio0_index_order and
                    tx_prio_order_with_prio0 fail on TX_FR_CTR.
  with patch 1:     all five tests pass.

The test uses classic CAN frames only and does not check interrupts.
I have not run it with the i386 target, on the q35 machine, on a
big-endian host, or through meson test.

v3: Add the qtest as patch 2. No change to patch 1.
v2: Use the unset buffer index to recognize the first candidate and
    leave the priority types unchanged (Pavel Pisa).

Earlier versions:
v2: https://lists.gnu.org/archive/html/qemu-devel/2026-11/msg05510.html
v1: https://lists.gnu.org/archive/html/qemu-devel/2026-11/msg05509.html

Yashaswin Sharma Puranik (2):
  hw/net/can/ctucan: send a Ready TXT buffer that has priority 0
  tests/qtest: add a test for the CTU CAN FD PCI device

 MAINTAINERS               |   1 +
 hw/net/can/ctucan_core.c  |   2 +-
 tests/qtest/ctucan-test.c | 354 ++++++++++++++++++++++++++++++++++++++
 tests/qtest/meson.build   |   1 +
 4 files changed, 357 insertions(+), 1 deletion(-)
 create mode 100644 tests/qtest/ctucan-test.c

base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
-- 
2.56.1


