Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85119606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jdUrPh5u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xefyM-0007h0-Ki; Fri, 18 Dec 2026 16:58:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xefy9-0007gM-Jz
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:58:30 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xefy7-0003eo-UE
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:58:29 -0500
Received: from example.com (p50892ec8.dip0.t-ipconnect.de [80.137.46.200])
 by linux.microsoft.com (Postfix) with ESMTPSA id A1D9B20B716F;
 Fri, 18 Dec 2026 13:58:24 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com A1D9B20B716F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797631105;
 bh=J0GJ04rilde68eo3OIEPm3uvQrnidcVbbIkKGvbN5z0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=jdUrPh5ue0VrRHSns70zw4bsysXvtWVZn0pTKhvWU0xHfAUdgTxpOjCpi0Y74t4o0
 NbPC2a3attF/gz30dzS1V9tSnTs6cNPb5zqW1zZr72nVQs5wIcv51vgd8L2p2p2BcO
 LxBm8P3C0n4ZVtrSfmn50/nQY/o4w4KPybs59+yM=
Date: Fri, 18 Dec 2026 22:58:20 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: qemu-devel@nongnu.org
Cc: Doru =?utf-8?Q?Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>, 
 Wei Liu <wei.liu@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Doru =?utf-8?Q?Bl=C3=A2nzeanu?= <doru.blanzeanu@microsoft.com>,
 Wei Liu <liuwe@microsoft.com>
Subject: Re: [PATCH] target/i386/mshv: set hypercall MSR runtime-unsafe
Message-ID: <ayWsa-VyiAdXBzJv@example.com>
References: <20261125143211.51151-1-magnuskulke@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125143211.51151-1-magnuskulke@linux.microsoft.com>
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

On 25 Nov, Magnus Kulke wrote:
> Windows locks HV_X64_REGISTER_HYPERCALL after configuring it, so writing
> back even the same value will fail. Hence we mark it as not runtime safe,
> so e.g. an "info registers" command will not fail to writeback the MSRs.
> 
> Signed-off-by: Magnus Kulke <magnuskulke@linux.microsoft.com>
> Reviewed-by: Wei Liu <wei.liu@kernel.org>
> Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>  target/i386/mshv/msr.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/target/i386/mshv/msr.c b/target/i386/mshv/msr.c
> index a06844cc99..5696b7eb83 100644
> --- a/target/i386/mshv/msr.c
> +++ b/target/i386/mshv/msr.c
> @@ -332,6 +332,8 @@ static bool msr_is_runtime_safe(uint32_t name)
>       * while the guest's timer is not frozen.
>       */
>      case HV_X64_REGISTER_TSC:
> +    /* Once locked, the hypercall MSR rejects writes even w/ the same value */
> +    case HV_X64_REGISTER_HYPERCALL:
>          return false;
>      default:
>          return true;
> 
> -- 
> 2.34.1
> 

queued for 20261218

