Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55713606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NMUmpb7s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdboU-0006gl-9D; Tue, 15 Dec 2026 18:20:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboR-0006f0-IE
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:03 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboO-0005PA-Se
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:03 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67c24619b19so1327629d50.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376799; x=1797981599; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Bg+17d0M1SxPD6OVE0fCFTsRABUOiawIlKZqPkqd4aQ=;
 b=NMUmpb7sFDS48qHtRI3XM+Wf4RHKdFgKzksZVlhucCBUYgkY1AeXKseETUSeHbKrd6
 KNYAE19Txr2T00RgXcfYfwd7Jbho/pTih8WE1ryHsDnRbYsQvQozOCJ5afagPvnAPumL
 ET9z7qr/MXYG7nnbAOkTqu/UK594ZnRo6Abw5BEnpCRxQPWk7/UXAUubQOkS0yQbw4+C
 LgmpHI4vdaAXRMprJemCVC2YBwluBmEStxBt/SFAsPjpIUk7vMHvs2AHZQEvThSMZXpC
 g1ytxEyCLH57czhrtGQqiG48t81NyEQgq8Pxlv4zSU4EyU6GkXj0N8hNCnPNDEEvsD3V
 6cig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376799; x=1797981599;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Bg+17d0M1SxPD6OVE0fCFTsRABUOiawIlKZqPkqd4aQ=;
 b=jtyThWQeWtTCXHRErueHsfFJafn6yH5z1IpmDPbRf+Hrb6DvcLOnGI2aL0p/Q+RpUY
 s+LBg8BeqQLF38qWD6G0GtlWDq9S5XCy/yKYbWzU+FoBekaQqQYFWcrQGIMtW/hsfbnu
 Zhng+Q3UJ7F4VEAFPUTVg4TisBVpquKUr4FnoxTeyVwAbKokRICYz4qU4l8LbIp5MsMz
 4Dhh6vG36wqCxa1i9UFfjvsx+EXXhDcC9DA9tM/RCRQB0qK2MwKQie2ni29ZXyb3wKNT
 yXniC5GOziqaMPqG3ZDkxBa4wdFy29z7mwu6/0IBDuGutWUuTnvlPCjMXI5Zhw3WbHuO
 9tlg==
X-Gm-Message-State: AB4q+uG4jnRmp8qLhn9/EJrBUlBg9hxtk2QdBbCBqoLlhlGzv8L3XvE+
 GgnuTbnulINRpLL+n+wEhUKRolagaosWs3kHaT3n0gT3q240SHLy+TobQg35Q5pFLiwhXg==
X-Gm-Gg: AZFdTZe6UITr3Q7wpdT/9vd3dImBEBmbglkfsVbCAbBTJtPGPyVMnmBTuSXQyyycTOY
 XHuFBCErpFFsLv4rwUtp8O9dp8DFmhgoveIhW2yz0bNYHa0sZLPRf/C++PHxshJBK+PIbldLwMF
 L/uYUd6ByZjAiEA+CvVPkzl63Wxe8v+5pacuOUl73R3loMcYllPVchtzXbIg0wmsQk9l2xw+hai
 9KRn3fmbefdiwn8+L8QUHrg7bCfNJdxtuETVCMWxMQUy2TAHB88fFI6pyOs1mFHqijpJ6vqFz3X
 DgrBwWDaWNaPxIItHwP/8gp7DmsXf6pSeClefb9l25p8B3CzHE++4RlcNriX3oRIIPMeAi2ceIS
 clMgMQs625M4dp4nZKkPljSwe6QXxWpsC0uXyR+UjLc075+T5Mnae0GkSMEaiys9I5toV0VyFXP
 iegSEghXsmaY3bOqqZ10FDhbX1lEhpt6QA0ohKOKwUi6fJqPh30MSxt40o3Hcfs6aQg8WlyZEFg
 983VubYUKsXf9bktiQnhmZhK5JDxCT6URMnCCGw+lnfY4dayVQfj9Vo9gFKJXm6CRVcAd3TO4Vc
 VuXy7U4WEN8b9idqm8/kRTif1DXhWTGVXkii0OLFi562uOmu57dubrGLR28ehZKoveUOmm7pVTl
 1iXa4F+7t0eX+qtQusv4xrjM5GH3Q9hvBc1f7EruZkX0a8EmFb+QJCnbzQotaNZPAkz4GBKi2q4
 iS/dvoW8/d
