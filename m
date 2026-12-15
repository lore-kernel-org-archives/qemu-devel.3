Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 321C6606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pjEft9OF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=16S5wRAr;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jnVFlK/R;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=K3Tv9aRf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbEC-0002c8-6R; Tue, 15 Dec 2026 17:42:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xdbE9-0002Yh-UT
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:42:33 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xdbE6-00022h-DK
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:42:33 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id CE1A51F78B;
 Tue, 15 Dec 2026 22:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797374548; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QZUcobsxx6bNK7zV3F6UYWy1r+JY5BworE1JptFL4Uw=;
 b=pjEft9OF/b643bA6A4H/GsNUdsEAelGheHKahsMi1dSV7Rn2mlt8CxSsfAEPaxCUzK0vWD
 zTvLjh55J4/GJuLZRBCglRmSEeRG2Negq2Ee7UKqkTYZL7d6NjmDLofpWJTdCBBxwLLXYV
 yztds06rmn3LV6ltYYq2gmF/JmmdE5M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797374548;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QZUcobsxx6bNK7zV3F6UYWy1r+JY5BworE1JptFL4Uw=;
 b=16S5wRArPSnIjrKammMptE2dAwcTgciWAGrgLcS0W+++L/L3vJKd5WSQOfZHvVhxym7mHr
 HaeAIe/SYemXrWAQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797374546; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QZUcobsxx6bNK7zV3F6UYWy1r+JY5BworE1JptFL4Uw=;
 b=jnVFlK/R3YOCu8CS6GgTm8kvdH+4T5WGgJtIkyeVrcUBNbxd9DpPvDR1Pv9aJ0qdMIgt27
 F075871D8h5rSv4N8XuW9cX+7Jdk860NJd8RNAzB/QG/itjGIBVIWP5IJLFtX/1yS2I8V5
 VXDJujkZqp4rMsCUjtnQDfqZO5P00E8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797374546;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=QZUcobsxx6bNK7zV3F6UYWy1r+JY5BworE1JptFL4Uw=;
 b=K3Tv9aRfPkUhVz99vv/ti3LQcU8XxS5126NbripN0Jqb9Ln6icyuYe3kuBpGHCHha3RizL
 0ZmoZjCLzbPw89Cw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5B14F13408;
 Tue, 15 Dec 2026 22:42:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id BPckOVHCIWtLcwAAD6G6ig
 (envelope-from <farosas@suse.de>); Tue, 15 Dec 2026 22:42:26 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Peter Xu <peterx@redhat.com>, qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, =?utf-8?Q?Daniel_P_=2E?=
 =?utf-8?Q?_Berrang=C3=A9?=
 <berrange@redhat.com>, Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 17/21] migration/handshake: core
In-Reply-To: <20261207191644.1521268-18-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
 <20261207191644.1521268-18-peterx@redhat.com>
