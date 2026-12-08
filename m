Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5335606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=FPtI416i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xay33-0002az-64; Tue, 08 Dec 2026 11:28:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dblanzeanu@linux.microsoft.com>)
 id 1xay2w-0002aW-M2
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:28:07 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dblanzeanu@linux.microsoft.com>) id 1xay2p-0005Vn-5J
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:28:01 -0500
Received: from linux.microsoft.com (unknown [81.196.141.97])
 by linux.microsoft.com (Postfix) with ESMTPSA id 843EF20B717A;
 Tue,  8 Dec 2026 08:27:51 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 843EF20B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1796747274;
 bh=wO4eu+ZjDPKYdtpX1ixNBL2RHoL7ncmbrdLh26gqQhA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=FPtI416ipXqlgx8ve2hWul8APjf5QFnhZtXgq+y9ZRG4Y1uHci8ETrO6yDSSMHDST
 ZD1y5Wuw65ZunmoRxSoI9K/dEAcnFC5oryvkm4YNxJSGYtF1uxdShOuqQs8ZWSNJ5b
 nQolIq6Ya4xgH3C3r2kgRi95ujcKPbJgCB33jlK4=
Date: Tue, 8 Dec 2026 18:27:46 +0200
From: Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <dblanzeanu@linux.microsoft.com>
To: Magnus Kulke <magnuskulke@linux.microsoft.com>
Cc: qemu-devel@nongnu.org, Wei Liu <wei.liu@kernel.org>,
 Richard Henderson <richard.henderson@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <doru.blanzeanu@microsoft.com>,
 =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>,
 Wei Liu <liuwe@microsoft.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Magnus Kulke <magnuskulke@microsoft.com>,
 Daniel =?iso-8859-1?Q?P=2E_Berrang=E9?= <berrange@redhat.com>
Subject: Re: [PATCH 2/4] accel/mshv: stop VM on vCPU execution errors
Message-ID: <axgwAgRHyy-oH3NK@linux.microsoft.com>
References: <20261028125308.147630-1-magnuskulke@linux.microsoft.com>
 <20261028125308.147630-3-magnuskulke@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261028125308.147630-3-magnuskulke@linux.microsoft.com>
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

On Wed, Oct 28, 2026 at 01:53:06PM +0100, Magnus Kulke wrote:
> Currently we abort the process immediately if the ioctl returns an
> error, so the error handling routine outside the loop cannot be reached.
> We also enumerate the enum variants explicitly to make it obvious how
> every exit reason is being handled.
> 
> Signed-off-by: Magnus Kulke <magnuskulke@linux.microsoft.com>
> ---
>  accel/mshv/mshv-all.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/accel/mshv/mshv-all.c b/accel/mshv/mshv-all.c
> index d820a67b95..7289c8d1c2 100644
> --- a/accel/mshv/mshv-all.c
> +++ b/accel/mshv/mshv-all.c
> @@ -778,8 +778,8 @@ static int mshv_cpu_exec(CPUState *cpu)
>  
>          ret = mshv_run_vcpu(mshv_state->vm, cpu, &mshv_msg, &exit_reason);
>          if (ret < 0) {
> -            error_report("Failed to run on vcpu %d", cpu->cpu_index);
> -            abort();
> +            error_report("Failed to run on vCPU %d", cpu->cpu_index);
> +            break;
>          }
>  
>          switch (exit_reason) {
> @@ -788,7 +788,8 @@ static int mshv_cpu_exec(CPUState *cpu)
>          case MshvVmExitDebug:
>              ret = EXCP_DEBUG;
>              break;
> -        default:
> +        case MshvVmExitSpecial:
> +        case MshvVmExitShutdown:
>              ret = EXCP_INTERRUPT;
>              break;
>          }
> -- 
> 2.34.1

Reviewed-by: Doru Blânzeanu <dblanzeanu@linux.microsoft.com>