X-Received: by 2002:a05:690e:b8a:b0:67d:b751:650e with SMTP id
 956f58d0204a3-680a44a68b0mr316092d50.41.1797376799391; 
 Tue, 15 Dec 2026 15:19:59 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-680953a8d7esm1276369d50.14.2026.12.15.15.19.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:19:58 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v7 00/11] target/alpha: Fix FPCR exception status and underflow
Date: Tue, 15 Dec 2026 18:19:56 -0500
Message-Id: <20261215-alpha-fpcr-status-s-v7-0-9724d5f78f6c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43QTU7DMBAF4KtUXmNkT/yTdMU9EIvx2G4stU1kh
 whU5e643RCigFi+keZ7mrmxEnIKhR0PN5bDnEoarjXYpwOjHq+nwJOvmYEAI4UEjuexRx5Hyrx
 MOL0XXrh2mhRYARSJ1c0xh5g+HurrW819KtOQPx8ls7xP//ZmyQV3ZENE47UR3cvpgun8TMOF3
 b0Z1obZN6AaysrOBRLgGrc1mpUBzb7RVMN6KSOSa1GLraG+DRDd77eQRi99aw36dmvofxi6Gq3
 CzlqtXES5NczKkGrfMNUQEjW12gG4Hz9dluULWx7U7QoCAAA=
X-Change-ID: 20261012-alpha-fpcr-status-s-5b5c42702cfc
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=10449; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=HdkeM3/gci1PNSBzgW3Gh3JHRc5EGoJTWDMBq8bd1rQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVT8t+W+JqJSnnacU8x8tgelY7R9unlyZSL3ZeWtjN0
 bo5Pqmg4yMLgxgXw0wxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jOIhcnoMGpnFxaWpRbppBUUOefkliSWZ+XnFevkFqXkF6QV6aZlpJRkZ+UXFqUAj9PJSS0x
 dHd2MDA1MLB0tzJwsHE1NnJ2dDJ3cHB2dXZ2MLM1NDJwtHU1cLc0ZuDgFYK4JzmVkWD7PNU7ctX
 k25+XNbv9kIp8z9Llc83ws3GjFx5mUenODE8M/PTdGI7cZ7UI8vWcfzYg5rRbs/z/kb0Gdcl5J+
 jO5qnVsAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=mattst88@gmail.com; helo=mail-yx1-xb136.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes for the FPCR exception status and for results near the smallest
normal, and for the choice between two NaN operands. I found patches
1 and 5 running glibc's math tests under linux-user, and patches 2, 7
and 10 by comparing against an AlphaServer ES47 (EV7).

Patch 1 makes insns with software completion record masked exceptions
in the FPCR, as 471d493047 intended. Without it arithmetic never sets
FE_INEXACT in -mieee code. It applies on its own and is a stable
candidate; the patch notes what a backport to 11.1 and earlier needs.

Patch 2 reports integer overflow in CVTTQ/SV and CVTQL/SV as invalid
in linux-user, as the kernel's software completion does.

Patch 3 turns softfloat's tininess setting into an enum, with no
functional change, and patch 4 adds float_tininess_after_formatting: a
result is tiny only if, rounded to the destination format, it is below
the smallest normal.

Patch 5 uses it for Alpha, which does not raise underflow for a result
that rounds up to the smallest normal, while softfloat did.

Patch 6 makes the VAX helpers clear the softfloat exception flags,
which they share with the IEEE helpers and never report. Patch 7
depends on it: a flushed VAX result would otherwise zero the result of
the next IEEE insn.

Patch 7 makes insns without /U, or with FPCR.UNDZ and UNFD set, flush to
zero after rounding. The hardware delivers a result that rounds up to
the smallest normal, and flushes a tiny result to +0 with underflow and
inexact; qemu flushed both and raised nothing.

Patch 8 adds a tcg test for patches 5 to 7.

Patch 9 makes linux-user keep the SWCR's trap disables when a program
writes the FPCR directly. Linux sends SIGFPE for an exception on a /S
insn only if the SWCR enables it; qemu sent it whenever the FPCR's
disable bit was clear.

