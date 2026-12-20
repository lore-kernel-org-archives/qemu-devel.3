Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7B1606A32F
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 16:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrJCP4p7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfK17-00032g-2q; Sun, 20 Dec 2026 11:44:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xfK16-00032X-1M
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:44:12 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xfK14-0006AI-8a
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:44:11 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38a456f1491so10955087eec.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 08:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797785049; x=1798389849; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qOs8s02Prx4LuUHA+yO4Vi2kf08m1fROFeNr0T8yzeI=;
 b=wrJCP4p7PtEUPOtWNk+4ShN+YrHOOJQv5/hll/n5+EOloZHFN5bSreevIR2YK60P0H
 LOmDhB/xCcS+YlFWYmwlHXBAEc8MNrpEpaAWxy4bjALqsALTgfkonbrk2IUoRgcIKuLj
 0nyooS2B22sZqtfi+DKefOamiVjN7aDDcDL3KOxbZq53J7rf3ZEmwDUC9PXSOrrq7keo
 UcnAU/EHIvA0qqyygG4Sc2IKV0rqtYSeAeKQyzCaqeFG/atPQIJLtqsWLrSaFrjCbQQ5
 14wJmsEF1FzCLro9kbOO5f7t5PbgLVQEPyCVcHKXizZGlyX1yiCQBdWQyTjKgw89u1f0
 utcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797785049; x=1798389849;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qOs8s02Prx4LuUHA+yO4Vi2kf08m1fROFeNr0T8yzeI=;
 b=oHbOnvdmT/tCvb5nqL8+CK1283Q20q4JHUr+msborJo1DsPld8O6FwcReQRYrh7NBd
 sJ9rJ8iq4wEDKVbK7UDksMt43nNXidyRjDIXF1v+491sBNc0NILbZvgTEdgYvqenQ5Vx
 woQG3P21nuzt9ndoFJ9c+5vkTWnvoS21cYN8cK6H8R1857bdGY0oAGc2MM/VbqAjaLJM
 aYiYErXugFM8hNfJyzLoKykbVcAXVTlA2wGlicehLyKd0wzAWVZFo2Fb8ypjL1fggOjj
 Gt+MnVE9squQdYRO5+PmLxkgW7C+BHAh2rdOlbYjDQhzSE8HMFlOxSViMwmqrNXeqTtX
 RyYw==
X-Gm-Message-State: AB4q+uFx3YfGl5AyMhc7GRIshKuAk39asrL13/nT+FEoyeWNOseqEKh1
 STA3NPafNhGRUndil7mnu74eo3Xd8TaJ+JRfBz6FRCgloe6DsG2yiSBX/odruEfNXvs=
X-Gm-Gg: AZFdTZcDQclMYxDxhbpWy+J4K0rTLZvAkNNQpnqbf0KmZkx1M0cr5KJjyTfsSvsN8mi
 qrhkIDpw4Sf2IOowZJNEMR/IOXSumggrYU90XuLQVaPNL69TsuJkrZ4YfP4q10jRXvMMVAIePs+
 1xdpA3n6NFWkjXJqyOIQKtLSFuzHVa3h7Gj1A9IWtJSsV88+pcUnsNIoIDQX8tj7rbrOd1s2NvV
 Fhzvs0weJLDNbv9Z4oUIWC79iwsbSsrj0AwuCYw275q0j8zmPuribN1yBft++2h7OAOjR7gIySl
 i//y4jVcJoo+O9jInfWZLurGZ26u7hUfsuZhO/zEmgB+6GJ0cHs71oyxj1HP7JOgl8gEcAFXWMh
 nQrdsFPS2uS2n70mo0zv19PHg1lX2URNxzp+Uv9MvJIR2YEVITJmRQ/cm5XSR4G2tarIqJOpZjy
 uS0guMQuGKWY765ljJ1CW34nfF3Rf9IM4QwbOhKNvM6Hrkd+ON6nHLJSzHRjkQ1Nzh1APHX46UE
 9D1FF3ukA4qqJLbuFuw8KFDsnV+y3LU0UXjHv33+Dr/hE9I+0hJOoaeicAvY6S+B3tUZvP9JUTd
 GUxYrdWwrIwOWFurjV550kleZTMzVEkpBRaNYWPS8g==
