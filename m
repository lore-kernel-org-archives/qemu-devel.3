Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E744606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BrFMMUNz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeco0-0000xg-HC; Fri, 18 Dec 2026 13:35:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xecnx-0000wv-4H
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 13:35:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xecno-0002Xg-1n
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 13:35:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797618929;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=LCoGOn1tGgKHkyt01M8Uq8FAM6rn3uxB2doh44NqEJs=;
 b=BrFMMUNzsGXTpSSBC25BgxOadaKWL9tsWN4gaHkZUAToPlLgXTlSRWI719kWJstdU4eF/D
 YhXvq2gaNwDZvm5cmVRl6BYq+pEc2tDcEBBa9sf/5mM284izcEL1RWSmniPSqU/aLikuvB
 Btumx/l/oo5/u7PyvXf/Rn00fuwI7b8=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-163-B2rTDG-TNAKMoQ-qBpiVgQ-1; Fri,
 18 Dec 2026 18:35:25 +0000
X-MC-Unique: B2rTDG-TNAKMoQ-qBpiVgQ-1
X-Mimecast-MFC-AGG-ID: B2rTDG-TNAKMoQ-qBpiVgQ_1797618924
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EE5501956094; Fri, 18 Dec 2026 18:35:23 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 4BBE9420; Fri, 18 Dec 2026 18:35:21 +0000 (UTC)
Date: Fri, 18 Dec 2026 12:35:18 -0600
From: Eric Blake <eblake@redhat.com>
To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Richard Henderson <richard.henderson@linaro.org>,
 Markus Armbruster <armbru@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>,
 =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH v2 5/8] util: introduce a configurable message format
 template
Message-ID: <ayV8bwOSXdZQtRBE@redhat.com>
References: <20261217115508.2619298-1-berrange@redhat.com>
 <20261217115508.2619298-6-berrange@redhat.com>
 <ayQUy1vVptzev_VX@redhat.com> <ayQZGPo053VPZiZl@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayQZGPo053VPZiZl@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:17:12PM +0000, Daniel P. Berrangé wrote:
> On Thu, Dec 17, 2026 at 11:12:57AM -0600, Eric Blake wrote:
> > On Thu, Dec 17, 2026 at 11:55:05AM +0000, Daniel P. Berrangé wrote:
> > > Currently error messages, generic log messages and chardev logs
> > > can all have a timestamp prepended, by using the '-msg' argument's
> > > 'timestamp' flag.
> > > 
> > > There are various extra bits of information that are interesting
> > > to emit in various scenarios. Rather than adding many more flags
> > > to '-msg' and hardcoding the order they are emitted in, this
> > > introduces, configurable message format templates.
> > > 
> > > A format string template is a concatenation of the following
> > > components
> > > 
> > >   * literal string:
> > > 
> > >       text
> > > 
> > >     In the literal text, a '\' must be used to escape any '{',
> > >     '}' or '\' characters.
> > > 
> > >   * a variable substition:
> > > 
> > >       {variablename}
> > > 
> > >   * a conditional expression
> > > 
> > >       {?{variablename}formatstring}
> > >       {!{variablename}formatstring}
> > 
> > Huh, this was the v1 style,...
> > 
> > > As example:
> > > 
> > >   "Demo {pid}{?{progname} (in program '}{progname}{?{progname}')}"
> > 
> > ...and used in only a suffix style here,...
> > 
> > 
> > > +++ b/include/qemu/message-format.h
> > 
> > > +/**
> > > + * qmessage_format_new_from_string:
> > > + * @formatstr: the message formatting specification
> > > + * @errp: NULL initialized pointer to an error object
> > > + *
> > > + * Create a new message format object by parsing the
> > > + * specification in @formatstr, which can contain a
> > > + * mixture of literal text and placeholders. A
> > > + * placeholder can either be a plain subsitution:
> > > + *
> > > + *   {variablename}
> > > + *
> > > + * Or can have an prefix and suffix added, if-and-only-if
> > > + * the expanded variable has a value set.
> > > + *
> > > + *   {?prefix{variablename}suffix}
> > 
> > > + * As example:
> > > + *
> > > + *   "Demo {pid}{? (in program '{progname}')}"
> > 
> > ...but this change in v2 is indeed nicer, in part because it is less
> > repetitive. While your commit message is not necessarily wrong (since
> > "{?pre{name}post}" has the same expansion as
> > "{?{name}pre}{name}{?{name}post}"), you might want to touch up that
> > line of the commit message.
> > 
> > > +     * c. expression with literal text
> > > +     *
> > > +     *  {?{variable}formatstr}
> > > +     *  {!{variable}formatstr}
> > 
> > Another place where calling out {?prefix{variable}suffix} might be wiser.
> >


> > > +        tmp++; /* skip over '{' */
> > > +
> > > +        if (*tmp == '?' || *tmp == '!') {
> > > +            expression = true;
> > > +            negation = *tmp == '!';
> > > +
> > > +            tmp++; /* skip over '?' / '!' */
> > > +            if (*tmp != '{') {
> > > +                error_setg(
> > > +                    errp,
> > > +                    "Missing expression variable name in format string '%s'",
> > > +                    formatstr);
> > > +                return NULL;
> > 
> > Oh. It looks like you didn't quite implement {?prefix{name}}. I'm
> > hoping this is a rebase snafu?
> 
> No, this is a docs snafu, from a version of the code that I did
> not end up posting. I ended up not liking the inline prefix+suffix,
> as it was not as flexible as having positive & negative conditions

Oh, I see. Well then, the code is self-consistent here and in 8/8
except for the one comment that still mentions a prefix, so if you fix
those docs to match the rest of the series, even though it is slightly
more verbose than the prefix version, then I'm okay with it going in.

Probably worth a v3, just to make sure the cleanup is right.

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


