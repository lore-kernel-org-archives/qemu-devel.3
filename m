Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E482606A32C
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bORlnUG6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYM3t-0004ZG-H6; Tue, 01 Dec 2026 06:30:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3q-0004Va-Cp
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:30:14 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3m-0000Lk-0O
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:30:13 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so148406665e9.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 03:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796124608; x=1796729408; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Z9q6wNpfhc7q6IxtUfngV9STBCtWgcmCFmRZt1mavsI=;
 b=bORlnUG69ud/uOHzHhDuIj89BheyqjRuHvhPA++Szx8rUGp0VhE1ERY43PFbmh2Dng
 AjrfTfMswRbu04Jbze3XKA9VDnn1s8HFuGcqi8caVpfX218cYnCxwiIBEHV4hYVsb2iU
 DmXsd/1AaIreEJm90w72E1aR1iW5G0GYjLQcCRIUNN/GoJJCEb+4ajTbegGqqVNW86nq
 75E78vlATtyayg3WXqhIxsUoLKqF7YizYknVFqa1wLe5Iw/x+pZHkBiNDS4c2Zk8gXle
 Qqpq1+a5iKXve0gSruyf31xHlfiNIGDexv/lyBnOnAUqjlQZqj1jvo6zxnmd4fNdK/fQ
 52Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124608; x=1796729408;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Z9q6wNpfhc7q6IxtUfngV9STBCtWgcmCFmRZt1mavsI=;
 b=DYLZZpWmksG2u75tlVLMeN5pohQEwqTDW4AIXCjph5HbfidZEcMT1wPzote64ZKxQR
 xBJg5e1Jy/mOBVc2H/x/FFHZ7c+KLPMEMUcJFz/7kuS5ujNXX2eoMQjp7VU8bR4ZVpGR
 eSfuxiIWAnoWnH68YaGV+t/ZEsv2qZBPWTuyn2tlnWHGB/w+As7/8E3wDhCYkVEK/1Wn
 3xwqpoVvfcHYoSKv+nGt3xHRtXepeY/GSl1PNXktGKYc6atAdTf8E1Hsj1YmMTY+YJha
 H/CzUZAgvT9+6+3X49dZUJUQin5yHXRtqXNQih22Lx8zCHjVxhz4u9AK6DCN1u7UYCCV
 n1rA==
X-Gm-Message-State: APuU4Z+Re0aCNYTNACBzbnMFQXcVu+1/wtCyaPj+YAiSHpLkSAc7gpYZ
 gXH6HHYmpv9tYU13Rj0cqMXEyyz/tNSFOrj488QQu32lDYzZuT10vdt7XpaEr6uajjc=
X-Gm-Gg: AZFdTZdISUsMJuvbkXNIo914AaRL5P0GEOfyn+agSr2zu4SIblP/Pgh9meQ+20htor6
 6EmmjenHfPd6/mKZ4xawn6A89bJCh1vItmUFsSus+KB37S2eOSHlT8aNaiVCIEN9NQ3hN0musvn
 cM7D88vyxOmDOHRGCFFpi8/u0Fc64RAuWSRnMMtNAghUD9vMDQ00uap+1rSqpZAYpxr72QDG/il
 Go85K2dlJlWqPy9BvyEzhe5psRTSzgOvbU2BFOxQ2WyQhBuba13PQL8zb0heeb/gw4Z1Jf5iQS+
 wBt9XJrFaOgIO2WUij3ZjmoPkBFaHrcmq6mp4lc6B2Y0ya+TeEzuVQZW3VIBlwmm9Yk0nJdr+w6
 2meU5isEkttDo9ek+tZa3zzftZ139CbWenq/0J3y0cM2+L/ix6RyPtCtXCaaORfYFsK4cXw/JrL
 t7R3iLoaOR5pLhHiavFkaYMhvVjw9Jlmhshv8scCKXDFJ9L4euDMTnV9oCJ7TQ/5FaNCYhWOzTi
 WtOCtSeV6cJDHwOQauThQmNxdv0ZWwlGJY79W0mcfvPONiH645HBitHDBHuQCSPWzKSTwdS4nKr
 kQ2je0z5BIaRQGK7IfruVOgW/mfPJL7zAONnVKAgGHwuO+IEIA==
