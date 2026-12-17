Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1433D606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zFYvMif6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKLI-0002Tz-N0; Thu, 17 Dec 2026 17:52:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAw-0001q6-Sd
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:21 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAr-0000Ug-6h
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:07 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8dc85e3adb1so587700b3a.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543480; x=1798148280; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7v+mvtw7sgz+IJWlQXB8LNZwB+CzmnmW108BLvbr2BI=;
 b=zFYvMif6sROQbWC6RStIV1tBgs52oJM8JywBoO69adWQv/2x7IcyyAFraReb4AYMZC
 BsVuzam8knc+4SGikl+CrVBDffjKs2sHER7BNk0RGu0+CnHDHTwbs9rq0LVF5SvU7N1M
 M9Joe9QUfvtSeHW171XcGpiAHeFNf9VZk2NWDYyXFKQWUrfpOYV4gBUEiXYaHNWQDas8
 fkh+3kpWN/7N0YzJm/4kN1n34fq9ddsEiOmTddHerKeUwvmJeQNRHfZhFH/3+Ak3fOre
 rkcEpeXLtcl0cmBljAtq2ocmjBIJNEKeWzq9iu2Ecpr5R/e7XIklM1ggq2+3ukCsHUul
 Yy8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543480; x=1798148280;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7v+mvtw7sgz+IJWlQXB8LNZwB+CzmnmW108BLvbr2BI=;
 b=UN37qJiVEBcmlCuuOHUaMPkb/j4mkwdkfqd324vsp23xRpwGzjzN0CBSP52kCnLElg
 ImnRe3y83ibGn3Swust6rySlWy2dkC/wKThDbesQZDhuDOPi25xiUPDxXwafLaUBiHef
 8mWdYJlVIx3LRheRFC+7iXKrkL+ILWs8mltCtH6fak1J87RL3V8GTWuLmT5GpD6kQinN
 6kMy4qsk2Y20gERlyvRD/3bE81OmIGtMdXiJOl01SXXLRgCgF3euiH73MRuxKJrM7u0Q
 in7LjpGcsGHbVrD7OT/yHXT/IPKjrxBajN2z0VTC/5GK/Oq6ANnDucU1ZBlchrYoCg60
 ETLQ==
X-Gm-Message-State: AB4q+uHDDbv5mzwqsWXr1z9y3LIleuDfI33chV57/6ahmFDInrsKRkN2
 VI0Uz1mzOU+fvVg4uEUiFyEnrJGAdpUseHEgQRxBKeUZNrl/hkFM3HWUU55DH/emSrY=
X-Gm-Gg: AZFdTZf06nL6uuKIgnk75Ly2SWsEQY/AYXWrh4DcAU3CZHC47d1V5/o4GNeFiKCueN7
 a0opboqT6Ne8VQOK5s39moGnva8jVumqp6YPCl+1+rxzz+0/uOlEVcW+J09CCHufFXcxMs7dtqV
 NsEXzTwxxi+WeOrO7XTNI+uIAg3ZWUhFssyOhMG5mgdYocwe8eKPCebFDGhLQy8KYqRY7rR5s2L
 a0Vh4kDQngN5JiaTQzOQUHiaZjjW+KALbA4zUyOnCjpPpUREZbJNWQYHCDrZxpczddhwIle/KyI
 LTnEKMOR//Bd+tQffLhMZXJrxlCZKnZMYXUTAv5Cs8Uy9SxZmBNBkyePX93pheTZv22gBPYS1pP
 tk/BoUDJhyUINiyo06bTNvDPDdJIp9wj1PVzxat1L4HurwiwxfBS/jcWS2eVFFr74H2yeYjBNDp
 gdkTga0SwLYZCDprMbbiDm5d2kBTYDmQDWHPOgEoz6LM/3Dn1MEuUiPU3JiYC6zKY1PIcIFbJlR
 1cTw0sRFEOWkw4m0WMgDFcFn6nJnkLXyUQ1wNMBEcneELkNhiuTrHvlvcXx0eqSUQcj0eu1O4Tt
 tYoXwdWoiDc6aLC7ftiDv8fceWWNg8cKvEJB2Sc4uxWQXSkqslXDyrpz18YjZyc2/F/h7Lb7Xj+
 3
X-Received: by 2002:a17:90b:224c:b0:3b5:728d:2d30 with SMTP id
 98e67ed59e1d1-3b970299905mr2470280a91.40.1797543479570; 
 Thu, 17 Dec 2026 13:37:59 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.37.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:37:59 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 00/24] Add Realm support to QEMU-VMM 
Date: Thu, 17 Dec 2026 15:37:33 -0600
Message-ID: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x429.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patchset provides minimal functionality to start a Realm VM
from an Arm RME capable host using the following command line:

qemu-system-aarch64 \
 -M confidential-guest-support=rme0,memory-backend=ram0 \
 -object rme-guest,id=rme0 \
 -object memory-backend-memfd,id=ram0,size=1G,share=on \
 -cpu host -M virt -enable-kvm -M gic-version=3,its=on -nodefaults ..

It is a refactoring of Jean-Philippe Brucker's initial work dating from a while
back.  It is based on Steven Price's latest work [1] and the integration branch
that comes with it.  It is also compatible with Michael Roth's third revision of
his work on guest-memfd convert-in-place [2], rebased to QEMU master.

