Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFD6606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a8WPO1HM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY7oC-0002Oo-1J; Mon, 30 Nov 2026 15:17:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY7nq-00027h-N6
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:16:50 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY7nd-0003Yo-Qt
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:16:43 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so89741055e9.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796069785; x=1796674585; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=O1ZaBvBsMUQVx8t30I5Odm9qEXS4fmbEnap7mObskkU=;
 b=a8WPO1HMuucEW8fQPnteZnH+1Aoxo2UviCDGiRg5x5bwrCx+cl+cI6Iudlrm4ALgbP
 STHq2v39rxC+KNrcIkF8sNU/Mt2xLQmqABqo2x+8ydDnnL8KlaqALjvoMTzzMcKtdpkg
 0J8v9NvEA98CaSc5Tiak9DzQ5bQO+5/BFMSZADH6UtJH/eSXHxCpIvR6wRjYqt2qK4ZT
 Aeca/p9OPBROOX5biVM0LlEuuErMr1rnKyTs4VvY2wbz1O3tYOWjyfkv7vVlj71FNTy/
 5ZfRiXbxfbFL8vBEC/o6hUNdmWle6/hYNmy57LSk4g30y1Dy3fCTxdPNiWlJOA/4qoVS
 pBrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796069785; x=1796674585;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=O1ZaBvBsMUQVx8t30I5Odm9qEXS4fmbEnap7mObskkU=;
 b=teeN0j2Ra9UmXuiWWUD4OfO8pEnsXhUKmCcDeHJr5vl85CgnaMHTxnsBNbIZUHs3qu
 UMpkazmayFF3NhMbqg38MocBRSWDXnX3t9o53GM5DWOKQESaYnqfDLKrPsOOy1hQYpzz
 g3Da9cPRrvgE8yMYUzZ9p9OlMuYFEHVFqybAg+wgDDekXoAy721uh5GBKyn2iSK+gPH6
 lOxsBxFIgM07y/RS09F17wqHoE5x0VwEluEwmjJ6iVfu9iYXg+KJaFS8T6lyX3WZDckm
 5Ym5kp16xPf4DTDm8LLUU7BK5oE6VBCXNZL2wX993A3usnd2N7QNXlvrM2qIyuUt0AtP
 fbVw==
X-Gm-Message-State: APuU4Z9h854+wh3c9+wkKmzkdsWpKM87pb4BLt3sCXQKaJxiW2V5TBbJ
 95D43sibqGEfUFm/68xtiglx+FuJx+xD2Z6AvhpiVkKGJPgbPMj8/BvF+sxR5oKLw9E=
X-Gm-Gg: AZFdTZdSvQK1iq9W3VUQISOfEIqSmINr8ZbmlcQnyj+NP92ugfamZZudvQjE7QkHl5P
 4DWHpdGJKvwXJtd72fkolEILN1oN61gkK26/stdzcecuI/pkNCwtH/xLMCs+aWx/2uk7b0Z/vDi
 BO+jAYhs6XDLXDk8sPQz88ll7wVF+4pvfPsXUtVsMzBOw4Y6NgwrPA4Zle0XLhAq9AvZbnYxgXG
 NnkXKjCy402HNh12CTA5Q4bwzZaeXkTi5VfRQnV9ouqp2ZWVgoUREGocloQmWVjRnhahlfj/h1L
 71E047nY2iJ5fW2hhYf8GjwcC5GMoS+UW0JLOrEUUeaWJhwr3ZxL//8+P/ZVbJw/S02WGn60IMG
 Y4Fc1A+5WORhcnzLIie814n3j8IZpI6TyZpo77b4fHvh6UJNtVEja3JHQfixpTe4zlJOdRno4sj
 SNu0rfiT3nLrV7mBFE/d7jHuR2XM9Y3rdbD58u3tGenbS8ImRwSX/KBBe+Eve6lSuJiW9UuMavJ
 RitGXzPxG08nVl/tMaDoDaEbETkJxmmux43GiI9Rb9l72Zs/XNOb1eJX78+OLGA+cXBYyke/Vno
 g8AnfUoHKavnDPDVFm0K5Vn3x/1J
