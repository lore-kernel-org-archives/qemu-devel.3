Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBE8606A334
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfnVdg6a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xalk7-0003qs-Ai; Mon, 07 Dec 2026 22:19:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>)
 id 1xalk1-0003qY-Vn; Mon, 07 Dec 2026 22:19:47 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>)
 id 1xalk0-0006rO-2w; Mon, 07 Dec 2026 22:19:45 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1202D611D8;
 Tue,  8 Dec 2026 03:19:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 992761F0092B;
 Tue,  8 Dec 2026 03:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796699979;
 bh=nUj3WPxjaK7pycPTfTYjaRr9d484wDIGWySHp1QDveM=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=TfnVdg6aHrHeHHXs4K+8SIR3IpRU7f/bUlz+wdaSi353QXKyGi6P4LfKtuqxZdH5P
 UXQQZwWufrdHACCLQuCaM0MoBQVSLfngXDk/x5iY4VNnDoFG6une7AfeqfpSfd8hTu
 4ICIgwHaW8m4NO/Orq5qyWJczBdW7UrWrAyIHrJ3H11mCrNX4+dWHQTe2ZOoR9mlWE
 Ju+3+qz3bddlYkPOzEouxmvZT23dkiwWVZ3/PJDQr60SkEKUrRTKHeBFrLcScL38mJ
 3b3Hj2EjnScG4Yg/KAQ6EU0JgL4IVKdGcse15ubZC5bQ7jX9HtcmHHx5HfLIfWR7NP
 Aef/dVAt3GzZA==
Date: Tue, 8 Dec 2026 03:19:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Sunil V L <sunilvl@oss.qualcomm.com>, Shankar C
 <shankar.c@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, Pierrick Bouvier
 <pierrick.bouvier@oss.qualcomm.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, Daniel Henrique Barboza
 <daniel.barboza@oss.qualcomm.com>, LIU Zhiwei
 <zhiwei_liu@linux.alibaba.com>, Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>, Igor Mammedov
 <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>, Drew Fustini
 <fustini@kernel.org>, Anup Patel <anup.patel@oss.qualcomm.com>, Prajwal N
 <prajwal.n@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/6] RISC-V: ACPI: Add PPTT support
Message-ID: <20261208031931.18611d0a@jic23-hlaptop>
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=jic23@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -46
X-Spam_score: -4.7
X-Spam_bar: ----
X-Spam_report: (-4.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu,  3 Dec 2026 23:03:51 +0530
Sunil V L <sunilvl@oss.qualcomm.com> wrote:

> Hi all,
> 
> This series adds ACPI Processor Properties Topology Table (PPTT) support
> to the RISC-V virt machine. PPTT allows the guest to discover the
> processor and cache topology exposed by the machine, which can help with
> scheduling and cache-management decisions.
> 
> RISC-V does not provide an architectural mechanism to discover cache
> topology through CPU registers. Therefore, the cache information needs
> to be provided by the CPU model or platform.
> 
> Following review feedback, the default cache definitions are moved into
> the CPU model rather than being hardcoded in the virt machine. This
> allows the virt machine to use the cache information provided by the
> selected CPU model and enables vendor-specific CPU models to define
> their own cache configurations in the future.
> 
> The series also updates the bios-tables-test data for PPTT.
> 
> This work builds on the earlier discussion and implementation:
> https://lists.gnu.org/archive/html/qemu-riscv/2024-01/msg00928.html
> 
> I have retained Sia Jee Heng's contribution and included his
> Signed-off-by tag in the relevant patch.

This all looks good to me (other than the accidental patch!)

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> 


