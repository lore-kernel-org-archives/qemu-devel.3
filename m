Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E85606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=H19l0mAh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zUP7FkkD;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kxtoznW8;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YNm/ul9H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKKc-0005Cb-Lc; Thu, 17 Dec 2026 17:52:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeIoX-00032F-Aq
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:15:08 -0500
Received: from smtp-out2.suse.de ([195.135.223.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeIoP-0002mu-79
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:14:58 -0500
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id E847E20935;
 Thu, 17 Dec 2026 21:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797542085; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=E8S14z82pOsEyx2WhUMnVIiNE/KwAOdDDILqGvBx4gU=;
 b=H19l0mAhTSzs2lMkLRYSCN0lGErDKhJSYom4ZkvQHN+qa+4yzwqXs91MpZkUaQmLbYI7He
 gza+/LV516A9wzyOsDYAaj0EfD6Oh3KSsuO/hsanZD2+ReZ4l4iXMzDPLcVMNr8BVuI3Wk
 SE4rHiDY9w6Q88zFsIXGeSBZgWpnBIc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797542085;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=E8S14z82pOsEyx2WhUMnVIiNE/KwAOdDDILqGvBx4gU=;
 b=zUP7FkkDKE7qbw6J2n2l0AT5sYDk7tHLpiva26qUjLyhlNShOrgmf1/ewLGCZPpa7vhImH
 q4faGiBGuLWZ9VBg==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=kxtoznW8;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="YNm/ul9H"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797542084; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=E8S14z82pOsEyx2WhUMnVIiNE/KwAOdDDILqGvBx4gU=;
 b=kxtoznW8GG92URXFAf9eJ7VwMSNKuXfoUsIn/uFM80MCfOnnXqnKfi1A9Vb+lGPpEt4tje
 57O6TkOdXlv2R01oX5DtrUQpCJVHUCsVHMZMg6LXc4Si1Zfc8q4RWlJrWct+gsNaIMP/eq
 32Bxe6p+JezvAcxg+QVPYqthDhYCRnI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797542084;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=E8S14z82pOsEyx2WhUMnVIiNE/KwAOdDDILqGvBx4gU=;
 b=YNm/ul9H3uHe9DRujjep7DO1VRW+ZrXIVnf0RcbML5RtoghzaFKcUv4bOZ7P9TTvoqJ8U7
 JFKwZkJx8o2pIPDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6E26C1348F;
 Thu, 17 Dec 2026 21:14:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 8hAtAsRQJGslKQAAD6G6ig
 (envelope-from <farosas@suse.de>); Thu, 17 Dec 2026 21:14:44 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Peter Xu <peterx@redhat.com>, qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, =?utf-8?Q?Daniel_P_=2E?=
 =?utf-8?Q?_Berrang=C3=A9?=
 <berrange@redhat.com>, Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 18/21] migration/handshake: Introduce v1 protocol
In-Reply-To: <20261207191644.1521268-19-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
 <20261207191644.1521268-19-peterx@redhat.com>
Date: Thu, 17 Dec 2026 18:14:41 -0300
Message-ID: <87h5gbvcce.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Queue-Id: E847E20935
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-14.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; ARC_NA(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; TO_DN_SOME(0.00)[];
 MIME_TRACE(0.00)[0:+]; RCPT_COUNT_SEVEN(0.00)[9];
 RCVD_TLS_ALL(0.00)[];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 RCVD_COUNT_TWO(0.00)[2]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; MID_RHS_MATCH_FROM(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -14.51
Received-SPF: pass client-ip=195.135.223.131; envelope-from=farosas@suse.de;
 helo=smtp-out2.suse.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

> Implement handshake v1 on top of the message format: both sides exchange
> the list of sub-features they support, settle on the subset, then run each
> of them in turn.  Either side can remove some feature, or decide to fail
> the migration if some feature is required instead.
>

What is a feature? What is a sub-feature?

>  # Source sends its own list of features
>  Send: { "type": "features-list",
>          "contents": { "features": [ "feat1", "feat2", "feat3", ... ] } }
>

How do you imagine this will interact with the compat knobs in the
machine-type? The feature list could be already filtered in the source
if a compat property exists for it. On the other hand, does the
negotiation make the compat properties obsolete?

>  # Dest responds with its preferred list of features
>  Recv: { "type": "features-list",
>          "contents": { "features": [ "feat1", "feat2", "feat4", ... ] } }
>    (note: normally dest may not send feat4 at all if it notices src
>     missing it.. but trying to give an example to demostrate the subset
>     calculation..)
>

Here I have a question of where do we want to concentrate the logic. Do
you see it as "wherever it fits best" or should we have a rule that only
src (or dst) does the feature filtering? I wonder if we may get into a
confusing situation about where the features list can be mutated.

>  # Source sends final list of features to use
>  Send: { "type": "features-list",
>          "contents": { "features": [ "feat1", "feat2" ] } }
>

Again here I question the three messages approach. It's handshake-y
indeed, but wouldn't it be better to settle for each side communicating
its needs only once?

>  # Dest ack
>  Recv: { "type": "ok" }
>
>  (for each feature... do below)
>
>  # Source starts handshake feature "feat1"
>  Send: { "type": "feature-start", "contents": { "name": "feat1" } }
>
>  # Dest ack
>  Recv: { "type": "ok" }
>
>  # (feature protocol happens... offered in feature handlers)
>

I think overall this series is conflating feature negotiation with
synchronous execution. I would expect to see more distinct phases:

1) feature exchange: the peers match their feature-set;

2) configuration: the peers compare defaults and set compatible values
   for any options;

3) synchronous execution: for any feature that can only happen in sync,
   both sides move in lock-step;

