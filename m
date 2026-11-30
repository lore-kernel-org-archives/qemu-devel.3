Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B24606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OO9KmPzZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXtyg-0002aN-Re; Mon, 30 Nov 2026 00:31:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXtyX-0002Zb-7l; Mon, 30 Nov 2026 00:30:54 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dlemoal@kernel.org>)
 id 1xXtyV-00063Q-Ms; Mon, 30 Nov 2026 00:30:53 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 402A744288;
 Mon, 30 Nov 2026 05:30:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 988A41F00897;
 Mon, 30 Nov 2026 05:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796016649;
 bh=r0q3NWGawYal0Cl9U485do5/8GTY3aZYczRLYwoLie0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=OO9KmPzZ+tuBBjp+JsCEVpqUW8Lp2xdgJ7SUMVID5vZiwzeYM6ar0SuyBLQlYuTzz
 xfQ6DJ5B3WAfJ6k6n01SPC7evaaVsM7mzwxCqlq6LFOqafmiHgsXihtKdl91n0W03n
 1jyHSKVTGjThH1l/aaLnv98WYP9Co1kOyBIffbr0dTqef1POHbIuBRVKH2GAlYYaxI
 Mq8gTC4xCOYWnXprgC5rTAxFhChfABJawvrnsIKgrE7w9nfxa/aeDF+j1w4oHWeoRd
 d+qZx4CT88bZ8CcNxCGTl9SBAhADfPiXdVx3+nnBpyHRD1oq31/P0+sWo2fnqZ0jJn
 1G+gR4xFUzGuw==
Message-ID: <53f50814-a85e-48c5-b5bc-66779e25094f@kernel.org>
Date: Mon, 30 Nov 2026 14:30:47 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/13] hw/ide: add Sense Data Reporting feature set support
To: Niklas Cassel <cassel@kernel.org>, John Snow <jsnow@redhat.com>,
 "Denis V. Lunev" <den@openvz.org>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: qemu-block@nongnu.org, qemu-devel@nongnu.org
References: <20261127191250.3298004-1-cassel@kernel.org>
 <20261127191250.3298004-9-cassel@kernel.org>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261127191250.3298004-9-cassel@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=dlemoal@kernel.org;
 helo=sea.source.kernel.org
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
> Implement the Sense Data Reporting feature set (ACS-6 4.25).
> 
> When it is enabled, a failed command sets SENSE DATA AVAILABLE, and
> REQUEST SENSE DATA EXT (0Bh) returns the sense key, ASC and ASCQ.
> The sense data is discarded on a reset and when another command is
> accepted.

The sense data must also be reset after the execution of REQUEST SENSE DATA EXT.

> An unsupported command reports INVALID COMMAND OPERATION CODE (ACS-6
> 6.8.18), and an invalid input field reports INVALID FIELD IN CDB (6.8.19),
> both with ILLEGAL REQUEST. Other errors make no sense data available.
> 
> As with NCQ and GPL, only a disk behind AHCI offers the feature set.
> This feature will be used to populate the NCQ Command Error log and to
> implement NCQ Autosense. Add a qtest that checks the sense data of an
> aborted SET FEATURES.
> 
> Signed-off-by: Niklas Cassel <cassel@kernel.org>


-- 
Damien Le Moal
Western Digital Research

