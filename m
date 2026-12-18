Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAD7606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=QDmIrbMc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xefp4-0004lI-6w; Fri, 18 Dec 2026 16:49:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xefp0-0004it-V0
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:49:02 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xefoz-00010h-E0
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:49:02 -0500
Received: from example.com (p50892ec8.dip0.t-ipconnect.de [80.137.46.200])
 by linux.microsoft.com (Postfix) with ESMTPSA id E7CE120B716F;
 Fri, 18 Dec 2026 13:48:57 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E7CE120B716F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797630539;
 bh=UpILpWl/Q+gl+Y1WdVS8Hu4GAeCup2R+x32vEMsC/5I=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=QDmIrbMcI2BzRzlXegbzC5MhZYg0Aai5JAHLpCZMosvG0V0dMsc0TT0zZgEsrYj+o
 WvlXZ/UPQI72QXJqBnm3TY9H0XclWAFd63PgsUYmvQjqL5h0ZATGi7Qgo7JpvRO0wF
 psP/9blQrNqwSyyDLaPmNH0RpQfR93JFxTMiobt4=
Date: Fri, 18 Dec 2026 22:48:53 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: Doru =?utf-8?Q?Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>
Cc: qemu-devel@nongnu.org, 
 Doru =?utf-8?Q?Bl=C3=A2nzeanu?= <dblanzeanu@microsoft.com>,
 Wei Liu <liuwe@microsoft.com>, 
 Magnus Kulke <magnuskulke@microsoft.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Wei Liu <wei.liu@kernel.org>, Zhao Liu <zhao1.liu@intel.com>
Subject: Re: [PATCH v4 0/2] Add CPU topology extension support for mshv guests
Message-ID: <ayWqOXPwYaLVDfOJ@example.com>
References: <20261203155211.42970-1-dblanzeanu@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203155211.42970-1-dblanzeanu@linux.microsoft.com>
Received-SPF: pass client-ip=13.77.154.182;
 envelope-from=magnuskulke@linux.microsoft.com; helo=linux.microsoft.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03 Dec, Doru Blânzeanu wrote:
> This patch changes how MSHV constructs and registers the guest CPUID table.
> It consists of three commits:
> 
> 1. mshv/mshv-cpu.c: Collect all Intel topology subleaves and AMD cache subleaves
> 2. target/i386/mshv: Initialize the extended CPUID limit for host/max CPUs
> 
> Previous to the first commit, `collect_cpuid_entries` treated `0x0b` and `0x1f`
> like ordinary leaves and collected only sub-leaf zero. But these Intel topology
> leaves contain one sub-leaf per topology level.
> With this patch, now it repeatedly calls `cpu_x86_cpuid` and stores every
> result until ECX[15:8] becomes zero (same as kvm does).
> This fix correctly reports CPU topology and cache leaves when TOPOEXT is
> enabled.
> 
> The second commit changes the minimum extended CPUID xlevel to 0x8000_001E during
> mshv instance initialization for host/max CPUs (the ones that have TOPOEXT
> enabled).
> 
> Changes since V3:
> - Slight changes in commit message to better reflect the changes in the code
> - Refactor the leaf collection to use a switch statement instead of if/else
> 
> Changes since V2:
> - Drop the unconditional SMT support in the mshv partition. It will be submitted
>   in a later patch
> - Change how xlevel is set, from generic accelerator to mshv specific.
>   Now, mshv follows kvm's approach of setting xlevel to the host's visible
>   extended CPUID maximum for host/max CPUs.
> 
> Changes since V1:
> - Enable SMT support in the mshv partition
> 
> Doru Blânzeanu (2):
>   mshv/mshv-cpu.c: Collect all Intel topology subleaves and AMD cache
>     subleaves
>   target/i386/mshv: Initialize the extended CPUID limit for host/max
>     CPUs
> 
>  target/i386/mshv/mshv-cpu.c | 131 ++++++++++++++++++++++--------------
>  1 file changed, 80 insertions(+), 51 deletions(-)
> 
> -- 
> 2.48.1.vfs.0.0

queued for 20261218

