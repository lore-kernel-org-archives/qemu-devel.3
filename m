Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84B9606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 03:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HFirdwLg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbUle-0006AJ-4Z; Wed, 09 Dec 2026 22:24:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbUlb-00069f-1G
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 22:24:23 -0500
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbUlY-0006ez-R5
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 22:24:22 -0500
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b4d07494b0so5955507b3.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 19:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796873059; x=1797477859; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Y0eEAd6UueU0qmQ1o3u5rVqHBx18ueNR3uRt5wUWQic=;
 b=HFirdwLg4x/PKU0cLbUKrXcD6XnF7Y+Z5RARsOvpgBpiRs33tvqGXym1a7/Ypwk1yG
 7jkQkYY+oAaxzrWFvwOgj9ZMh8KelB1FWzyTxdutFmZFxS6bCYfC/rEidZ3nBzm2YsXW
 /6NpsM6wlF//RbwsTeNX5wO4ZYqwNpjePD3VsTlY3AcdJeDdhy+R2CEJzD2+xOD3M41n
 mkWQgTJ5e7mtADVJb7A/8dObPdDbAvNmIMJOS7vQQQuxbfRpKWp8ix8nQG0QkycH2oCo
 8xFOF+4PzoQxYke8qokVfxDqSs2fg511oydqViOmxiKQ8tZ3KmF+21hH45h6JnceexFe
 AQ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796873059; x=1797477859;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Y0eEAd6UueU0qmQ1o3u5rVqHBx18ueNR3uRt5wUWQic=;
 b=p/tvI4vZG8liMtlirWxItWWTMb8Wr7SYXmKeKTtZogeUb2XKJN9I1K0Hy7tmcloLQX
 Ai9i4oV6aAeAbwG/uQv3FT/qMkHx3JK4hDNCB6gcncu8KmsEUuje0WARQr2KurKGAfJS
 bSqGlQwfnxtKoGYJFGOJt6Cq04++ogjJby6I/Jwq5M8NhTozT7t2VVLmJzba9sP9CWPY
 84zwRJvw+kEUc4XrwcysM/utA2GTfOurD94hdevW880hT+7gHXU/d61P4UhkTWsV3FAS
 +DhHqSRTw7nUGS6CY2Cef2q6IqIQjq+qbiAtp7F/WFntQ5SV8o8TRCT2Qp7edIjBrt+g
 BOPA==
X-Gm-Message-State: APuU4Z+CBf9+coZExtd0kat/sd4YS43qqeKZmB9+Il96Lrsu0/8NF8yv
 JjbiNfrZa7hR5qcSwLJ30hD4s5s0KaJRK5Zccc3AcklAlggxyjlpoySL4cmB8FHB
X-Gm-Gg: AZFdTZcmhILwOSxWEg25KUNn2iaWeWHJn7yMeL+nZ34KF1pxKpwOwstfonAfMCMFvjY
 kc6eI8H9t/OnJSqBS8R9PaC+UHnXCFJmHNxeVOttcpQJJH51wLCH4WyKhXeV2xCrdRJzgVHbVXe
 OfQP1q1Lu7HLmkee2U8xMJ1dgn2EkULkOVGOQSnMNBQ9fBksrb8q5so8Q3NBWUXYHuxQryrJaxL
 4/lXRNJ0DBIYs6I7BUzXY2OVy/O0oES4b5u3GnlESZck/FfnlCxj4ggm97ZemnDj8O264x98hqJ
 VKkZ2uQrpoI1Phpr4+G2AnBD+XrEw3qVJLiyH7Ex3nF1/nuULJUk8kl9i0Vo+dXMdAjzlywAED9
 L28D2nxUTVCnVu9+KTNC8G0DJdfHrHfgRy7E8MUdqI6ClkJQR9aLy/OOftJICou4R1V7wOUkonX
 1k0gZikVoWycTiPVPqJg2YbqTuhyErBSCWuSndk0efWCD3iNoA/fT3pj6KbNMYWfWSRdgUI2iog
 VVDn4XLMMKt6Qz02iZuiBoAJCy42uU1bbcNEn+YkNH8n0wUT5/ZSSS3UsFxOnO9W1Uo1FLoulce
 wy1Uau51o2KkLhwh35CHdDFSrgm3LFOeeP9KabRZqGwP8bpJJFHIRMmBXhQ1JgXd3QtKhbz0jwC
 XNPD7UitPGSX3Ow+qLCE37ytGcexsNRW5XP7XO5lOqA==
X-Received: by 2002:a05:690c:305:b0:8b7:329c:9a79 with SMTP id
 00721157ae682-8b7486cc6cdmr7176317b3.19.1796873059240; 
 Wed, 09 Dec 2026 19:24:19 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b736827f58sm18707157b3.44.2026.12.09.19.24.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 19:24:18 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v5 0/5] target/alpha: Fix FPCR exception status and underflow
