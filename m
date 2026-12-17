Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2586606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rAib0ALW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKnd-0003tM-3M; Thu, 17 Dec 2026 18:22:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnb-0003sM-Mg
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:22:11 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnX-0008MA-W3
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 18:22:11 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ed5ab3b0bfso86160f8f.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 15:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797549726; x=1798154526; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8omsdiuCEgrQSOB186SZT4Nbmtc7K0KTdgF9ngiumWY=;
 b=rAib0ALWfNuiIxK+HZkeX33lrj/TgMQO3KfnAI7Uf+YZOElOZolQNl0nrNtut7u2DQ
 n4mzkfQdwCiBhMndoYUKlctltLG/nlESzp2wkW/VGI86u4cbaBzQsk2n21uI+HySGrCV
 OFVBs6ckKijAN84GWdIZTzgKMP66rbSlf5ti3pRsiVj8Rnub6uFE45Z68+pJW1i7Ok17
 zYz/75WYPSIzxDhfMNgSZh2W/ju0BHRvARhNAv/BAiFuE3fD6jbBGp8V131PAE+2iCtk
 NXxh53oCspwDatynYax+vw7bR3kSj3IK0E0OrfOWr4A/XvBRODNOtYDe0HeVAB2U97af
 E0+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549726; x=1798154526;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8omsdiuCEgrQSOB186SZT4Nbmtc7K0KTdgF9ngiumWY=;
 b=E2IL4HmBm1yRyCJZm+b0suhhx6LcE+kRbj7KLcBQCyxbv+x2mJV8GXMVbTcIzSI664
 3H9s27habkBJOHp6M27j7Np/w/O64O9yxzIZvxGyEh8OCgJd3yqBxYzwNsYlgAJq2Nq/
 84FW1HN4ccDx4hpSa9CDz52nxDtmL0ltr4bImkrpedwXlcH/M1k4L6sQoj+hF4+3y2hp
 eDn38zPa8zrQpduDYlxZdvrZVN/oD6up9bdA8/UZBJ5ia8YPdCpJabEqd6ERCrr12ns0
 UOk7yqtlY8z0X4TCBIUVOQWA/jp8JKAeZAxEIEAGNOydAMaLxmROEWcA3QrNPBE1+Eel
 097g==
X-Gm-Message-State: AB4q+uHcupjBuUo+arUZrST6GdNrX9TqMvInIXf+EeIl/xNrFnZwH58D
 NW364KvtNnPEv/uwJfRRjs16A7Vj1+lwcZ2AXUX/7x1cDjKD/2UCIs0bCve9kjP0UFc=
X-Gm-Gg: AZFdTZcrby9XTS0oOHmarH13j1HPup1rVz6eiyUvhqQKBsWjrKQ/VD9PgFLWy4KDpTr
 qtlOfqexjYdTEWsHh0U5jObly4+d2MaG0OcIQUUEGcuKnd1suuANrPKV9NSGO5nBbXwbmIkQsaN
 KkZwSwu7WwMncDy7jHWdRv8UuHI38lNaKB7KkkyPcT7o8VVHdszwe5qk63J77HQje7HK1GsgCtR
 8MHMqALpVUaki/HdGB6XgPra6izM9MEJGRvXjYWZMI/R0Z77XOMIj3VdJGSjBaOHIG0VSOaSn2R
 9uzQRWreJiI63s4+1ysww82hVcm7Z4UpWw5aVF1B3BkLKwNBWg90m8o8lBuX+TpnD+B3zvxhnmW
 dJd4iDgNFUQuFxYooS/aDU0UV96lSK94iyVsXfKqqIe0KZVLaL6F1S//9aYO0+WZtIjXZGW9Ddq
 kxUYUZL8xk4rtQGdV6u3+Lq9tnEiyahQ/GdGF/FEJR2HM6H66XqZuqUORz+zBdJcPcoenuaYdS+
 DlQF4yStM6/0q/np+1SgnpWonT640ZyXR+LVvPMtsFTslWu8/sRr+9iyS3sgqqzUXF/fv7ruTS1
 Vp1vu/GsaQorXQEE+indS3qQagK1FlKC7C4RmVm8PqnamAmKdEPt9aSgsKijdq9qi0U9HzI=
X-Received: by 2002:a05:6000:2887:b0:4a7:9630:7b5c with SMTP id
 ffacd0b85a97d-4ec1fa549acmr5549173f8f.29.1797549726435; 
 Thu, 17 Dec 2026 15:22:06 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e616sm17238697f8f.14.2026.12.17.15.22.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:22:04 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 9185E5F8BB;
 Thu, 17 Dec 2026 23:22:03 +0000 (GMT)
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
Subject: [PATCH 0/9] accel/tcg: attempt to fix TB invalidation for #4669
Date: Thu, 17 Dec 2026 23:21:53 +0000
Message-ID: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42c.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Richard,

