Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89326606A68C
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=JzInzeRD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbJXs-0006N1-G6; Wed, 09 Dec 2026 10:25:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dblanzeanu@linux.microsoft.com>)
 id 1xbJXk-0006MS-2N
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 10:25:21 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dblanzeanu@linux.microsoft.com>) id 1xbJXf-0003U3-7L
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 10:25:19 -0500
Received: from linux.microsoft.com (unknown [81.196.141.97])
 by linux.microsoft.com (Postfix) with ESMTPSA id 9AC3320B7166;
 Wed,  9 Dec 2026 07:25:09 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9AC3320B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1796829910;
 bh=acpcBrOXL9qfMDzFmKQMvxP7nGRog+5Ozgs8fbW77qg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=JzInzeRDEHybjBVPmsr8GlT3pBfJFsDzM0xZOVhWcS90K57kiWkUevSledDbVTdvh
 LqHM+qFKUixwM8B6BqXq/UcYU0HeLe0UHzg791VitgmGmdcPuLVrW4nI5pi4K9WQQl
 Qs20gHTJxtCxf4fBrBoqRSr7Y2/94VJT0Q/KGZgw=
Date: Wed, 9 Dec 2026 17:25:03 +0200
From: Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <dblanzeanu@linux.microsoft.com>
To: Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Wei Liu <wei.liu@kernel.org>,
 Magnus Kulke <magnuskulke@linux.microsoft.com>
Subject: Re: [PATCH] accel/mshv: Return -errno when vCPU creation fails
Message-ID: <axlyzzZNznEYoR9x@linux.microsoft.com>
References: <20261207224421.35493-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207224421.35493-1-philmd@oss.qualcomm.com>
Received-SPF: pass client-ip=13.77.154.182;
 envelope-from=dblanzeanu@linux.microsoft.com; helo=linux.microsoft.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:44:21PM +0100, Philippe Mathieu-Daudé wrote:
> Propagate the MSHV_CREATE_VP ioctl error from mshv_create_vcpu()
> through mshv_init_vcpu() instead of returning -1.
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>  accel/mshv/mshv-all.c       | 2 +-
>  target/i386/mshv/mshv-cpu.c | 5 +++--
>  2 files changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/accel/mshv/mshv-all.c b/accel/mshv/mshv-all.c
> index cd5b5d186313..0aab071457b4 100644
> --- a/accel/mshv/mshv-all.c
> +++ b/accel/mshv/mshv-all.c
> @@ -513,7 +513,7 @@ static int mshv_init_vcpu(CPUState *cpu)
>  
>      ret = mshv_create_vcpu(vm_fd, vp_index, &cpu->accel->cpufd);
>      if (ret < 0) {
> -        return -1;
> +        return ret;
>      }
>  
>      mshv_arch_init_vcpu(cpu);
> diff --git a/target/i386/mshv/mshv-cpu.c b/target/i386/mshv/mshv-cpu.c
> index c145bbc447b3..9f1b9a053ee3 100644
> --- a/target/i386/mshv/mshv-cpu.c
> +++ b/target/i386/mshv/mshv-cpu.c
> @@ -2239,8 +2239,9 @@ int mshv_create_vcpu(int vm_fd, uint8_t vp_index, int *cpu_fd)
>      };
>      ret = ioctl(vm_fd, MSHV_CREATE_VP, &vp_arg);
>      if (ret < 0) {
> -        error_report("failed to create mshv vcpu: %s", strerror(errno));
> -        return -1;
> +        ret = -errno;
> +        error_report("failed to create mshv vcpu: %s", strerror(-ret));
> +        return ret;
>      }
>  
>      *cpu_fd = ret;
> -- 
> 2.55.0

Reviewed-by: Doru Blânzeanu <dblanzeanu@linux.microsoft.com>