Date: Wed, 09 Dec 2026 22:24:17 -0500
Message-Id: <20261209-alpha-fpcr-status-s-v5-0-84a97754bfa1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33PwW7DIAyA4VepOJcJnABJT3uPagdjoEFqmwiyq
 FOUdx/tZVGU9fhb8md5Ztmn6DM7HWaW/BRz7O8l1PHAqMP7xfPoSjMQoKWQwPE6dMjDQInnEcf
 vzDNXVlENRgAFYmVzSD7Ex0s9f5XuYh779PM6Msnn9L03SS64JeMDaqe0aD8vN4zXD+pv7OlNs
 Db0vgHFqI1srScBtrJbo1oZUO0bVTGMkzIg2QaV2Br1nwGi/f8XUuika4xG16yNZVl+ATt6LWC
 CAQAA
X-Change-ID: 20261012-alpha-fpcr-status-s-5b5c42702cfc
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Matt Turner <mattst88@gmail.com>, qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6914; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=mthCq6I7fvEA2VeIaAODyOteobkVba+fXVvb4rNn9pE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKlpBMf3Xrv7XHzTv/P9MzCMxccHPcscuKaz7mxRO3Ze
 52G5At1HR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHNN7mdGhrv3GL7prc
 lMS80tL2vOWnOeuzLPTfNHMUNUwjmeM+63eBj+8B5YfHXu+d0Tq7a1Oazoj99133v7iXuTHzlIt
 nw5+zkknA0A
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::1131;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x1131.google.com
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

Earlier today I sent v4 of this series as "[PATCH 0/3]", without a
version, and from the wrong branch: it dropped the CVTTQ/SV patch and
the reference file updates, so the tcg float tests failed. Please
ignore it. This v5 replaces it.

Fixes for the FPCR exception status and for results near the smallest
normal, and for the choice between two NaN operands. I found patches
1 and 3 running glibc's math tests under linux-user, and patches 2, 4
and 5 by comparing against an AlphaServer ES47 (EV7).

Patch 1 makes insns with software completion record masked exceptions
in the FPCR, as 471d493047 intended. Without it arithmetic never sets
FE_INEXACT in -mieee code. It applies on its own and is a stable
candidate; the patch notes what a backport to 11.1 and earlier needs.

Patch 2 reports integer overflow in CVTTQ/SV and CVTQL/SV as invalid
in linux-user, as the kernel's software completion does.

Patch 3 drops underflow for a result that rounds up to the smallest
normal: Alpha does not raise it there and softfloat does. With a
denormal operand in linux-user it keeps softfloat's underflow, which
matches the kernel's software completion since Linux commit
b74843b38da8.

Patch 4 makes insns without /U, or with FPCR.UNDZ and UNFD set, flush to
zero after rounding. The hardware delivers a result that rounds up to
the smallest normal, and flushes a tiny result to +0 with underflow and
inexact; qemu flushed both and raised nothing.

Patch 5 returns the NaN in Fb when both operands are NaNs, as the
handbook says and the hardware does, instead of x87's larger
significand. This resolves a TODO from 8403a5015c.

Patches 1, 2 and 5 regenerate the Alpha float_convd, float_convs and
float_madds reference files, which were generated from QEMU and encode
these bugs. With the series, the tcg-alpha-linux-user float tests pass
at each patch, and all three print the same output under qemu as on
the ES47 running Linux 7.4-rc1. I built the test binaries
natively on the ES47 with -mieee, as Debian's cross compiler defaults
to; under master they reproduce the existing reference files exactly.

A test of 164 cases near DBL_MIN and FLT_MIN (add, sub, mul and div,
all four rounding modes, with and without /U, with FPCR.UNDZ and UNFD
set directly or through IEEE_MAP_UMZ, and with denormal operands) gives
the same results and exception flags under qemu as on the ES47. Under
master, 138 of the 164 differ. A test of 140 cases with two NaN
operands, or one NaN and 1.0, also matches (ADDT, SUBT, MULT and DIVT
with /SU, ADDT/SUI, and ADDS and MULS with /SU); without patch 5, 35
differ.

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
patch 4. These numbers are from v4, which lacked patches 2 and 5.
v3's run, which included patch 2, also had no failures, and patch 5
changes only which NaN payload is returned.

Tested with linux-user; qemu-system-alpha builds at each patch.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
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
Matt Turner (5):
      target/alpha: Record masked exceptions in FPCR for /S insns
      target/alpha: Report integer overflow as invalid in linux-user
      target/alpha: Determine tininess from the delivered result
      target/alpha: Flush tiny results to zero after rounding
      target/alpha: Prefer the NaN in Fb when both operands are NaNs

 target/alpha/cpu.c              |  16 +-
 target/alpha/cpu.h              |   2 +
 target/alpha/fpu_helper.c       |  87 ++++-
 tests/tcg/alpha/float_convd.ref | 792 ++++++++++++++++++++--------------------
 tests/tcg/alpha/float_convs.ref | 512 +++++++++++++-------------
 tests/tcg/alpha/float_madds.ref |  56 +--
 tests/tcg/alpha/test-cvttq.c    |   6 +-
 7 files changed, 764 insertions(+), 707 deletions(-)
---
base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
change-id: 20261012-alpha-fpcr-status-s-5b5c42702cfc

Best regards,
--  
Matt Turner <mattst88@gmail.com>


