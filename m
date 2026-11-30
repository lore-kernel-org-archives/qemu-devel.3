Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1301C606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E27MFHSC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtjg-0001PF-1a; Mon, 30 Nov 2026 00:15:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXtjX-0000wi-J4; Mon, 30 Nov 2026 00:15:24 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXtjV-0002I2-QW; Mon, 30 Nov 2026 00:15:23 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7623441856;
 Mon, 30 Nov 2026 05:15:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28AB71F008A0;
 Mon, 30 Nov 2026 05:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796015720;
 bh=rZJYwlI5/A1JOHuRtNpP0/aFXm24VvqH34E1Hf8X0IY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=E27MFHSCV+Zrszov0bCastH13df7iAYuM+fmKtc1AEAWUNp+YUU2RSjb4ecLXlL1J
 FbanH9GKWCQ30ohhCpxISwrtEQkq3fUrrTVypcDlIdUwFCkCvftdt8zNJ3aZggUDEx
 PY+UzadlxpCnv4NQQx21735N5vg0VgQ7l6Y//zyxzYxlPVdTT3Z9GBMqT4CLhMTt2U
 88Il6/hY2mEwG/iwdQF5QI7q7FKd9RtxdujdgWoM7U5GWZ5UwmQCIFtFgnqcMWPt8W
 vqKDbhp7MrSQHH17nf3+dIO5FtiFEUM/kz4puZK3kuecsKU16LwplQ+aJ7UajRx/U+
 Lp5xJAIdYfMFw==
Message-ID: <7a75f1df-68ca-41d7-a648-ed1d1a66c6ce@kernel.org>
Date: Mon, 30 Nov 2026 14:15:17 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/13] hw/ide/ahci: clear a stale error status when an NCQ
 command is queued
To: Niklas Cassel <cassel@kernel.org>, John Snow <jsnow@redhat.com>,
 "Denis V. Lunev" <den@openvz.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: qemu-block@nongnu.org, qemu-devel@nongnu.org
References: <20261127191250.3298004-1-cassel@kernel.org>
 <20261127191250.3298004-4-cassel@kernel.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261127191250.3298004-4-cassel@kernel.org>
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
> Successfully queueing an NCQ command should clear ERR_STAT, BUSY and
> DRQ, see ACS-6 table 369 and SATA 3.5a DFPDMAQ2.
> 
> Simply restarting the port after a fatal error does not clear ERR_STAT.
> The task file status in PxTFD only changes when the device sends a FIS,
> i.e. when queueing a new NCQ command.
> 
> Without this, we would incorrectly again enter the HBA stopped state
> when queueing a new NCQ command after restarting the port. Add a qtest
> that issues an NCQ command after a failed WRITE DMA EXT.
> 
> Fixes: 2967dc8209dd ("hw/ide/ahci: write D2H FIS when processing NCQ command")
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Looks good to me.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>


-- 
Damien Le Moal
Western Digital Research