Patch 10 returns the NaN in Fb when both operands are NaNs, as the
handbook says and the hardware does, instead of x87's larger
significand. This resolves a TODO from 8403a5015c.

Patch 11 handles denormal operands in linux-user. On Linux, an insn with
a denormal operand traps for software completion unless DNZ is set, and
the kernel's math-emu detects tininess after rounding. Using after
rounding for all of linux-user would undo patch 5: with normal operands
the hardware completes the insn itself and the kernel never sees it. So
patch 11 uses after rounding only for a multiply, divide or CVTTS with a
denormal operand. A tiny sum or difference is exact, so add and subtract
are not affected. The kernel also ignores UNDZ for these insns; that is
not modeled.

Patches 1, 2 and 10 regenerate the Alpha float_convd, float_convs and
float_madds reference files, which were generated from QEMU and encode
these bugs. I built the test binaries natively on the ES47 with -mieee,
as Debian's cross compiler defaults to; under master they reproduce
the existing reference files exactly, and with the series all three
print the same output under qemu as on the ES47 running Linux 7.4-rc1.

With v5, a test of 164 cases near DBL_MIN and FLT_MIN (add, sub, mul
and div, all four rounding modes, with and without /U, with FPCR.UNDZ
and UNFD set directly or through IEEE_MAP_UMZ, and with denormal
operands) gave the same results and exception flags under qemu as on
the ES47; under master, 138 of the 164 differ. I have not rerun it
since v5. A test of 140 cases with two NaN operands, or one NaN and 1.0,
also matches (ADDT, SUBT, MULT and DIVT with /SU, ADDT/SUI, and ADDS
and MULS with /SU); without patch 10, 35 differ.

glibc's math tests (make check subdirs=math), run under linux-user
with v4 of this series:

            PASS  FAIL  XFAIL
  master    1401   110      1
  series    1511     0      1

Nearly all of the failures on master are 'Exception "Inexact" not
set'. The XFAIL is test-float32x-float64-div. On master it fails for
missing inexact; with the series it fails only the four
div_{upward,downward}_double cases that glibc expects to fail on
Alpha. The math tests are built with -mieee, so they do not exercise
patch 7.

Tested with linux-user. qemu-system-alpha builds at each patch.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Changes in v7:
- Patch 3: keep the tininess field one bit wide, and leave widening it
  to patch 4, as Philippe suggested.
- Patch 4: widen the field to two bits and note the unused value, as
  Philippe suggested. Compare s->tininess directly instead of adding
  get_tininess_after_formatting(), as Richard suggested. Say that only
  roundAndPackFloatx80() ignores the new mode, not all of floatx80.
- Patch 5: drop the paragraph on linux-user and denormal operands,
  which patch 11 now handles.
- New patch 9: keep the SWCR's trap disables after a direct FPCR
  write. The test cases in patch 11 hit this.
- New patch 11: detect tininess after rounding for a multiply, divide
  or CVTTS with a denormal operand in linux-user, following Richard's
  question on v6 patch 5. Setting after rounding in alpha_cpu_initfn
  would undo patch 5 for normal operands, which never reach the
  kernel. It comes last, so the rest of the series can be applied
  without it.
- Add Philippe's Reviewed-by to patches 3 and 4, and Richard's to
  patches 6, 7 and 8.
- Link to v6: https://lore.kernel.org/qemu-devel/20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com

Changes in v6:
- New patches 3 and 4: add float_tininess_after_formatting to fpu/,
  as Richard suggested, instead of checking the delivered result in
  alpha's fpu_helper.c.
- Patch 5: select float_tininess_after_formatting in
  alpha_cpu_initfn.
- New patch 6: clear the softfloat flags in the VAX helpers, which
  patch 7 relies on.
- Patch 7: keep a set_float_ftz_detection() call, now
  float_ftz_after_rounding, and drop insn_flush_to_zero. The helpers
  only check float_flag_output_denormal_flushed: they return +0 and
  raise underflow and inexact.
- Patches 5 and 7: drop the CONFIG_USER_ONLY handling of denormal
  operands.
