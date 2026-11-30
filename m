Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348B1606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=FwGH9xMW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3bP-0006ld-5c; Mon, 30 Nov 2026 10:47:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xY3ax-0006TP-6M
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:47:18 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xY3av-0000Xu-9Y
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:47:10 -0500
Received: from example.com (unknown [167.220.208.48])
 by linux.microsoft.com (Postfix) with ESMTPSA id F098520B7166;
 Mon, 30 Nov 2026 07:46:57 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com F098520B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1796053619;
 bh=eDYGvV6f63cOFhhkdgM94jrHsMc66Rh8nr5Hugw5NX8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=FwGH9xMWANwDSgUC+FFCmYM2AX1Kwu4u8kUBUZXvIKIG4r7p3Y6/xWlPWxsu0EmQo
 +HjG515WSqjb649gqIOQq77n1tCKwW+OmxpjZFeb2aOLCM8m8wb0c6RfbUc6ljZpkJ
 Puch8zX3gtDhoTZG8//bSr6glLNPu2Ye+4I8dFpE=
Date: Mon, 30 Nov 2026 16:47:02 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <dblanzeanu@linux.microsoft.com>
Cc: qemu-devel@nongnu.org,
 Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <dblanzeanu@microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Wei Liu <liuwe@microsoft.com>, Zhao Liu <zhao1.liu@intel.com>
Subject: Re: [PATCH v3 2/2] target/i386/mshv: Initialize the extended CPUID
 limit for host/max CPUs
Message-ID: <aw2adpHf2P3eE7Cg@example.com>
References: <20261124155348.165875-1-dblanzeanu@linux.microsoft.com>
 <20261124155348.165875-3-dblanzeanu@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124155348.165875-3-dblanzeanu@linux.microsoft.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 05:53:48PM +0200, Doru Blânzeanu wrote:
> Initialize cpuid_min_level from the host visible extended CPUID maximum
> for host/max CPUd, following kvm's initialization pattern.
> 
> Let feature expansion determine xlevel while preserving explicit CLI
> limits and named CPU models defaults.
> 
> Signed-off-by: Doru Blânzeanu <dblanzeanu@linux.microsoft.com>
> ---
>  target/i386/mshv/mshv-cpu.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/target/i386/mshv/mshv-cpu.c b/target/i386/mshv/mshv-cpu.c
> index 79fe357c13..5b13c0915e 100644
> --- a/target/i386/mshv/mshv-cpu.c
> +++ b/target/i386/mshv/mshv-cpu.c
> @@ -2564,8 +2564,15 @@ int mshv_get_vp_state(int cpu_fd, struct mshv_get_set_vp_state *state)
>  static void mshv_cpu_instance_init(CPUState *cs)
>  {
>      X86CPU *cpu = X86_CPU(cs);
> +    X86CPUClass *xcc = X86_CPU_GET_CLASS(cpu);
>  
>      host_cpu_instance_init(cpu);
> +
> +    if (xcc->max_features) {
> +        cpu->env.cpuid_min_xlevel =
> +            mshv_get_supported_cpuid(0x80000000, 0, R_EAX);
> +    }
> +
>      mshv_cpu_xsave_init();
>  }
>  
> -- 
> 2.48.1.vfs.0.0

Reviewed-by: Magnus Kulke <magnuskulke@linux.microsoft.com>

