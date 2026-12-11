Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E62606A33C
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l+Qm60t4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc5w6-0007DN-HE; Fri, 11 Dec 2026 14:05:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xc5w1-0007Cb-OM
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 14:05:38 -0500
Received: from mail-ua1-x932.google.com ([2607:f8b0:4864:20::932])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xc5vy-0001cD-SH
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 14:05:37 -0500
Received: by mail-ua1-x932.google.com with SMTP id
 a1e0cc1a2514c-9828fee1b4bso376257241.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 11:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797015933; x=1797620733; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QVW5un8I1u1Ux5DUDxuiM7jVkMsRsnAWiltyNIHAp2M=;
 b=l+Qm60t4zM5XbRmep3GGtowFFap6J51RUgigFTE6EL/rX7hhl1nrXaD6FhxHD0sP9p
 VmO6pNHgi0uv+OLx+JtylnaDMXzVzI/N38LBGeix4HeUhqP1Yjp09Tqant9O8FczNnRg
 lmx4PE55ijx4N7RCxlJ9Abintr8hccbAXJrOE2BajI4glJw5UCV4YtsfS5DE/VmYd8lU
 4XHR8spJv1GN9XjekMxZEXMQ1VvFsmnze5upvJlJf37dnkK8ORd2gH8bHGC6TKh6Fmdy
 m0+UWH0MOSRnNaSPlW9i6yvXBYJFvmcsnEXTKVe9OGHHXnmEq3Idy26o8I2w/+eWQ7ZL
 nGLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797015933; x=1797620733;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=QVW5un8I1u1Ux5DUDxuiM7jVkMsRsnAWiltyNIHAp2M=;
 b=pRQm6kcTZVZFU0tl56mh8yRuEyHeZIDee8it4b0Nzs9VPhD8sLyscNEJYFeRiXSLvj
 laocfdBJ8fd+ahB9CNRlmhPyrkm+VD/P3PNO452fkbJSGxoMwEu1tQMTuFf9YeRAspUM
 a3UlRRtJ2IwrrXMgg7c7bTR9Bb/ToiY5F7X/0ueEIsyTABvrzuotdX/QoPbXLP3ubb+c
 sWHexlKAN3scgYY5B4S4Fo+n1rusbRDWxn2M2DSen9kiDqm+NkSqerpOi7aseZlyBOb9
 PP0Wkxrg3ko4si7rdCAK3VoDPtR2jlFqrFWfl6HLTPgMmUGoZa8gv5SiZBi3LQZuHpWJ
 pa1A==
X-Gm-Message-State: AB4q+uHiNvPI5WwBh0lkORlI9a6mr3veh4XMOc27UH9dJidA9WNpOdrX
 Hr+DbglGcsP7NeWdpjiNi8aSAbU09Ay4wMcb0eNDW6iD4lXXGFTMc9Uxo4yU1x/7mPQ=
X-Gm-Gg: AZFdTZfyhLtAlQXLiHeCUMKWT4/3sYo0cusqbFN0lJ1kHVYMok7LX56Rw0qEAesI7b5
 byQB8CC28AI6e6pbFQXvRILCiXOAYHRaGEer7+VQ34HN7KqBWpow3qMtj3I+fr4DCau8ySF02zY
 zYAb7pAJnOvLb4j4+W3y6NbLAUihKc7gKwzPCDDBOE6JVHg7GFPtdIA5II1x7mamZNq9R6j0pr7
 8rdrshwT1BQ9Nky8PeB/fA3m2JgyRMHOOtcnohbDWrQjEcL25rR7TEf6K+UZMgyGQFQLPnBucYo
 4OC1sQtrizUI23fa6TO0QHB4ZWUtJHw0iqHrJ9BifYWcE5ifGTT0B3vniD9zOjGbsxL9G1C9A/d
 jmYb2yAZHHtlBfQVDtA0wz8rs1S1D0nr80X2cMjZmaHC/COD8pOdmPtC16wMtcaWrmVzx9Z8Cue
 Tqx9sComHc7C3jAhDbP0ok6CDnCYWRl1CHMPIlPwibnTwldSrdnb/TWFmCJmVOyOzs0M8VB7raK
 8JdCfsFk8T3tf6EbBJqHYZDAhfr+tBuVccHxLJX5unI3Yrg+eKzlsW2YU3XZKZTUUxrD9KxAkNF
 7UCQE9ALEVHqREESg++FtJcKOPzi2iR1aq2xN0jdp5RxNz56i2frEEHODbRWIRPq6FT4oo4=
X-Received: by 2002:a05:6102:3f07:b0:7db:30a6:d8ab with SMTP id
 ada2fe7eead31-7db733d7fb1mr3110717137.35.1797015932488; 
 Fri, 11 Dec 2026 11:05:32 -0800 (PST)
