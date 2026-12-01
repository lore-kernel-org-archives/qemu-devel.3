Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41741606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bWaX7a53
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNjn-0000ip-0V; Tue, 01 Dec 2026 08:17:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xYNje-0000f8-GS
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:17:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kwolf@redhat.com>) id 1xYNjc-0006tD-Je
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:17:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796131047;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Tz6k2K/Khr+LaE1YfnoG2XNCWn+u9LA+m11QhMsVwd0=;
 b=bWaX7a53W9ihRkMpBL6Jah1OGSD2L6EDudZ19bxwWdkUqokjDeSmZRSnpbQF6OH6Z0zN43
 hEKm1ISCgf38QRl2dzelpktkkGKc11ifydTDJVwRUCAbJ8tVHil46oxXf6fa3nkGdCfIM+
 K17WI+HdVsxvUNVBhWuZEd+7RY54r0U=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-497-tpd4WW7JP1qLXtlhA-WCJg-1; Tue,
 1 Dec 2026 13:17:21 +0000
X-MC-Unique: tpd4WW7JP1qLXtlhA-WCJg-1
X-Mimecast-MFC-AGG-ID: tpd4WW7JP1qLXtlhA-WCJg_1796131039
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 62B5219772EF; Tue,  1 Dec 2026 13:17:19 +0000 (UTC)
Received: from redhat.com (unknown [10.44.32.40])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 557AB18011D8; Tue,  1 Dec 2026 13:17:17 +0000 (UTC)
Date: Tue, 1 Dec 2026 14:17:14 +0100
From: Kevin Wolf <kwolf@redhat.com>
To: Julio Faracco <jcfaracco@gmail.com>
Cc: qemu-devel@nongnu.org, Hanna Reitz <hreitz@redhat.com>,
 qemu-block@nongnu.org, oxsignal <awo@kakao.com>
Subject: Re: [PATCH v2 0/2] block/dmg-lzfse: reject truncated decodes and add
 regression test
Message-ID: <aw7I2lUxUSDx41pW@redhat.com>
References: <20261123-dmg-short-decode-v2-v2-0-e1dee5893891@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123-dmg-short-decode-v2-v2-0-e1dee5893891@gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kwolf@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 24.11.2026 um 03:37 hat Julio Faracco geschrieben:
> This series fixes a heap disclosure vulnerability in the DMG block driver's
> LZFSE decompression path (CVE-2026-116483) and adds a regression test.
>   
> Specifically, this series (1) updates `dmg_uncompress_lzfse_do()` to reject
> any decode where the output size is smaller than the declared chunk size,
> preventing unzeroed chunk tail leakage.
>   
> It also (2) introduces a new qemu-iotest (`dmg-lzfse-short`) that
> constructs a crafted DMG with a truncated LZFSE stream and verifies that
> reading the chunk correctly fails with an I/O error.
> 
> - v1:
>   * Allocated an extra '+1' byte in dmg_open() and checked out_size != avail_out
>     to detect both short and oversized streams.
>   * Used qemu-img convert to raw and Python reads in the iotest without file cleanup.
>     
> - v2:
>   * Dropped changes to block/dmg.c; simply reject decodes where out_size < avail_out
>     in block/dmg-lzfse.c.
>   * Renamed "short decode" to "truncated decode" for clarity.
>   * Converted the iotest to use iotests.FilePath context managers and direct
>     qemu-io pattern reads.
>   * Explicitly asserted on "Input/output error" on truncated chunks.
>   * Refined skip logic to only trigger when the dmg-lzfse module is missing.
> 
> Signed-off-by: Julio Faracco <jcfaracco@gmail.com>

Thanks, applied to the block branch.

Kevin


