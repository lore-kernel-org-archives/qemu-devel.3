Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13027606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTx4n411
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaR2Y-0006aG-U1; Mon, 07 Dec 2026 00:13:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xaR2S-0006Xd-Ov; Mon, 07 Dec 2026 00:13:26 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xaR2P-0003zj-1s; Mon, 07 Dec 2026 00:13:23 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C9F226011C;
 Mon,  7 Dec 2026 05:13:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634571F0093B;
 Mon,  7 Dec 2026 05:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796620398;
 bh=OQ8aq1R47AiWyJ2NmdVPDp4mknsEuttSkXA17lcXOmI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=CTx4n411kLLyfZq8c2JLTZaPLQFma5Aws2coiY87oHFe34u2eLG5z2XVD3v25CIPy
 F5wVUw+lXbG0Ki0iMxkjQQviSNAipymvsiLOA0Wrcezbvbci3IxFfkGM9tRxaZI4eV
 oMiP/CilG2hb3uWyV7mh5tPDJXNYKectuQvdAisTeqMNET8T92pQ7hFVeLbbMvnSOD
 pATqsDr45roy0Huf1006C8g9bqUNQTWUs6c120EMZcQmrHJaMb4TUiGJjq9vgavkMq
 YEjU/nVMnx6F3t81Cxn9j4OK5fVaEl0tTR4Hsg8EUIclsp7fDUZHw2+YJsgZ4ewSpg
 HJxwhJZ4FgjIQ==
Message-ID: <91fc0ab1-f216-430a-992d-762ea57be938@kernel.org>
Date: Mon, 7 Dec 2026 14:13:15 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/13] tests/qtest/libqos: skip some checks for
 commands expected to fail
To: Niklas Cassel <cassel@kernel.org>, John Snow <jsnow@redhat.com>,
 "Denis V. Lunev" <den@openvz.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: qemu-block@nongnu.org, qemu-devel@nongnu.org
References: <20261206170741.2686220-1-cassel@kernel.org>
 <20261206170741.2686220-11-cassel@kernel.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261206170741.2686220-11-cassel@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=dlemoal@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 02:07, Niklas Cassel wrote:
> A command that fails with an error may transfer fewer bytes than
> requested, or none at all. In this case the device sends no PIO Setup
> FIS. For example, a READ SECTORS EXT or READ DMA EXT of a sector past
> the end of the disk is aborted before any data is transferred.
> Thus PRDBC stays 0, and the PIO read gets no PIO Setup FIS, so
> ahci_command_verify() fails although the command failed as expected.
> 
> Skip the PRDBC and PIO Setup FIS checks for commands that are expected
> to fail.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>


-- 
Damien Le Moal
Western Digital Research