Received: from [100.86.14.21] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7db72d5b798sm1406329137.3.2026.12.11.11.05.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 11:05:31 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Subject: [PATCH v3 0/3] target/riscv: support TLB page flush for sfence.vma
Date: Fri, 11 Dec 2026 14:05:12 -0500
Message-Id: <20261211-riscv_tlb_page_flush-v3-0-1b9a6475d9ad@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGhJHGsC/4WNXQuCMBhG/4rsusU+zI+u+h8Rss13ujCVTUci/
 vc2uwiC6PLA85yzIgfWgEPnZEUWvHFm6APwQ4JUK/oGsKkDI0ZYRgpOsTVO+WrqZDWKBirdza7
 FlIqCayghlxSF62hBm+euvd7e7GZ5BzVFV1y0xk2DXfaup3H3J+EpJjjVKhO6PGU5Fxcpls5IC
 0c1PFCsePbxlCT94WHBU4MGxTUrOWVfnm3bXggKwtsVAQAA
X-Change-ID: 20260831-riscv_tlb_page_flush-11a83fe9e7b1
To: qemu-devel@nongnu.org
Cc: Trevor Gamblin <tgamblin@baylibre.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Wang Yechao <wang.yechao255@zte.com.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797015915; l=8262;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=JxfLrX0qqbZDAzp+jq2Qzy3nte+YDd9A6sp7MgxVTHQ=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QB2AoxEVqE7IWmcmdrtxxjUN2Oyk6A9IPZG+hxl+nlY/IStw4SuLGR8qW0DaRRKxXqI6soVn+ru
 z36NJrpgTqgs=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::932;
 envelope-from=tgamblin@baylibre.com; helo=mail-ua1-x932.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Follow precedent set by ARM (e.g. in target/arm/ptw.c's
get_phys_addr_lpae()) and rework target/riscv/tcg/cpu_helper.c so that
get_physical_address() can return the leaf size for use in
tlb_set_page(). cputlb needs to know this, or the rest of the superpage
remains stale once a page-level sfence.vma drops a 4K entry. This issue
was raised during review of v2.

Introduce a new function, check_sfence_vma(), to handle
privilege/hypervisor checks currently performed in helper_tlb_flush(),
and make use of it in that function. Then, add helper_tlb_flush_page()
for flushing only a single TLB page, using check_sfence_vma() inside it
similarly to helper_tlb_flush(). Finally, rework the trans_sfence_vma()
function to use helper_tlb_flush_page() when rs1 != x0.

The third patch also uses get_gpr() again, rather than get_address().
Previously I used the latter to address an indefinite hang when running
'test_tuxrun.TuxRunRiscV64Test.test_riscv64_maxcpu'. After reviewing the
spec, get_gpr() is the right approach since it doesn't do pointer
masking. I was not able to reproduce the hang again, so I'm attributing
it to PEBKAC. 'make check' and 'make check-functional' were both run
with the patches applied on master, and no regressions for riscv64 were
observed.

On previous reviews, suggestions were made to clean up sinval.vma and
hinval.*. Given that this version includes a new, more invasive change
I've avoided doing those (intending them for a follow-up). If preferred
I could submit a v4 with them included. trans_sinval.c.inc has a comment
about matching sfence.vma which will be outdated until that case is
handled, but I'm not sure if changing it temporarily is worth the churn.

Daniel Barboza helped me with initial triage, direction, and cleaning up
this series for submission - thanks again!

Some background context: as part of the RISE Project[1] mission to
improve the RISC-V software ecosystem, the Yocto Project[2] is receiving
assistance with triaging bugs and enhancing RISC-V support in the core
layer. The 'qemuriscv32' and 'qemuriscv64' targets were enabled as part
of Yocto's CI system, known as the Autobuilder[3] in 2025, and since
that time various intermittent failures have been observed on the
'ptest' ('package test', where a package's test suites are bundled into
an image and then booted to do basic runtime compatibility testing)
case, 'qemuriscv64-ptest'. These almost always manifest as timeouts in
the guest, usually around heavier and/or more complex test cases, and
they additionally seem to occur only under heavy host system (x86_64)
load.

Compared to other major architectures like x86_64 and arm64, the
riscv64 guests are always emulated in TCG mode, since the Yocto
Autobuilder cluster does not (yet) have native riscv64 hosts to dedicate
for runtime testing with kvm support. While this is likely a major
factor in why qemuriscv64 runs fail at higher rates than other
architectures, it was noted after compiling the triage data[4] that
local comparisons of the same ptest images running on TCG-mode qemuarm64
and qemuriscv64 showed the latter taking significantly longer to
complete (using some of the test suites which have been observed failing
as examples), even with no other meaningful system load on the host. In
particular, the coreutils case showed over 70% longer runtime for
qemuriscv64 compared to qemuarm64 (~1000s vs ~580s).

