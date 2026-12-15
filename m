Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFDA606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 00:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koRqaInk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdGMH-0008Tu-Pv; Mon, 14 Dec 2026 19:25:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fustini@kernel.org>)
 id 1xdGMD-0008TO-Q4; Mon, 14 Dec 2026 19:25:29 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fustini@kernel.org>)
 id 1xdGMC-0000lO-C0; Mon, 14 Dec 2026 19:25:29 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 87F0760D0B;
 Tue, 15 Dec 2026 00:25:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095901F01564;
 Tue, 15 Dec 2026 00:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797294326;
 bh=BXb+QLeN6LrErs571wpCAYXiJBKr+b/QtcoD2njvUgM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=koRqaInkKyN7+0Pug99WC31zzLFTYbPaS8oGVF47sKS4WCiyBsmVqY2E8KOCMa17s
 87zjhPHedZzPXIZtP6T0B16Cf5DCpxSMyVZ87fiOl4ngfX+dZHJIomQIhSBk61/8ws
 pZKNy17d9W4xA5A04z3rk3+M6B45GKC7qV9oNN6b6R3nIPUT0smncdPY2R7c1T3opg
 gJP+WOpo9dPEKj8sCcl00AygMur5WV3kz6pyG6Qa/FW0o3l295Jm7cAbTrb6rHvkQy
 WgQxaBUfPAbJpzr7CIbACRTxNt3hNIUV2NyvgUYZ0RLeNMZ7BZ7sWXwUlC1iSzjwJZ
 wPP2igayjdKXQ==
Date: Mon, 14 Dec 2026 16:25:24 -0800
From: Drew Fustini <fustini@kernel.org>
To: Alistair Francis <alistair.francis@wdc.com>
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-riscv@nongnu.org,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Sunil V L <sunilvl@oss.qualcomm.com>,
 Anup Patel <anup.patel@oss.qualcomm.com>, Weiwei Li <liwei1518@gmail.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Nicolas Pitre <npitre@baylibre.com>,
 Kornel =?utf-8?Q?Dul=C4=99ba?= <mindal@semihalf.com>,
 Atish Patra <atish.patra@linux.dev>,
 Radim =?utf-8?B?S3LEjW3DocWZ?= <radim.krcmar@oss.qualcomm.com>,
 yunhui cui <cuiyunhui@bytedance.com>,
 Chen Pei <cp0613@linux.alibaba.com>, guo.wenjia23@zte.com.cn,
 liu.qingtao2@zte.com.cn
Subject: Re: [PATCH v9 2/7] tests/tcg/riscv64: add test for the srmcfg CSR
Message-ID: <ayCI9GftaZolVx+8@x1>
References: <20261124-riscv-ssqosid-cbqri-v9-0-73b961a3f1d9@kernel.org>
 <20261124-riscv-ssqosid-cbqri-v9-2-73b961a3f1d9@kernel.org>
 <e5b6bbc7-e60e-4a92-92e3-a9ae4a01686b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e5b6bbc7-e60e-4a92-92e3-a9ae4a01686b@oss.qualcomm.com>
Received-SPF: pass client-ip=172.105.4.254; envelope-from=fustini@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -59
X-Spam_score: -6.0
X-Spam_bar: ------
X-Spam_report: (-6.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:09:58PM -0300, Daniel Henrique Barboza wrote:
> On 11/24/2026 4:47 PM, Drew Fustini wrote:
> > Check that only the RCID and MCID fields of srmcfg are writable and
> > that an S-mode access to srmcfg raises an illegal instruction exception
> > unless mstateen0.SRMCFG is set. Also check that a VS-mode access raises
> > a virtual instruction exception when mstateen0.SRMCFG is set and an
> > illegal instruction exception when it is clear.
> > 
> > Signed-off-by: Drew Fustini <fustini@kernel.org>
> > ---
> 
> Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

Thanks for reviewing.

Alistair - is there anything more you would like to see me improve in
this series?

Thanks,
Drew

