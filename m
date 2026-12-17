Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBFE606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xL5HU2TT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKny-00045x-I7; Thu, 17 Dec 2026 18:22:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKno-0003zd-Aw
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:22:26 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnb-0000DL-Vn
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:22:24 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so38031f8f.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 15:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797549730; x=1798154530; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UmZCWG1iZ58kKP16OVIgD5WXOTMemcyMY1898P9xd80=;
 b=xL5HU2TTWfenHtD4IvQrRbQSDPpJzswvfiutd1b1WP73QrTh23QuV0yCFk9sDMyqOP
 yRnIHceRts0aEwp+XNHFJEFCwPZrLxemKZ9fjUqo1/9Fx5Cp+F7gQgmR2UhsGNiGHMoe
 YCbuwNZHDf9Lg9+OrWDcMSwd+VWBsLoAJmmVNiPR6V33Dzp9z7v2x1H8PMr+ayunr0ns
 aSSlYzY/G2+6DRFc/XiTHoWBfLJlhJwwujlKDkY65ldI0lC7WIMiDM2+DwMEEKaOuFM2
 wpd9FCfGqfrl1VtW8AMvenPUB7n+5ykl2TxI/S1971qfe7i5ZHkLgAsNgHP0RFwdd7cF
 gvTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549730; x=1798154530;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UmZCWG1iZ58kKP16OVIgD5WXOTMemcyMY1898P9xd80=;
 b=ieK5ppy3oWwEwJcaQoCloOOSLPCOHrSQCkAEW+D4q3eme1I841yYBzo3JJQTYNMnpP
 /MwvSa48dYie67vB/wF21qmsI4ScjpKzIycKy1PUS3ixwEjgDNUUtMATq5vayNoWKUM+
 veRyxS++WU2N9wWdRzinWSJNEHeh0GiUyffb2s4BG6qIYDe5H7ksIwUQeWqc0652ou7c
 wVHXdjS0vdpF2dVsbe97uo/fjRPEIc0x8wUUeewWg7BJbFv0gX6OVDBBF5TR/L2mdf03
 ytqVlCb1vDriC8ta0xJ4dcpX0TUjQwcqlBYycadwVGtfPGG8UudZDD/hIG73H1tlq+Gq
 rVhw==
X-Gm-Message-State: AB4q+uHDvqcvzMb20RqX/xT6pyfHs4sxNhBXTbW1r19fljges3uhF710
 s5KaG0TJ1EUpsTKEjddUuqmXLcUlTqhQ4NhTfkdVOFDMukLtMhDljQf7wdw4CgesPwE=
X-Gm-Gg: AZFdTZeNsezIhIGMPRJeXx6AptDgGnFALo02tWw+DbBfr5rKvJPpNMjtEqqE88/eETm
 mwardFHHrGMZcd1jQ2bXrcIDNx6ultljFi/VWJdh31Z6wP9LzAVsHcTfkDkK+qS1DfkS/z56/YH
 U2wf1L7QoOgSc9/9kj/txmPBoX4+ILHifWFwZvRjftA5u90+hPbxOdQLS8MmMRSC6R6/ZPmNDGz
 qRSin1JkZkmS4Qj/rr8ShWwNioT1FN4iveeZ6fwBAUCJUwG8ScbAFqVtvo19tMZQGgjs0ArVc4T
 kioppKjKwT0wP+SfKIRiWosUChqw3agzDjmsVWUDu4Jm3jQ5u0VppoB6JzfTHaZAmM5LcHn3V9g
 btHjNvgHw6hhs3XK1jJp3KiOjIi8RUvJet6PFY8R2NMRGwSw5Ql3gTiMQTdUXCo7rCMbGe+sikk
 HOP5vhp4O3qJnLbouAPT76o7zpIfwZzIdiim/vBU6+7jfrMXJzE8AVi3IjBENVOrSJ/Xh7OQNkD
 1bopWofbx1LnoNufiYl0nhbtAEUepiAMau0BRodzFNWbaeC1aJBt9A8dY012K6cpi7dVMQTXF+Z
 Sy/4fKsRyc9nfAjNH7Pmo3NX9CUBEVMDqq8Hf9P5eojdrKFJRw==
X-Received: by 2002:a05:6000:2b86:b0:4e1:a75e:1fa8 with SMTP id
 ffacd0b85a97d-4ec17f38fa3mr3821213f8f.0.1797549730286; 
 Thu, 17 Dec 2026 15:22:10 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb84ef5ae2sm10347038f8f.34.2026.12.17.15.22.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:22:08 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 618095FA53;
 Thu, 17 Dec 2026 23:22:04 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>,
 =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>,
 David Hildenbrand <david@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Song Gao <17746591750@163.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 8/9] target/s390x: use the new probe_write_check() mechanism
Date: Thu, 17 Dec 2026 23:22:01 +0000
Message-ID: <20261217232203.679653-9-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x436.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The helper is used to trigger watchpoints and exceptions for vector
accesses before the inline TCG operations that do the actual writes.
With the old probe_write helper we would invalidate TB's but introduce
a race with the inline ops.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 target/s390x/tcg/mem_helper.c | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/target/s390x/tcg/mem_helper.c b/target/s390x/tcg/mem_helper.c
index baf074240fa..c9bca704c6a 100644
--- a/target/s390x/tcg/mem_helper.c
+++ b/target/s390x/tcg/mem_helper.c
@@ -2901,15 +2901,10 @@ void probe_write_access(CPUS390XState *env, uint64_t addr, uint64_t len,
 {
     const int mmu_idx = s390x_env_mmu_index(env, false);
 
+    /* all our vector stores have a length */
+    g_assert(len);
     /* test the actual access, not just any access to the page due to LAP */
-    while (len) {
-        const uint64_t pagelen = -(addr | TARGET_PAGE_MASK);
-        const uint64_t curlen = MIN(pagelen, len);
-
-        probe_write(env, addr, curlen, mmu_idx, ra);
-        addr = wrap_address(env, addr + curlen);
-        len -= curlen;
-    }
+    probe_write_check(env, addr, len, mmu_idx, ra);
 }
 
 void HELPER(probe_write_access)(CPUS390XState *env, uint64_t addr, uint64_t len)
-- 
2.47.3


