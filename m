Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F97606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FHY8d0Bf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtl8-0003KS-6a; Mon, 30 Nov 2026 00:17:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXtkm-0003GZ-Ax; Mon, 30 Nov 2026 00:16:40 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXtkk-0002OB-NN; Mon, 30 Nov 2026 00:16:40 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4DB0460D6E;
 Mon, 30 Nov 2026 05:16:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D97E1F000C1;
 Mon, 30 Nov 2026 05:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796015797;
 bh=rZdx+Dt0o2pa+JwxUsA6kYvqUdqI0h8Zj04ZfD1wwBM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=FHY8d0Bf9eW8g8Z8jDW/yn44uwerN1Bkdx0L+wgH9dNQWxMLnm0Amzi6NWV4QBvpZ
 C8JDPeJyIiXo/KX9Ak51sEUDwwAxseHcw0hsi8fcmpfV6K2rbOQbR7EKM5PHLqteuo
 QtQ9f+W0r0RcsxLQ2rwakRTB6XPl7HjFBTlt5NdAnhgtbSaSMZvNCdBS9ohBHyzCf+
 rpmcmjbag9WL4Mw2aA+DTmCge7Y4soRSGXBJM2x9zOFk52fiUApGbF1TbMBje3vSBi
 NJjskFThl5cmkTLQ01phPj1rpbXrkgGx95f0+c0Nynspj9HG+dSO48LQ0xjHWO7Pha
 cpvu8JhbKpiLg==
Message-ID: <e45f696b-b064-4625-ad5c-be09bc9ca1fe@kernel.org>
Date: Mon, 30 Nov 2026 14:16:34 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/13] hw/ide/ahci: complete unsupported NCQ commands
To: Niklas Cassel <cassel@kernel.org>, John Snow <jsnow@redhat.com>,
 "Denis V. Lunev" <den@openvz.org>
Cc: qemu-block@nongnu.org, qemu-devel@nongnu.org
References: <20261127191250.3298004-1-cassel@kernel.org>
 <20261127191250.3298004-5-cassel@kernel.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261127191250.3298004-5-cassel@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=dlemoal@kernel.org;
 helo=tor.source.kernel.org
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 04:12, Niklas Cassel wrote:
> execute_ncq_command() aborts an NCQ command that it does not implement
> (e.g. SEND FPDMA QUEUED) with ncq_err(), but does not call ncq_finish().
> 
> This means that no Set Device Bits FIS is sent, so the command never
> completes. Linux will eventually notice a timeout and reset the port,
> however, the the proper thing to do is to send a SDB FIS after calling

double "the"

> ncq_err() such that the host gets an IRQ.
> 
> Fixes: 72a065dbb13d ("ahci: add is_ncq predicate helper")
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Looks good to me, modulo the above nit.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research

