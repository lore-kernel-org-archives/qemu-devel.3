Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14F5606A335
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=D05Bot64
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawTi-0008II-7f; Tue, 08 Dec 2026 09:47:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xawTg-0008ED-2Z
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:47:36 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xawTd-0002MO-4n
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:47:35 -0500
Received: from example.com (unknown [167.220.208.91])
 by linux.microsoft.com (Postfix) with ESMTPSA id 556CF20B717B;
 Tue,  8 Dec 2026 06:47:25 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 556CF20B717B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1796741246;
 bh=O8i6INSaieAGIDuCRsK9Pta41HuKHRdqqkVy02KvGDI=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=D05Bot64xdEOf/5zAijumoX9bBD80x6UfJoDN/DC3NkXSkAvBC+SkVJfnsq/Ww61j
 KaJyvd6DDHXfV7fujB03BvPssRA5xTbO1JEgITuB1oWUTWRjC5sd7KJBHX8vPrLgf4
 OIRTMBl4GCVKRMvRP57J/h4aaiGMaqYuoQ38d1Rg=
Date: Tue, 8 Dec 2026 15:47:24 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: Mohamed Mediouni <mohamed@unpredictable.fr>
Cc: qemu-devel@nongnu.org, Pedro Barbuda <pbarbuda@microsoft.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: Re: [PATCH] whpx: i386: do not override CET/IBT CPUID values
Message-ID: <axgYfGlXPb/3PSLe@example.com>
References: <20261201003224.89150-1-mohamed@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201003224.89150-1-mohamed@unpredictable.fr>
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 01:32:24AM +0100, Mohamed Mediouni wrote:
> From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> 
> There's no need to anymore, and there's a user
> ask to be able to disable it as it causes instability
> on some systems.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5031
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>  target/i386/whpx/whpx-all.c | 13 -------------
>  1 file changed, 13 deletions(-)
> 
> diff --git a/target/i386/whpx/whpx-all.c b/target/i386/whpx/whpx-all.c
> index df1c772eb3..80d7743505 100644
> --- a/target/i386/whpx/whpx-all.c
> +++ b/target/i386/whpx/whpx-all.c
> @@ -2685,19 +2685,6 @@ int whpx_vcpu_run(CPUState *cpu)
>              /* Dynamic depending on XCR0 and XSS, so query DefaultResult */
>              if (vcpu->exit_ctx.CpuidAccess.Rax == 0x07
>                  && vcpu->exit_ctx.CpuidAccess.Rcx == 0) {
> -                if (vcpu->exit_ctx.CpuidAccess.DefaultResultRdx
> -                    & CPUID_7_0_EDX_CET_IBT) {
> -                    reg_values[3].Reg32 |= CPUID_7_0_EDX_CET_IBT;
> -                } else {
> -                    reg_values[3].Reg32 &= ~CPUID_7_0_EDX_CET_IBT;
> -                }
> -
> -                if (vcpu->exit_ctx.CpuidAccess.DefaultResultRcx
> -                    & CPUID_7_0_ECX_CET_SHSTK) {
> -                    reg_values[2].Reg32 |= CPUID_7_0_ECX_CET_SHSTK;
> -                } else {
> -                    reg_values[2].Reg32 &= ~CPUID_7_0_ECX_CET_SHSTK;
> -                }
>  
>                  if (vcpu->exit_ctx.CpuidAccess.DefaultResultRcx
>                      & CPUID_7_0_ECX_OSPKE) {
> -- 
> 2.54.0 (Apple Git-157)
> 
> 
> 

Reviewed-by: Magnus Kulke <magnuskulke@linux.microsoft.com>