I dropped my attempt to keep everything in MMULookupLocals which was
stymied by needing to also deal with holding the lock for atomics and
I think for correctness potentially more helpers. The s390x case did
make me wonder if it would just be worth hoisting the vector code into
the helper anyway.

This was aided by Claude but I consider it more a collaboration
considering the iterations of the code between the first few attempts
(I have tagged old branches if you want to see some of the horrors). I
did get Google Neon to review the proposed patches and I broadly agree
there are some issues left to resolve (certainly checking deadlocks)
but some of the edge cases are definitely esoteric.

Neon's Verdict bellow:

--8<---------------cut here---------------start------------->8---
That leaves just the technical items (1–6), grouped by how self-contained they are:

• Small / straightforward fixes:
  ◦ #1 Cross-page mmu_lookup() watchpoint-before-notdirty ordering (accel/tcg/cputlb.c:1775-1779) — split the watchpoint loop and notdirty loop across page[0]/page[1] so both watchpoints run before either notdirty_write().
  ◦ #4 Check store_guard.depth == 0 at exit/translation boundaries (not inside alloc_page_collection()).
  ◦ #5 probe_access_check() / s390x probe_write_access() — restore user-mode pointer_wrap() (or s390x wrap_address()), check the int vs uint64_t / signedness details.
  ◦ #6 Guard store_guard_lock/unlock in include/exec/cputlb.h on #if defined(CONFIG_TCG) && !defined(CONFIG_USER_ONLY) (plus wrapping the 81-char page_collection_lock signature if you want tb-maint.c checkpatch-clean).
• Harder cross-page design choices:
  ◦ #2 Cross-page RAM code page + MMIO (page_lock -> BQL inversion).
  ◦ #3 page_collection_reset_and_relock() dropping an already-invalidated page[0] when page[1] has a lower physical index and contends.
--8<---------------cut here---------------end--------------->8---

However the tests all pass and that is the most important thing ;-)

Alex.

Alex Bennée (9):
  accel/tcg: factor out allocation of page collection
  accel/tcg: move page lock fail out-of-line
  accel/tcg: move tb lock cleanup code into tb-maint
  accel/tcg: match WP/notdirty_write order in atomic_mmu_lookup
  accel/tcg: introduce STORE_GUARD and use in cputlb
  accel/tcg: always protect code pages before we translate
  accel/tcg: introduce probe_access_check
  target/s390x: use the new probe_write_check() mechanism
  tests/tcg: add testcases for bug #4669

 accel/tcg/tb-internal.h                       |   9 +
 include/accel/tcg/probe.h                     |  44 +++
 include/exec/cputlb.h                         |  51 ++++
 accel/tcg/cpu-exec.c                          |  24 +-
 accel/tcg/cputlb.c                            |  57 +++-
 accel/tcg/tb-maint.c                          | 202 +++++++++++---
 accel/tcg/user-exec.c                         |  19 ++
 target/s390x/tcg/mem_helper.c                 |  11 +-
 tests/tcg/aarch64/system/smc-cross-modify.c   | 220 +++++++++++++++
 tests/tcg/arm/system/smc-cross-modify.c       | 206 +++++++++++++++
 .../tcg/loongarch64/system/smc-cross-modify.c | 195 ++++++++++++++
 tests/tcg/riscv64/smc-cross-modify.c          | 203 ++++++++++++++
 tests/tcg/s390x/smc-cross-modify.c            | 220 +++++++++++++++
 tests/tcg/x86_64/system/smc-cross-modify.c    | 250 ++++++++++++++++++
 tests/tcg/aarch64/system/meson.build          |   4 +
 tests/tcg/arm/system/meson.build              |   4 +
 tests/tcg/loongarch64/system/meson.build      |   9 +
 tests/tcg/riscv64/system/meson.build          |   9 +
 tests/tcg/s390x/system/meson.build            |   4 +
 tests/tcg/x86_64/system/meson.build           |   4 +
 20 files changed, 1684 insertions(+), 61 deletions(-)
 create mode 100644 tests/tcg/aarch64/system/smc-cross-modify.c
 create mode 100644 tests/tcg/arm/system/smc-cross-modify.c
 create mode 100644 tests/tcg/loongarch64/system/smc-cross-modify.c
 create mode 100644 tests/tcg/riscv64/smc-cross-modify.c
 create mode 100644 tests/tcg/s390x/smc-cross-modify.c
 create mode 100644 tests/tcg/x86_64/system/smc-cross-modify.c

-- 
2.47.3


