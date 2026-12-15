Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F179606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqFYR7ix
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdZnN-00069t-UE; Tue, 15 Dec 2026 16:10:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fustini@kernel.org>)
 id 1xdZnL-00069Q-7h; Tue, 15 Dec 2026 16:10:47 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fustini@kernel.org>)
 id 1xdZnI-0004Uu-LE; Tue, 15 Dec 2026 16:10:46 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 014BF60F8B;
 Tue, 15 Dec 2026 21:10:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BFB31F00936;
 Tue, 15 Dec 2026 21:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797369042;
 bh=QD0519MUATWEcWgujxNdA1nIbsMSRqWdRkGtEX1aKU0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=NqFYR7ixKEK7HJVfgP14lpERxHGoN9dIfQJzBTJvZYFyqo6mCFAQO0h7puzt5HIxP
 d3zPshZ2o5DvwLQXLXhwfQ17OlIRNIqZ1iF2s0p505NCz335NXcNNXKEuER1CX6mHa
 AI9PGM54pQGLSaXVipBp60PorbcGfQoEeTVjHp5ItLLDPrEejAGNlqjQsDfJBvP1u9
 YzX89ZQlSZ/K4XBpnZZOadt0Hku3QGPUxwDf52aqXYmi8QecZLFhAlZ40WuVUFuQbS
 bMse6FCrFJeJSuyRv2gi6S5zfShc2uDy0TAhfYjoQNn9oToLe6m7RmD2x5SDEvROvC
 mNN5phhxw2u6g==
Date: Tue, 15 Dec 2026 13:10:41 -0800
From: Drew Fustini <fustini@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
 peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, armbru@redhat.com, michael.roth@amd.com,
 eblake@redhat.com, farosas@suse.de, lvivier@redhat.com,
 qemu-arm@nongnu.org, qemu-devel@nongnu.org, jic23@kernel.org
Subject: Re: [PATCH v2 05/29] hw/acpi: Build PPTT rev 3 with cache IDs for
 MPAM cross-references
Message-ID: <ayGs0S91Mb6kjlsI@thelio>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-6-ruanjinjie@huawei.com>
 <ax-qZpLZIm62GUNL@thelio>
 <c1895697-1985-4ca6-b9a9-65023b14514a@huawei.com>
 <20261214115252.00003e2d@oss.qualcomm.com>
 <12edbdf6-efe4-488e-beaf-3d51b0baa8b2@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <12edbdf6-efe4-488e-beaf-3d51b0baa8b2@huawei.com>
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=fustini@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -58
X-Spam_score: -5.9
X-Spam_bar: -----
X-Spam_report: (-5.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:12:48AM +0800, Jinjie Ruan wrote:
> 
> 
> 在 2026/12/15 3:52, Jonathan Cameron 写道:
> > On Mon, 14 Dec 2026 21:01:08 +0800
> > Jinjie Ruan <ruanjinjie@huawei.com> wrote:
> > 
> >> Hi Drew,
> >>
> >> 在 2026/12/14 16:35, Drew Fustini 写道:
> >>> On Tue, Dec 08, 2026 at 11:57:49AM +0800, Jinjie Ruan wrote:  
> >>>> The MPAM ACPI table points at cache MSCs via a cache_reference that
> >>>> is resolved against a PPTT cache node carrying a Cache ID (only
> >>>> present in PPTT revision 3, with the Cache ID valid flag).  Without
> >>>> it, cache MSCs cannot be associated with caches and are rejected.
> >>>>
> >>>> Bump the PPTT to revision 3 and give every cache node an ID. The
> >>>> encoding is implementation defined, build a 32-bit ID as below:
> >>>>
> >>>>   bits 31:24  cache type
> >>>>   bits 23:16  cache level
> >>>>   bits 15:0   index of the first CPU in the cache's topology container  
> >>>
> >>> I noticed while working on the RISC-V RQSC series [1] these cache IDs
> >>> result in odd looking resctrl schemata. Linux uses the cache ID as the
> >>> resctrl domain ID so a machine with two L2 caches and one L3 shows:
> >>>     
> >>>   L2:33685504=fff;33685508=fff
> >>>   L3:33751040=ffff
> >>>
> >>> This is not a big problem, but I am wondering if we could do something
> >>> more user friendly. Maybe it would be better to 
> >>>   
> >>>   bits 31:4  index of the first CPU in the cache's topology container
> >>>   bits 3:1   cache level
> >>>   bit 0      set for an instruction cache
> >>>
> >>> The macro would then be:
> >>>
> >>> #define PPTT_CACHE_ID(type, level, cpu)                          \
> >>>     (((uint32_t)(cpu) << 4) | ((uint32_t)(level) << 1) |         \
> >>>      ((type) == INSTRUCTION_CACHE))
> >>>
> >>> The schemata for my example would become:
> >>>
> >>>   L2:4=fff;68=fff
> >>>   L3:6=ffff  
> >>
> >> I'm fine with both of the two encodings. What suggestions does everyone
> >> have?
> > 
> > 
> > Don't care.  Drew's version only smells better with relatively small
> > numbers of CPUs.  It'll get hideous again with a few hundred / thousands.
> 
> OK，I will adopt Drew's suggestion in v3.

Thanks. I know it is not a perfect solution. My RISC-V systems are quite
modest in comparison.

BTW, what do the cache IDs look like on big ARM servers?

> > Hex would be nice for the resctl print but ah well.  Let us not over engineer
> > for that interface.   However I don't mind which secheme.
> 
> This is indeed the root cause of the trouble.

Yeah, good point. resctrl is going through an overhaul with the generic
schema v3 proposal [1], so it may be possible to tweak this. I'll take a
look.

Thanks,
Drew

[1] https://lore.kernel.org/lkml/b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com/

