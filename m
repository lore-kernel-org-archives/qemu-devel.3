Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC01F606A332
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 09:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NrXljm/e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZPWA-00022D-SO; Fri, 04 Dec 2026 04:23:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZPW9-00021w-DA
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:23:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZPW7-00080A-9x
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 04:23:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796376227;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=wk8pT5PJBMc9fyjGOAQSiamIlx8Bu2sY32e3Kafw9MA=;
 b=NrXljm/eYKJoXuRo/ZhUo9+SA8WBMkWz28QoVGaYCTmL5WNfZiWraC6sO8f+rf7G/ZnDF1
 HfjYvya3WDkoYiqTo7QCo5N7yF3AOE3jqdYn1exajTzceD7Az6C9Mm7dUV3RJYpuVp9RcE
 r3yeyKhFah+epn7u7+DQmshvNMiMjmw=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-493-90YJFLVtPGGT_9jrcESz1w-1; Fri,
 4 Dec 2026 09:23:43 +0000
X-MC-Unique: 90YJFLVtPGGT_9jrcESz1w-1
X-Mimecast-MFC-AGG-ID: 90YJFLVtPGGT_9jrcESz1w_1796376222
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AD8F6189C2E5; Fri,  4 Dec 2026 09:23:41 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6F9EAB9A; Fri,  4 Dec 2026 09:23:39 +0000 (UTC)
Date: Fri, 4 Dec 2026 09:23:36 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Eric Blake <eblake@redhat.com>
Cc: qemu-devel@nongnu.org, Markus Armbruster <armbru@redhat.com>,
 "Dr. David Alan Gilbert" <dave@treblig.org>,
 =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: Re: [PATCH 6/6] util: add '-msg format=FORMATSTR' argument
Message-ID: <axKGmEXyiKxbK3s2@redhat.com>
References: <20261203172543.676434-1-berrange@redhat.com>
 <20261203172543.676434-7-berrange@redhat.com>
 <axHlaaClj8rKE6v9@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axHlaaClj8rKE6v9@redhat.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:02:50PM -0600, Eric Blake wrote:
> On Thu, Dec 03, 2026 at 05:25:43PM +0000, Daniel P. Berrangé wrote:
> > Allow the prefix for error messages and log messages to be runtime
> > configurable by introducing the '-msg format=FORMATSTR' argument.
> > This accepts a QMessageFormat templated string, and if set, the
> > existing 'timestamp' and 'guest-name' options to -msg must not
> > be used.
> > 
> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> > ---
> >  qemu-options.hx | 72 ++++++++++++++++++++++++++++++++++++++++++++++---
> >  system/vl.c     | 35 ++++++++++++++++++++++--
> >  2 files changed, 102 insertions(+), 5 deletions(-)
> > 
> 
> > +++ b/qemu-options.hx
> 
> > +``-msg [timestamp=on|off][,guest-name=on|off][,format=FORMATSTR]``
> >      Control error message format.
> >  
> > +    The simple historical options are:
> > +
> >      ``timestamp=on|off``
> >          Prefix messages with a timestamp. Default is off.
> >  
> >      ``guest-name=on|off``
> >          Prefix messages with guest name but only if -name guest option is set
> >          otherwise the option is ignored. Default is off.
> > +
> > +    These are mutually exclusive with the new more flexible
> > +    format string option:
> 
> Mutually exclusive, yet...
> 
> > +
> > +    ``format=FORMATSTR``
> > +        Prefix log and error messages with a string constructed from FMTSTR.
> > +
> > +    A ``FORMATSTR`` string is a concatenation of any of the following:
> ...
> > +    The default built-in format is:
> > +
> > +    ``"{progname}{?{progname}: }{location}{?{location}: }{levelalt}{?{levelalt}: }"``
> > +
> > +    If ``timestamp=on`` and ``guest-name=on`` are given, then
> > +    the above default format is further prefixed with:
> > +
> > +    ``"{timestamp} {guestname} "``
> 
> ...this could be implied to mean that they can still be used. Maybe
> word it along the lines of "The default built-in format, when
> FORMATSTR is not specified, is:".

Hmmm, yes, that is poorly worded currently, I'll fix it.

> 
> > +++ b/system/vl.c
> 
> > +static bool configure_msg(QemuOpts *opts)
> >  {
> > +    Error *local_err = NULL;
> > +    const char *formatstr = qemu_opt_get(opts, "format");
> >      message_with_timestamp = qemu_opt_get_bool(opts, "timestamp", false);
> >      error_with_guestname = qemu_opt_get_bool(opts, "guest-name", false);
> > +
> > +    if (formatstr && (message_with_timestamp || error_with_guestname)) {
> > +        error_report("-msg 'format' is mutually exclusive with "
> > +                     "'timestamp' and 'guest-name'");
> > +        return false;
> > +    }
> 
> At least you are diagnosing it up front, so it doesn't cause confusing
> output later.
> 
> > +
> > +    if (formatstr) {
> 
> Two conditionals in a row gated by formatstr; is it worth moving 'if
> (message_with_timestamp || error_with_guestname)' inside the one 'if
> (formatstr)' block?

Yes.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


