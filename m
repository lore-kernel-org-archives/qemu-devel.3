Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B78C606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mghy5DLt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZEbJ-00009T-7q; Thu, 03 Dec 2026 16:44:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xZEbH-00008s-N9
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 16:44:23 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xZEbF-0004dx-IK
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 16:44:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796334261;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=uzRNpRXlSNDUPsekfwo/8RRj2/bZKpzc/FoVUuNa9As=;
 b=Mghy5DLt14RRvwer31b/V0zhlZ3W4qrwYxKaLFUdzi8BLlzG+wfhlD0krZjp3a/pxYfbev
 mobtbHofFVHSqdUblMX9ntlxyOXBe7ipAG7yONsxmaCEYYC1fQAiv8Gmoseda4PIJg8QtF
 xZ0r4B7euljfBImAwbY794cTTy3AFVk=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-586-iE1999UPPpW8pwFexrLWrg-1; Thu,
 3 Dec 2026 21:44:15 +0000
X-MC-Unique: iE1999UPPpW8pwFexrLWrg-1
X-Mimecast-MFC-AGG-ID: iE1999UPPpW8pwFexrLWrg_1796334254
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C239A18B50D6; Thu,  3 Dec 2026 21:44:13 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 38D3D1955F7D; Thu,  3 Dec 2026 21:44:11 +0000 (UTC)
Date: Thu, 3 Dec 2026 15:44:08 -0600
From: Eric Blake <eblake@redhat.com>
To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org, Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>,
 =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell <peter.maydell@linaro.org>, 
 Richard Henderson <richard.henderson@linaro.org>
Subject: Re: [PATCH 3/6] util: introduce a configurable message format template
Message-ID: <axHWdEu4fnbvJqsu@redhat.com>
References: <20261203172543.676434-1-berrange@redhat.com>
 <20261203172543.676434-4-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203172543.676434-4-berrange@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:25:40PM +0000, Daniel P. Berrangé wrote:
> Currently error messages, generic log messages and chardev logs
> can all have a timestamp prepended, by using the '-msg' argument's
> 'timestamp' flag.
> 
> There are various extra bits of information that are interesting
> to emit in various scenarios. Rather than adding many more flags
> to '-msg' and hardcoding the order they are emitted in, this
> introcuces a configuraable message format template.

introduces, configurable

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
>     where variable name is one of:
> 
>      - 'timestamp': the ISO 8601 formatted current time
>      - 'progname': the current program name
>      - 'thread': the current thread name
>      - 'tid': the thread ID
>      - 'pid': the process ID
>      - 'location': the current input location

Missing mention of 'guestname', 'level', and 'levelalt' from the
implementation [1]. Maybe it is sufficient to have the commit message
point to the .h file and maybe just summarize things with a subset,
rather than trying to duplicate the list in two places then ending up
inconsistent.

> 
>   * an conditional expression

s/an /a /

> 
>       {?{variablename}formatstring}
>       {!{variablename}formatstring}
> 
>     which evaluates whether the variable is non-empty or empty
>     respectively, and processes the nested format string.
> 
> As example:
> 
>   "Demo {pid}{?{progname} (in program '}{progname}{?{progname}')}"
> 
> Given a 'pid' value of '123' will print the following
> if progname is empty:
> 
>    "Demo 123"
> 
> or, if the program name is the strnig 'qemu', will print:

string

> 
>    "Demo text (in program 'qemu')"

s/text/123/ to match the earlier explanation.

> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
> +++ b/include/qemu/message-format.h
> @@ -0,0 +1,97 @@
...
> + * In either the literal text, or the prefix and suffix
> + * of a conditional placeholder, '\' can be used to
> + * escape the special meaning of '{', '}' and '\'.
> + *
> + * As example:
> + *
> + *   "Demo {pid}{? (in program '{progname}')}"
> + *
> + * Given a 'pid' value of '123' will print
> + *
> + *    "Demo 123"
> + *
> + * or, if the program name is available, will print:
> + *
> + *    "Demo text (in program 'qemu')"

s/text/123/

> + *
> + * Currently defined placeholders are:
> + *
> + *  - 'timestamp': the ISO 8601 formatted current time
> + *  - 'progname': the current program name
> + *  - 'thread': the current thread name
> + *  - 'tid': the thread ID
> + *  - 'pid': the process ID
> + *  - 'location': the current input location
> + *  - 'guestname': the current guest name
> + *  - 'level': the message level (debug, info, warning, error)
> + *  - 'levelalt': as 'level' but no string printed for 'error'
> + *                or 'debug'

[1] see comment above about commit message.

