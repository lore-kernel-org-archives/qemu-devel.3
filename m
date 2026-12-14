Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FC2606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 00:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iAszcE2U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcuBg-0005L8-7w; Sun, 13 Dec 2026 19:45:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wei.liu@kernel.org>)
 id 1xcuBe-0005J0-8l
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 19:45:06 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wei.liu@kernel.org>)
 id 1xcuBc-0006oN-GF
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 19:45:05 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CD4F2406F1;
 Mon, 14 Dec 2026 00:44:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93EEA1F00936;
 Mon, 14 Dec 2026 00:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797209095;
 bh=NqjHqYIwnK25bCMHOA76DV5/GxdMa21ba63VPtrB4SY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=iAszcE2UGVJOO9lTMUDamR7KRmgixnusLVK/5eq5XGGahr7Mt+DfhG4McF7SEe918
 Ci0t/MmcvAlCPaGtuJjq97zcuBl14bYUYrkdDwTye/sNZPaG9sIlKeZeZc62fhJ4Iy
 dZuO7Sps4mq/IFg5aXFVfNPrnceOr5Fa803Un4+u5Yzp+Y/LCd9zhnVcombA2SWxRF
 wsUqc0dYgrB6gBrpXAw2sG/c/sh/5JqJhggFNr/5RCEpBpOk5NmfXuGMX/9HmaHXyg
 zutalRVAWKlcoxyORIIBOqzv+UuLkZejayTuH7MJrrxhrPeYjUo+vwdlz+E23yVjfB
 e8AHwg5oHPMag==
Date: Sun, 13 Dec 2026 16:44:54 -0800
From: Wei Liu <wei.liu@kernel.org>
To: Magnus Kulke <magnuskulke@linux.microsoft.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <doru.blanzeanu@microsoft.com>,
 Wei Liu <liuwe@microsoft.com>,
 Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>, Wei Liu <wei.liu@kernel.org>
Subject: Re: [PATCH v2] target/i386/mshv: feature-gate tsc-deadline msr
Message-ID: <20261214004454.GA2761044@liuwe-devbox-debian-v2.local>
References: <20261211130925.321926-1-magnuskulke@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211130925.321926-1-magnuskulke@linux.microsoft.com>
Received-SPF: pass client-ip=172.234.252.31; envelope-from=wei.liu@kernel.org;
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 02:09:25PM +0100, Magnus Kulke wrote:
> On certain AMD SKUs a write to the TSC_DEADLINE MSR will be rejected by
> the hypervisor. QEMU fails at the VP state initialization on those
> instances. The hypervisor reports the support for the register in the
> processor features bitmap. We add a case to filter this MSR from state
> migrations depending on the `tsc_deadline_tmr_support` bit.
> 
> Fixes: d540dcc5e28c ("target/i386/mshv: migrate MSRs")
> AI-used-for: RCA
> Reported-by: Feng Liang <feng.liang@microsoft.com>
> Signed-off-by: Magnus Kulke <magnuskulke@linux.microsoft.com>

Reviewed-by: Wei Liu <wei.liu@kernel.org>

