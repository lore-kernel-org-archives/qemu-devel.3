Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5AC606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5udvAuV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd1XK-0003l0-3i; Mon, 14 Dec 2026 03:35:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fustini@kernel.org>)
 id 1xd1XI-0003ki-Hm; Mon, 14 Dec 2026 03:35:56 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fustini@kernel.org>)
 id 1xd1XG-0000lU-Q9; Mon, 14 Dec 2026 03:35:56 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E196D4004D;
 Mon, 14 Dec 2026 08:35:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8868A1F01566;
 Mon, 14 Dec 2026 08:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797237351;
 bh=Xuzi/eV3tXlTf0IC/kIK5d7NjL02Xf/cZkjCC4Q9lxs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=T5udvAuVbPdjPTwlzXXG1jHy/qqG/6f/GHJBE7wdUEfrDyfkxgP/clE+7bOoXc9aL
 bowWUKfcyTDFiIn9uBgo925x1RWurI9QPF5nPSQHZjRIj42KGkwqhFQQQt4HyVpllx
 sKIlvHvMFVW7Wymk+1xAmHRltxmgUl727cAvCOquQka/ILw7Npi0403uDn9ha8Gnj1
 gkxKcp40gEECSk2GBhLzDF4bK4Wyfh8Unv0ANEWwTqv7XLHUd527B7lUMqc6NOlw0Z
 PjxjW7lWTcjpK80914P7CtY0hVtkN+QDIJF209pn2bm8RK7YzoegHMue0iWwjM9YPi
 TyOYmTwXVWKFA==
Date: Mon, 14 Dec 2026 00:35:50 -0800
From: Drew Fustini <fustini@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com,
 armbru@redhat.com, michael.roth@amd.com, eblake@redhat.com,
 farosas@suse.de, lvivier@redhat.com, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org, jic23@kernel.org
Subject: Re: [PATCH v2 05/29] hw/acpi: Build PPTT rev 3 with cache IDs for
 MPAM cross-references
Message-ID: <ax-qZpLZIm62GUNL@thelio>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-6-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208035813.3983305-6-ruanjinjie@huawei.com>
Received-SPF: pass client-ip=172.234.252.31; envelope-from=fustini@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:57:49AM +0800, Jinjie Ruan wrote:
> The MPAM ACPI table points at cache MSCs via a cache_reference that
> is resolved against a PPTT cache node carrying a Cache ID (only
> present in PPTT revision 3, with the Cache ID valid flag).  Without
> it, cache MSCs cannot be associated with caches and are rejected.
> 
> Bump the PPTT to revision 3 and give every cache node an ID. The
> encoding is implementation defined, build a 32-bit ID as below:
> 
>   bits 31:24  cache type
>   bits 23:16  cache level
>   bits 15:0   index of the first CPU in the cache's topology container

I noticed while working on the RISC-V RQSC series [1] these cache IDs
result in odd looking resctrl schemata. Linux uses the cache ID as the
resctrl domain ID so a machine with two L2 caches and one L3 shows:
    
  L2:33685504=fff;33685508=fff
  L3:33751040=ffff

This is not a big problem, but I am wondering if we could do something
more user friendly. Maybe it would be better to 
  
  bits 31:4  index of the first CPU in the cache's topology container
  bits 3:1   cache level
  bit 0      set for an instruction cache

The macro would then be:

#define PPTT_CACHE_ID(type, level, cpu)                          \
    (((uint32_t)(cpu) << 4) | ((uint32_t)(level) << 1) |         \
     ((type) == INSTRUCTION_CACHE))

The schemata for my example would become:

  L2:4=fff;68=fff
  L3:6=ffff

Thanks,
Drew
  
[1] https://lore.kernel.org/qemu-devel/20261129-riscv-rqsc-v3-0-dc15db6e9915@kernel.org/


