Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E59607189B
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g9WKDq6R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xabJX-0000WC-PA; Mon, 07 Dec 2026 11:11:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@redhat.com>)
 id 1xabJT-0000V3-Q6
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:11:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@redhat.com>)
 id 1xabJR-0005Pa-2m
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 11:11:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796659894;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Z12bxwz7COZH47YSq3aww7qffoGrwPn+BGEpUMUvvc8=;
 b=g9WKDq6Rg2/+7LfScTRvqtrwyTpHoByELkkLYWXgQgBZDGa4yYIU70dIJ0PmjwBJW+yRp4
 Jq+i/Le1Nd53qQc0732luzdMLXjgq3thbPkyJILJQI4zGgZJleDXBGZrIqGGMQcxuXpWjR
 bZtfTfoBTUmmDu4I2bpn66LvjG2ocac=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-271-hv2C5CVWNMG25kXl52m20A-1; Mon,
 7 Dec 2026 16:11:30 +0000
X-MC-Unique: hv2C5CVWNMG25kXl52m20A-1
X-Mimecast-MFC-AGG-ID: hv2C5CVWNMG25kXl52m20A_1796659887
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8BB7C1977518; Mon,  7 Dec 2026 16:11:27 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4C7B31955D9D; Mon,  7 Dec 2026 16:11:26 +0000 (UTC)
Date: Mon, 7 Dec 2026 11:11:24 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Thomas Huth <thuth@redhat.com>
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org,
 Jason Wang <jasowangio@gmail.com>, Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-rust@nongnu.org
Subject: Re: [PATCH 0/6] util/qemu-timer: Support reentrancy guard and use in
 pcnet, hcd-xhci
Message-ID: <20261207161124.GA26765@shajnocz.csb>
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
 <aee58a6e-1dbc-4265-9697-8248f062a598@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aee58a6e-1dbc-4265-9697-8248f062a598@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=stefanha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 3
X-Spam_score: 0.3
X-Spam_bar: /
X-Spam_report: (0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 04:32:56PM +0100, Thomas Huth wrote:
> Am 04.12.26 um 14:19 schrieb Peter Maydell:
> > Side question that I thought of while doing this: should the code that
> > enables a reentrancy guard take a QOM reference on the device while it
> > holds the guard? This timer code, like the AIO code, imposes an
> > implicit requirement that the AIO BH or timer callback doesn't
> > actually free the device (since it holds a pointer to the
> > MemReentrancyGuard across the callback call).  That seems reasonable,
> > but maybe holding a ref would be more bulletproof?
> I'd say, let's start small, just with what is done in this patch series. If
> we later get bug reports that we can fix with additional QOM references, we
> still can add it easily on top since we now have everything properly wrapper
> in the timer API.

Merging this patch potentially introduces a new use-after-free when the
MemReentrancyGuard is written after the callback has already deleted the
DeviceState. It is not safe to merge this until that issue is solved.

One scenario is that a malicious guest arranges for the timer callback
to DMA to shpc_write() or PCIe ECAM rp_write_config(). Those functions
can call object_unparent() with our DeviceState. When the
MemReentrancyGuard is assigned after the callback, that's a
use-after-free. I don't have a proof-of-concept but I think this patch
series should be designed in a way to rule out this class of bugs.

(By the way, aio_bh_call() needs to be protected too.)

Holding a reference to the DeviceState sounds like a good idea to me.

Stefan


