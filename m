Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583A5606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=M3Zi+9U7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd36m-0003JX-UD; Mon, 14 Dec 2026 05:16:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xd36j-0003JB-6a
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 05:16:37 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xd36e-00006a-U4
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 05:16:35 -0500
Received: from example.com (unknown [167.220.208.33])
 by linux.microsoft.com (Postfix) with ESMTPSA id 7AA4C20B7168;
 Mon, 14 Dec 2026 02:16:22 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7AA4C20B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797243384;
 bh=ePMRfL+JLlpWOuyWsVkx98zFYQyrdvdYxlSNlLEg2r0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=M3Zi+9U7FxEOUzqnRERE0JQsJGm3bGgE/fRIOTJ+1zwi9XdhsqRAYxCivE6F6BIuY
 fBz1wQuzOVNwJ91D5H0jeUcTPNPmip3ToZVHzCmq25orB9VslcMFGavBtMpASEeDHF
 i2GyuKZZVoCZ5skociK1L476YbSYIAZKAvbR79/4=
Date: Mon, 14 Dec 2026 11:16:24 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: Mohamed Mediouni <mohamed@unpredictable.fr>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Doru =?utf-8?Q?Bl=C3=A2nzeanu?= <doru.blanzeanu@microsoft.com>,
 Wei Liu <liuwe@microsoft.com>, 
 Doru =?utf-8?Q?Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>, Wei Liu <wei.liu@kernel.org>
Subject: Re: [PATCH v2] target/i386/mshv: feature-gate tsc-deadline msr
Message-ID: <ax-_se_6mf19SVx8@example.com>
References: <20261211130925.321926-1-magnuskulke@linux.microsoft.com>
 <4116E001-948B-425E-8DE5-9DB65E3CF71E@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4116E001-948B-425E-8DE5-9DB65E3CF71E@unpredictable.fr>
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

On 14 Dec, Mohamed Mediouni wrote:
> 
> 
> > On 11. Dec 2026, at 14:09, Magnus Kulke <magnuskulke@linux.microsoft.com> wrote:
> > 
> > On certain AMD SKUs a write to the TSC_DEADLINE MSR will be rejected by
> > the hypervisor. QEMU fails at the VP state initialization on those
> > instances. The hypervisor reports the support for the register in the
> > processor features bitmap. We add a case to filter this MSR from state
> > migrations depending on the `tsc_deadline_tmr_support` bit.
> > 
> > Fixes: d540dcc5e28c ("target/i386/mshv: migrate MSRs")
> > AI-used-for: RCA
> > Reported-by: Feng Liang <feng.liang@microsoft.com>
> > Signed-off-by: Magnus Kulke <magnuskulke@linux.microsoft.com>
> 
> Hi,
> 
> Should this be masked from CPUID of the guest too?
> 

This should already be the case if the host CPUID has the bit cleared,
which we assume here. tsc-deadline would be filtered out in
x86_cpu_filter_features() and thus the guest does not see it:

-cpu host,tsc-deadline will produce:

qemu-system-x86_64: warning: host doesn't support requested feature: CPUID[eax=
01h].ECX.tsc-deadline [bit 24]

best,

magnus

> > ---
> > target/i386/mshv/msr.c | 2 ++
> > 1 file changed, 2 insertions(+)
> > 
> > diff --git a/target/i386/mshv/msr.c b/target/i386/mshv/msr.c
> > index a06844cc99..318bf27035 100644
> > --- a/target/i386/mshv/msr.c
> > +++ b/target/i386/mshv/msr.c
> > @@ -309,6 +309,8 @@ static bool msr_supported(uint32_t name)
> >         return mshv_state->processor_features.ibrs_support;
> >     case HV_X64_REGISTER_TSC_ADJUST:
> >         return mshv_state->processor_features.tsc_adjust_support;
> > +    case HV_X64_REGISTER_TSC_DEADLINE:
> > +        return mshv_state->processor_features.tsc_deadline_tmr_support;
> >     case HV_X64_REGISTER_U_CET:
> >     case HV_X64_REGISTER_S_CET:
> >     case HV_X64_REGISTER_PL0_SSP:
> > -- 
> > 2.34.1
> > 
> > 

