Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814BE606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qpZPZdl3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeZEF-0005Fq-El; Fri, 18 Dec 2026 09:46:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kmehltretter@gmail.com>)
 id 1xeZE3-0005Ca-0F
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:46:28 -0500
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kmehltretter@gmail.com>)
 id 1xeZE0-0007n6-Ac
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:46:26 -0500
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c55995a9ca3so277414666b.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 06:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797605182; x=1798209982; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WdZvUkW3wbCg1itlalLcXJJaQJMXeZrM327peQjxerE=;
 b=qpZPZdl30/IOZP+P33u33TAaU5Yx8wlHgBNUz9Wdn0ys6gQAcg42iD4xa3RcOo5fqy
 mSYzJW1D9HU80OK7KYunaQEAMgZz2OfQQfpgihHZLu5yoinhITJq4cHUmuHBUSl/4a1t
 9ou7Qc90gw8agEk4bvJJvBk9mgvy7GvHDexzo4Z0lkyJi/PcrlMIgt6mMHv9gHKc4tPc
 5w12C1lAwlg26kiAPNkLvd58I9c1GCLocJQquMS4WeI0GJO55I2k5413aluedYTeQTmH
 N/RFdJPtUYmm8OCjYvsZM+N+DfHH4XBWVrAr48D92ud1CUTYxMXl7W6B+S7KBQeUHY1d
 21LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797605182; x=1798209982;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WdZvUkW3wbCg1itlalLcXJJaQJMXeZrM327peQjxerE=;
 b=KE3wIDtXwE73R73da0F+eEPYu1HJfa9leAuNUxhbN6adK6dKq0qcrx1XpTG0ZzwXh7
 vofrE52BgAbnZjKnGZgCYqkJMUmgcPRAuVo9nGeLTRKsNrEh/N6VR2jhInk2gHncMyL/
 aEW2RB60OVTfhIbsdL4N0vpTLlq95GMZS+x6x2CiS9cEhRKHbUDc7Q1/jTyo/wkcAmEO
 XCZKWyVWFcJPQH9zXNGBnIj71IrMvxZqrm3XaOT373KYUW+AjXU8lNC8l/AmyQyOLrG2
 5zPZuQn7mUe2c0nyTYCVIa4BrB6u+ELnzbqVy3esBmJohGzT4hjoLh5PNlBco9kDaMzX
 PSGg==
X-Forwarded-Encrypted: i=1;
 AL+hErG0HMQTnxgYT9GtYjE2jlvbFOcsrrNIrb18Q8CpevLeH3lcLugJjvQtv0B/wQXP+phghMvvJmBCL1oH@nongnu.org
X-Gm-Message-State: AB4q+uFkjauXzAXy/841hFEMmJg8CLMgUz3u2U6SaOk4yOAqN1WC9WRd
 UUJLtutu8xpB8s1zQw2Zy36sph+7Qc8oSQy2vk2v3Nzu2YGUnfFtxSCj
X-Gm-Gg: AZFdTZfv692bBpiZX7jEwcijWbmw/lkK5p/aA3I1xhUZta5hZGpFCgV/GAYIfDs7QH6
 YBa52Gll+zV6ynApk+rBwFTs0Ey7SP2RuTkInQi6FbB1T8O6FKq0dF2SQqlsntFHgm31QzK8CYW
 VTy7nfgRhROXzX+YlqY5PqxIIrWYk+QEdD1T7LQegrhQXWM0EP71or238g7VWdPRU8i1fEDCyYV
 PhUlWMBmcRub3qLXq/nDgBVAo3NPoCIokqQNj1D1LqlBLcWarWuOfQgOIoKxhcNmvx3rTTEIBQs
 st39lHNkwsNkCLyqwthq8jSwjB0JssZ5wIGyUJtBDCdiEt2E7us+UbLchYlqamM+Jrx1aRhUMQA
 57gXWSkw/EgD85Gi3zGAeL5Xq+HV4L/BFN+TbQ9XM35YdRB8RudvgPkEG+XkDqoENoEq8no/boL
 CeHhn9E2pquhIGbjzUg4aVYRzgxmjxau2JQnPmzMmsLlJq3uXO2E2zOKFajf9NxqZ5cvAH3g3hA
 /bpTqMS8OG7Z8WcLMaAGHWH8w3PjEzMHstYNKA4BT4/TsDCvxseuDHf6xwc1pYOCLeGO6n7ZeCM
 qctcIyKg6xLJYaxL52LyzejxZJ2smG1A/W0luqgZQzKu2N1sFIjfuwpi9gADQXd43nm7i5e4QYi
 Pvemv5T+CDqXaPMuhYk0bXtk3LI5ye6Mdi+2k+/PvdXcasAc8o8pI69xhlDb/vngHWH94d6Vn8M
 LrCFCJciHXESffsPIeJEIGaSPJD3qVP63C58VxM+r6PQ+tkKnuGY5KLAu1tDY=
X-Received: by 2002:a17:907:c64d:20b0:c58:f229:4522 with SMTP id
 a640c23a62f3a-c58f2294883mr114750266b.35.1797605182176; 
 Fri, 18 Dec 2026 06:46:22 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a02-3100-b03a-9601-50b2-6cdf-b5da-2866.310.pool.telefonica.de.
 [2a02:3100:b03a:9601:50b2:6cdf:b5da:2866])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec0ebf1e36sm9463637f8f.59.2026.12.18.06.46.19
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 06:46:21 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>, qemu-devel@nongnu.org,
 Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 David Hildenbrand <david@kernel.org>, Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>,
 =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>,
 Song Gao <17746591750@163.com>, Alistair Francis <alistair.francis@wdc.com>
Subject: Re: [PATCH 0/9] accel/tcg: attempt to fix TB invalidation for #4669
Date: Fri, 18 Dec 2026 15:46:13 +0100
Message-Id: <20261218144613.4022-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=kmehltretter@gmail.com; helo=mail-ej1-x62a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 23:21, Alex Bennée <alex.bennee@linaro.org> wrote:
[...]
>   accel/tcg: introduce STORE_GUARD and use in cputlb
>   accel/tcg: always protect code pages before we translate
[...]
>   tests/tcg: add testcases for bug #4669

With this series (tip fba0e962f1a1), a two-writer variant of the
riscv64 smc-cross-modify test from patch 9 still executes stale code,
in about 1% of runs on an arm64 host (also seen on x86_64).

Diagnostic builds and a TLA+ model (not traced in QEMU) point to a
store that checks the code protection without the page lock and lands
after another vCPU has protected and translated the page. There are two
ways in:

1. The TLB fast path: this is what fails with the series as posted.
   With every RAM store forced through notdirty_write() and the
   DIRTY_MEMORY_CODE test done under the page lock, 0 of 1200 runs went
   stale, against 16 of 1200 with only the locked test.
2. The DIRTY_MEMORY_CODE test in notdirty_write() runs without the page
   lock: when it says "not code", STORE_GUARD has nothing to hold. It
   fails in 179 of 400 runs once every store goes through
   notdirty_write().

Daniil Shushkov's skip-unprotect-code.patch from #4669 also removes the
failures in this test (0 of 400 vs 9 of 400 with the flag off), at
nearly twice the median run time here.

The test, the diagnostic diffs, the run data and the details:

https://github.com/kmehltretter82/qemu-formal/tree/4669-store-guard-h4-x86/4669-store-guard

Regards,
Karl

