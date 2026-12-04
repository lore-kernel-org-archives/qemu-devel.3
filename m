Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29EA3606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hXt+e48f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZP6r-00065d-4x; Fri, 04 Dec 2026 03:57:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZP6p-00065S-RJ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 03:57:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZP6o-00033a-0B
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 03:57:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796374656;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:in-reply-to:in-reply-to:  references:references;
 bh=qJc3gRK3GIKSkV44csnTXF7p04oV/dtoPx2m6md6fvc=;
 b=hXt+e48fz254fXyUGCE3foZnZbg37pRmmoOcjkV0sGvvgNBnBMIEV2FYbrRKabDA6gWFvN
 5x6Ev3vdtrqxkgvdHhT9Xn58NYSzNC/85mglLSxIuI6cSZ74t3jdH+FknI32QfLD0X4dBk
 wCo0zgbCQ9jnw635Kp5Ooedrdkr5740=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-241-Qmh4RuD-Nu6tAYi6yQU5Ww-1; Fri,
 4 Dec 2026 08:57:34 +0000
X-MC-Unique: Qmh4RuD-Nu6tAYi6yQU5Ww-1
X-Mimecast-MFC-AGG-ID: Qmh4RuD-Nu6tAYi6yQU5Ww_1796374653
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id F2792195BDDA; Fri,  4 Dec 2026 08:57:32 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1B3A518019C4; Fri,  4 Dec 2026 08:57:31 +0000 (UTC)
Date: Fri, 4 Dec 2026 08:57:29 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Badie Triki <trikibadie@gmail.com>
Cc: qemu-devel@nongnu.org
Subject: Re: Security support scope of WHPX in QEMU 11.1.4
Message-ID: <axKAeQ9nMQEWtAmQ@redhat.com>
References: <CAAy6j2jPxJxVSak9U0AzaDC075zzvnwz7W=voOaf9hTpGfWpSA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAAy6j2jPxJxVSak9U0AzaDC075zzvnwz7W=voOaf9hTpGfWpSA@mail.gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 3
X-Spam_score: 0.3
X-Spam_bar: /
X-Spam_report: (0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:08:58PM -0500, Badie Triki wrote:
> Hello QEMU maintainers,
> 
> We are evaluating QEMU 11.1.4 with WHPX on Windows 11 x64 for an
> isolated, offline Linux guest.
> 
> Could you please clarify:
> 
> - Is WHPX covered by the QEMU virtualization security support policy
> in version 11.1.4?

No, only  KVM, Xen and Nitro accelerators are declared to provide
a security boundary. The "secure" flag will be listed in '-accel help'
output if an accelerator is secure.

> - Is guest-to-host isolation with WHPX considered a supported security boundary?
> - Are there any specific security restrictions or unsupported
> configurations relevant to WHPX when using the q35 machine type and
> the default separate security domain?

Check  '-machine help' and '-device help' for "secure" annotations
to see what is considerd secure.

Alternatively with your desired QEMU configuration, use
'-compat insecure-input=warn' to get a list of warnings
on startup, though not this check only covers modern syntax
like -device, not legacy convenience options like -drive
or -cdrom, etc

It is at the discretion of the WHPX maintainer to decide if WHPX
is mature enough to justify being marked as secure.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


