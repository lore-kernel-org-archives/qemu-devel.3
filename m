Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2BD606A33C
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pxrxLP92
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdvsI-0007uN-Pi; Wed, 16 Dec 2026 15:45:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdvsH-0007ty-7p
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 15:45:21 -0500
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tgamblin@baylibre.com>)
 id 1xdvsD-0000xX-Lv
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 15:45:20 -0500
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-9213922de73so31072316d6.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 12:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797453916; x=1798058716; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1TH7kq4kZGOJnswZftNtP97+afUe6l80s57tiXYDFOE=;
 b=pxrxLP9261HOa+nT7XdvjCgrNJONhTZxPrrNeeptdqfOO+wpyDVJmJHB1kIbk5k4UB
 b7T0HDBcox53zUTVnUOfzk0QTwh3CgJOA9mYu3yYaBBM0TzrTTfGJi3xPu4iQJTPLbUl
 47pNX4VpMELZqEJRSk/3UOc1himR9Ac3SM6jHKO9gM1jXEkF/h5vqmYdIggdp0cVUiTe
 ssvhCAaMU8rqBLu2TfJi3F/TQlFgpBUxHebcTV/S6wIqv1N5TC7cykI75Kq0dJ1g8Caz
 q/pMfwgn3td8vjgC26TKuD5Si1fuR7ZT2Y7R/3cLlEusNc5fGJ09B9BNaVsaH7T6WM5S
 LPbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797453916; x=1798058716;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1TH7kq4kZGOJnswZftNtP97+afUe6l80s57tiXYDFOE=;
 b=T8F/M7z86UKWrwF+ip1O4kQpqwGm3dyjKMoklEVWgKJvxDfu35j7yZA8kNW/eEKzWs
 aaL1pzuqxSxtx3rhYbAALGP+1R0TYg9/ZNJcXlzdnHlH3SQPpNJJwuvdJR7TkXCRRnfI
 hby48tsKJ4Uj4cerwJb3C0NtxGM6LB9jogOzCd0WeOXdHDNiz1QJheBWmykZ2iFfhDWX
 zepw8pa0WU3RK9UBY6k/PjTLr5DD1tSHvVKwFImOP7aLdxZRBLKOpVTbVXci8vcZebry
 A8G1qm8YmtT5O4qJMzEdMIuNujA+PloJKrr9cAEzi/Z/QvK0yV6BD46p/PLTU/n5uBW+
 heow==
X-Gm-Message-State: AB4q+uHvSn5iua3nQQpZFopwxoxrkynsqXXhyT3RAWcK7T1pdu3g3HdJ
 WFXN++mBeMVcHB1/o0uiAEws6TdmSVPlhCXsyN/Y+1XjuJrL67Cx+BfPBva7M92zljs=
X-Gm-Gg: AZFdTZdI4Yq9enAqb5nC7h/0TF6aPRp59hZEKYhLaEAHNG/pRTzltqb28FjyWCfrvPC
 9VyqJmF09F81meiW/ZWHIt4xuuGDhsGKXMJP2IVm1+XVFCjjDIaZd3GZoz11lQHmEXp0+UucGmi
 Si6p62JNE8agePMEnFQuLGHSFeOlAPtxGCVved3zPrC+1Cb3l4dClewBsx4WKvEJF/z/zSgo1Eg
 NkBmbgRa+r6vmE/RNbr9ZlZNCel9aiyHB2WwDvcZAXXuKA9rpgn/s3zS8tvHsx8bxRv1193D1ok
 8/n2QXXLu5uUmhTnVFSB+E1JOZRz7ty0dUjRuciD+0tjaRUJ5h165c0+5xIvkailA5PJzlQsPOn
 sb3ai0PXMfJfRip2YfJ5H61qalmf/JK9/cD6WT9pxbAYrgZv6dBdEx3lnAc6u333oPNf0js1x6Y
 wAgJso5VxJuh9ajvXFWeQDGFPZhPZzgOmDCVhiyBlN3CEOsqPCQDUHtlAvJ9fIi+vZ0vkG+mXBf
 Ug85tiZINjDSEvn1b5Kx0RWf2eZyYZ2pxRgdpWUFJWKKnHloQN9BQX8ntrDAPSrFQpId1W553Vp
 Ubw+ccdnx+qtqroZYJkgpujI6G44X9i3F/3VKurkgtI5lY/6FuUt2NTdrpMKAEdG9jd0Pz9urWF
 +fUk4nSV9Cy/ojKT0jt4=
X-Received: by 2002:a05:6214:1c43:b0:923:e15f:7294 with SMTP id
 6a1803df08f44-9243539b266mr78344816d6.0.1797453915629; 
 Wed, 16 Dec 2026 12:45:15 -0800 (PST)
