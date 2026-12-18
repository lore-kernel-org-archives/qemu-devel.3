Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4263606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=YTeN6HnK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xefnq-0003jF-2y; Fri, 18 Dec 2026 16:47:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xefnd-0003bh-5F
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:47:38 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xefnb-0004uN-HU
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:47:36 -0500
Received: from example.com (p50892ec8.dip0.t-ipconnect.de [80.137.46.200])
 by linux.microsoft.com (Postfix) with ESMTPSA id 52D9320B7170;
 Fri, 18 Dec 2026 13:47:31 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 52D9320B7170
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797630452;
 bh=M7IdDVpHGWyr0ZzlmU+Egny1KufY5u1M+KzQ3uAaEOE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=YTeN6HnKo8xMJPPdWqTT52k3nJ7BpSA2s3EFUds+wYX4WHfOLzvU+k7zEW+ZiW8cm
 qaAOrrXD7t8EBtioA2CONAKQtdGgu/4YBejSdYyPcH1PmH9/bYjtKKalGu4/gCF88M
 HHHw4tmaraSBgF/RUOWnWO8PjeoX1wPTM3CrauEw=
Date: Fri, 18 Dec 2026 22:47:27 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: Doru =?utf-8?Q?Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>
Cc: qemu-devel@nongnu.org, Magnus Kulke <magnuskulke@microsoft.com>, 
 Wei Liu <wei.liu@kernel.org>, Wei Liu <liuwe@microsoft.com>, 
 Doru =?utf-8?Q?Bl=C3=A2nzeanu?= <dblanzeanu@microsoft.com>
Subject: Re: [PATCH v2 0/2] acce/mshv: size XSAVE buffers from the hypervisor
Message-ID: <ayWp3ou_rKL4zUiy@example.com>
References: <20260922142156.89306-1-dblanzeanu@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20260922142156.89306-1-dblanzeanu@linux.microsoft.com>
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

On 22 Sep, Doru Blânzeanu wrote:
> This patch series allows Qemu to dynamically size the xsave area from the
> hypervisor by reading the property HV_PARTITION_PROPERTY_MAX_XSAVE_DATA_SIZE.
> 
> Previously, the xsave area size was set to 4kB and as a consequence AMX Tiles
> feature couldn't be enabled because it needs more than the 4kB allocated.
> With this change, Qemu enables all the xsave features in the partition, and it
> queries the hypervisor to retrieve the maximum size of xsave.
> The size is cached in `MshvState` at vCPU arch initialization time to be used
> later for MSHV_{GET/SET}_VP_XSAVE.
> 
> To correctly advertise AMX support, we remove the logic disabling the AMX at
> CPUID and partition level.
> 
> Changes from v1:
> - change max xsave area size retrieval to be done only the first vcpu by
>   checking against the `first_cpu` global
> - change error handling for `mshv_get_max_xsave_size` and instead add assert for
>   the return value to signal something broken in case of failure
> 
> Doru Blânzeanu (2):
>   accel/mshv: size XSAVE buffers from the hypervisor
>   accel/mshv: enable amx tiles support for guests
> 
>  accel/mshv/mshv-all.c       | 39 ++++++++++++++++++++++++------------
>  accel/mshv/trace-events     |  2 ++
>  include/system/mshv_int.h   |  3 +++
>  target/i386/mshv/mshv-cpu.c | 40 ++++++++++++++-----------------------
>  4 files changed, 46 insertions(+), 38 deletions(-)
> 
> -- 
> 2.53.0

queued for 20261218