X-Received: by 2002:a05:600c:828e:b0:4a2:526b:d40f with SMTP id
 5b1f17b1804b1-4bb88785898mr744553695e9.0.1796124608312; 
 Tue, 01 Dec 2026 03:30:08 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbc98e876asm110793485e9.7.2026.12.01.03.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:30:06 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 6DE495F7EC;
 Tue, 01 Dec 2026 11:30:05 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-riscv@nongnu.org, qemu-s390x@nongnu.org,
 Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
Subject: [PATCH v2 0/6] [soft|hard]float: tests and bug fix for #5203
Date: Tue,  1 Dec 2026 11:29:58 +0000
Message-ID: <20261201113005.394788-1-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32f.google.com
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We had a bug reported that fma fails on some platforms. I can't test
the fix but I took the opportunity to extend the TCG test cases to
cover a few more of the fma corner cases along with what is hopefully
the fix.

It occurred to me that the linux-user tests would be hard to run on
windows and also only covered fma() so I added fp-test-hard to do
general A/B test comparing softfloat and hardfloat results. Whether
this is worth the cost of promoting force_soft_fma to force_soft_float
remains to be seen. My initial run with fp-bench shows a drop

Before:

760.21 MFlops

After:

720.04 MFlops

So it might we worth scaling the test back just to fma() and any other
places where the compiler/libc can get in the way.

v2
  - added tags from pbo
  - moved the ref updates to the right commit
  - added fp-test-hard

Alex.

Alex Bennée (6):
  meson: expose MESON_SOURCE_ROOT to scripts
  scripts/tests: add regen-reference.sh
  tests/tcg: extend the float_madds test case
  fpu/softfloat: gate hardfloat on working fmaf
  fpu: promote force_soft_fma to force_soft_float
  tests/fp: add fp-test-hard

 meson.build                           |   1 +
 include/fpu/softfloat.h               |   6 +
 fpu/softfloat.c                       |  26 +-
 tests/fp/fp-test-hard.c               | 702 ++++++++++++++++++++++++++
 tests/tcg/multiarch/float_madds.c     |  13 +
 scripts/tests/regen-reference.sh      |  87 ++++
 tests/fp/meson.build                  |  30 +-
 tests/tcg/aarch64/float_madds.ref     |  64 +++
 tests/tcg/alpha/float_madds.ref       |  64 +++
 tests/tcg/arm/float_madds.ref         |  64 +++
 tests/tcg/hexagon/float_madds.ref     |  64 +++
 tests/tcg/hppa/float_madds.ref        |  64 +++
 tests/tcg/i386/float_madds.ref        |  64 +++
 tests/tcg/loongarch64/float_madds.ref |  64 +++
 tests/tcg/m68k/float_madds.ref        |  64 +++
 tests/tcg/mips/float_madds.ref        |  64 +++
 tests/tcg/mips64/float_madds.ref      |  64 +++
 tests/tcg/mips64el/float_madds.ref    |  64 +++
 tests/tcg/mipsel/float_madds.ref      |  64 +++
 tests/tcg/or1k/float_madds.ref        |  16 +
 tests/tcg/ppc64/float_madds.ref       |  64 +++
 tests/tcg/ppc64le/float_madds.ref     |  64 +++
 tests/tcg/riscv64/float_madds.ref     |  64 +++
 tests/tcg/s390x/float_madds.ref       |  64 +++
 tests/tcg/sh4/float_madds.ref         |  32 ++
 tests/tcg/x86_64/float_madds.ref      |  64 +++
 26 files changed, 1979 insertions(+), 22 deletions(-)
 create mode 100644 tests/fp/fp-test-hard.c
 create mode 100755 scripts/tests/regen-reference.sh

-- 
2.47.3


