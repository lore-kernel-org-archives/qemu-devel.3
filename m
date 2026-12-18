Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D4A606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 01:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=qUph6Sgo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeN43-0005Tn-IB; Thu, 17 Dec 2026 20:47:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xeN3j-0005Qd-WF
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 20:47:02 -0500
Received: from zero.eik.bme.hu ([152.66.115.2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xeN3d-0004sc-N7
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 20:46:57 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id BD8BB60C0A8;
 Fri, 18 Dec 2026 02:46:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1797558406;
 bh=45fWBPIx5Y11FmJvZY55JoO301mOtEcfdtcH5JNJtTs=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=qUph6SgohNnW3+gdlMlSZuXULefngEgdrlA3D7aXR0rEBiCztltUpB/ZZd/Bey9Cw
 x+saQYVADRKZsmtDePVx/NnoKovNs6GCrtrYNLnxkhi8/YGaPnJBNg4e5BkbZg4iJw
 knT83uREFK4KgZ9iucqVIGRNxhYBCNDrpU+xH2uVRlWuu/9K9GoTqITbCmfuTK/Nhv
 O2XzJM0SbmR2STJec4gVLwbahHKCjTQALYiIGhB3SWiiGSHuplooQ+Z6dozIMGYu+y
 mFfTY+kH4LfNx5snm4ZDsM5UB8ddoX48QZ/XkR6r9A5wcvP+vD+lyntgLxjvqJgEdi
 cF0OnWnMI5kkg==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id dNpVotN8jXIC; Fri, 18 Dec 2026 02:46:44 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id 38CCB60C092; Fri, 18 Dec 2026 02:46:44 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 36E87139924;
 Fri, 18 Dec 2026 02:46:44 +0100 (CET)
Date: Fri, 18 Dec 2026 02:46:44 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: Helge Deller <deller@kernel.org>
cc: qemu-devel@nongnu.org, Keith Monahan <keith@techtravels.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Helge Deller <deller@gmx.de>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Mr Lalley <mr_lalley@yahoo.com>
Subject: Re: [PULL 1/7] hw/hppa: Add machine property cpu-mhz for the interval
 timer rate
In-Reply-To: <20261217210648.5270-2-deller@kernel.org>
Message-ID: <3c50e3d1-72e4-bb74-c6e8-8c0c833f7669@eik.bme.hu>
References: <20261217210648.5270-1-deller@kernel.org>
 <20261217210648.5270-2-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII; format=flowed
Received-SPF: pass client-ip=152.66.115.2; envelope-from=balaton@eik.bme.hu;
 helo=zero.eik.bme.hu
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026, Helge Deller wrote:
> From: Mr Lalley <mr_lalley@yahoo.com>
>
> The interval timer (CR16) of the emulated CPUs runs at a fixed 250 MHz,
> and the SeaBIOS-hppa firmware reports the same fixed rate to the OS
> (PDC_TOD calibration, PAGE0 mem_10msec, PAT cpu_speed).
>
> Add a machine property "cpu-mhz" (1..4000, default 250) which sets the
> rate of CR16 and of the interval timer comparator, and publish it to
> the firmware as the 4-byte fw_cfg file /etc/hppa/cpu-mhz, so that the
> firmware can report the matching rate.  Firmware which does not know
> the file keeps reporting 250 MHz, which is still right at the default.
>
> At the default of 250 MHz the timer computations give exactly the same
> values as before.
>
> Signed-off-by: Mr Lalley <mr_lalley@yahoo.com>
> Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
> Signed-off-by: Helge Deller <deller@gmx.de>

Checkpatch should complain about this and you as a maintainer are expected 
to run it and also know about this documentation:
https://www.qemu.org/docs/master/devel/llm-usage.html

Regards,
BALATON Zoltan

