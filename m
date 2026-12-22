Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5175606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLmsnmK1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAf-0006xo-83; Mon, 21 Dec 2026 19:56:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9t-0005Oe-WA
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:22 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9s-0005DY-8H
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:17 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f72cbf9d45so2265355ad.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900914; x=1798505714; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w2qmhVEGnBPFM8oTrMLcZOnuX1nSKIXBpqP/Kqh+yKo=;
 b=oLmsnmK1EVRTMvYya19bmlLBfZ52VUNBn8asKl3nqnCvJYfLlpr3vXkO8MGV1kxJdF
 P+MkLiW0p58C37tKR6yQpy66OnsuJZtLs/nAbC1dWuIMWN7ELg0I7QQVoeynjaukTc3y
 EYS/PbEal+Y21N5lLV0l4JVJmy/cOk2IKi69zof8EcVeAHRNxG24ffpAm9OiDxLREJXX
 hav4ComxiiOb4X8LJ9IT8womPcHyWwEvQjZkvDxpScttu+phaoJHs5sjeLPEdZUtwu1F
 gz+AE2j2PGs7bZAlrdpfYkbAPmcjGdMu0vGliL7w8bk6dH0UgEj+w+k+yoh9Qqf8zacd
 vW7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900914; x=1798505714;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=w2qmhVEGnBPFM8oTrMLcZOnuX1nSKIXBpqP/Kqh+yKo=;
 b=dtLwaDXcTXwPMtLnc5tfD1Sv867YVOp28R8B+H8WbZocDeYRbpqJtVNPyiZ2dCCtqo
 FU7EBAHie+ooPyjqPo71s9XS0SlMaSTl8hZgGTs/UOf6u1M9ktUlAkBKt58St2BE6ZJj
 bSrJhFrs4SOdbiEqXuGcpA5zyQOINYAj2I1s6bbC/yohiVULcVw2nhtLgJaL1jmb+UfM
 RGf2m2Yu5Ph6kz3zRjeCajaPZgE/TdCDDRLqqEw0a88arAqfrOTCI3BU4fLq2kfRBPJ1
 xGjol/itTo3VqDrz7ZWZKMMiZaq8bxHjXrVLf1C1zC2BE6DrSHdzV1mRC7tURuglux1Z
 QDxA==
X-Gm-Message-State: AB4q+uGUM/LSU1TW7nLDahhWMomqalts4042ySQch4p4EPW049v9RMYo
 ok/z3hFiM2Kv6UJHZn50+eaLJVtephbYk4WOEqsbdHoVTASh9wZpOhigOusURpGD
X-Gm-Gg: AZFdTZdx7Hx+itfCVHGmhFbJ919qVnav7aMj6gPpAGm1dEQax1VQyJ5KTENdr9VbVP3
 G0LjZ79v2X25XzkX55QlD//4DaIP2Ui1Upy8Zu5sUEASGEAwCRD0ki8X0oZbDK++FyQw7MYMhY/
 AYDftpi0CJl/q4uncCKc1M2eFrpUwmGeSfPxqO8vhX3u3G6PTQlJi9syXxTPzlVPyM+54aYdTy+
 /aN57zPS0V4jdtkokP+8yoJnXRCdJZ9AxG5bRwLa74SlM/Z7cxSzGXpYzkHNeDXKgWvshdTw+4b
 WQC6EdIbdufV2SQLinAcq6kZz8hPEoGJjWsasPosi+qcLbVK6YES79aTL32HRMDpIiOwgeg6wQY
 XThCLQdT9pel6KzhgGnrp6ZTq/5ILm1F6ETF2VuEFBNYM2fF1ilUSU2jEdFOlkWfF1kSFOjDUWN
 3CX3jfcBje4b/T6bUpd6yNdhvHEgqXL4RWizzRLZbUG4sHDRBpSH20bXRxia4XORIRnQc8vifKu
 BS1wcxwv5EadWrQ59LT3wTFeYNy045kOdofT8WCcV/5vAq5KwSU0Prm67JWLB2LEbA0Nbt9iysa
 LvpmJzrP930250Lh3s8BnvkjsZ7tghEnZKxPUjHXWvTCTTA0iL5XKNnryAJJEWQpfiNR
X-Received: by 2002:a17:90b:2f4b:b0:3bb:a7c5:97eb with SMTP id
 98e67ed59e1d1-3bbbb488ed1mr370163a91.11.1797900914267; 
 Mon, 21 Dec 2026 16:55:14 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:13 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 34/91] MAINTAINERS: add contact for the RISC-V server-ref
 machine
Date: Tue, 22 Dec 2026 10:50:25 +1000
Message-ID: <20261222005122.284896-35-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=alistair23@gmail.com; helo=mail-pl1-x629.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

Make it clearer that this is a board that is actively maintained.

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261112121553.485439-6-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1a9248e4ed43..26dc1555257f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1924,6 +1924,14 @@ F: include/hw/riscv/cv1800b.h
 F: tests/functional/riscv64/test_milkv_duo.py
 F: tests/qtest/milkv-duo-test.c
 
+RISC-V Server Reference Platform (riscv-server-ref) machines
+M: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
+L: qemu-riscv@nongnu.org
+S: Maintained
+F: docs/system/riscv/riscv-server-ref.rst
+F: hw/riscv/server_platform_ref.c
+F: tests/functional/riscv64/test_server_ref.py
+
 RX Machines
 -----------
 rx-gdbsim
-- 
2.56.1


