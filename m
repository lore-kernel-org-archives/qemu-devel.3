Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDEB606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 20:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=OmGfzcT4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb1R1-0004bG-LX; Tue, 08 Dec 2026 15:05:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xb1R0-0004aB-AJ
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 15:05:10 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xb1Qy-0006Ln-NI
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 15:05:09 -0500
Received: from example.com (p3e9c0298.dip0.t-ipconnect.de [62.156.2.152])
 by linux.microsoft.com (Postfix) with ESMTPSA id A9EB420B717A;
 Tue,  8 Dec 2026 12:05:03 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com A9EB420B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1796760304;
 bh=FzBMmpfQVmg4IL3POrqlb84cdc89R19ftpImVoCltoE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=OmGfzcT4WFMfSXeOzfrwiq2LZVNjW3Qahkpbaiv+UTTb0uqLIOgGL5dmbLLQrGc4q
 HjcOR2taWGVsyoxU584x6Cm8fSnG4/7D+IHPJo0u9bAYFLS1MMWq6/MUNJX6pWAtzM
 tVlGF/VfzIMPvrYSN3RJnCxIjK6Vd9nKCfrnAgZA=
Date: Tue, 8 Dec 2026 21:05:02 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Wei Liu <wei.liu@kernel.org>,
 Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <dblanzeanu@linux.microsoft.com>
Subject: Re: [PATCH] accel/mshv: Return -errno when vCPU creation fails
Message-ID: <axhi7r4oymLUqgh2@example.com>
References: <20261207224421.35493-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207224421.35493-1-philmd@oss.qualcomm.com>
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

Thanks. We probably want to do this consistently for all ioctl
invocations in the accelerator, I'll take a note.

Reviewed-by: Magnus Kulke <magnuskulke@linux.microsoft.com>

