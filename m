Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC78606AAF0
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W1FaRYuU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeX87-00045t-1s; Fri, 18 Dec 2026 07:32:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeX81-00045d-JC
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:32:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeX7y-0005Zz-80
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:32:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797597119;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hVf/e6YI/ZgS23KeW7EMtWB+S55dkjoMdWb2UhXXTqc=;
 b=W1FaRYuUGS1zjQbHR8AfDUc/Fy+eWFiBA4LQK9j9sjVZBKfiek9V+IVboXpNO5niguF5RL
 yM1P5Pu3qUcG6axgiMWLt4DaLVIP8WyR1aSlK0gV0aq4gsl6e9Md6kNm49yfO+QDXqQPEN
 aiKp5XgIhCxqTXmrcx4g684lsYQwROM=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-587-Fq5KxorUO7yP7sU5gfoPqA-1; Fri,
 18 Dec 2026 12:31:57 +0000
X-MC-Unique: Fq5KxorUO7yP7sU5gfoPqA-1
X-Mimecast-MFC-AGG-ID: Fq5KxorUO7yP7sU5gfoPqA_1797597116
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5AFAD195608A; Fri, 18 Dec 2026 12:31:56 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1A75B1956086; Fri, 18 Dec 2026 12:31:54 +0000 (UTC)
Date: Fri, 18 Dec 2026 12:31:52 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH 07/27] rust: declare hpet and pl011 devices as secure
Message-ID: <ayUnuK70tc8eLZGi@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-8-berrange@redhat.com>
 <CAFEAcA_uU3vc6q8m=pdKXLLbG5xVdd6gMW2kf7kNXR9p=miSoA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAFEAcA_uU3vc6q8m=pdKXLLbG5xVdd6gMW2kf7kNXR9p=miSoA@mail.gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 12:03:42PM +0000, Peter Maydell wrote:
> On Fri, 18 Dec 2026 at 11:18, Daniel P. Berrangé <berrange@redhat.com> wrote:
> >
> > If enabling rust, the C impls of hpet and pl011 are replaced
> > by the rust impls. For secure machines, qom-test passes
> > "-compat insecure-input=crash".
> >
> > Since the arm secure 'virt' machine uses pl011 and the pc/q35
> > machines use hpet, qom-test will crash if rust is enabled and
> > the hpet/pl011 are not declared secure.
> >
> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> 
> Are we doing this only to prevent qom-test from spuriously
> failing, or are we doing it because we want to provide the
> CVE/security-policy guarantees also for these Rust devices and
> by extension the still-nominally-experimental Rust QEMU support?
> 
> I'm in favour of the latter, but I think the commit message here
> could be clearer about what the intent is.

The immediate need was simply that the qom-test fails in
CI because Rust is enabled, and these devices are used
by machine types that are required to be secure. I guess
I could turn off the security checking in qom-test when
Rust is enabled, until we flip the switch to make Rust
the default 

> (I also think 2027 should probably be the year that we push
> to "enable rust by default" and set a timeline for dropping
> the C impls of the devices where we currently have parallel
> impls in both languages, so I see "mark these as 'secure' as
> part of the pathway towards that.)

Yes, I think the Rust impls of these two have been around enough
that we've got to make the call for whether we're going to continue
with the Rust impls by default or not.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