- New patch 8: add tests/tcg/alpha/test-underflow.c.
- Patch 2: add Richard's Acked-by.
- Patch 9: add Richard's Reviewed-by.
- Link to v5: https://lore.kernel.org/qemu-devel/20261209-alpha-fpcr-status-s-v5-0-84a97754bfa1@gmail.com

Changes in v5:
- Restore patch 2, which v4 dropped. Retitle it "Report integer
  overflow as invalid in linux-user", since it also covers CVTQL/SV,
  which the ES47 reports the same way.
- Patches 1 and 2: restore the float_conv{d,s}.ref updates, which v4
  also dropped. The tcg float tests failed with v4.
- Patch 3: check for a denormal operand only for CONFIG_USER_ONLY
  again, as in v2 and v3. v4 lost this.
- Patch 1: add Richard's Reviewed-by from v1, and a note on
  backporting to 11.1 and earlier.
- Patches 3 and 4: test for a denormal operand in a single
  CONFIG_USER_ONLY block that returns early. Richard reviewed patch 3
  in v2; the logic is unchanged since then, but the code was
  restructured in v4 and here, so I have not kept the tag.
- New patch 5: prefer the NaN in Fb, which also makes float_madds
  match the ES47.
- Link to v4: https://lore.kernel.org/qemu-devel/20261209-alpha-fpcr-status-s-v1-0-c5ad1d876ad8@gmail.com

Changes in v4 (sent without a version in the subject):
- Patch 3: replace the normal argument to soft_to_fpcr_exc with
  s_result() and t_result() helpers, called only from the S and T
  format add, sub, mul, div and cvtts helpers. I dropped Richard's
  Reviewed-by from v2 because of this.
- New patch 4: flush tiny results to zero after rounding.
- Patch 1: add Cc: qemu-stable.
- Test against an ES47 running Linux 7.4-rc1 and rerun glibc's math
  tests.
- Rebase on master.
- Link to v3: https://lore.kernel.org/qemu-devel/20261023-alpha-fpcr-status-s-v3-0-7d11facb8a50@gmail.com

Changes in v3:
- New patch: report invalid for an overflowing CVTTQ/SV in linux-user,
  found by comparing against hardware.
- Update tests/tcg/alpha/float_conv{d,s}.ref, which encoded the bugs.
  They now match an ES47.
- Tininess patch: update the commit message for Linux commit
  b74843b38da8, which makes math-emu determine tininess after rounding.
- Rerun glibc's math tests against current glibc master.
- Rebase on master.
- Link to v2: https://lore.kernel.org/qemu-devel/20261016-alpha-fpcr-status-s-v2-0-4719bec02b3b@gmail.com

Changes in v2:
- Tininess patch: fold the underflow check into soft_to_fpcr_exc, which
  now takes whether the delivered result is normal, instead of adding
  soft_to_fpcr_exc_tiny.
- Tininess patch: check float_flag_input_denormal_used for
  CONFIG_USER_ONLY only.
- Link to v1: https://lore.kernel.org/qemu-devel/20261012-alpha-fpcr-status-s-v1-0-bc7efa6d5609@gmail.com

---
Matt Turner (11):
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

 fpu/softfloat-parts.c.inc        |   7 +-
 fpu/softfloat-specialize.c.inc   |   2 +-
 include/fpu/softfloat-helpers.h  |   5 +-
 include/fpu/softfloat-types.h    |  23 +-
 target/alpha/cpu.c               |  20 +-
 target/alpha/fpu_helper.c        |  90 ++++-
 target/alpha/helper.c            |  18 +-
 target/alpha/vax_helper.c        |  60 +--
 tests/tcg/alpha/float_convd.ref  | 792 +++++++++++++++++++--------------------
 tests/tcg/alpha/float_convs.ref  | 512 ++++++++++++-------------
 tests/tcg/alpha/float_madds.ref  |  56 +--
 tests/tcg/alpha/meson.build      |   1 +
 tests/tcg/alpha/test-cvttq.c     |   6 +-
 tests/tcg/alpha/test-underflow.c | 161 ++++++++
 14 files changed, 1005 insertions(+), 748 deletions(-)
---
base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
change-id: 20261012-alpha-fpcr-status-s-5b5c42702cfc

Best regards,
--  
Matt Turner <mattst88@gmail.com>


