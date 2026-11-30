Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7CF606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0hGSbQs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXu4H-0004Oy-U4; Mon, 30 Nov 2026 00:36:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXu45-0004OK-3N; Mon, 30 Nov 2026 00:36:37 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXu43-00009f-Ch; Mon, 30 Nov 2026 00:36:36 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E179240FEC;
 Mon, 30 Nov 2026 05:36:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73C071F00896;
 Mon, 30 Nov 2026 05:36:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796016992;
 bh=M5zykRCFSOn8PuVNnlhOU0Fq10WPVeAFXQmkrXdCCnQ=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=o0hGSbQse1DaB39mUcZMZIH1Sq1+y7eUszsWjCz2Tw5Zdz24NCXDmksSb6EHBOnYa
 rFyllCffyN4bIp0Pnugk+IPXO8BuP7QahDJ3rpaCtJ9T7tSf2V1VE6Ai9f8cxBynMG
 Gh//rEBTNoLnFxLfVwwKH7UgTF/YnzZNuoM2zq1zHt2pVxaOzUGrYDrEQRM1nW5gtr
 ucm0HwQbGQh5uhuTEiSyVV+Exvj9FplSyL3CtC6Xc2/KsPEID5CZqXLxIYrAfHoVDj
 EwColjZk2XOm1twp2MdytoTQus/kDJjSnF/NvOjZU3SvvQbSOnHHEaeCicu+12UEY1
 P6PrYfcNjrw+g==
Message-ID: <e2f16d1b-ad6b-4602-83d9-fb6acf885f01@kernel.org>
Date: Mon, 30 Nov 2026 14:36:29 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 12/13] hw/ide/ahci: check the LBA range of NCQ commands
To: Niklas Cassel <cassel@kernel.org>, John Snow <jsnow@redhat.com>,
 "Denis V. Lunev" <den@openvz.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: qemu-block@nongnu.org, qemu-devel@nongnu.org
References: <20261127191250.3298004-1-cassel@kernel.org>
 <20261127191250.3298004-13-cassel@kernel.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261127191250.3298004-13-cassel@kernel.org>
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
> A NCQ command were not range checked before being accepted.
> 
> The NCQ command was queued and then failed with EIO by the block layer.
> 
> Check the range with ide_sect_range_ok() when the command is accepted,
> and abort it there instead of queuing it (ACS-6 7.24.6). Report sense data
> LOGICAL BLOCK ADDRESS OUT OF RANGE in the NCQ Command Error log, and
> account the request as invalid. Add a test.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Looks OK to me.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>


-- 
Damien Le Moal
Western Digital Research