X-Received: by 2002:a05:7300:50a:b0:389:ade8:b005 with SMTP id
 5a478bee46e88-38a9a01993cmr7667980eec.9.1797785048414; 
 Sun, 20 Dec 2026 08:44:08 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a366873sm16573400eec.18.2026.12.20.08.44.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 08:44:08 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v2 0/4] linux-user: zero-length checks in mprotect and mremap,
 and *_STAT_ANY
Date: Mon, 21 Dec 2026 01:44:01 +0900
Message-ID: <20261220164405.472904-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215145511.1169613-2-takano32@gmail.com>
References: <20261215145511.1169613-2-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=takano32@gmail.com; helo=mail-dy1-x1329.google.com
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Helge reported that the staging merge of the linux-user pull failed the
tcg tests on or1k and hexagon:

  https://gitlab.com/qemu-project/qemu/-/jobs/19154845951
  https://gitlab.com/qemu-project/qemu/-/jobs/19154800009
  https://gitlab.com/qemu-project/qemu/-/jobs/19154797352
  https://gitlab.com/qemu-project/qemu/-/jobs/19154640750

The UBSan job (19154845951) also failed linux-sysv-stat-any on ppc64,
ppc64le and s390x.  All of these failures are in the tests that these
patches add; the linux-user changes are the same as in v1.

test-mmap on or1k and hexagon: both targets build their tests against
musl.  musl's mprotect() rounds the length up to the page size itself,
so mprotect(NULL, SIZE_MAX, PROT_NONE) reaches QEMU with a length of 0
and succeeds.  musl's mremap() also fails a new_size of SIZE_MAX with
ENOMEM before entering the kernel, so the mremap check would have failed
next.  The tests now call syscall(SYS_mprotect, ...) and
syscall(SYS_mremap, ...) so that the arguments reach QEMU unchanged with
either libc.

linux-sysv-stat-any under UBSan: the test passed char arrays as the IPC
buffers, so they could be only 4-byte aligned, and QEMU reads them
through struct target_semid64_ds.  The buffers are now a union of
semid_ds, msqid_ds and shmid_ds, padded to the same 512 bytes.

Testing: QEMU built with --enable-ubsan from this series, and the two
tests built with the cross compilers of the debian-all-test-cross image:
or1k with musl, and ppc64, ppc64le, s390x, aarch64, x86_64, arm and
riscv64 with glibc.  Without the test changes, or1k fails at the same
line as in CI, and the stat-any test shows the same UBSan report once
its buffer is moved off by 4 bytes.  With this series test-mmap passes
on all of them, and linux-sysv-stat-any passes on all but arm.  On arm,
UBSan reports a misaligned struct target_msqid_ds in msgctl(); that is
what "linux-user: align target_time64_t like a pair of longs" fixes, and
with that patch from the same pull applied, arm passes too.  I could not
run hexagon here because I do not have its toolchain; it uses musl like
or1k, so the same change should fix it.

v1:
  <20261215145333.1166838-1-takano32@gmail.com> (mprotect)
  <20261215145511.1169613-1-takano32@gmail.com> (mremap, 2 patches)
  <20261215145713.1171595-1-takano32@gmail.com> (*_STAT_ANY)

The series is based on master (e3245deb0de) and replaces the four
patches with the same subjects in the linux-user pull.

TAKANO Mitsuhiro (4):
  linux-user: reject a zero length after page rounding in mprotect
  linux-user: return EINVAL when mremap's new_size rounds to zero
  linux-user: check mremap's new_size against the host page size too
  linux-user: add SEM_STAT_ANY, MSG_STAT_ANY and SHM_STAT_ANY

 linux-user/mmap.c                             |   8 +-
 linux-user/syscall.c                          |   3 +
 .../tcg/multiarch/linux/linux-sysv-stat-any.c | 124 ++++++++++++++++++
 tests/tcg/multiarch/meson.build               |   1 +
 tests/tcg/multiarch/test-mmap.c               |  30 +++++
 5 files changed, 165 insertions(+), 1 deletion(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-sysv-stat-any.c


base-commit: e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49
-- 
2.53.0


