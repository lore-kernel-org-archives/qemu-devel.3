Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148F2606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=WGQraJhw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd49o-0001vJ-0v; Mon, 14 Dec 2026 06:23:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xd49F-0001lF-V5
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:23:26 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xd49C-0001ZX-T6
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:23:16 -0500
Received: from example.com (unknown [167.220.208.33])
 by linux.microsoft.com (Postfix) with ESMTPSA id A1FEB20B7168;
 Mon, 14 Dec 2026 03:23:04 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com A1FEB20B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797247386;
 bh=lel6SJnNG7+VrHG3NMS7tABqqFhkoYcUGaSWISW4m0Y=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=WGQraJhwBwhEkC3W98qzKSao/D8I6nFH9Wdc7MuQO11rcCub05ChChzrJquaqyUmV
 FbFlPN9jghWmZIabBKBBZBHiNW1VX1U+6dzpzdLd6WLcTuDezWNI28YiCbR/5oiVUZ
 LnOVWRssC1Qe8z883O8SOQWaur+CCM+r1y+1FHbk=
Date: Mon, 14 Dec 2026 12:23:06 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: Mohamed Mediouni <mohamed@unpredictable.fr>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Doru =?utf-8?Q?Bl=C3=A2nzeanu?= <doru.blanzeanu@microsoft.com>,
 Wei Liu <liuwe@microsoft.com>, 
 Doru =?utf-8?Q?Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>, Wei Liu <wei.liu@kernel.org>
Subject: Re: [PATCH v2] target/i386/mshv: feature-gate tsc-deadline msr
Message-ID: <ax_HjXocP_WdczjZ@example.com>
References: <20261211130925.321926-1-magnuskulke@linux.microsoft.com>
 <4116E001-948B-425E-8DE5-9DB65E3CF71E@unpredictable.fr>
 <ax-_se_6mf19SVx8@example.com>
 <BF08B5E9-DAB5-4208-98B6-98F3A6198B4B@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <BF08B5E9-DAB5-4208-98B6-98F3A6198B4B@unpredictable.fr>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14 Dec, Mohamed Mediouni wrote:
> > On 14. Dec 2026, at 11:16, Magnus Kulke <magnuskulke@linux.microsoft.com> wrote:
> >> 
> >> Should this be masked from CPUID of the guest too?
> >> 
> > 
> > This should already be the case if the host CPUID has the bit cleared,
> > which we assume here. tsc-deadline would be filtered out in
> > x86_cpu_filter_features() and thus the guest does not see it:
> 
> hi,
> 
> on WHP that’s not always the case… is that an assumption or verified on
> all the affected systems?
> 

No that's not verified on all potentially affected systems, I don't have
such a list at the moment. It has been verified on a v7 instance w/ AMD
EPYC 9V45 processor and a colleague reproduced it on another, unreleased
instance size (mshv will only be available more recent azure SKUs) From
my perspective all of those facts should be in sync:

get_partition_property(vm_id) produces "tsc_deadline_tmr_support = 0"
host CPUID has tsc-deadline bit cleared
HV_X64_REGISTER_TSC_DEADLINE cannot be written to

get_partition_property(vm_id) produces "tsc_deadline_tmr_support = 1"
host CPUID has tsc-deadline bit set
HV_X64_REGISTER_TSC_DEADLINE is writeable

I'll try to extract a confirmation for that assumption from the
Hypervisor team. Assuming there is a legitimate reason for those not to
be in sync, we will have to do some manual masking, e.g. in
mshv_get_supported_cpuid(). That might not be entirely straightforward
if the partition has not yet been created at this point, but we'll find
something.

In the mean time, the current patch should be a net improvement, as it
will allow some guests to lauch that weren't working before.

best,

magnus

