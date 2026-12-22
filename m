Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E978606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkdbzWRO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAd-0006lw-Nb; Mon, 21 Dec 2026 19:56:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9g-00050O-Ot
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:04 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9e-0003N3-U0
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:04 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8eeedbd7ae3so130434b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900901; x=1798505701; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F8O8S5HMoC/Lj0gKY1AemLp0w0L3N7u9NcqfynQHzvc=;
 b=zkdbzWROQy8evQKLF+68mG6a47y83aaLpHDBXTLZJLD7LmKaFxs2V5QL71FwuVl50W
 v2CAe9nXo4Z82YoMtgl3jXQf8KnFxQagGe0DQI/u844vyN4+GUE3B0e48ySE5niUpsYq
 YJ4UqLXC45jTOpq4Tj6N9cVJcDknp/tqy4KoaH/+/2csBz/3YwRbfzEYOvGa9Yy6P/Hx
 kSAF4PpYU+zXxPt9pWcO7fLdNZMTgCU+4+TPXrjByS6jDD1WJeSZPxwwZzQdk463GaPb
 wA5Q5nhgybio+uQqVR6Id2O8KdmoK3Ib3wsRwt84c7V0xLJ9icIa/xTxkWSg17j2kLgI
 m+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900901; x=1798505701;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F8O8S5HMoC/Lj0gKY1AemLp0w0L3N7u9NcqfynQHzvc=;
 b=0FeggtkwFlZ3YeF4VFR+lFGW3Mes4xlMu92gziv23HCBRNxkqiAC7IIWXmWcHT1+IG
 AuHP8kRQkWDP2NWWWZ9fiPDQBdveRSzZq2X57ShtUH3neM2OELM5uTmkAs5VzwfTTfKD
 26+TX4v7TfetB7TwL+G1EIHx92jLnpa/NwIjcQe7KjLOKkCDmiIpUec2blb+Iy2UV0hv
 kZVx9Noo6UNHv7hluembZaJv9m082JYmKDHfR04W/y4ty5NNMqHDCESC6fhNJWpBx3C5
 jW3OpdN4Lm2eGKJMD/4jYrr9vhBKIUgt9VQxbglVLjN9vHDCYutw6l/e6i0JxXd0Dlp6
 Bw6Q==
X-Gm-Message-State: AB4q+uFLqvYVwyuZipRuw01kdVQIdZxptJyz+66dx2hPhbA4ZB9htxwV
 tyBiyFl9fJV8BNtxe+ScbuVIf0ySRU1m6v9wTZ8teAh35k0BFHtxUV/O8vSrH/Oa
X-Gm-Gg: AZFdTZe4Gdd3dOJUUUIjXPlyHG44FXVlUMjlYxSWBfDZLYgcb7DN2BYKdPd6pRCeb/6
 uLB8tV1v49GTOylvJtj1fI4GhzOhr+CuWZ3g/i9gkognzcV6dbgjXDMSRpKLpK+lCc8MH97HuMQ
 SCMb6F1PD1dOu+8UtvkTu6RViNcPhW2loNCRGJl/qw2nWNoToRykPDhmD6jZkH6CmT68hluKpHx
 7ALpWUPVuB9W7e3D9BxoCHuAztJ5evgfYPn8rmP2Df+PghWx4CwzKdgANLaG7pldsTHUrlYhvWV
 NY5WC1H+88w4o4bU3XL6cI1S6VeEPt06aOQrzV7f474UM7EVklY5Dh50f/bv26TAffQjpmYZanN
 QB7d3Gdme6hx+ly7vfVNFYbVPokQceTkhMLq1ejkOIMClh97QaiIXqcf2U5DL6M/qOKIf237nv1
 EIThTgyfCCNzkviWhDloeT7/F7dK0jd2ZELvZNuGXRAWWm1HKF26OBz7C7XCUzIPw4jodVQWyZo
 vTv020OTZLtXdNZyRyHkjx7t9ZM6G5+HLtWNpucQ1l8vuPtPTWeqEAsVpK2Zf/7YVQ0Kq5Ddsce
 I7aW2Bek+UK1CiZ5ypc84Y4wkN5G3Xpo84R4Igv8vFkpZnC5LkMDV0pJZdOjRuODF6m6
X-Received: by 2002:a05:6a00:301c:b0:8e3:fef9:e18d with SMTP id
 d2e1a72fcca58-8f274d8a189mr287454b3a.39.1797900901169; 
 Mon, 21 Dec 2026 16:55:01 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:00 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 29/91] target/riscv/kvm: aia mode is an uint32_t
Date: Tue, 22 Dec 2026 10:50:20 +1000
Message-ID: <20261222005122.284896-30-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x436.google.com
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

From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>

In Linux' struct kvm_aia the field mode is defined as u32.
Calling kvm_device_access() only copies these 32bits to the first four
bytes indicated by the address passed.

Trying to read the mode into uint64_t default_aia_mode will only initialize
the leading four bytes and leave the rest of the variable as a random value
from the stack.

* Change the definition of aia_mode and default_aia_mode to match the
  variable type in the kernel.
* Adjust the signature of kvm_aia_mode_str().

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Message-ID: <20261116135102.32508-1-heinrich.schuchardt@canonical.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/kvm/kvm-cpu.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
index 786a78012e60..697248141cf7 100644
--- a/target/riscv/kvm/kvm-cpu.c
+++ b/target/riscv/kvm/kvm-cpu.c
@@ -2080,9 +2080,9 @@ void kvm_riscv_set_irq(RISCVCPU *cpu, int irq, int level)
     }
 }
 
-static int aia_mode;
+static uint32_t aia_mode;
 
-static const char *kvm_aia_mode_str(uint64_t mode)
+static const char *kvm_aia_mode_str(uint32_t mode)
 {
     switch (mode) {
     case KVM_DEV_RISCV_AIA_MODE_EMUL:
@@ -2138,7 +2138,7 @@ void kvm_riscv_aia_create(const RISCVAIASocket *sockets,
                           uint64_t guest_num)
 {
     int ret, i;
-    uint64_t default_aia_mode;
+    uint32_t default_aia_mode;
     uint64_t max_hart_per_socket = 0;
     uint64_t socket, base_hart, hart_count, socket_imsic_base, imsic_addr;
     uint64_t socket_bits, hart_bits, guest_bits;
-- 
2.56.1


