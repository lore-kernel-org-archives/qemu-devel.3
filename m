Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BF7606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0uif0mV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaFBv-0005BJ-9z; Sun, 06 Dec 2026 11:34:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xaFBo-0005AZ-5R; Sun, 06 Dec 2026 11:34:16 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xaFBm-00006a-PR; Sun, 06 Dec 2026 11:34:15 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9E557612AC;
 Sun,  6 Dec 2026 16:34:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF11F1F0093B;
 Sun,  6 Dec 2026 16:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796574852;
 bh=I0hvuTyXbLPKYiUCknzvLDhglc/yEU0sPAqCV7DtIG4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=k0uif0mVI+wxtZCuZNeJMYA3iPc4b07tdxnTt7eqy1szSbC6TVWgIwassAKNVva2g
 MeRNfEHAXBYRrFy+9mFmsejr/76gTHWiJYuaoh8b2HqudmEEMLho2HG6E9Bf+fQpxt
 k8xyuj0PehmULPXfXYb36a4TBvMfCxNewBCtUz1I0Cahz4Ui3A2CVQfk4hZ7pTXlQX
 NX5GbxU4/YehdpM/d/SZb9WOYUFUgdi+1DeqnIdvQQTsm1ILMljPVvrBKCOdud3Q7J
 JOUcUAv8uqP7T3jCboP5P3HcMWZakBwS5XRCWnM6sK43OaSBJT3ja30C0FRHHa/lc1
 k5MIccwCG9/hQ==
Date: Sun, 6 Dec 2026 17:34:08 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-block@nongnu.org,
 qemu-devel@nongnu.org
Subject: Re: [PATCH 08/13] hw/ide: add Sense Data Reporting feature set support
Message-ID: <axWOgCJcQ7RxcXk8@ryzen>
References: <20261127191250.3298004-1-cassel@kernel.org>
 <20261127191250.3298004-9-cassel@kernel.org>
 <53f50814-a85e-48c5-b5bc-66779e25094f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <53f50814-a85e-48c5-b5bc-66779e25094f@kernel.org>
Received-SPF: pass client-ip=172.105.4.254; envelope-from=cassel@kernel.org;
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 02:30:47PM +0900, Damien Le Moal wrote:
> On 11/28/26 04:12, Niklas Cassel wrote:
> > Implement the Sense Data Reporting feature set (ACS-6 4.25).
> > 
> > When it is enabled, a failed command sets SENSE DATA AVAILABLE, and
> > REQUEST SENSE DATA EXT (0Bh) returns the sense key, ASC and ASCQ.
> > The sense data is discarded on a reset and when another command is
> > accepted.
> 
> The sense data must also be reset after the execution of REQUEST SENSE DATA EXT.

It already is: cmd_request_sense_data_ext() clears sense_data_avail once it
has returned the sense data (ACS-6 4.25.1).

I will mention it in the commit message in v2.


Kind regards,
Niklas

