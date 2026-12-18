Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B4F606A6AE
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YGeg3qtQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xecoa-0000zh-VK; Fri, 18 Dec 2026 13:36:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xecoY-0000zH-So
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 13:36:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xecoV-00043G-T1
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 13:36:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797618977;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=E3D8WWUp4dv+hA1ygiWusKyvnsLAc1MZDj/a5qrUEG8=;
 b=YGeg3qtQbJcIO5IMXvQthzdE5MpNxcO+zZkSNP2pPUQKRMFi6SeqgNh4sMPDxDW0XVsb1w
 uvqkXv1BlUgBnxfTZACc1LOI3ujs7QRvLB3VD5eOgB0NChBN7cjcsw8ta5zmiPw2MBMjPt
 +l2vHvjjAeiZyZNsrpui97USoGgP6Yc=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-637-p_SbQdwONG2zsDIzj1rn6Q-1; Fri,
 18 Dec 2026 18:36:12 +0000
X-MC-Unique: p_SbQdwONG2zsDIzj1rn6Q-1
X-Mimecast-MFC-AGG-ID: p_SbQdwONG2zsDIzj1rn6Q_1797618971
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1815719560A3; Fri, 18 Dec 2026 18:36:11 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0675E1956086; Fri, 18 Dec 2026 18:36:08 +0000 (UTC)
Date: Fri, 18 Dec 2026 12:36:06 -0600
From: Eric Blake <eblake@redhat.com>
To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Markus Armbruster <armbru@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>,
 =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH v2 8/8] util: add '-msg format=FORMATSTR' argument
Message-ID: <ayV87gX2Unr7Eo0N@redhat.com>
References: <20261217115508.2619298-1-berrange@redhat.com>
 <20261217115508.2619298-9-berrange@redhat.com>
 <ayQarM8LFEUxhT6-@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayQarM8LFEUxhT6-@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 11:25:54AM -0600, Eric Blake wrote:
> On Thu, Dec 17, 2026 at 11:55:08AM +0000, Daniel P. Berrangé wrote:
> > Allow the prefix for error messages and log messages to be runtime
> > configurable by introducing the '-msg format=FORMATSTR' argument.
> > This accepts a QMessageFormat templated string, and if set, the
> > existing 'timestamp' and 'guest-name' options to -msg must not
> > be used.
> > 
> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> > ---
> >  qemu-options.hx | 79 +++++++++++++++++++++++++++++++++++++++++++++++--
> >  system/vl.c     | 37 +++++++++++++++++++++--
> >  2 files changed, 111 insertions(+), 5 deletions(-)
> 
> > 
> > +
> > +    ``{?{variable}FORMATSTR}``
> > +        A conditional output testing whether a variable is
> > +        set, and outputting ``FORMATSTR`` if true.
> > +
> > +    ``{!{variable}FORMATSTR}``
> > +        A conditional output testing whether a variable is
> > +        unset, and outputting ``FORMATSTR`` if true.
> 
> The {?prefix{variable}suffix} idea seems more powerful, so you'd need
> it here too.

Or, as you explained in 5/8, you aren't doing the prefix version after
all, then this patch is correct as-is. In which case,

Reviewed-by: Eric Blake <eblake@redhat.com>

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


