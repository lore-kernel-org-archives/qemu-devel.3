Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A87606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSCa9G38
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXu56-0004in-3b; Mon, 30 Nov 2026 00:37:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXu50-0004eD-VG; Mon, 30 Nov 2026 00:37:35 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXu4z-0000e3-5y; Mon, 30 Nov 2026 00:37:34 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1D36843FE0;
 Mon, 30 Nov 2026 05:37:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FCD11F00919;
 Mon, 30 Nov 2026 05:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796017043;
 bh=2c2AMomEORJNoQhn+J9F5tY8N1s4tjG3Y4wP8WwRbtk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=eSCa9G38r94tANtg8oIiT1PyYyLVFW0vShLGNilBxaWIg5gRFALJUpftfWQl5wwRi
 O7n2FWDGuN7WxXE8XAppzrgLYoBC3iIEfB2l/gBkxGbFRsHOR+gC313zw+McOOAJlR
 PIGQO7ymm1lCPXQB6ZfR9NDRm0TgZxF9IXc1bfKccdLFCMBn+sTHTNC1xBpVPEATTm
 fz/yqhmiSHssWsLvoJ7XjV4tLlamsaWAHc1GXieDI4E71qga3QRkyIASr8ucGVzC/g
 DJBv0BYYEqXgnVXBtLZBt5Sgi1pwKPcCYPCLePoZmST4xdIJmGZ3BU9MuxEhUBVnek
 T7fGY8CqRXdKQ==
Message-ID: <c6b1173b-a732-410a-b625-b98ce8d9c238@kernel.org>
Date: Mon, 30 Nov 2026 14:37:21 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/13] hw/ide: report ACS-6 compliance behind AHCI
To: Niklas Cassel <cassel@kernel.org>, John Snow <jsnow@redhat.com>,
 "Denis V. Lunev" <den@openvz.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: qemu-block@nongnu.org, qemu-devel@nongnu.org
References: <20261127191250.3298004-1-cassel@kernel.org>
 <20261127191250.3298004-14-cassel@kernel.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261127191250.3298004-14-cassel@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=dlemoal@kernel.org; helo=sea.source.kernel.org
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
> Behind AHCI, a disk now implements the General Purpose Logging and
> Sense Data Reporting feature sets, the NCQ logs and RECEIVE FPDMA
> QUEUED.
> 
> Report compliance with ACS-6 in IDENTIFY DEVICE: word 80 sets
> every major version bit from ATA/ATAPI-4 to ACS-6 (bits 13:4), and
> word 81 reports the latest ACS-6 minor version, ACS-6 version 11
> (0070h).
> 
> A disk on another controller has none of these, and keeps reporting
> ATA/ATAPI-4 to ATA/ATAPI-7, with the ATA/ATAPI-5 minor version (0016h).
> 
> Correct the comment of that major version, which named ATA-3 to
> ATA/ATAPI-6. Check both in the identify qtests.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Looks OK to me.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>


-- 
Damien Le Moal
Western Digital Research

