Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA08A606A326
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bD/77Fe2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdWUM-0004Wg-Kc; Tue, 15 Dec 2026 12:39:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fustini@kernel.org>)
 id 1xdWUI-0004W7-TR; Tue, 15 Dec 2026 12:38:55 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fustini@kernel.org>)
 id 1xdWUG-0005Rl-Vq; Tue, 15 Dec 2026 12:38:54 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A42FC43BC9;
 Tue, 15 Dec 2026 17:38:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1701F01566;
 Tue, 15 Dec 2026 17:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797356323;
 bh=Lmoqn5sxCYuul8SRzwmgpoa4x2mgp60qJQZ0HjWCfLo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=bD/77Fe29WQrTyJi9MNTBJupjXiw3/Ah/HGMJ/NjmzeK85H938OkT+NUA+oig+thH
 zOur8sSWFna7onM0R+K7lIY89Y+aka+GnjafMiifN//Ye+vI5Rx9Be/L9EXM3VyKrF
 n4yKBTAs/DPsnq1u6xoRrVvprtKPTKmGiLUmaEyD09hULRoq1KHS3S67nCwjwaEgcq
 Wr+UcyliOBA4UbR3mTrUed165XSGjBC7cxMdACLm2yQOlOnt3k+Ugq1NHB0gY2iK5O
 fJrvhKADJuywqraP0IP0BoC/GM1//MmXTRmmI4xZYAtwgG7OckWtJpPp0deTAByWrD
 JGzXVNu3HrcuA==
Date: Tue, 15 Dec 2026 09:38:42 -0800
From: Drew Fustini <fustini@kernel.org>
To: Sunil V L <sunilvl@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/6] RISC-V: ACPI: Add PPTT support
Message-ID: <ayF7IsFWYTN160cW@thelio>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
Received-SPF: pass client-ip=172.234.252.31; envelope-from=fustini@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:03:51PM +0530, Sunil V L wrote:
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
> 
> Changes since v2:
> 	1) Added cache descriptor fields to the RISC-V CPU definition.
> 	2) Removed hardcoding of cache values for generic cpu.
> 	3) Updated the virt machine to get the cache details from the CPU model.
> 	4) Added documentation patch for virt machine as per Alistair's feedback.
> 	5) Updated RB tags.

Thanks for sending v3.

I tried v3 on riscv-to-apply.next and I don't see any caches in the PPTT
with rv64 or max because neither sets cache_desc. My RQSC series needs
the caches to be in the PPTT.

Is the plan for a vendor cpu to add them in a follow-up?

Thanks,
Drew

