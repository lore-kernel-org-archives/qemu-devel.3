Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F2B606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=frida-re.20260707.gappssmtp.com header.i=@frida-re.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cqNuBRvU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdTAH-00071d-1E; Tue, 15 Dec 2026 09:06:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <oleavr@frida.re>) id 1xdT65-0005Uu-Si
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:01:44 -0500
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <oleavr@frida.re>) id 1xdT62-0004Pf-J9
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 09:01:41 -0500
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-3b04c79c9b6so11922011fa.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 06:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=frida-re.20260707.gappssmtp.com; s=20260707; t=1797343295; x=1797948095;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NNzknseWzoU2ckR2KK45ftA0PfAyBCU3eOD6vxyTksU=;
 b=cqNuBRvUlnZabhv9IZORW/+N5EeE97PQTSiC7GSF9z7zQP0DJtoHTXe12/ijJUQ6kW
 WVY5ICPwGNBFWz1Fy0pQHr9Xjd82FzaMQfHKwtSrNvu2xFL2AcRD6JHd0+6+nmv+Pwyu
 HvkQuH6x4Q7gFkj+/dEDCRmfVW34KuWSHx4E20wlzdtUX8qQwZjLJ39T/SsZeaMJgtpi
 DK4cSMrHDnMLwqw3eetmE8tRb4c+EYSROcvJOSJ5q14UTnyCpWDaFfA0eAxc4NUj33sO
 KMn+GMbbDM+/XiHBkD0+iuMzSM86rML7z6aOMOFEIpGjXjR95wAomUrS5H5PmV7aDOKg
 6S9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797343295; x=1797948095;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NNzknseWzoU2ckR2KK45ftA0PfAyBCU3eOD6vxyTksU=;
 b=BKLLRSeOUW0yNZVk8K/h0u+viFEH7dO5cyT5euurzvzMkXeRo7FVuvZ1QGm7lQC5RB
 M7UPzDw0TzwrGL7SOv4MeoE7vjpaG38knInzW0t2gcSL/vbcHW4NI/FdOxQQNUjsoTBC
 ocU7djfr4Ylab1R2KzecdrSrGX9hcXS49PD35Ruc3cdYunnkEHb6UYCfANmpt97pmARh
 pbZxcP+GjSXilHjnOT972Yf5xQRYBnaxGwRtolriuztHJ3KTvSOW1Oo7e3Zpj9HGN1di
 EaKz+udv8w7UZfdkJCwMDeBRV25w/U8zyVg6yN6/xvCY9ChIyvGA/cshXeZ71LqD9xcw
 qVzA==
X-Gm-Message-State: AB4q+uGQvCrhtvyTwXHkzjld63EB4nJb38FgwhSMF2bLgzwUiY2fuYRZ
 hUqTD7khufRI54oAv+YGcXTEoD/E4cyCGPNIfO6mErzBFlGAgtGhqN7Uc10FOusPesmlsmzaI2Q
 TP709/93xLg==
X-Gm-Gg: AZFdTZfvbT+SGL52zQs1NosfKvCw0U0w2LvF76ioEmjdduCiqGasXPj7D0QXcrLcK40
 C58jp4EEQ6WlL431S8/wJbEgXvt1m1j/OE3mMhIrPnN7D2vDn0/5vzXecITLAFipCxFfxrlavKA
 8+kzzWATojg14RcsJnR6FaCqBvJ3DpSqOh623XNRqLm7SzcThKMA5YuDT+ps7IHolvht15YS9bw
 VXRTmSV+A0VQmPTHZTDlbGbrT58gb0e0FdWj1KS+1Pu0BxBnZlJvZ/Wf1GyROPa+CXfMRvcZGx3
 XJjTIgRL3SHWzhmMhDDM5dYs99quVWPjNALoWmDUwmNmu3WAczPv84MOKeWEG9uAFgTSfYcrWPZ
 KmEul5FJAgtON+aJk3e0zpF++r/m/HAj5/93qEHC69nWiAWkBjNQaSZP73O069qTUXPtGSvg8wp
 5NWK8dnbnxI7q0qU3T6w8Di0n0Z6754/p6RlrNoAPHOwpw77RHRbCDOxg8ZMjahg+uBNmCotSQq
 MmwX2/kl9dZs9YH2y6Sc3RONtns0TEyQFf244vRG1imqqDSJ6bLiKxLUNGPNwkELK4BBRx+pK5o
 rLQ7OEwrRQ65OFglUZQzAN8j1Zk8qnnVPhAhQx4+Qx+OMkwMu0uucJdUHbCD/DnFDooc3vA=
