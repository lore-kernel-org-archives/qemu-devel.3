Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B043E606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hzCsnwrp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xefte-0005a7-BX; Fri, 18 Dec 2026 16:53:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <magnuskulke@linux.microsoft.com>)
 id 1xeftR-0005YO-US
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:53:37 -0500
Received: from linux.microsoft.com ([13.77.154.182])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <magnuskulke@linux.microsoft.com>) id 1xeftQ-00021V-0C
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:53:37 -0500
Received: from example.com (p50892ec8.dip0.t-ipconnect.de [80.137.46.200])
 by linux.microsoft.com (Postfix) with ESMTPSA id B33A920B7170;
 Fri, 18 Dec 2026 13:53:30 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com B33A920B7170
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
 s=default; t=1797630812;
 bh=qcDDHtaBtJoJU6zap6QxyriGSbCmQcKMpNrA/HJMI3c=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=hzCsnwrp6mHxw9N/lBCQnheopnPvj1DGSfNipdC2YbFvrE3bjvCJPcranHhbfEXMQ
 5m7NLewMItcukCP5PgAOYQt5TdpbT5DAxiBCgiLduGQB8rh0Cw86XeOj/4UGHR+zgd
 OuzlZBtosFpZT5SG6rfkx+wHldb1vmTK91oDHdY0=
Date: Fri, 18 Dec 2026 22:53:26 +0100
From: Magnus Kulke <magnuskulke@linux.microsoft.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, 
 Doru =?utf-8?Q?Bl=C3=A2nzeanu?= <doru.blanzeanu@microsoft.com>,
 Wei Liu <liuwe@microsoft.com>, 
 Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>,
 Wei Liu <wei.liu@kernel.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Doru =?utf-8?Q?Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>, 
 Richard Henderson <richard.henderson@linaro.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>,
 Magnus Kulke <magnuskulke@microsoft.com>
Subject: Re: [PATCH v2 0/3] accel/mshv: add support for PIC interrupt injection
Message-ID: <ayWrQin2hj-B50yd@example.com>
References: <20261209125152.257077-1-magnuskulke@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209125152.257077-1-magnuskulke@linux.microsoft.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09 Dec, Magnus Kulke wrote:
> This change adds support for injecting legacy PIC interrupts for
> mshv-accelerated x86 guests. This is relevant e.g. for guest that rely on
> a PIT in early boot (e.g. ISOLINUX, Windows boot media).
> 
> The series carries a provisional patch for the feature to work:
> 
> - accel/mshv: do not coalesce vCPU kicks
> 
>   this is a workaround for a race condition that currently exists in the
>   upstream mshv driver, which can lead to interruption requests being lost.
>   A new CANCEL_VP ioctl is being tested. It will address this issue, so we
>   can drop this workaround once it the new ioctl is available upstream.
> 
> Changes since v1:
> 
> - Dropped "target/i386/mshv: fix vCPU run result contract", since it has
>   been merged already.
> - Removed unreachable defensive vector check
> 
> Magnus Kulke (3):
>   accel/mshv: stop VM on vCPU execution errors
>   target/i386/mshv: deliver legacy PIC interrupts
>   accel/mshv: do not coalesce vCPU kicks
> 
>  accel/mshv/mshv-all.c          |  26 +++++-
>  hw/i386/x86-cpu.c              |   9 +-
>  include/hw/hyperv/hvgdk_mini.h |  42 ++++++++-
>  include/system/mshv_int.h      |   1 +
>  meson.build                    |   1 +
>  target/i386/mshv/mshv-cpu.c    | 150 +++++++++++++++++++++++++++++++--
>  target/i386/mshv/trace-events  |   7 ++
>  target/i386/mshv/trace.h       |   2 +
>  8 files changed, 218 insertions(+), 20 deletions(-)
>  create mode 100644 target/i386/mshv/trace-events
>  create mode 100644 target/i386/mshv/trace.h
> 
> -- 
> 2.34.1
> 
> 
> 

queued for 20261218

