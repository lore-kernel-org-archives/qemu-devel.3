Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45252606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulBhFmY5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdKHZ-0007EI-3E; Mon, 14 Dec 2026 23:36:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHV-0007DJ-Hu
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:36:53 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdKHT-0001LH-2j
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 23:36:53 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b724a664ebso3527997b3.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 20:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797309409; x=1797914209; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=A3XoseswD5KOJYWxIbG57FC3rZPjL2CWIrRl2UsL2gE=;
 b=ulBhFmY5NB4NQ/uo1Zmy5VtDKim4Dt2mx7pSQJI2EugOWSA1FPOPMmeHsKLj/9KN8v
 sYAGAEXP3d8SZ+tGpN/3eSsOcap7JXqlVBBda3/FBbbNbG40o12wVqTb9sjj+Yxd/TLi
 AoZiub6BbN+kbHT13DLYAbqo7lnpyjRTyHJ2YE2zh1l23BcjUiQvXrYk1hH6SzXHjEaX
 ZPLueRkpl9LMte9NTFexFzHDAY4TlwEYbJGbWh8SIMcRtww2+FUhXqRyScpX1bRoyQnJ
 jItEnt1NuDkMx5WFuqc751DFKUB21OBuvl/IRDTWFAcaFG1XGVpUacy/VWlYXDjFEfnt
 cBkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797309409; x=1797914209;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=A3XoseswD5KOJYWxIbG57FC3rZPjL2CWIrRl2UsL2gE=;
 b=RnNw9A6hb/33LenThfoP80UvQ0Zx4bHFbkmeOKtvycjYy4bSwIevHG3GZD3UObbY3P
 c/MtEL+DAJ3UtmMlh/B4pltsho+RZ5WKIbKCNKfLM2H4y6U7XrtCy9z3BpRIpbGNrBS2
 WRMjJT7AiXfY+fkzjcIluy1X8Nc3Hh/oGCOchbH50njpXf7xn+fG4t8cOOEQXrHTWB7b
 MYLi5b7ueagRkFleeaMbxE78oWSZIJkQnCSrbKiFZEkjXdyeJXAgN1R4AcXNvQ6x4zCG
 OFT8+I5SVx0GaObQGPoV7rHnWK1gjrsUFrdBv2QuF6Dlg4mGCddacYcXjPN2iRnji1OB
 TPVQ==
X-Gm-Message-State: AB4q+uGT9VlkNqcGq9qylYj6AB8qqWbqm0w6rZ1mdBliE4IQlIVAkUkc
 7xqpcGMNg2mQ96VvdQup0PIHOx3f03j3Qrm/QOSNi8mPu1RtLPUc2GJHVX5u4RFERH0=
X-Gm-Gg: AZFdTZeXt/aikTByejYRwAFRz/in1Ahfhi7zj9YxHDFTCjwySAERcQ5xteC9O6AbWqW
 hWYO+q+rdgWMoXnQnRFlclhIOaLAw93KnZr354evfaUE47dWnPXGv4FU7WOTk8S6NRZUrHuqd59
 9krLQC4rfc61DXNQlqBCou6geCrN60EY/R+ffmnQqOGGNhSkObPiF7I5qBpRzRIa+xToZQB4GVN
 4zlR3qzPZH96JWAxU1ab6EoP9lqbR15opzEqkEqQImMXHXO6ZleNgvxJK2MmgY4y5vmsH/gdBEy
 Nvn9SNqFMbhFgjvCZsn7tSaLdjZ3BA6OwV0wz9QoSt+JU0OTVgwqWoP87uiZCjz4aj5FZZeLmUG
 oYEVxjajfTPsUkFD5X7p+ORvpzKFagLStc81FM69lO6edZTZb0c/Vnj0Ug3NBu/Nzyp9wlzhKVQ
 34HO1bbU4WVGnl6Hc9EvWkgAULIg9kcgeY1XgaI9qfanwknSgtSGu6+60EifYKsWO1UnGRrHzN1
 W/aCp0Fqzstx6UJhdiDiRwZHVGEt8pG2GGTFosERkWRY/ZIv5lffhhnOs/pm640dNi17S8MWApp
 mQnSQObH5PKMBy7MTR2frOX2BDhn2grnSZBs72fxkssRtgSD5PBMOEQGwHjwvqek1DTA0Lh6f9Q
 qJvvm6o8gGvAstl69ATGvfgAd31xPHHJDwZKy1KonzlYsAl3FCo5KoH9wNZkIX/w=
X-Received: by 2002:a05:690c:30e:b0:8b7:ae31:1dc8 with SMTP id
 00721157ae682-8b7ae3123bamr536667b3.18.1797309409021; 
 Mon, 14 Dec 2026 20:36:49 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8486adasm3688267b3.41.2026.12.14.20.36.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 20:36:47 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v6 0/9] target/alpha: Fix FPCR exception status and underflow
