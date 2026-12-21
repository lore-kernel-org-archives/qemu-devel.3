Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB19D606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 03:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRESEhMs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfUMb-0006na-UX; Sun, 20 Dec 2026 22:47:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfUMJ-0006mW-17
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 22:46:48 -0500
Received: from mail-pj2-x03.google.com ([2607:f8b0:4864:39::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fritchleybohrer@gmail.com>)
 id 1xfUMF-0006TT-4w
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 22:46:44 -0500
Received: by mail-pj2-x03.google.com with SMTP id
 98e67ed59e1d1-3b50fdbb269so1094751a91.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 19:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797824802; x=1798429602; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3ZJKMKQFOtTpNbJphmdx8Ad+JugeKQ8mYLMAOEaKu18=;
 b=FRESEhMsbEoqUxiICSck+e18ktOzBAFX7z5QNzVRlSfLST917y3d5O2yPPJJBPlI1R
 nhRnP32OCOOy4IDJEI1tj05cyrSGqjNe4V8pVah7Ub+R5e59znN/klcdrQHVBvHbsUcP
 NHEQHo5wEYJU/+slaI5YG6dJ0H7ui9UKOOxV2WP7A0Nfzjy8qp/yRJF6+B7t6MicCqZU
 OC7blbgkUgJJy+QcseVacPbffoe6Ob9JQNOQHRbkWxzGzj9B2Q812BFoefyCp/S8HLS/
 Uielqq1K+5MaFKc353dMz8aMZh5gEEyEQu9kEJ6T8N83Qu1JNBG3hCADwERDTMunBRtS
 uitg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797824802; x=1798429602;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3ZJKMKQFOtTpNbJphmdx8Ad+JugeKQ8mYLMAOEaKu18=;
 b=SzBm2cfyo6HVyn1ttmcgnljTJR62zqljNi+nJ66IBF3I2fRQ0a8BDXE4AiyHKPNXzl
 kGPfzUBXskJv9BfRbh0rJRTagkpXoYQMh6/oA3Xt4NQhQSg0JrppwJdhmRoEuabUBQ1g
 lgkdO7RsKjggV6T2Ljhdwd9pVwkhqkZLTafvGUmXCfnRARfmsDpAqw1zQjgPtk25HYkJ
 LA7ms/iXX7Y4YoMBVQ23FNYfCF947xDTCLMRRXqMkVjeC+G7Cbh+fgKgUKq7HtpBjYCU
 wo1JlQ+LjDicvaPLmpy7eOSkIN82skM+06hdbQuQTNN6NugWqYz0iDZO1QMcn+Bi9EXh
 4TdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE3ExC8HpKrB0tjDZjCYc+J/TBPeikp8crrwW5pD6kj2zIo3kweMUXMpYERHY0vULVWTVwHjo+dAiMy@nongnu.org
X-Gm-Message-State: AB4q+uHWbv7iV0HqWpsMuDE23lkYMV+Plzm0MWMS3iLJKQZaVfKmwS5F
 9lQthoVnx+Q9DICQRuV4N/HzZ7TuqDTbINQnBzwUF4bTpaJPU8WsDPK0
X-Gm-Gg: AZFdTZcqDDnNzDVLkFT/czuPK6M+InaPDvXV57id5B8+qD9QnvUwWvmSQgdifjW0NSm
 QUfEmnl1KYk3tzWLL2wJ2MdvdIJBdDPBRNoZxCdOn3OS9bKwjO7CN4+G9lJdzNfIdKzPVz1dIbL
 fdCDQrS871UQIF4r/HJt/F6sTxMuIi1p8V+AGJXjVMuK2q28r7hvURIhHp/xylp+2GKRvW/jxU/
 Y9Kf21y6MH9zn56Oo/f0HXsAjkNyNog8HLOqCKR0mEsz67GaSPASyVTxArQ982co1NFiZ55ortH
 LoYvW+4BegLc/NhJtcJHif1lpMgPV3Kji4w9tpCU7SqsIo27lbV7o4St0CYPy6R9G4AzaYXFMZr
 kaETVnOHN+YNizRFlJJYXmSrKCdfpGyEIjMIKUgij0fq5yuCthyLnce4y+OsPMy2il8+a5bSiso
 Ujiwu93/6krZFFCA+q7Mt6VUqtifu6K2MR03L3X5AJll6NFi6tWJHiwV6GQ38eqJjDiwFBbhdkk
 zjmJmNOw82Eud2RUFU1tt/BpdUTX7gqRfy12cb/ACYPYR9vBZv2nW673twn0Ua6SyC9Oo3ny5J1
 2E4NYSzpTEPPiIOl/+gB40TyQhG0fxhOWk8yGzvAAx9hMNi4mo5WGk/ZamhzRbAgAf//5yNxYPG
 JD8ILHjXdZgKF2fkl5vIZcsH9+regNmsf9pVj2atHwMi1UpXbQFbXaGJldvIIVvVFNyE=
X-Received: by 2002:a17:90b:2743:b0:3ba:9f62:98a9 with SMTP id
 98e67ed59e1d1-3ba9f629a10mr2654848a91.21.1797824801383; 
 Sun, 20 Dec 2026 19:46:41 -0800 (PST)
Received: from Dell-WorkStation.localdomain
 (111-243-104-247.dynamic-ip.hinet.net. [111.243.104.247])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afb8aesm9960649a91.3.2026.12.20.19.46.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 19:46:40 -0800 (PST)
From: Zephyr Li <fritchleybohrer@gmail.com>
To: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>
Cc: Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-riscv@nongnu.org, qemu-devel@nongnu.org,
 Zephyr Li <fritchleybohrer@gmail.com>
Subject: [PATCH v2 0/2] hw/riscv/iommu: Fix MSI debug translation
Date: Mon, 21 Dec 2026 11:46:14 +0800
Message-ID: <20261221034616.383731-1-fritchleybohrer@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::3;
 envelope-from=fritchleybohrer@gmail.com; helo=mail-pj2-x03.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

Register-based debug translation requests do not correctly handle
addresses matching virtual interrupt files.

https://gitlab.com/qemu-project/qemu/-/issues/3571

According to the RISC-V IOMMU specification, debug translation must
return the translated physical page number for valid Basic MSI PTEs
and report transaction type disallowed (cause 260) for valid MRIF MSI
PTEs.

Extract MSI PTE fetching and validation from riscv_iommu_msi_write()
into a separate helper. This allows the MSI PTE parsing logic to be
reused by register-based debug translation requests without delivering
an interrupt.

Bypass the IOTLB lookup for debug requests when MSI address translation
is enabled, as cached DMA translations lack the GPA needed for MSI
address matching.

Add qtest coverage for G-stage-only and nested translation modes, both
NW settings, and debug requests following DMA reads that populate the
IOTLB. Verify that debug translation does not modify the MRIF or
deliver an MSI.

Changes in v2:
- Rebase onto Alistair's riscv-to-apply.next (3a60ec89d0c5).
- Resolve conflicts in tests/qtest/iommu-riscv-test.c, keeping the
  queued MSI vector-mask tests alongside the MSI debug tests.

Build: ninja qemu-system-riscv64 tests/qtest/iommu-riscv-test
qtest (WSL x86_64, riscv64-softmmu): 23/23 passed

Zephyr Li (2):
  hw/riscv/iommu: Extract MSI PTE fetching
  hw/riscv/iommu: Fix MSI translation for debug requests

 hw/riscv/riscv-iommu.c         | 154 ++++++++++++++--------
 tests/qtest/iommu-riscv-test.c | 233 ++++++++++++++++++++++++++++++---
 2 files changed, 314 insertions(+), 73 deletions(-)

-- 
2.43.0