Received: from [192.168.40.230] ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243586fee6sm27045136d6.42.2026.12.16.12.45.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 12:45:14 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
Subject: [PATCH v4 0/3] target/riscv: support TLB page flush for sfence.vma
Date: Wed, 16 Dec 2026 15:44:22 -0500
Message-Id: <20261216-riscv_tlb_page_flush-v4-0-4b5ace4c4658@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACb4ImsC/4WQ7WrDIBSGbyX4ewa/jWGM3scYReOxsaRJp2lYK
 b33mZZtMFb2S184Ps/xvaAMKUJGbXVBCZaY4zSWIJ4q1PV23AGOvmTECFOk4RSnmLtlOw9ue7Q
 72IbhlHtMqW14AAPaUVSeHhOE+HHDvr7dcz65PXTzylon+pjnKZ1v3oWuc/8oFooJFqFTNhipN
 LcbZ89DdAnqbjqg1bKwH44h4gGHFY6HAB0PzHDK/uDwbw5l9NE+vHCoM1YJLb2x/hfnev92gvd
 TKXW+d4EOkLO9ldpWz18CxkW51uWQhCq8Ckv3ydc9jB5SnsbNEEebpnpKu5e1PWcz4KI5xLmtN
 GVCUykY1544w5hWnAgmdVAN8V46IVxjQZadrp/ygG6I8AEAAA==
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
X-Developer-Signature: v=1; a=openssh-sha256; t=1797453895; l=12508;
 i=tgamblin@baylibre.com; h=from:subject:message-id;
 bh=rpOCqAbi6nCxvgeDtulf+u1zBcGQpb5TNDMAoASPTjI=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgUcqXz03EQCLmeMcFWHJ02d0VYeV6z
 Ttk+yGZStDiR14AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QAgrfd+cJLeXPKyep+7DKNiUHuDZwe+y2OVKWv5A+oOroWdqOlzb1dhAg05GxkJSPCVbCwAMTZn
 auZE0bkRkwwM=
X-Developer-Key: i=tgamblin@baylibre.com; a=openssh;
 fpr=SHA256:s+VaJcD7eTAm/Hi9cl2BGATus4b9m4IlclRWXnHE1xI
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=tgamblin@baylibre.com; helo=mail-qv1-xf2a.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Follow precedent set by ARM (e.g. in target/arm/ptw.c's
get_phys_addr_lpae()) and rework target/riscv/tcg/cpu_helper.c so that
get_physical_address() can return the leaf size, which
riscv_cpu_tlb_fill_align() then reports in CPUTLBEntryFull's
lg_page_size. cputlb needs to know this, or the rest of the superpage
remains stale once a page-level sfence.vma drops a TARGET_PAGE_SIZE
entry. This issue was raised during review of v2; v4 is reworked to
apply on Richard Henderson's series converting targets to tlb_fill_align
(see the Based-on below).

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
with the patches applied on top of Richard's series, and no regressions
for riscv64 were observed.

