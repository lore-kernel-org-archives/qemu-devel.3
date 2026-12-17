Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E49606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZISnBk/x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeK70-0006dp-UV; Thu, 17 Dec 2026 17:38:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xeF2g-0006wY-QQ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 12:15:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xeF2a-0005SR-DQ
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 12:13:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797527589;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=19hZtpiGGSmV3QxDkEDzr5YoOkNEAGH7kYHaB7z269s=;
 b=ZISnBk/x5aW+AzvW2RNGNYgxye2T30Xy+Iw8JSGq4yz+84jXU+cnKsWfQ85oyil0Pj6D4V
 W0xzhnbkirtkFv3/kB3Uso05o6u2P9XP0XFVVks9zfrC02+/bpt2JMPHXuo7BHZQJZtH0v
 8YbpH4YzKJ8ddPlX2kxv0TH5J0h33QQ=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-586-PQNC-y9_Ps-NHw3c4c-DIA-1; Thu,
 17 Dec 2026 17:13:04 +0000
X-MC-Unique: PQNC-y9_Ps-NHw3c4c-DIA-1
X-Mimecast-MFC-AGG-ID: PQNC-y9_Ps-NHw3c4c-DIA_1797527583
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A0BBD194510E; Thu, 17 Dec 2026 17:13:02 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DFB70180047A; Thu, 17 Dec 2026 17:12:59 +0000 (UTC)
Date: Thu, 17 Dec 2026 11:12:57 -0600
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
Message-ID: <ayQUy1vVptzev_VX@redhat.com>
References: <20261217115508.2619298-1-berrange@redhat.com>
 <20261217115508.2619298-6-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217115508.2619298-6-berrange@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 11:55:05AM +0000, Daniel P. Berrangé wrote:
> Currently error messages, generic log messages and chardev logs
> can all have a timestamp prepended, by using the '-msg' argument's
> 'timestamp' flag.
> 
> There are various extra bits of information that are interesting
> to emit in various scenarios. Rather than adding many more flags
> to '-msg' and hardcoding the order they are emitted in, this
> introduces, configurable message format templates.
> 
> A format string template is a concatenation of the following
> components
> 
>   * literal string:
> 
>       text
> 
>     In the literal text, a '\' must be used to escape any '{',
>     '}' or '\' characters.
> 
>   * a variable substition:
> 
>       {variablename}
> 
>   * a conditional expression
> 
>       {?{variablename}formatstring}
>       {!{variablename}formatstring}

Huh, this was the v1 style,...

> As example:
> 
>   "Demo {pid}{?{progname} (in program '}{progname}{?{progname}')}"

...and used in only a suffix style here,...


> +++ b/include/qemu/message-format.h

> +/**
> + * qmessage_format_new_from_string:
> + * @formatstr: the message formatting specification
> + * @errp: NULL initialized pointer to an error object
> + *
> + * Create a new message format object by parsing the
> + * specification in @formatstr, which can contain a
> + * mixture of literal text and placeholders. A
> + * placeholder can either be a plain subsitution:
> + *
> + *   {variablename}
> + *
> + * Or can have an prefix and suffix added, if-and-only-if
> + * the expanded variable has a value set.
> + *
> + *   {?prefix{variablename}suffix}

> + * As example:
> + *
> + *   "Demo {pid}{? (in program '{progname}')}"

...but this change in v2 is indeed nicer, in part because it is less
repetitive. While your commit message is not necessarily wrong (since
"{?pre{name}post}" has the same expansion as
"{?{name}pre}{name}{?{name}post}"), you might want to touch up that
line of the commit message.

> +++ b/util/message-format.c

> +static QMessageFormat *
> +qmessage_format_new_internal(const char *formatstr,
> +                             const char **tmpptr,
> +                             char terminator,
> +                             Error **errp)
> +{
> +    g_autoptr(QMessageFormat) format = g_new0(QMessageFormat, 1);
> +    const char *tmp = *tmpptr;
> +
> +    /*
> +     * We're parsing 'formatstr' which can be a concatenation
> +     * of any of the following
> +     *
> +     * a. literal text:
> +     *
> +     *  text
> +     *
> +     * b. variable substitution
> +     *
> +     *  {variable}
> +     *
> +     * c. expression with literal text
> +     *
> +     *  {?{variable}formatstr}
> +     *  {!{variable}formatstr}

Another place where calling out {?prefix{variable}suffix} might be wiser.

> +     *
> +     * Literal 'text' can use '\' to escape '{', '}' or '\'
> +     */
> +
> +    while (tmp && *tmp) {
> +        const char *prev = tmp;
> +        const char *start;
> +        const char *end;
> +        bool expression = false;
> +        bool negation = false;
> +        g_autofree char *varname = NULL;
> +        QMessageFormatVariable variable;
> +
> +        tmp = qmessage_format_end_of_literal(formatstr, tmp, '{', errp);
> +        if (!tmp) {
> +            return NULL;
> +        }
> +        if (tmp != prev) {
> +            qmessage_format_add_literal(format, prev, tmp - prev);
> +        }
> +        if (*tmp == terminator) {
> +            break;
> +        }
> +        if (*tmp != '{') {
> +            error_setg(errp, "Unterminated format string '%s'",
> +                       formatstr);
> +            return NULL;
> +        }
> +
> +        tmp++; /* skip over '{' */
> +
> +        if (*tmp == '?' || *tmp == '!') {
> +            expression = true;
> +            negation = *tmp == '!';
> +
> +            tmp++; /* skip over '?' / '!' */
> +            if (*tmp != '{') {
> +                error_setg(
> +                    errp,
> +                    "Missing expression variable name in format string '%s'",
> +                    formatstr);
> +                return NULL;

Oh. It looks like you didn't quite implement {?prefix{name}}. I'm
hoping this is a rebase snafu?

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