4) asynchrounous execution: for the features that don't need to be
   sync. After phase 2 everything is compatibly configured so each side
   just does their thing.

One benefit of doing 1->2->3->4 instead of [[1+2->3]->[1+2->3]...]->4 is
that after 2, we'd have a frozen json with all the necessary
configuration. We could take benefit of that for e.g., testing. It would
also perhaps help in sharing code with the non-socket channels, we could
change them to take this json configuration already built.

>  # Source ends the handshake process of "feat1"
>  Send: { "type": "feature-end", "contents": { "name": "feat1" } }
>
>  # Dest ack
>  Recv: { "type": "ok" }
>
>  (after running all features...)
>
>  # Source says, handshake all complete
>  Send: { "type": "handshake-complete" }
>
>  # Dest ack
>  Recv: { "type": "ok" }
>
> No sub-feature exists yet, so the list is always empty here.  The next
> patch will implement the 1st (and required) feature, "channel-sync".  It's
> required due to the fact that the handshake feature will change the channel
> mgmt API, so it will not be compatible with the old.  Also, since the old
> logic relies on both main+multifd channels ready to kickoff migration, it
> means it won't work for handshake with only this patch applied: the channel
> setup needs adjustment first.
>
> One thing to mention is, we introduce concept of postcopy_recovery_enabled
> for each feature.  When a feature selects it, it means the feature will
> also be used during a postcopy resume.  Normal features should not need to
> be done again during a resume but there're special cases (channel-sync).
>
> To do a subset calculation of feature list, two new qlist helpers are
> introduced.  Since they're not common enough (only operate on strings of a
> qlist, ignoring the rest), maintain them in this file only rather than
> qlist.c.
>
> Signed-off-by: Peter Xu <peterx@redhat.com>
> ---
>  migration/handshake.h |   7 +
>  migration/handshake.c | 477 ++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 484 insertions(+)
>
> diff --git a/migration/handshake.h b/migration/handshake.h
> index d6181e3191..d27b4ca1b6 100644
> --- a/migration/handshake.h
> +++ b/migration/handshake.h
> @@ -8,6 +8,13 @@
>  #ifndef MIGRATION_HANDSHAKE_H
>  #define MIGRATION_HANDSHAKE_H
>  
> +#include "channel.h"
> +
> +typedef bool (*outgoing_handler)(MigrationState *s, QIOChannel *ioc,
> +                                 Error **errp);
> +typedef bool (*incoming_handler)(MigrationIncomingState *mis, QIOChannel *ioc,
> +                                 Error **errp);
> +
>  /* Source QEMU entrance of handshake code, who drives the handshake */
>  bool migration_handshake_outgoing(MigrationState *s, Error **errp);
>  
> diff --git a/migration/handshake.c b/migration/handshake.c
> index fefffca798..adc5473e83 100644
> --- a/migration/handshake.c
> +++ b/migration/handshake.c
> @@ -18,7 +18,9 @@
>  #include "qobject/json-parser.h"
>  #include "qobject/qjson.h"
>  #include "qobject/qdict.h"
> +#include "qobject/qlist.h"
>  #include "qobject/qobject.h"
> +#include "qobject/qstring.h"
>  #include "trace.h"
>  
>  /* Magic for all messages to "eXchange MIGration" information, aka, handshake */
> @@ -34,6 +36,26 @@ typedef struct {
>      uint32_t len;
>  } QEMU_PACKED MigHandshakeMsgHeader;
>  
> +typedef struct {
> +    const char *name;
> +    outgoing_handler outgoing_handler;
> +    incoming_handler incoming_handler;
> +    /*
> +     * If this feature needs to happen during a postcopy recovery?
> +     * In most cases, this should be no..
> +     */
> +    bool postcopy_recovery_enabled;

I'm not sure if this is enough. The feature code will probably need some
migration_in_postcopy() checks anyway. I'd maybe just have them all exit
early if postcopy. That's what we do for everything already.

> +    /* Internally used only, feature provider can ignore this */

Maybe use instead:

/* private */

> +    bool incoming_enabled;
> +} MigHandshakeFeature;
> +
> +static MigHandshakeFeature handshake_features[] = {
> +    { 0 },
> +};
> +
> +#define  HANDSHAKE_FEATURES_FOREACH(feature)  \
> +    for (feature = handshake_features; feature->name; feature++)
> +
>  /*
>   * Send one handshake message ({"type": TYPE, "contents": CONTENTS }).
>   * When @contents==NULL, will skip the field.
> @@ -207,6 +229,66 @@ static bool handshake_msg_recv(QIOChannel *ioc, const char **typep,
>      return true;
>  }
>  
> +/**
> + * qlist_str_contains(): Whether @qlist contains the string @str
> + *
> + * Entries that are not QString are ignored.  A NULL @qlist or @str
> + * contains nothing.  It doesn't care how many times a string entry will
> + * appear (once or multiple times).
> + */
> +static bool qlist_str_contains(const QList *qlist, const char *str)
> +{
> +    QListEntry *entry;
> +
> +    if (!qlist || !str) {
> +        return false;
> +    }
> +
> +    QLIST_FOREACH_ENTRY(qlist, entry) {
> +        QString *qstr = qobject_to(QString, qlist_entry_obj(entry));
> +
> +        if (qstr && strcmp(qstring_get_str(qstr), str) == 0) {
> +            return true;
> +        }
> +    }
> +
> +    return false;
> +}
> +
> +/**
> + * qlist_str_subset(): Intersection of the strings in @qlist1 and @qlist2
> + *
> + * Returns a new QList containing the strings found in both lists, with no
> + * duplications.  Entries that are not QString are ignored.
> + */
> +static QList *qlist_str_subset(const QList *qlist1, const QList *qlist2)
> +{
> +    QList *result = qlist_new();
> +    QListEntry *entry;
> +
> +    if (!qlist1 || !qlist2) {
> +        return result;
> +    }
> +
> +    QLIST_FOREACH_ENTRY(qlist1, entry) {
> +        QString *qstr = qobject_to(QString, qlist_entry_obj(entry));
> +        const char *val;
> +
> +        if (!qstr) {
> +            continue;
> +        }
> +        val = qstring_get_str(qstr);
> +
> +        /* Check qlist2 and guard against duplicates in result */
> +        if (qlist_str_contains(qlist2, val) &&
> +            !qlist_str_contains(result, val)) {
> +            qlist_append_str(result, val);
> +        }
> +    }
> +
> +    return result;
> +}
> +
>  static bool handshake_ok_send(QIOChannel *ioc, Error **errp)
>  {
>      return handshake_msg_send(ioc, "ok", NULL, errp);
> @@ -358,6 +440,218 @@ static bool migration_handshake_init_incoming(QIOChannel *ioc, Error **errp)
>      return true;
>  }
>  
> +static bool handshake_features_list_send(QIOChannel *ioc, QList *list,
> +                                         Error **errp)
> +{
> +    g_autoptr(QDict) dict = qdict_new();
> +
> +    qdict_put_obj(dict, "features", qobject_ref(QOBJECT(list)));
> +
> +    if (!handshake_msg_send(ioc, "features-list", dict, errp)) {
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
> +static bool handshake_features_list_recv(QIOChannel *ioc, QList **listp,
> +                                         Error **errp)
> +{
> +    g_autofree const char *type = NULL;
> +    g_autoptr(QDict) dict = NULL;
> +    QList *list;
> +
> +    if (!handshake_msg_recv(ioc, &type, &dict, errp)) {
> +        return false;
> +    }
> +
> +    if (strcmp(type, "features-list")) {
> +        error_setg(errp, "Expected message 'features-list' (rather than '%s')",
> +                   type);
> +        return false;
> +    }
> +
> +    if (!dict) {
> +        error_setg(errp, "Expected 'features' for 'features-list' message");
> +        return false;
> +    }
> +
> +    list = qobject_to(QList, qdict_get(dict, "features"));
> +    if (!list) {
> +        error_setg(errp, "Missing 'features' in 'features-list' message");
> +        return false;
> +    }
> +
> +    if (listp) {
> +        *listp = qobject_ref(list);
> +    }
> +
> +    return true;
> +}
> +
> +static MigHandshakeFeature *handshake_feature_get(const char *name)
> +{
> +    MigHandshakeFeature *feature;
> +
> +    HANDSHAKE_FEATURES_FOREACH(feature) {
> +        if (!strcmp(feature->name, name)) {
> +            return feature;
> +        }
> +    }
> +
> +    return NULL;
> +}
> +
> +static bool
> +handshake_feature_msg_send(QIOChannel *ioc, const char *type,
> +                           const char *feat, Error **errp)
> +{
> +    g_autoptr(QDict) dict = qdict_new();
> +
> +    qdict_put_obj(dict, "name", QOBJECT(qstring_from_str(feat)));
> +
> +    if (!handshake_msg_send(ioc, type, dict, errp)) {
> +        return false;
> +    }
> +
> +    if (!handshake_ok_recv(ioc, errp)) {
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
> +/* Caller needs to g_free() the string when returned */
> +static const char *
> +handshake_feature_msg_recv(QIOChannel *ioc, const char *expected, Error **errp)
> +{
> +    g_autoptr(QDict) dict = NULL;
> +    g_autofree const char *type = NULL;
> +    const char *name;
> +
> +    if (!handshake_msg_recv(ioc, &type, &dict, errp)) {
> +        return NULL;
> +    }
> +
> +    if (strcmp(type, expected)) {
> +        error_setg(errp, "Expected message '%s', got '%s' instead",
> +                   expected, type);
> +        return NULL;
> +    }
> +
> +    if (!dict) {
> +        error_setg(errp, "Expected 'name' for '%s' message", expected);
> +        return NULL;
> +    }
> +
> +    name = qdict_get_try_str(dict, "name");
> +    if (!name) {
> +        error_setg(errp, "No feature name found");
> +        return NULL;
> +    }
> +
> +    if (!handshake_feature_get(name)) {
> +        error_setg(errp, "Feature '%s' unsupported", name);
> +        return NULL;
> +    }

This should never happen, right? Maybe add a comment.

> +
> +    if (!handshake_ok_send(ioc, errp)) {
> +        return NULL;
> +    }
> +
> +    return g_strdup(name);
> +}
> +
> +static bool
> +handshake_feature_outgoing(MigrationState *s, QIOChannel *ioc,
> +                           const char *name, Error **errp)
> +{
> +    MigHandshakeFeature *feature = handshake_feature_get(name);
> +
> +    /*
> +     * Since we're initiating the handshake, when reaching here, we must
> +     * have verified the feature exists
> +     */
> +    assert(feature);
> +
> +    if (!handshake_feature_msg_send(ioc, "feature-start", name, errp)) {
> +        return false;
> +    }
> +
> +    if (!feature->outgoing_handler(s, ioc, errp)) {
> +        return false;
> +    }
> +
> +    if (!handshake_feature_msg_send(ioc, "feature-end", name, errp)) {
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
> +static bool
> +handshake_feature_incoming(MigrationIncomingState *mis, QIOChannel *ioc,
> +                           Error **errp)
> +{
> +    g_autofree const char *name = NULL;
> +    g_autofree const char *name2 = NULL;
> +    MigHandshakeFeature *feature;
> +
> +    name = handshake_feature_msg_recv(ioc, "feature-start", errp);
> +    if (!name) {
> +        return false;
> +    }
> +
> +    feature = handshake_feature_get(name);
> +    if (!feature) {
> +        /*
> +         * This shouldn't happen, but still be careful on incoming side
> +         * because logically anything can happen
> +         */
> +        error_setg(errp, "Feature '%s' unsupported", name);
> +        return false;
> +    }
> +
> +    if (!feature->incoming_handler(mis, ioc, errp)) {
> +        return false;
> +    }
> +
> +    name2 = handshake_feature_msg_recv(ioc, "feature-end", errp);
> +    if (!name2) {
> +        return false;
> +    }
> +
> +    if (strcmp(name, name2)) {
> +        error_setg(errp, "Getting unpaired 'feature-end' (%s != %s)",
> +                   name, name2);
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
> +/* Owner needs to free the QList* returned */
> +static QList *handshake_features_list_get(void)
> +{
> +    MigHandshakeFeature *feature;
> +    QList *qlist = qlist_new();
> +
> +    HANDSHAKE_FEATURES_FOREACH(feature) {
> +        if (migration_in_postcopy()) {
> +            /*
> +             * Handshake only happens during postcopy recovery, only
> +             * select the ones that are enabled for it.
> +             */
> +            if (!feature->postcopy_recovery_enabled) {
> +                continue;
> +            }
> +        }
> +        qlist_append_str(qlist, feature->name);
> +    }
> +
> +    return qlist;
> +}
> +
>  void migration_handshake_enable(void)
>  {
>      MigrationState *s = migrate_get_current();
> @@ -368,6 +662,181 @@ void migration_handshake_enable(void)
>      }
>  }
>  
> +/*
> + * Implementation of handshake v1: exchange list of sub-features, and run
> + * each of them.  After both sides know features supported on each other,
> + * they can find the subset of features and enable them.  Either side can
> + * remove some feature, or decide to fail the migration if some feature is
> + * required instead.
> + *
> + * # Source sends its own list of features
> + * Send: { "type": "features-list",
> + *         "contents": { "features": [ "feat1", "feat2", "feat3", ... ] } }
> + *
> + * # Dest responds with its preferred list of features
> + * Recv: { "type": "features-list",
> + *         "contents": { "features": [ "feat1", "feat2", "feat4", ... ] } }
> + *
> + * # Source sends final list of features to use
> + * Send: { "type": "features-list",
> + *         "contents": { "features": [ "feat1", "feat2" ] } }
> + *
> + * # Dest ack
> + * Recv: { "type": "ok" }
> + *
> + * (for each feature... do below)
> + *
> + * # Source starts handshake feature "feat1"
> + * Send: { "type": "feature-start", "contents": { "name": "feat1" } }
> + *
> + * # Dest ack
> + * Recv: { "type": "ok" }
> + *
> + * # (feature protocol happens...)
> + *
> + * # Source ends the handshake process of "feat1"
> + * Send: { "type": "feature-end", "contents": { "name": "feat1" } }
> + *
> + * # Dest ack
> + * Recv: { "type": "ok" }
> + *
> + * (after running all features...)
> + *
> + * # Source says, handshake all complete
> + * Send: { "type": "handshake-complete" }
> + *
> + * # Dest ack
> + * Recv: { "type": "ok" }
> + */
> +static bool migration_handshake_v1(MigrationState *s, QIOChannel *ioc,
> +                                   Error **errp)
> +{
> +    g_autoptr(QList) src_list = handshake_features_list_get();
> +    g_autoptr(QList) dst_list = NULL;
> +    g_autoptr(QList) min_list = NULL;
> +    QListEntry *entry;
> +
> +    if (!handshake_features_list_send(ioc, src_list, errp)) {
> +        return false;
> +    }
> +
> +    if (!handshake_features_list_recv(ioc, &dst_list, errp)) {
> +        return false;
> +    }
> +
> +    /*
> +     * Normally, dest QEMU should have already removed unsupported
> +     * features, but still.. do not trust it to happen.
> +     */
> +    min_list = qlist_str_subset(src_list, dst_list);
> +    if (!handshake_features_list_send(ioc, min_list, errp)) {
> +        return false;
> +    }
> +
> +    if (!handshake_ok_recv(ioc, errp)) {
> +        return false;
> +    }
> +
> +    QLIST_FOREACH_ENTRY(min_list, entry) {
> +        QString *qstr = qobject_to(QString, qlist_entry_obj(entry));
> +
> +        if (!handshake_feature_outgoing(s, ioc, qstring_get_str(qstr), errp)) {
> +            return false;
> +        }
> +    }
> +
> +    if (!handshake_msg_send(ioc, "handshake-complete", NULL, errp)) {
> +        return false;
> +    }
> +
> +    if (!handshake_ok_recv(ioc, errp)) {
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
> +static bool migration_handshake_v1_incoming(MigrationIncomingState *mis,
> +                                            QIOChannel *ioc, Error **errp)
> +{
> +    g_autoptr(QList) src_list = NULL;
> +    g_autoptr(QList) dst_list = handshake_features_list_get();
> +    g_autoptr(QList) min_list = NULL;
> +    g_autoptr(QList) final_list = NULL;
> +    g_autofree const char *type = NULL;
> +    MigHandshakeFeature *feature;
> +    uint32_t features = 0;
> +    QListEntry *entry;
> +
> +    if (!handshake_features_list_recv(ioc, &src_list, errp)) {
> +        return false;
> +    }
> +
> +    /* Currently use the simplest protocol: enable subset of features */
> +    min_list = qlist_str_subset(src_list, dst_list);
> +    if (!handshake_features_list_send(ioc, min_list, errp)) {
> +        return false;
> +    }
> +
> +    if (!handshake_features_list_recv(ioc, &final_list, errp)) {
> +        return false;
> +    }
> +
> +    /* Disable all and enable one by one */
> +    HANDSHAKE_FEATURES_FOREACH(feature) {
> +        feature->incoming_enabled = false;
> +    }
> +
> +    /* Verify we support all features in the final list */
> +    QLIST_FOREACH_ENTRY(final_list, entry) {
> +        QString *qstr = qobject_to(QString, qlist_entry_obj(entry));
> +        const char *name = qstring_get_str(qstr);
> +
> +        feature = handshake_feature_get(name);
> +        if (!feature) {
> +            error_setg(errp, "Feature '%s' in final list isn't supported",
> +                       name);
> +            return false;
> +        }
> +
> +        if (feature->incoming_enabled) {
> +            error_setg(errp, "Duplicated feature '%s' in the list",
> +                       feature->name);
> +            return false;
> +        }
> +
> +        feature->incoming_enabled = true;
> +        features++;
> +    }
> +
> +    /* Verified all features, ACK */
> +    if (!handshake_ok_send(ioc, errp)) {
> +        return false;
> +    }
> +
> +    /* Source QEMU can drive the handshake features in any order */
> +    while (features--) {
> +        if (!handshake_feature_incoming(mis, ioc, errp)) {
> +            return false;
> +        }
> +    }
> +
> +    if (!handshake_msg_recv(ioc, &type, NULL, errp)) {
> +        return false;
> +    }
> +
> +    if (strcmp(type, "handshake-complete")) {
> +        error_setg(errp, "Expected 'handshake-complete', got '%s'", type);
> +        return false;
> +    }
> +
> +    if (!handshake_ok_send(ioc, errp)) {
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
>  bool migration_handshake_outgoing(MigrationState *s, Error **errp)
>  {
>      QIOChannel *ioc;
> @@ -380,6 +849,10 @@ bool migration_handshake_outgoing(MigrationState *s, Error **errp)
>          return false;
>      }
>  
> +    if (!migration_handshake_v1(s, ioc, errp)) {
> +        return false;
> +    }
> +
>      return true;
>  }
>  
> @@ -395,5 +868,9 @@ bool migration_handshake_incoming(MigrationIncomingState *mis, Error **errp)
>          return false;
>      }
>  
> +    if (!migration_handshake_v1_incoming(mis, ioc, errp)) {
> +        return false;
> +    }
> +
>      return true;
>  }