Date: Tue, 15 Dec 2026 19:42:23 -0300
Message-ID: <871p7ib1yo.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Spam-Score: -13.30
X-Spamd-Result: default: False [-13.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 ARC_NA(0.00)[]; RCVD_TLS_ALL(0.00)[]; MIME_TRACE(0.00)[0:+];
 FROM_HAS_DN(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 TO_DN_SOME(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 RCPT_COUNT_SEVEN(0.00)[9]; MID_RHS_MATCH_FROM(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:2;
 envelope-from=farosas@suse.de; helo=smtp-out2.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Peter Xu <peterx@redhat.com> writes:

> Introduce the handshake process, which happens before the normal SETUP
> process on vmstate handlers, but it's still part of SETUP.
>

I get it. But it's written in a confusing manner.

> This patch introduces the message format to be used, and the initial
> version negotiation on top of it.  It means, if we want, we can completely
> re-define the handshake protocol again.
>
> Message Format
> ==============
>
> We will need to stick with the message format forever, which is hopefully
> generic enough; the basic message format used in the handshake process
> looks like this:
>
>   +------------+--------------+------------------------------+
>   | MAGIC (4B) | MSG_LEN (4B) |       Message Body (JSON)    |
>   +------------+--------------+------------------------------+
>
> MAGIC is used to validate the stream (think about playing similar role as
> what a VMSD footer does when the migration stream goes wrong), so we know
> what this stream is about.
>
> MSG_LEN is used to make JSON receive side easier, by knowing the upcoming
> size and read in one shot, feed that to parser.  We have 4GB space for each
> JSON message.  Let me bet: it's enough.
>
> Here, the JSON messages are defined as:
>
>   {"type": TYPE, "contents": { CONTENTS } }
>
> Where here the TYPE is a name of the message, and CONTENTS can literally be
> anything (in form of a dict).
>
> Since all things in handshake should be JSON based, pure binary stream (if
> ever needed, or will we?) needs base64 conversions.
>
> It should look very close to QMP where we don't have "execute" because
> we're sending round-trip messages instead of execution of commands.
> Meanwhile, it doesn't yet affect the real migration stream, which may be
> performance sensitive and still in binary form after handshake done,
> exactly like before.
>
> CONTENTS can be *any* qdict, or when CONTENTS is null we can also omit the
> "contents" field.
>
> Initial Handshake
> =================
>
> Along with the JSON based message format, this patch also implemented the
> init handshake that allows both sides of QEMU to agree on the handshake
> version to be used in case a boost needed.
>
> Example:
>
> - Src -> Dst: {"type": "handshake-init", "contents": { "version": 1 } }
>
>   Source QEMU tells destination on the latest version it supports.
>
> - Dst -> Src: {"type": "handshake-init", "contents": { "version": 1 } }
>
>   After dest QEMU receives the source handshake version, it'll find the
>   older one between that and its own version, tells source on the version
>   it wants to use.  Here there're three cases:
>
>   - When both src & dst have the same version, they match.
>
>   - When src is older, dest should notice and send back source's version,
>     knowing that this is a stream from an older QEMU.
>
>   - When dst is older, dest should send back its (smaller) version, so that
>     src knows it's an older version.
>
> - Src -> Dst: {"type": "handshake-init", "contents": { "version": 1 } }
>
>   Finally src sends a second handshake-init settling the version.  From now
>   on, both sides should be using the version specified here for the
>   handshake process.
>

Should we standardize on different message types for send-reply-ack?
Maybe change a suffix, or always expect the same msg type as a direct
reply.  Otherwise there might be some tripping hazards in the ordering
of messages, duplicate messages, etc. Also to make it easier for the
human debugging the handshake stream.

Should the message also contain an extra field for the "side"? Again,
for debugging purposes mostly.

> - Dst -> Src: {"type": "ok" }
>
>   Dest acknowledges it.
>
> Note that the feature still can't be enabled after this patch.  The
> destination identifies the main channel by peeking at the stream, and it
> will see the handshake magic rather than the migration one.  That is sorted
> out by the channel-sync sub-feature later.  The patches are still split for
> review purpose only.
>
> Signed-off-by: Peter Xu <peterx@redhat.com>
> ---
>  migration/handshake.h  |   6 +
>  migration/handshake.c  | 377 +++++++++++++++++++++++++++++++++++++++++
>  migration/migration.c  |  13 ++
>  migration/trace-events |   4 +
>  4 files changed, 400 insertions(+)
>
> diff --git a/migration/handshake.h b/migration/handshake.h
> index 5cfbae71a4..d6181e3191 100644
> --- a/migration/handshake.h
> +++ b/migration/handshake.h
> @@ -8,6 +8,12 @@
>  #ifndef MIGRATION_HANDSHAKE_H
>  #define MIGRATION_HANDSHAKE_H
>  
> +/* Source QEMU entrance of handshake code, who drives the handshake */
> +bool migration_handshake_outgoing(MigrationState *s, Error **errp);
> +
> +/* Dest QEMU entrance of handshake code, who waits for the handshake */
> +bool migration_handshake_incoming(MigrationIncomingState *s, Error **errp);
> +
>  /* Enable handshake for socket migrations (if machine supports) */
>  void migration_handshake_enable(void);
>  
> diff --git a/migration/handshake.c b/migration/handshake.c
> index eceafe3da4..fefffca798 100644
> --- a/migration/handshake.c
> +++ b/migration/handshake.c
> @@ -9,7 +9,354 @@
>  #include "qemu/osdep.h"
>  
>  #include "handshake.h"
> +#include "io/channel.h"
>  #include "migration.h"
> +#include "options.h"
> +#include "qapi/error.h"
> +#include "qemu-file.h"
> +#include "qemu/error-report.h"
> +#include "qobject/json-parser.h"
> +#include "qobject/qjson.h"
> +#include "qobject/qdict.h"
> +#include "qobject/qobject.h"
> +#include "trace.h"
> +
> +/* Magic for all messages to "eXchange MIGration" information, aka, handshake */
> +#define  MIG_HANDSHAKE_MAGIC             "XMIG"
> +#define  MIG_HANDSHAKE_VERSION_CURRENT   (1)
> +
> +/* Provide a high limit of size of JSON messages, 1MB should be far enough */
> +#define  MIG_HANDSHAKE_MESSAGE_LEN_MAX   (1UL << 20)

And then bump the protocol version if this needs to change? Would it be
simpler to just use the largest size that can be represented?

> +
> +/* Used as header in every handshake message, @len makes sure */
> +typedef struct {
> +    uint32_t magic;
> +    uint32_t len;
> +} QEMU_PACKED MigHandshakeMsgHeader;
> +
> +/*
> + * Send one handshake message ({"type": TYPE, "contents": CONTENTS }).
> + * When @contents==NULL, will skip the field.
> + */
> +static bool handshake_msg_send(QIOChannel *ioc, const char *type,
> +                               QDict *contents, Error **errp)
> +{
> +    g_autoptr(QDict) top = qdict_new();
> +    g_autoptr(GString) gstr = NULL;
> +    MigHandshakeMsgHeader header;
> +
> +    assert(type);
> +    qdict_put_str(top, "type", type);
> +    if (contents) {
> +        qdict_put_obj(top, "contents", qobject_ref(QOBJECT(contents)));
> +    }
> +    /* Always use pretty form in handshake to make reading a trace easy */
> +    gstr = qobject_to_json_pretty(QOBJECT(top), true);
> +    trace_mig_handshake_msg_send(gstr->str);
> +
> +    if (gstr->len > MIG_HANDSHAKE_MESSAGE_LEN_MAX) {
> +        error_setg(errp, "Handshake message too big (%zu > %lu)",
> +                   gstr->len, MIG_HANDSHAKE_MESSAGE_LEN_MAX);
> +        return false;
> +    }
> +
> +    /* Write header first, then the JSON message */
> +    memcpy(&header.magic, MIG_HANDSHAKE_MAGIC, sizeof(header.magic));
> +    header.len = cpu_to_be32(gstr->len);

What's the point in using BE just for the len?

> +
> +    if (qio_channel_write_all(ioc, &header, sizeof(header), errp)) {
> +        /* Failed, with error set */
> +        assert(*errp);

Either drop or use ERRP_GUARD.

> +        return false;
> +    }
> +
> +    return !qio_channel_write_all(ioc, gstr->str, gstr->len, errp);
> +}
> +
> +typedef struct {
> +    /* Set @msg to imply success */
> +    QDict *msg;
> +    /* Set @error to imply error */
> +    Error *error;
> +} MigHandshakeRecvState;
> +
> +static void handshake_msg_recv_on_json(void *opaque, QObject *json, Error *err)
> +{
> +    MigHandshakeRecvState *s = opaque;

No 's' please, that's already heavily used to refer to the
MigrationState.

> +
> +    if (err) {
> +        error_propagate(&s->error, err);
> +        return;
> +    }
> +
> +    if (s->msg) {
> +        /* Should not happen unless malicious */
> +        error_report("%s: Detected more than one JSON blob in one read! "
> +                     "Dropping the old one.", __func__);
> +        qobject_unref(s->msg);

If it could be malicious, then don't play games, just fail the
migration.

> +    }
> +
> +    s->msg = qobject_to(QDict, json);
> +    if (s->msg) {
> +        /* Take an extra reference for the response object */
> +        qobject_ref(s->msg);
> +    } else {
> +        error_setg(&s->error, "Corrupted JSON object in migration handshake");
> +    }
> +
> +    qobject_unref(json);
> +}
> +
> +/*
> + * Receive one handshake message.
> + *
> + * When succeeded, put the results into @type and @contents, in which case
> + * the owner must free both of them after use (g_free() for type,
> + * qobject_unref() for contents), and returns true.
> + *
> + * When failed, returns false with both @type and @contents untouched.
> + */
> +static bool handshake_msg_recv(QIOChannel *ioc, const char **typep,
> +                               QDict **contentsp, Error **errp)
> +{

> +    MigHandshakeRecvState state = { 0 };
> +    MigHandshakeMsgHeader header;
> +    g_autofree char *buf = NULL;
> +    JSONMessageParser parser;
> +    QObject *contents;
> +    const char *type;
> +    QDict *dict;
> +    ssize_t n;

int

> +
> +    ERRP_GUARD();
> +
> +    n = qio_channel_read_all(ioc, &header, sizeof(header), errp);
> +    if (n) {
> +        error_prepend(errp, "Channel read error: ");
> +        return false;
> +    }
> +
> +    if (memcmp(&header.magic, MIG_HANDSHAKE_MAGIC, sizeof(header.magic))) {
> +        error_setg(errp, "Unknown handshake magic: 0x%"PRIx32, header.magic);
> +        return false;
> +    }
> +
> +    header.len = be32_to_cpu(header.len);
> +    if (header.len > MIG_HANDSHAKE_MESSAGE_LEN_MAX) {
> +        error_setg(errp, "Handshake message too big (%"PRId32" > %lu)",
> +                   header.len, MIG_HANDSHAKE_MESSAGE_LEN_MAX);
> +        return false;
> +    }
> +
> +    json_message_parser_init(&parser, handshake_msg_recv_on_json, &state, NULL);
> +    /*
> +     * Read the JSON blob, leave at least 1 byte for ending '\0', only to
> +     * make trace easier.
> +     */
> +    buf = g_malloc0(header.len + 1);
> +
> +    if (qio_channel_read_all(ioc, buf, header.len, errp)) {
> +        error_prepend(errp, "Channel read error: ");
> +    } else {
> +        /* Read success */
> +        trace_mig_handshake_msg_recv(buf);
> +        json_message_parser_feed(&parser, buf, header.len);
> +        if (state.error) {
> +            error_propagate(errp, state.error);
> +        } else if (!state.msg) {
> +            /* No error, but no complete JSON either? */
> +            error_setg(errp, "Incomplete JSON message");
> +        }
> +    }
> +
> +    json_message_parser_destroy(&parser);
> +
> +    if (*errp) {
> +        return false;
> +    }
> +
> +    /* We must have got a complete JSON object */
> +    assert(state.msg);
> +    type = qdict_get_try_str(state.msg, "type");
> +    if (!type) {
> +        error_setg(errp, "Missing 'type' field in handshake message");
> +        qobject_unref(QOBJECT(state.msg));
> +        return false;
> +    }
> +
> +    contents = qdict_get(state.msg, "contents");
> +    if (contents) {
> +        dict = qobject_to(QDict, contents);
> +        if (!dict) {
> +            error_setg(errp, "Field 'contents' must be a QDict");
> +            qobject_unref(QOBJECT(state.msg));
> +            return false;
> +        }
> +    } else {
> +        dict = NULL;
> +    }
> +
> +    if (typep) {
> +        *typep = g_strdup(type);
> +    }
> +    if (contentsp) {
> +        *contentsp = qobject_ref(dict);
> +    }
> +    qobject_unref(QOBJECT(state.msg));
> +
> +    return true;
> +}
> +
> +static bool handshake_ok_send(QIOChannel *ioc, Error **errp)
> +{
> +    return handshake_msg_send(ioc, "ok", NULL, errp);
> +}
> +
> +static bool handshake_ok_recv(QIOChannel *ioc, Error **errp)
> +{
> +    g_autofree const char *type = NULL;
> +
> +    if (!handshake_msg_recv(ioc, &type, NULL, errp)) {
> +        return false;
> +    }
> +
> +    if (strcmp(type, "ok")) {
> +        error_setg(errp, "Expected 'ok' response, get '%s'", type);

s/get/got/

> +        return false;
> +    }
> +
> +    return true;
> +}
> +
> +static bool handshake_version_send(QIOChannel *ioc, int version, Error **errp)
> +{

int64_t version

> +    g_autoptr(QDict) dict = qdict_new();
> +    qdict_put_int(dict, "version", version);
> +
> +    if (!handshake_msg_send(ioc, "handshake-init", dict, errp)) {
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
> +static bool handshake_version_recv(QIOChannel *ioc, int64_t *versionp,
> +                              Error **errp)
> +{
> +    g_autofree const char *type = NULL;
> +    g_autoptr(QDict) dict = NULL;
> +    int64_t version;
> +
> +    if (!handshake_msg_recv(ioc, &type, &dict, errp)) {
> +        return false;
> +    }
> +
> +    if (strcmp(type, "handshake-init")) {
> +        error_setg(errp, "Expecting 'handshake-init' message, got '%s' instead",
> +                   type);
> +        return false;
> +    }
> +
> +    if (!dict) {
> +        error_setg(errp, "Expecting 'version' in 'handshake-init' message");
> +        return false;
> +    }
> +
> +    version = qdict_get_try_int(dict, "version", -1);
> +    if (version < 0) {
> +        error_setg(errp, "Illegal handshake version: %"PRId64, version);
> +        return false;
> +    }
> +
> +    *versionp = version;
> +    return true;
> +}
> +
> +/*
> + * Deciding protocol version of handshake.
> + *
> + * # Source sends its handshake version
> + * Send: { "type": "handshake-init", "contents": { "version": v_src } }
> + *
> + * # Dest sends back its handshake version
> + * Recv: { "type": "handshake-init", "contents": { "version": v_dst } }
> + *
> + * # Source sends the final version to use
> + * Send: { "type": "handshake-init", "contents": { "version": v_final } }
> + *
> + * # Dest acknowledge
> + * Recv: { "type": "ok" }
> + */
> +static bool migration_handshake_init(QIOChannel *ioc, Error **errp)
> +{
> +    int64_t version;
> +
> +    /* Tell the other side our version */
> +    if (!handshake_version_send(ioc, MIG_HANDSHAKE_VERSION_CURRENT, errp)) {
> +        return false;
> +    }
> +
> +    /* Get the version from other side */
> +    if (!handshake_version_recv(ioc, &version, errp)) {
> +        return false;
> +    }
> +

Up to this point, ok.

> +    /* Since we're source, it won't work if the other version is bigger */
> +    if (version != MIG_HANDSHAKE_VERSION_CURRENT) {
> +        error_setg(errp, "Unsupported version: %"PRId64, version);
> +        return false;
> +    }


I'm sure you explained this to me already, but this doesn't make
sense. Since we're source, we've initiated the handshake, that's
it. There's no assumption on versions.

> +
> +    /*
> +     * Send again the version we'll use.  We only have one version for now,
> +     * so it's simple.
> +     */
> +    if (!handshake_version_send(ioc, version, errp)) {
> +        return false;
> +    }

I think it would be cleaner to define a "nok" message and abort the
migration in the previous step if the other side sent an incompatible
version.

> +
> +    if (!handshake_ok_recv(ioc, errp)) {
> +        return false;
> +    }

Send "ok" or "nok" here.

> +
> +    return true;
> +}
> +
> +static bool migration_handshake_init_incoming(QIOChannel *ioc, Error **errp)
> +{
> +    g_autofree const char *type = NULL;
> +    g_autoptr(QDict) dict = NULL;
> +    int64_t version, final;
> +
> +    /* Get to know the latest version source supports */

"latest" is a bit misleading

> +    if (!handshake_version_recv(ioc, &version, errp)) {
> +        return false;
> +    }
> +
> +    /* We're dest, take smaller version and send back */
> +    version = MIN(version, MIG_HANDSHAKE_VERSION_CURRENT);
> +
> +    if (!handshake_version_send(ioc, version, errp)) {
> +        return false;
> +    }

Ok. If we're older, our version is the max we understand, if we're newer
their version is the max they understand.

> +
> +    if (!handshake_version_recv(ioc, &final, errp)) {
> +        return false;
> +    }

The previous step was our proposal, if they accept it, we read "ok", if
not we read "nok" and abort. None of the below is necessary, I think.

> +
> +    /* Making sure source agreed on our proposal */
> +    if (version != final) {
> +        error_setg(errp, "Migration handshake version negociation issue "
> +                   "(min: %"PRId64", final: %"PRId64")", version, final);
> +        return false;
> +    }
> +
> +    if (!handshake_ok_send(ioc, errp)) {
> +        return false;
> +    }
> +
> +    return true;
> +}
>  
>  void migration_handshake_enable(void)
>  {
> @@ -20,3 +367,33 @@ void migration_handshake_enable(void)
>          s->handshake_enabled = true;
>      }
>  }
> +
> +bool migration_handshake_outgoing(MigrationState *s, Error **errp)
> +{
> +    QIOChannel *ioc;
> +
> +    ioc = qemu_file_get_ioc(s->to_dst_file);
> +    /* We must exclusively own the iochannel now */
> +    assert(s->rp_state.from_dst_file == NULL);
> +
> +    if (!migration_handshake_init(ioc, errp)) {
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
> +bool migration_handshake_incoming(MigrationIncomingState *mis, Error **errp)
> +{
> +    QIOChannel *ioc;
> +
> +    ioc = qemu_file_get_ioc(mis->from_src_file);
> +    /* We must exclusively own the iochannel now */
> +    assert(mis->to_src_file == NULL);
> +
> +    if (!migration_handshake_init_incoming(ioc, errp)) {
> +        return false;
> +    }
> +
> +    return true;
> +}
> diff --git a/migration/migration.c b/migration/migration.c
> index 355fe027b0..5796d8813c 100644
> --- a/migration/migration.c
> +++ b/migration/migration.c
> @@ -64,6 +64,7 @@
>  #include "qemu/sockets.h"
>  #include "system/kvm.h"
>  #include "math.h"
> +#include "handshake.h"
>  
>  #define NOTIFIER_ELEM_INIT(array, elem)    \
>      [elem] = NOTIFIER_WITH_RETURN_LIST_INITIALIZER((array)[elem])
> @@ -769,6 +770,12 @@ process_incoming_migration_co(void *opaque)
>  
>      assert(mis->from_src_file);
>  
> +    if (migrate_handshake()) {
> +        if (!migration_handshake_incoming(mis, &local_err)) {
> +            goto fail;
> +        }
> +    }
> +
>      if (migrate_colo()) {
>          if (ram_block_discard_disable(true)) {
>              error_setg(&local_err, "COLO: cannot disable RAM discard");
> @@ -3779,6 +3786,12 @@ static void *migration_thread(void *opaque)
>  
>      update_iteration_initial_status(s);
>  
> +    if (migrate_handshake()) {
> +        if (!migration_handshake_outgoing(s, &local_err)) {
> +            goto fail;
> +        }
> +    }
> +
>      if (!multifd_send_setup(&local_err)) {
>          goto fail;
>      }
> diff --git a/migration/trace-events b/migration/trace-events
> index bf85f880da..d7b933a1bd 100644
> --- a/migration/trace-events
> +++ b/migration/trace-events
> @@ -403,3 +403,7 @@ cpu_throttle_dirty_sync(void) ""
>  
>  # block-active.c
>  migration_block_activation(const char *name) "%s"
> +
> +# handshake.c
> +mig_handshake_msg_send(const char *msg) "%s"
> +mig_handshake_msg_recv(const char *msg) "%s"

