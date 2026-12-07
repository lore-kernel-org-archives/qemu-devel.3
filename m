Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8AA606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VinygWPc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaQrt-0004jn-Vl; Mon, 07 Dec 2026 00:02:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xaQrp-0004jY-Ji; Mon, 07 Dec 2026 00:02:26 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xaQri-0004Lf-3n; Mon, 07 Dec 2026 00:02:22 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 46676612B4;
 Mon,  7 Dec 2026 05:01:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 324951F00936;
 Mon,  7 Dec 2026 05:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796619711;
 bh=sBmQavDwH0jU+nNd5iBI7xZiDJG0gIYuJSAfcwGr+OQ=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=VinygWPcnwBgqjZs73jMo+6JnQmxA3/1e4UKUEKFnVVpchpdlJ8eoT8jmRJ/x3mWs
 RTaJPIJBnISPvxdZhfvswSIoBXAjjXfz5s7FV540h2E9H6co7NOIAdqPYqKD2AgVdh
 cwlMwEAgNPpTAFaz2q2NncUdOxJXPrDvFYAFUvbHH5NbTTYVh8sBXI5T0XPngB6Bq7
 f8OEmGJ4Ycjje2aXlQ2rVYxyRr9U26xcbYpMGHpHeDCZslNT4/nyWn93qog/SlCTZl
 xy8bph1SZT7SUP6hWsL6EwTN0VFxUk9Ud12X43WTfaHcSrbn87+moHsQwJXmT/5v5q
 7rw6bhhlwQoJQ==
Message-ID: <e613498d-69a3-4b7a-a854-2d4e87ec0767@kernel.org>
Date: Mon, 7 Dec 2026 14:01:48 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/13] hw/ide: report the SMART state in IDENTIFY DEVICE
To: Niklas Cassel <cassel@kernel.org>, John Snow <jsnow@redhat.com>,
 "Denis V. Lunev" <den@openvz.org>
Cc: qemu-block@nongnu.org, qemu-devel@nongnu.org
References: <20261206170741.2686220-1-cassel@kernel.org>
 <20261206170741.2686220-2-cassel@kernel.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261206170741.2686220-2-cassel@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=dlemoal@kernel.org; helo=tor.source.kernel.org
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
> Currently, IDENTIFY DEVICE word 85 bit 0 always reports the SMART feature
> set as enabled, regardless if it has been disabled using SMART DISABLE
> OPERATIONS. SET FEATURES also unconditionally sets this bit when enabling
> or disabling the write cache.
> 
> Add a helper to build word85, such that the SMART feature set and the
> write cache are reported in IDENTIFY DEVICE correctly.
> 
> Also, just like the write cache state is re-initialized after migration,
> re-initialize the SMART state after migration.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>


-- 
Damien Le Moal
Western Digital Research

