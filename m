Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE28F606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 20:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=K9MBbnzu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb1O8-0003tC-1S; Tue, 08 Dec 2026 15:02:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xb1O5-0003q1-LS
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 15:02:10 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xb1O4-00012m-1x
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 15:02:09 -0500
Received: from example.com (p3e9c0298.dip0.t-ipconnect.de [62.156.2.152])
 by linux.microsoft.com (Postfix) with ESMTPSA id 0A40C20B717A;
 Tue,  8 Dec 2026 12:02:02 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 0A40C20B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1796760124;
 bh=ES5UdlNqzKJAt0rnr6ZGvWIdB+hk/0xgey5NJPjd9/k=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=K9MBbnzuauepuMvl/5XjtSaEhzgQCbfa55FvCk4PpIkY/WY9coG9zHEKU0QVkVh6M
 Ds3s1aj1d2sVTR17mZS+4IoClJQcaT3GmmVoJID/y/yyPLyOQMZG8l4XQZUfaKBelK
 IUbvyAy1N47ozL9AWhEGnPr094/LCmZPTUmJX7Gc=
Date: Tue, 8 Dec 2026 21:02:02 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Wei Liu <wei.liu@kernel.org>,
 Doru =?iso-8859-1?Q?Bl=E2nzeanu?= <dblanzeanu@linux.microsoft.com>
Subject: Re: [PATCH] accel/mshv: Remove duplicated cpu_thread_is_idle
 assignment
Message-ID: <axhiOlP7pkVJ4Blo@example.com>
References: <20261207224802.35731-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207224802.35731-1-philmd@oss.qualcomm.com>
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

On Mon, Dec 07, 2026 at 11:48:02PM +0100, Philippe Mathieu-Daudé wrote:
> Commit 662b6c053ec2 ("target/i386/mshv: migrate LAPIC state")
> re-assigned cpu_thread_is_idle probably due to rebase mistake.
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>  accel/mshv/mshv-all.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/accel/mshv/mshv-all.c b/accel/mshv/mshv-all.c
> index 0aab071457b4..8aae36c13a5d 100644
> --- a/accel/mshv/mshv-all.c
> +++ b/accel/mshv/mshv-all.c
> @@ -1033,7 +1033,6 @@ static void mshv_accel_ops_class_init(ObjectClass *oc, const void *data)
>      ops->synchronize_state = mshv_cpu_synchronize;
>      ops->synchronize_pre_loadvm = mshv_cpu_synchronize_pre_loadvm;
>      ops->cpus_are_resettable = mshv_cpus_are_resettable;
> -    ops->cpu_thread_is_idle = mshv_vcpu_thread_is_idle;
>      ops->handle_interrupt = generic_handle_interrupt;
>  
>      ops->update_guest_debug = mshv_update_guest_debug;
> -- 
> 2.55.0

indeed, thanks.

Reviewed-by: Magnus Kulke <magnuskulke@linux.microsoft.com>

