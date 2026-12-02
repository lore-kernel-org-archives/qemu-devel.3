Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEFF606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 00:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WA97Ofrv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYYet-0007W5-Ur; Tue, 01 Dec 2026 19:57:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>)
 id 1xYYeq-0007Vh-41; Tue, 01 Dec 2026 19:57:16 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jic23@kernel.org>)
 id 1xYYeo-0006sI-G6; Tue, 01 Dec 2026 19:57:15 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC97C44D45;
 Wed,  2 Dec 2026 00:57:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4A001F00893;
 Wed,  2 Dec 2026 00:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796173029;
 bh=Fd7v4Tj8fL6IrKtSXDi0mEpGYTY3u3ZVEEivMmm/PvY=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=WA97OfrvIi45tR6ESaxhe+N0AxGC6cbRQXPjAidg7VJVJjLBO2xJxGHyTk2+TKhTg
 FNb+BlzM3+9ZMz/cPg6edeIwyLLk4ztIsgo7K6t1WTfL+tXfM8ywEeP99G9+N/Yj/3
 9Igob/aeRyHXB4//oORdR4KshzhjVJPsQkHHlO8Z3ikrTGqioIXa+cM7mFoW+LOEIA
 8kp6hIPMxZSr+NlsZiXaf1kTr+SUY2V9DIyIjev0PBGRoSL9JgfFeeQIy6Cz0N2P0W
 pZL8FhmdP1HIOw5PMzMS2Bw9MEBAo1oN+6MFAILlUJ0xmMfeSWbuVKGNukAuY3G+a5
 T9I4jx+go5cPw==
Date: Wed, 2 Dec 2026 00:57:05 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: Jinjie Ruan <2118537295@qq.com>, <anisinha@redhat.com>,
 <armbru@redhat.com>, <eblake@redhat.com>, <imammedo@redhat.com>,
 <michael.roth@amd.com>, <mst@redhat.com>, <pbonzini@redhat.com>,
 <peter.maydell@linaro.org>, <qemu-devel@nongnu.org>, <qemu-arm@nongnu.org>
Subject: Re: [PATCH 06/37] hw/arm/mpam: Add MPAM MSC base device
Message-ID: <20261202005705.17c87304@jic23-hlaptop>
In-Reply-To: <a2538a8c-dce4-40d4-9659-99192556838d@huawei.com>
References: <20261016094733.1898485-1-2118537295@qq.com>
 <tencent_8C2C6D66A20C91FD7641EA7206ED18672505@qq.com>
 <20261103005218.7d0a4a06@jic23-hlaptop>
 <a2538a8c-dce4-40d4-9659-99192556838d@huawei.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=jic23@kernel.org; helo=sea.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 28 Nov 2026 11:24:23 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> =E5=9C=A8 2026/11/3 8:52, Jonathan Cameron =E5=86=99=E9=81=93:
> > On Fri, 16 Oct 2026 17:47:00 +0800
> > Jinjie Ruan <2118537295@qq.com> wrote:
> >  =20
> >> From: Jonathan Cameron <Jonathan.Cameron@huawei.com> =20
>=20
> Hi Jonathan,
>=20
> >>
> >> Add the mpam-msc sysbus device core:
> >> - Per-RIS register storage(Mpamf)
> >> - The device state (selector state, num-ris/num-partid/
> >>   num-int-partid properties), realize with the per-RIS allocation
> >>   and the MMIO region (MPAM_SIZE window).
> >> - The MMIO handlers covering the identification registers (MPAMF_IDR
> >>   with its 64-bit EXT view IIDR, AIDR, IMPL_IDR, PARTID_NRW_IDR
> >>   and the MSMON IDRs that read as zero until monitoring is implemented=
).
> >>
> >> The base type registers no features; the mpam-msc-mem and
> >> mpam-msc-cache subtypes assemble their feature IDR fields.
> >>
> >> Based on an RFC series by Jonathan Cameron.
> >>
> >> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> >> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com> =20
> >=20
> > A few trivial things inline. =20
>=20
> Should we consider migration now?
To me it's a nice to have in emulation like this, not a requirement
for it to be useful.  But if it isn't too hard, maybe someone finds
it useful?