On previous reviews, suggestions were made to clean up sinval.vma and
hinval.*. Given that this version includes a new, more invasive change
I've avoided doing those (intending them for a follow-up). If preferred
I could submit a v5 with them included. trans_svinval.c.inc has a comment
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
core-image-ptest-coreutils for qemuriscv64 (same as v3 of this series,
since backporting this series and Richard's atop Yocto's v11.1.4 recipe
wasn't practical):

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

Based-on: <20261211234202.2345016-1-richard.henderson@linaro.org>
Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>

[1]: https://riseproject.dev/
[2]: https://www.yoctoproject.org/
[3]: https://autobuilder.yoctoproject.org/valkyrie/
[4]: https://docs.google.com/document/d/1HUk-RvMDdW2EKV-qE1VNfZBycPscQUsayEZ5AgJ85C8

---
Changes in v4:
- Rebased on top of: https://lore.kernel.org/qemu-devel/20261211234202.2345016-1-richard.henderson@linaro.org/
- Patch 1 now reports leaf size via CPUTLBEntryFull's lg_page_size in
  riscv_cpu_tlb_fill_align() instead of passing it to tlb_set_page()
- Edited commit messages to reflect rebase and function/parameter names
- Link to v3: https://lore.kernel.org/qemu-devel/20261211-riscv_tlb_page_flush-v3-0-1b9a6475d9ad@baylibre.com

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
 target/riscv/tcg/cpu_helper.c                      | 64 ++++++++++++++++------
 target/riscv/tcg/insn_trans/trans_privileged.c.inc |  6 +-
 target/riscv/tcg/op_helper.c                       | 22 ++++++--
 4 files changed, 70 insertions(+), 23 deletions(-)
---
base-commit: 71247154237d0b92276304257f680dd5b44b8ae5
change-id: 20260831-riscv_tlb_page_flush-11a83fe9e7b1
prerequisite-message-id: <20261211234202.2345016-1-richard.henderson@linaro.org>
prerequisite-patch-id: 08ddf413ccd89a6cfe898e80385210aba433b880
prerequisite-patch-id: fda355bdd751d54f955bdb8098d22fefa3a07e34
prerequisite-patch-id: 5fdd3ea88faab1b46b49dda9d36a8d8c2e9fecfe
prerequisite-patch-id: 9d60b230c246a81ade618500e6c5cafc59feec63
prerequisite-patch-id: df6e51c370fd64aacb764e3f0fde0b981683355b
prerequisite-patch-id: cd8b8f565702456494460224b3d08a0c306486bf
prerequisite-patch-id: 186413e75453a201e501e877b9cf1036fe5f3dde
prerequisite-patch-id: 9b15e60f6a199ff363f94784e1ea50f9dde5313d
prerequisite-patch-id: 962df5b0d8d08287d1fd7e7cd10f3b5aafd7eef7
prerequisite-patch-id: 3a684b1bae15a9a96dbef4ae7f2810ee3d6249d0
prerequisite-patch-id: 68a83ca38205d02d45b47a8c0806db19f62bc08c
prerequisite-patch-id: 02fc888d4c8bc08049efeb17bb8d9c1a706f34c2
prerequisite-patch-id: ef250de8f81303dd1a7e9a18ed9878d1503738d2
prerequisite-patch-id: 289a36920acba0c213805e0784cf377dc6dad34d
prerequisite-patch-id: 5d0338c5eb7098a1e045025e54d456e54b516467
prerequisite-patch-id: a24236944e8b67fba86455ed56e7fa48a670aa6f
prerequisite-patch-id: 2e7d4ac728c3b06eb77bba9e971b64273e180a9d
prerequisite-patch-id: cb8cf9c6cce800b69325ce3d66b4c2d4f42799c4
prerequisite-patch-id: 8fc7612e943f5a8d71f2610d57ef73fcd7ffd5c6
prerequisite-patch-id: b86b13fa8d874a73e5dc1b1baf9fc3a27b930e33
prerequisite-patch-id: 5775fa9f0734ebbd83731d8ebcea5d24efc07602
prerequisite-patch-id: b62204ea679fec15c7fe361886a3c9fb3d2d75c6
prerequisite-patch-id: c8ffad16b275b0fb0668662bff5db362fe9433ac
prerequisite-patch-id: 605fd673f52303cb49f89d4879d43acd36fee702
prerequisite-patch-id: 56fdf8fbfc73ad26a0df372e1a52bb9bb17c6d98
prerequisite-patch-id: 02b7f8e5528f7361c588b2f807501fd66ff13736
prerequisite-patch-id: 0ed076cd8bdff9f88d5a790d03511e8da03012de
prerequisite-patch-id: 9de03f049284e746a6b667015f8767e1e9b52223
prerequisite-patch-id: fa52814dbd1a0e676eacb04bacb4210a491052aa
prerequisite-patch-id: 77bd780567c04ea88584b629f780e3a13a7ec454
prerequisite-patch-id: 57e3d3736c5041a920d5312af9d5a922f9e7ccd0
prerequisite-patch-id: 27c730932a9d0090b207a38d7b41a003289b9fdb
prerequisite-patch-id: e343500ec4fe8011f0fcdca57c794d365f94aad7
prerequisite-patch-id: a5cf61879ab452d744af73bcb6d3e1d20f7a92ff
prerequisite-patch-id: 537868dd2cae0b607c00d9e6426d49d0cf440bf0
prerequisite-patch-id: 7ad3b20083b6b61364da02faee7db2b59ae4192a
prerequisite-patch-id: 68ef86ff149021407f9ce145199bb1be2be59150
prerequisite-patch-id: f7ee84df9f077851cdb6b83e829e2e5c350de32f
prerequisite-patch-id: 0741eb1f192332c7797c376e912a589369544dce
prerequisite-patch-id: 54eb7e2c6530a26dcc95c781e369ec1b7ee5440d
prerequisite-patch-id: 115da726efa39729625004bf56f6dc6abd068b87
prerequisite-patch-id: 73181a9266640a4d712f29dd3bc1d4d3dd55a71d
prerequisite-patch-id: 2f63203c74458a181c7915e05d6aac9f7dbb7adb
prerequisite-patch-id: ff99ae83a50667904512cb9c3273fb2150cb95d6
prerequisite-patch-id: 1c27bc034d8f7308a0cd54e586faf38256172aa0
prerequisite-patch-id: ac81adc5087c2ef4fa994c34bd1640c333eb9e59
prerequisite-patch-id: ba4295c7faa17ffb8c7f5355867c008386839b2a
prerequisite-patch-id: 2d8157cba1dabfa9f5ae347b9257fc2767203faa
prerequisite-patch-id: 4d86de7a9970a7f0af96a87959ead9fa16215383
prerequisite-patch-id: 6bf7287afa7877e16073471ab036dce51fab7558
prerequisite-patch-id: c7778ee44aed5f66fe48c74bdf434c3fe9d0d466

Best regards,
--  
Trevor Gamblin <tgamblin@baylibre.com>