X-Received: by 2002:a2e:a5c4:0:b0:3b0:2d53:bf96 with SMTP id
 38308e7fff4ca-3b877cb598emr7564851fa.4.1797343294131; 
 Tue, 15 Dec 2026 06:01:34 -0800 (PST)
Received: from localhost.localdomain ([81.166.38.67])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b8d757b84csm4323611fa.1.2026.12.15.06.01.32
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:01:33 -0800 (PST)
From: =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH 0/5] accel/tcg: Fix stale TBs after cross-vCPU code
 modification
Date: Tue, 15 Dec 2026 15:00:51 +0100
Message-ID: <20261215140056.23902-1-oleavr@frida.re>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=2a00:1450:4864:20::234;
 envelope-from=oleavr@frida.re; helo=mail-lj1-x234.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 15 Dec 2026 09:05:46 -0500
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With MTTCG, when one vCPU patches code that another vCPU is running in
a loop, the latter can keep executing the old code indefinitely.  A
second write of the same value makes it pick up the change.  We hit
this in Frida's test suite on arm (BE8) system emulation, and reduced it
to the test in patch 5, which fails in nearly every run without the
fixes.

There are several ways for a store to a code page to end up with a TB
for the old contents and nothing left to invalidate it:

1. A TLB fill tests whether the page is clean before taking the TLB
   lock, so it can install an entry without TLB_NOTDIRTY just after
   tlb_protect_code() flagged the existing ones.
2. notdirty_write() can drop TLB_NOTDIRTY just after another vCPU
   protected the page again.
3. A page is only protected once its first TB is linked, so a store
   made while the translator reads the page goes through unnoticed.
4. notdirty_write() invalidates the page's TBs before the store is
   done, so another vCPU can retranslate the old contents in between.

Patches 1-4 fix these in turn, and patch 5 adds the test.

One window remains: a fast-path store that loaded its TLB entry just
before tlb_protect_code() flagged it.  Closing it would require
synchronizing with all vCPUs whenever a page is protected; I could not
trigger it in practice.

Tested on x86_64 with aarch64 system emulation:
- the new test failed in 30 of 30 runs without the series and passed
  in 30 of 30 with it;
- Frida's test suite under armbe8 Linux with -smp 4 no longer gets
  stuck.

Ole André Vadla Ravnås (5):
  accel/tcg: Test for clean pages under the TLB lock on fill
  accel/tcg: Recheck for clean pages under the TLB lock in
    notdirty_write
  accel/tcg: Write-protect pages before translating code from them
  accel/tcg: Invalidate TBs again once a store to a code page is done
  tests/tcg/aarch64: Add test for code patched by another vCPU

 accel/tcg/cpu-exec.c                      |   7 +
 accel/tcg/cputlb.c                        |  96 ++++++++++++-
 accel/tcg/internal-common.h               |   9 ++
 accel/tcg/tb-maint.c                      |  23 +++-
 include/hw/core/cpu.h                     |   8 ++
 tests/tcg/aarch64/system/meson.build      |   7 +
 tests/tcg/aarch64/system/smc-cross-vcpu.c | 159 ++++++++++++++++++++++
 7 files changed, 303 insertions(+), 6 deletions(-)
 create mode 100644 tests/tcg/aarch64/system/smc-cross-vcpu.c

-- 
2.56.0