X-Received: by 2002:a05:600c:4e0d:b0:4ab:e27d:e241 with SMTP id
 5b1f17b1804b1-4bb88922c6amr637131245e9.15.1796069785100; 
 Mon, 30 Nov 2026 12:16:25 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb905f1489sm654151095e9.0.2026.11.30.12.16.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:16:24 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 549215F8CE;
 Mon, 30 Nov 2026 20:16:23 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-s390x@nongnu.org,
 Aleksandar Rikalo <arikalo@gmail.com>,
 David Hildenbrand <david@kernel.org>, Laurent Vivier <laurent@vivier.eu>,
 Song Gao <17746591750@163.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-riscv@nongnu.org,
 qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-ppc@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Alistair Francis <alistair.francis@wdc.com>, Helge Deller <deller@gmx.de>,
 Weiwei Li <liwei1518@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Chao Liu <chao.liu@processmission.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Stafford Horne <shorne@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bibo Mao <maobibo@loongson.cn>
Subject: [PATCH 0/4] [soft|hard]float: tests and bug fix for #5203
Date: Mon, 30 Nov 2026 20:16:18 +0000
Message-ID: <20261130201623.159433-1-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x32a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We had a bug reported that fma fails on some platforms. I can't test
the fix but I took the opportunity to extend the TCG test cases to
cover a few more of the fma corner cases along with what is hopefully
the fix.

Alex.

Alex Bennée (4):
  meson: expose MESON_SOURCE_ROOT to scripts
  scripts/tests: add regen-reference.sh
  tests/tcg: extend the float_madds test case
  fpu/softfloat: gate hardfloat on working fmaf

 meson.build                           |  1 +
 fpu/softfloat.c                       | 10 +++
 tests/tcg/multiarch/float_madds.c     | 13 ++++
 scripts/tests/regen-reference.sh      | 87 +++++++++++++++++++++++++++
 tests/tcg/aarch64/float_madds.ref     | 64 ++++++++++++++++++++
 tests/tcg/alpha/float_madds.ref       | 64 ++++++++++++++++++++
 tests/tcg/arm/float_madds.ref         | 64 ++++++++++++++++++++
 tests/tcg/hexagon/float_madds.ref     | 64 ++++++++++++++++++++
 tests/tcg/hppa/float_madds.ref        | 64 ++++++++++++++++++++
 tests/tcg/i386/float_madds.ref        | 64 ++++++++++++++++++++
 tests/tcg/loongarch64/float_madds.ref | 64 ++++++++++++++++++++
 tests/tcg/m68k/float_madds.ref        | 64 ++++++++++++++++++++
 tests/tcg/mips/float_madds.ref        | 64 ++++++++++++++++++++
 tests/tcg/mips64/float_madds.ref      | 64 ++++++++++++++++++++
 tests/tcg/mips64el/float_madds.ref    | 64 ++++++++++++++++++++
 tests/tcg/mipsel/float_madds.ref      | 64 ++++++++++++++++++++
 tests/tcg/or1k/float_madds.ref        | 16 +++++
 tests/tcg/ppc64/float_madds.ref       | 64 ++++++++++++++++++++
 tests/tcg/ppc64le/float_madds.ref     | 64 ++++++++++++++++++++
 tests/tcg/riscv64/float_madds.ref     | 64 ++++++++++++++++++++
 tests/tcg/s390x/float_madds.ref       | 64 ++++++++++++++++++++
 tests/tcg/sh4/float_madds.ref         | 32 ++++++++++
 tests/tcg/x86_64/float_madds.ref      | 64 ++++++++++++++++++++
 23 files changed, 1247 insertions(+)
 create mode 100755 scripts/tests/regen-reference.sh

-- 
2.47.3


