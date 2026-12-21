Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D9A606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EA/SHXKj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVTj-0001dY-Ns; Sun, 20 Dec 2026 23:58:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVTf-0001dB-Ub
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:28 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVTd-0007XU-Tk
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:27 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so7045522eec.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829104; x=1798433904; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mM5E846+Ou5YTrm7vkDiqXL51FWd4trXSclf/tnxJn8=;
 b=EA/SHXKjRf2OBDz1+GYw/XxwOosM5MTCUhv2UAGNo75s/MYxEomDwnbQnnzQQZv4HD
 TZ9bMVmOVC/mVRZv8DBjRhLbDnYYzIowfsV6sHjVrRDIHEL1EGqiWe8nkqgI4z8YyhV0
 /3/BV6RUm6aj3zOlYWcqXbUAEoqXNQG4yu/5XY5U7JjR5vgNhNRNtHX0lJG7VlWkWVo3
 pi5GY5y7CcZQlGgntse1czwLLKruwBqAIowLgM0MI7k4wMZgl/Wt6CIXEcdHhyRXdgFq
 Qm6EOXEZ+86uqpodSZnvdVNV4fw/Y1/YRVl5e1TwssfMgpwEIXGlLisr6RP/Y3qBlY+c
 Z1xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829104; x=1798433904;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mM5E846+Ou5YTrm7vkDiqXL51FWd4trXSclf/tnxJn8=;
 b=qVsfTbR9BPPiw30iDyh7OgSJ3G/gsU/iFCa8sHBvz2cvjv4LriAg4KB6EL1oyEoo8m
 jLFrIxTpraJnjtlwJonJXEF0exC+TFPD5zNmwFtLDzZB+2MsWHdRiI9DWUWaIeoJeIoW
 ybQd58Q5klTxl4p9c+AxAqgHCBWLaJS6Al2dCTNBjGezAIjynoXwrixypIyiTS+UrQY1
 nDkXFTOf+/k4pWQlYkgjP8jeAA9h04qpPCkU45nHITPGFDDAhyMqZJmKrztpLM/NCIn8
 uAAt/nr87jMPkKYmHarW6FaLqyNc+G8vcX/zoVUdslcgxL2Jvi3Q8ZaNK0GcYMcmrKgM
 r8vw==
X-Gm-Message-State: AB4q+uE0A416oBpI49FBbyNmStOIkkgRd/P7BFBRXQIJAMPfdkzmys0V
 JWHWqyclCs3QvgHMYsPov1olcp5J3SEA/paslzFSNp8IPjKJ72l1SPYIVP4OrVrqTZs+JGoQLz1
 qNdf2+UY=
X-Gm-Gg: AZFdTZfQBbWXPh2Ymvb2EbrosKQVwEmIhqGNQX6Bp/Gh1XDxGy4e84l+pznl2fr/4Qm
 jqfVoyhpVcsQLAXow2SJq/z+YH/WJNV5zGffx97392bOo5IubDkG1fjog+m5T4My7HiW2rxczlj
 DPIPJd/ChdjO2FYOh7eX+Ls9SVDbVN3/D0nwwaSHe4GbQuOZ+MjYaImyCjX72v1Kx32vCLkl/+W
 7bUiUZhq9hdah8YY5aN0kkKoN8Irs6Cp2/lc2yewav+4wxrXaR3z5pErZbKMY/0oxqbs6RCN2W1
 LM9Q0VYknHCB/f5RQRQUfIjERPzGuTVTtuSnAMFcNwMp1gdMhvKu7bJ1ZNP96URT6XQQ4kt0DQf
 ZwdlZXKrP+xukMso+tZ/OfewaZwd+2naNksaeFKZn28jfmz2+qd4rAYS89/OoN9xa0GEUSxlcTw
 pOiQs95SuQXLcGUaDdD5th1F4WeznGSN+rLGy9uehN3q0ukxmyeTfMHVie1MY1fJj2GhkavMdtq
 GEjlNCDKs3GsiNJCrsUDsUYZsVx7KvFYoUTS8tN1tuhXNf8n73Xcv3fEiyShCGNA9wVoJHmVAtw
 iCLBtlCx5e62WtK1xxuFpvRiqEt5nnWPw9aONdxL7o0Bf+QwRmmNZROFohx3qHoE61MrlZWqYkW
 LRwsw9Dv0AlIHwxjsyA==