Date: Mon, 14 Dec 2026 23:36:43 -0500
Message-Id: <20261214-alpha-fpcr-status-s-v6-0-01a5c85b22b9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43PzWrDMAzA8VcpPtfFVvyR7LT3GDvIst0Y2ibYW
 dgoefe5vTSEbvT4F+gndGUl5BQKe9tdWQ5zKmm41DD7HaMeL8fAk6/NQICRQgLH09gjjyNlXia
 cvgovXDtNCqwAisTq5phDTN939eOzdp/KNOSf+5FZ3qb/e7PkgjuyIaLx2oju/XjGdDrQcGY3b
 4a1YZ4bUA1lZecCCXCN2xrNyoDmudFUw3opI5JrUYutoR4GiO7vX0ijl761Bn27NfQLhq5Gq7C
 zVisXUa6NZVl+Af73P3vGAQAA
X-Change-ID: 20261012-alpha-fpcr-status-s-5b5c42702cfc
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Matt Turner <mattst88@gmail.com>, Aurelien Jarno <aurelien@aurel32.net>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8925; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=y+CGVb0v4ZdBM3ZTdThJg7yLPlA6H9KATSaD2XybzsY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVDt85YHel06D58nkXVaOShP3m/mv7btsUTXjItu++a
 anIimddHR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHONymyGf+p+nSV3W9
 ceNBY+9Sk0wHHv2qWLVy6SdJx+QJ7hVlWDzQ5GhhsV6x8IVez8/EHJIq5CzNnh5F7TR9K/v5703
 B23/FTGImYA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x112b.google.com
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

Fixes for the FPCR exception status and for results near the smallest
normal, and for the choice between two NaN operands. I found patches
1 and 5 running glibc's math tests under linux-user, and patches 2, 7
and 9 by comparing against an AlphaServer ES47 (EV7).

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

Patch 9 returns the NaN in Fb when both operands are NaNs, as the
handbook says and the hardware does, instead of x87's larger
significand. This resolves a TODO from 8403a5015c.

Patches 1, 2 and 9 regenerate the Alpha float_convd, float_convs and
float_madds reference files, which were generated from QEMU and encode
these bugs. I built the test binaries natively on the ES47 with -mieee,
as Debian's cross compiler defaults to; under master they reproduce
the existing reference files exactly, and with the series all three
print the same output under qemu as on the ES47 running Linux 7.4-rc1.

On Linux, an insn with a denormal operand traps for software
completion unless DNZ is set, and the kernel's math-emu detects
tininess after rounding, ignores UNDZ and flushes only if the program
set IEEE_MAP_UMZ. v5 modeled that in linux-user with checks in the
alpha helpers, which Richard asked to avoid. v6 leaves it out, so
linux-user follows the hardware for denormal operands too.

With v5, a test of 164 cases near DBL_MIN and FLT_MIN (add, sub, mul
and div, all four rounding modes, with and without /U, with FPCR.UNDZ
and UNFD set directly or through IEEE_MAP_UMZ, and with denormal
operands) gave the same results and exception flags under qemu as on
the ES47; under master, 138 of the 164 differ. I have not rerun it for
v6, whose denormal operand cases follow the hardware rather than the
kernel. A test of 140 cases with two NaN operands, or one NaN and 1.0,
also matches (ADDT, SUBT, MULT and DIVT with /SU, ADDT/SUI, and ADDS
and MULS with /SU); without patch 9, 35 differ.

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

To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Cc: Aurelien Jarno <aurelien@aurel32.net>
Cc: Peter Maydell <peter.maydell@linaro.org>
Cc: Alex Bennée <alex.bennee@linaro.org>

---
Matt Turner (9):
      target/alpha: Record masked exceptions in FPCR for /S insns
      target/alpha: Report integer overflow as invalid in linux-user
      fpu: Make the tininess detection mode an enum
      fpu: Add float_tininess_after_formatting
      target/alpha: Determine tininess from the delivered result
      target/alpha: Do not leak softfloat flags from the VAX helpers
      target/alpha: Flush tiny results to zero after rounding
      tests/tcg/alpha: Add a test for underflow and flush to zero
      target/alpha: Prefer the NaN in Fb when both operands are NaNs

 fpu/softfloat-parts.c.inc        |   7 +-
 fpu/softfloat-specialize.c.inc   |   7 +-
 include/fpu/softfloat-helpers.h  |   5 +-
 include/fpu/softfloat-types.h    |  21 +-
 target/alpha/cpu.c               |  20 +-
 target/alpha/fpu_helper.c        |  64 +++-
 target/alpha/vax_helper.c        |  60 +--
 tests/tcg/alpha/float_convd.ref  | 792 +++++++++++++++++++--------------------
 tests/tcg/alpha/float_convs.ref  | 512 ++++++++++++-------------
 tests/tcg/alpha/float_madds.ref  |  56 +--
 tests/tcg/alpha/meson.build      |   1 +
 tests/tcg/alpha/test-cvttq.c     |   6 +-
 tests/tcg/alpha/test-underflow.c | 119 ++++++
 13 files changed, 927 insertions(+), 743 deletions(-)
---
base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
change-id: 20261012-alpha-fpcr-status-s-5b5c42702cfc

Best regards,
--  
Matt Turner <mattst88@gmail.com>