> + *
> + * Returns: a new message format, or NULL on error
> + */
> +QMessageFormat *qmessage_format_new_from_string(const char *formatstr,
> +                                                Error **errp);
...

> +++ b/tests/unit/test-util-message-format.c
> @@ -0,0 +1,226 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +
> +#include "qemu/osdep.h"
> +#include "qemu/message-format.h"
> +#include "qemu/location.h"
> +#include "qemu/error-report.h"
> +
> +
> +/*
> + * functions we "mock" override to give predictable
> + * output for testing
> + */
> +GDateTime *g_date_time_new_now_utc(void)
> +{
> +    return g_date_time_new_from_unix_utc(872835240);

Anything special about that date in 1997? :)

> +static void test_util_message_format_escapes(void)
> +{
> +    g_autoptr(GString) str = g_string_new(NULL);
> +    g_autoptr(QMessageFormat) format =
> +        qmessage_format_new_from_string(
> +            "Test: {progname}{?{progname}\\\\\\}\\\\}!", &error_abort);

Leaning toothpicks! But literal \ in error strings is rare enough that
I don't mind this choice of escape.

> +
> +static void test_util_message_format_everything(void)
> +{
> +    g_autoptr(GString) str = g_string_new(NULL);
> +    g_autoptr(QMessageFormat) format =
> +        qmessage_format_new_from_string(
> +            "{timestamp}: [{level}] {progname}:"
> +            "{location}({pid}:[{thread}:{tid}]): {guestname}: OK",
> +            &error_abort);

Misses {levelalt}. But I'm liking the flexibility.

test_util_message_format_bad() covers incomplete strings, like
"{timestamp" (no terminating "}"); but should it also cover the case of
an unrecognized variable, such as "{bogus}"?

> +++ b/util/message-format.c
> @@ -0,0 +1,449 @@

> +
> +static char *qmessage_format_unescape_text(const char *text,
> +                                           size_t textlen)
> +{
> +    size_t i, n;
> +    bool escape = false;
> +    char *rawtext = g_new0(char, textlen + 1);
> +    for (i = 0, n = 0; i < textlen; i++) {
> +        if (escape || text[i] != '\\') {
> +            rawtext[n++] = text[i];
> +            escape = false;
> +        } else {
> +            escape = true;
> +        }
> +    }

Technically, this means \ escapes any character, not just \,{,} as
documented. If we want to add other escape sequences later (unlikely?)
then being noisy on unknown escape sequences now would make later
additions less likely to change behavior if they are accidentally
used; but costs more validation effort.  I'm inclined to leave it the
way you have it.

> +static const char *
> +qmessage_format_end_of_literal(const char *formatstr,
> +                               const char *tmp,
> +                               char terminator,
> +                               Error **errp)
> +{
> +    bool escape = false;
> +    while (1) {
> +        if (escape) {
> +            if (*tmp == '\0') {
> +                error_setg(errp,
> +                           "Unterminated escape at and of format string '%s'",

s/and/end/

> +                           formatstr);
> +                return NULL;
> +            } else if (*tmp != '\\' && *tmp != '{' && *tmp != '}') {
> +                error_setg(errp,
> +                           "Unrecognised escape char '\\%c' in string '%s'",
> +                           *tmp, formatstr);
> +                return NULL;
> +            }
> +            escape = false;

While here, you are checking for known escapes.

> +        } else {
> +            switch (*tmp) {
> +            case '\\':
> +                escape = true;
> +                break;
> +            case '{':
> +            case '}':
> +            case '\0':
> +                return tmp;
> +            }
> +        }
> +        tmp++;
> +    }
> +    g_assert_not_reached();
> +}
> +
> +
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
> +     * b. variable subsitution

substitution

> +     *
> +     *  {variable}
> +     *
> +     * c. expression with literal text
> +     *
> +     *  {?{variable}formatstr}
> +     *  {!{variable}formatstr}
> +     *
> +     * Literal 'text' can use '\' to escape '{', '}' or '\'
> +     */
> +
> +void qmessage_format_emit(QMessageFormat *format,
> +                          QMessageLevel level,
> +                          QMessageWriteFunc writefn,
> +                          void *opaque)
> +{
> +    size_t i;
> +
> +#define WRITE(str) \
> +    writefn(opaque, str, strlen(str))

Looks funny to define this...

> +
> +    for (i = 0; i < format->nfields; i++) {
> +        QMessageFormatField *field = &(format->fields[i]);
> +        bool empty = false;
> +
> +        switch (field->type) {
> +        case QMESSAGE_FORMAT_TYPE_LITERAL:
> +            writefn(opaque, field->data.literal,
> +                    strlen(field->data.literal));

...and then not use it as WRITE(field->data.literal);

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