X-Received: by 2002:a05:7300:1155:10b0:387:3dd4:e79 with SMTP id
 5a478bee46e88-38a9cfe677bmr5577547eec.26.1797829103634; 
 Sun, 20 Dec 2026 20:58:23 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.22
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:23 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 00/16] tcg and alpha queue 20261221
Date: Mon, 21 Dec 2026 15:58:01 +1100
Message-ID: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1335.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49:

  Merge tag 'mkulke-pull-20261218' of https://github.com/mkulke/qemu into staging (2026-12-20 13:22:04 +1100)

are available in the Git repository at:

  https://gitlab.com/rth7680/qemu.git tags/pull-tcg-20261221

for you to fetch changes up to 4fd6cc28d62eaeec207710213bc310d573b65801:

  target/alpha: Match the kernel's tininess for denormal operands (2026-12-21 14:34:27 +1100)

----------------------------------------------------------------
docs/devel/tcg-icount: Describe translator_io_start()
accel/tcg: Swap victim TLB full entries under the TLB lock
target/alpha: honor the page table entry granularity hint
fpu: Add float_tininess_after_formatting
target/alpha: Determine tininess from the delivered result
target/alpha: Prefer the NaN in Fb when both operands are NaNs

----------------------------------------------------------------
Matt Turner (12):
      target/alpha: honor the page table entry granularity hint
      target/alpha: Record masked exceptions in FPCR for /S insns
      target/alpha: Report integer overflow as invalid in linux-user
      fpu: Make the tininess detection mode an enum
      fpu: Add float_tininess_after_formatting
      target/alpha: Determine tininess from the delivered result
      target/alpha: Do not leak softfloat flags from the VAX helpers
      target/alpha: Flush tiny results to zero after rounding
      tests/tcg/alpha: Add a test for underflow and flush to zero
      target/alpha: Keep SWCR trap disables after a direct FPCR write
      target/alpha: Prefer the NaN in Fb when both operands are NaNs
      target/alpha: Match the kernel's tininess for denormal operands

Philippe Mathieu-Daudé (2):
      docs/devel/tcg-icount: Describe translator_io_start()
      accel/tcg: Swap victim TLB full entries under the TLB lock

Showta Ishizaki (2):
      target/alpha: Report the FEN fault at the faulting instruction
      target/alpha: Check FEN for FTOIT and FTOIS

 include/fpu/softfloat-helpers.h  |   5 +-
 include/fpu/softfloat-types.h    |  23 +-
 target/alpha/cpu.h               |   1 +
 accel/tcg/cputlb.c               |   3 +-
 target/alpha/cpu.c               |  20 +-
 target/alpha/fpu_helper.c        |  90 ++++-
 target/alpha/helper.c            |  25 +-
 target/alpha/translate.c         |  10 +-
 target/alpha/vax_helper.c        |  60 +--
 tests/tcg/alpha/test-cvttq.c     |   6 +-
 tests/tcg/alpha/test-underflow.c | 161 ++++++++
 docs/devel/tcg-icount.rst        |  16 +-
 fpu/softfloat-parts.c.inc        |   7 +-
 fpu/softfloat-specialize.c.inc   |   2 +-
 tests/tcg/alpha/float_convd.ref  | 792 +++++++++++++++++++--------------------
 tests/tcg/alpha/float_convs.ref  | 512 ++++++++++++-------------
 tests/tcg/alpha/float_madds.ref  |  56 +--
 tests/tcg/alpha/meson.build      |   1 +
 18 files changed, 1031 insertions(+), 759 deletions(-)
 create mode 100644 tests/tcg/alpha/test-underflow.c