It was tested on the QEMU SBSA machine.

For convenience a repository is hosted here [3], along with the TF-A [4],
RMM [5] and kernel [6].  Instructions to compile and run the entire stack are
here [7].

Of all the issues raised by Gavin in this post [8], only the last one, i.e (5),
has yet to be addressed.  The other ones have either been fixed or commented on.

[1]. https://lore.kernel.org/kvm/20261216161749.161009-1-steven.price@arm.com/ 
[2]. https://lore.kernel.org/kvm/20261007134323.1606088-1-michael.roth@amd.com/
[3]. https://gitlab.com/Linaro/cca-public/qemu/-/tree/upstream-v8?ref_type=heads
[4]. https://gitlab.com/Linaro/cca-public/tf-a/trusted-firmware-a/-/tree/cca/v13?ref_type=heads
[5]. https://gitlab.com/Linaro/cca-public/rmm/-/tree/cca/v20?ref_type=heads
[6]. https://gitlab.com/Linaro/cca-public/linux/-/tree/upstream-v7?ref_type=heads
[7]. https://gitlab.com/Linaro/cca-public/build-instructions
[8]. https://lore.kernel.org/kvm/20260903193611.1058589-1-mathieu.poirier@linaro.org/T/#ma596f1f403f045262a39cbddd796349eb7d02e63

v7: https://lore.kernel.org/kvm/20261209201627.358877-1-mathieu.poirier@linaro.org/
v6: https://lore.kernel.org/kvm/20261109223110.1619504-1-mathieu.poirier@linaro.org/
v5: https://lore.kernel.org/kvm/20261002202026.1204110-1-mathieu.poirier@linaro.org/
v4: https://lore.kernel.org/kvm/20260903193611.1058589-1-mathieu.poirier@linaro.org/
v3: https://lore.kernel.org/kvm/20260825220101.3443954-1-mathieu.poirier@linaro.org/
v2: https://lore.kernel.org/kvm/20260728192630.240375-1-mathieu.poirier@linaro.org/
v1: https://lists.gnu.org/archive/html/qemu-devel/2026-07/msg02307.html

Changes for V8:
- Added a missing `return` statement to patch 14/24 (Kohei)
- Fix compilation failure when CONFIG_USER_ONLY is set in 13/24 (Markus) 

Jean-Philippe Brucker (20):
  [NOT-FOR-MERGE] linux-headers: Add RME related definitions
  target/arm: Add confidential guest support
  target/arm/kvm: Split kvm_arch_get/put_registers
  target/arm/kvm-rme: Initialize vCPU
  target/arm/kvm: Create scratch Realm VM when requested
  target/arm/kvm: Use kvm_vm_check_extension() where necessary
  target/arm/kvm-rme: Keep track of images loaded in Realm memory
  target/arm/cpu: Set number of breakpoints and watchpoints in KVM
  target/arm/cpu: Set number of PMU counters in KVM
  target/arm/cpu: Don't read Realm registers
  hw/arm/virt: Set proper conduit method for Realms
  hw/arm/virt: Embed Realm VM type with IPA address space
  hw/arm/virt: Reserve one bit of guest physical address for RME
  hw/arm/virt: Disable DTB randomness for confidential VMs
  hw/arm/virt: Move virt_flash_create() to machvirt_init()
  hw/arm/virt: Use RAM instead of flash for confidential guest firmware
  target/arm/kvm-rme: Add DMA remapping for the shared memory region
  docs/interop/firmware.json: Add arm-rme firmware feature
  hw/arm/boot: Load DTB as is for confidential VMs
  hw/arm/boot: Skip bootloader for confidential guests

Lorenzo Pieralisi (1):
  target/arm/kvm: Add support for PSCI 0.2 to 'features' flag

Mathieu Poirier (3):
  target/arm/kvm-rme: Add mechanic to initialize realms
  target/arm/kvm-rme: Populate Realm with runtime images
  target/arm/cpu: Don't adjust virtual counter for Realms

 docs/interop/firmware.json                 |   5 +-
 docs/system/arm/virt.rst                   |   9 +-
 docs/system/confidential-guest-support.rst |   1 +
 hw/arm/boot.c                              |  70 +++-
 hw/arm/virt.c                              | 142 ++++++--
 hw/core/loader.c                           |  24 ++
 include/hw/arm/boot.h                      |   9 +
 include/hw/arm/virt.h                      |   2 +-
 include/hw/core/loader.h                   |  14 +
 linux-headers/linux/kvm.h                  |  18 +-
 qapi/qom.json                              |   1 +
 target/arm/arm-qmp-cmds.c                  |   1 +
 target/arm/cpu.c                           |   7 +
 target/arm/cpu.h                           |   7 +
 target/arm/cpu64.c                         | 135 +++++++
 target/arm/kvm-rme.c                       | 395 +++++++++++++++++++++
 target/arm/kvm-stub.c                      |   4 +
 target/arm/kvm.c                           | 223 +++++++++++-
 target/arm/kvm_arm.h                       |  10 +
 target/arm/meson.build                     |   5 +-
 20 files changed, 1030 insertions(+), 52 deletions(-)
 create mode 100644 target/arm/kvm-rme.c

-- 
2.53.0


