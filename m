Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB400606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 04:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rispop.dev header.i=@rispop.dev header.a=rsa-sha256 header.s=protonmail header.b=g3zx3d1B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xemPJ-0000Bh-8K; Fri, 18 Dec 2026 23:50:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rishab@rispop.dev>) id 1xemPH-00009O-PX
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 23:50:55 -0500
Received: from mail-10625.protonmail.ch ([79.135.106.25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rishab@rispop.dev>) id 1xemPF-0001dQ-Rf
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 23:50:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rispop.dev;
 s=protonmail; t=1797655851; x=1797915051;
 bh=wqrQOFoXRrHV0bISyQ5/9QYkRiT68YHXC6o9wR0RQt4=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=g3zx3d1BxPSQCvnYBpDwQi5PINT+TQkODtGkOuQ1c0E/iOc4NYCUYWpU/tePsWvW9
 +9GecqvvkMzxa1UtgpNIb2NcJ9SkI1w5vBhiAaZVaJWM9P2g9kRCJVSOcOqqgBvy9m
 QxlDWotNRyJMJRHj5lOWKxAFp28UHveI+tfzlND4MVYkeluEpptFAFufjbmytivKyq
 uL732M+O4gC74r4NajsdUNPRsf7NoUe6sBpNs4xl94DqmJW3EjTezQ1QpvpVA60sKz
 VfaE85uWQQG0vRXe3ZjlJ2y+KnMvNbMRHRgObqXI0tb8SjZ4AzfqReUXIZQZJWlr4T
 fxZ0bbLB2EIvA==
Date: Sat, 19 Dec 2026 04:50:44 +0000
To: WX Chen <wxchen0913@gmail.com>
From: Rishab Pradeep <rishab@rispop.dev>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, palmer@dabbelt.com,
 alistair.francis@wdc.com, liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Christopher Elwood <christopher.elwood2024@gmail.com>
Subject: Re: [PATCH 2/2] target/riscv: apply pointer masking to Zcmp push/pop
Message-ID: <UpAxJAR3NcIEHkGX4X8Gm9K67jwlFJI52WgQ5mpA5ar0Afk3AV3qYTpPKeLPL14vrcfS6MMU6PE9rkr8cGeauppdKPHzOTVDoYv1HaAA-3s=@rispop.dev>
In-Reply-To: <4837e60b-d544-4cea-86c3-af0965eeb2e8@gmail.com>
References: <20261204201732.254081-1-rishab@rispop.dev>
 <20261204201732.254081-3-rishab@rispop.dev>
 <4837e60b-d544-4cea-86c3-af0965eeb2e8@gmail.com>
Feedback-ID: 124552507:user:proton
X-Pm-Message-ID: d4f73c8834a194248646606862418b6df7cdeddb
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=79.135.106.25; envelope-from=rishab@rispop.dev;
 helo=mail-10625.protonmail.ch
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

On Friday, December 18th, 2026 at 9:58 PM, WX Chen <wxchen0913@gmail.com> w=
rote:

> Could we adjust addr in place and avoid allocating an extra temporary,
> as get_address() already does?

Good point, thanks. Fixed in v2:
https://lore.kernel.org/all/20261219044336.30784-1-rishab@rispop.dev/

Thanks,
Rishab

