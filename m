Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E862606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 20:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFmiyh8U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb1YX-0006O2-FY; Tue, 08 Dec 2026 15:12:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xb1YV-0006NN-PM; Tue, 08 Dec 2026 15:12:55 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xb1YT-00042E-Py; Tue, 08 Dec 2026 15:12:55 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BC74A45468;
 Tue,  8 Dec 2026 20:12:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35601F0092B;
 Tue,  8 Dec 2026 20:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796760770;
 bh=01yVeu0bGT9zU0OCjWQAd3z8AVhTZxCAHWW4IjcYfB8=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=ZFmiyh8U2Vh6+0CZXyapGdQ8N9nMwMAmcKHA1XWDWKsyCPJXUqBrcF+OkNb4b705w
 1bpLmv1C1diGIgSVFTz07XETmmBOJlA1juwPqEVD95HrP3AMmC5OXgfV3tLGKzUo4i
 SxxWVWs2+Kk5XGw1v5SpNMEEe7EXFAm4UwhH6a1AeSZx/Kvsy72GWo9+/bH14t36yE
 zf1yaoelSoRoGraemvTglEA7d6naNC1gs5AixfJRBYuKffBg3YWYFPAgjQhpSEXl/i
 H0ZZfiPmPgLsfS2p1TzMIQ5m9SCMmOv9TpEig76A3syHak7O+Gbxgsn8bG9Wi6pcJN
 6KXOmJTjre47Q==
Date: Tue, 8 Dec 2026 21:12:45 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: qemu-devel@nongnu.org, Damien Le Moal <dlemoal@kernel.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 Markus Armbruster <armbru@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Eric Blake <eblake@redhat.com>,
 qemu-block@nongnu.org, Sam Li <faithilikerun@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>,
 Jeuk Kim <jeuk20.kim@samsung.com>, Daejun Park <daejun7.park@samsung.com>
Subject: Re: [PATCH v19 01/11] block: write zeroes to a host managed device
 through the write path
Message-ID: <axhkvch7AgyTXrzK@ryzen>
References: <20261127171108.3256778-1-cassel@kernel.org>
 <20261127171108.3256778-2-cassel@kernel.org>
 <20261208192047.GA302895@shajnocz.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208192047.GA302895@shajnocz.csb>
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=cassel@kernel.org; helo=sea.source.kernel.org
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Stefan,

On Tue, Dec 08, 2026 at 02:20:47PM -0500, Stefan Hajnoczi wrote:
> On Fri, Nov 27, 2026 at 06:10:58PM +0100, Niklas Cassel wrote:
> > On a host managed zoned device, a write zeroes request moves the write
> > pointer, like a write. For a write zeroes request, however, file-posix
> > does not update the copy of the write pointer that it keeps for zone
> > appends, so the next zone append, also after a zero write that
> > detect-zeroes converts, fails with EIO.
> > 
> > Write the zeroes through the write path of the driver instead, which
> > updates the write pointer, and extend the zoned test.
> 
> Why take this approach instead of fixing file-posix.c?

Because file-posix is not the only driver with this problem.

The zoned qcow2 emulation added (later) in this series has it too.

So if felt more appropriate to handle this in bdrv_co_do_pwrite_zeroes().

I guess the commit message could have stated this more clearly,
but since qcow2 zoned did not exist yet, I could not really
reference it in the commit message.


qcow2_co_pwrite_zeroes() zeroes the clusters, but does not move the
emulated write pointer, so a write that follows the zeroes fails as
unaligned.

This was reported by Daejun Park here:
https://lore.kernel.org/qemu-devel/20261126-zoned-ufs-v4b-v4-0-f90239d12a55@samsung.com/


My initial idea to fix this was to add an:

if (zoned)
	return -ENOTSUP;

in qcow2_co_pwrite_zeroes(), that way the block layer falls back to the
qcow2 write path... But such a "if (zoned)" in generic qcow2 code felt
like a hack, and would not fix file-posix.


In both drivers, the write path already does all the zone handling (write
pointer checks, zone resources, zone state transitions, and advancing the
write pointer), and in both driver the write zeroes path is "zone-unaware".


Note that this patch (which makes write zeroes go via the regular write
path for zoned devices) only affects callers of bdrv_co_do_pwrite_zeroes().

If we take zone resets for example, qcow2_reset_zone() calls
qcow2_co_pwrite_zeroes() directly (so it still gets the most optimal zeroing).
This works since qcow2_reset_zone() explicitly sets the WP to the zone start
after calling qcow2_co_pwrite_zeroes().

For zone devices, zone resets seems like the most important use case.

Thus it is only caller to bdrv_co_do_pwrite_zeroes() that would actually go
via the write path / actually write zeroes.

Sure, I guess it is theoretically possible to modify both
qcow2_co_pwrite_zeroes() and (file-posix) raw_co_pwrite_zeroes().

But if you look at the changes for zone devices in the regular write path,
I did not really feel that it was worth the risk / the significant changes
that would be needed to qcow2_co_pwrite_zeroes() and raw_co_pwrite_zeroes().

To me, the solution in this patch felt like the most pragmatic option.


Kind regards,
Niklas