Fully investigating the source of this discrepancy was a long process.
For Yocto builds, native QEMU binaries are built from source as part of
the overall image build, so the first place to look was in QEMU's
configuration and boot options. Other suggestions included trying to
disable TCG plugins or alter the QEMU and guest package configs (Yocto's
QEMU is RVA23S64 profile by default, while the runtime packages are
built for riscv64gc). However, these changes either produced no
meaningful effect or actually increased runtime. The next step was to
investigate the QEMU source, which is what ultimately led to this patch
series. It turns out that these changes significantly improve the
reference runtime test case for coreutils in Yocto, although it is still
somewhat slower than in qemuarm64. It remains to be seen whether these
changes to the QEMU source eliminate the intermittent issues in Yocto's
testing, but it is a meaningful improvement which opens the door to
further optimizations for RISC-V.

As an example, compare the before and after results on a local run of
core-image-ptest-coreutils for qemuriscv64:

before:

|============================================================================
|Testsuite summary for GNU coreutils 9.12
|============================================================================
|# TOTAL: 759
|# PASS:  591
|# SKIP:  168
|# XFAIL: 0
|# FAIL:  0
|# XPASS: 0
|# ERROR: 0
|============================================================================
|make[1]: Leaving directory '/usr/lib/coreutils/ptest'
|DURATION: 1237
|END: /usr/lib/coreutils/ptest
|2026-11-27T02:18
|STOP: ptest-runner
|TOTAL: 1 FAIL: 0
|root@qemuriscv64:~#

versus:

|============================================================================
|Testsuite summary for GNU coreutils 9.12
|============================================================================
|# TOTAL: 759
|# PASS:  591
|# SKIP:  168
|# XFAIL: 0
|# FAIL:  0
|# XPASS: 0
|# ERROR: 0
|============================================================================
|make[1]: Leaving directory '/usr/lib/coreutils/ptest'
|DURATION: 755
|END: /usr/lib/coreutils/ptest
|2026-11-27T01:38
|STOP: ptest-runner
|TOTAL: 1 FAIL: 0
|root@qemuriscv64:~#

Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>

[1]: https://riseproject.dev/
[2]: https://www.yoctoproject.org/
[3]: https://autobuilder.yoctoproject.org/valkyrie/
[4]: https://docs.google.com/document/d/1HUk-RvMDdW2EKV-qE1VNfZBycPscQUsayEZ5AgJ85C8

---
Changes in v3:
- Added a new patch before the sfence.vma change, addressing the THP point
  raised during review of v2: https://lore.kernel.org/qemu-devel/20261008070029.20239-1-wang.yechao255@zte.com.cn
- Use get_gpr(..., EXT_ZERO) instead of get_address() in patch 3, since
  pointer masking must not apply to sfence.vma according to the spec.
  The Reviewed-by tags have been dropped, since the patch is different
  from the version previously reviewed.
- Updated cover letter subject line, testing info, examples,
  acknowledgement of extra rework suggestions
- Reword patch 3's commit message to fix function and variable names
- Link to v2: https://lore.kernel.org/qemu-devel/20260904-riscv_tlb_page_flush-v2-0-defec3f29312@baylibre.com

Changes in v2:
- Renamed sfence_vma_allowed() to check_sfence_vma()
- Squashed patches 2 and 3 together
- Reworked check_sfence_vma() and helpers using it to be consistent with
  rest of codebase (e.g. no unnecessary returns)
- Adjusted cover letter to match check_sfence_vma() naming
- Link to v1: https://lore.kernel.org/qemu-devel/20260831-riscv_tlb_page_flush-v1-0-4fc6af95673a@baylibre.com

To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>
Cc: Alistair Francis <alistair.francis@wdc.com>
Cc: Weiwei Li <liwei1518@gmail.com>
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: Liu Zhiwei <zhiwei_liu@linux.alibaba.com>
Cc: Chao Liu <chao.liu@processmission.com>
Cc: qemu-riscv@nongnu.org

---
Trevor Gamblin (3):
      target/riscv: return leaf size from get_physical_address()
      target/riscv: extract check_sfence_vma() from tlb_flush helper
      target/riscv: add tlb_flush_page helper, use for sfence.vma with vaddr operand

 target/riscv/helper.h                              |  1 +
 target/riscv/tcg/cpu_helper.c                      | 65 ++++++++++++++++------
 target/riscv/tcg/insn_trans/trans_privileged.c.inc |  6 +-
 target/riscv/tcg/op_helper.c                       | 22 ++++++--
 4 files changed, 71 insertions(+), 23 deletions(-)
---
base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
change-id: 20260831-riscv_tlb_page_flush-11a83fe9e7b1

Best regards,
--  
Trevor Gamblin <tgamblin@baylibre.com>


