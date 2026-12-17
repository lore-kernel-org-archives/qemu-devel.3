Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377D3606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IJnoEz0b;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+vFOVRGb;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IJnoEz0b;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+vFOVRGb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKOJ-0005bY-4Z; Thu, 17 Dec 2026 17:56:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeJFK-0003y8-FU
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:42:56 -0500
Received: from smtp-out2.suse.de ([195.135.223.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeJFF-0004cN-9D
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:42:40 -0500
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id EF6351FAA3;
 Thu, 17 Dec 2026 21:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797543752; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=UZb0NNXUXbYt/H07vDFgDoPFiAPbfJqWQJPnIWyGIuY=;
 b=IJnoEz0bWI9cjLVwEiSA8SC1DQQu1G6uHdjFptgH7d0SgHLEwcR1wGo5iaz0AqBWf0LtRU
 yBjBnR01J7ety9gZiuGBmYydjOPsBoxCqyTL1uGR+Q/IzBuWXnNRD00CQNVFC5zhX8spvo
 xnVKb/iSVARviG0FisQJyKdFGi0xpCc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797543752;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=UZb0NNXUXbYt/H07vDFgDoPFiAPbfJqWQJPnIWyGIuY=;
 b=+vFOVRGbzsup9OqSOf8pWX5CONslckdygN1xwRpAB+ktJm7bUok1kf4xccMrfgCkqAD7M0
 W3UhroAQKuDkcxAg==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=IJnoEz0b;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=+vFOVRGb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797543752; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=UZb0NNXUXbYt/H07vDFgDoPFiAPbfJqWQJPnIWyGIuY=;
 b=IJnoEz0bWI9cjLVwEiSA8SC1DQQu1G6uHdjFptgH7d0SgHLEwcR1wGo5iaz0AqBWf0LtRU
 yBjBnR01J7ety9gZiuGBmYydjOPsBoxCqyTL1uGR+Q/IzBuWXnNRD00CQNVFC5zhX8spvo
 xnVKb/iSVARviG0FisQJyKdFGi0xpCc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797543752;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=UZb0NNXUXbYt/H07vDFgDoPFiAPbfJqWQJPnIWyGIuY=;
 b=+vFOVRGbzsup9OqSOf8pWX5CONslckdygN1xwRpAB+ktJm7bUok1kf4xccMrfgCkqAD7M0
 W3UhroAQKuDkcxAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4410C13408;
 Thu, 17 Dec 2026 21:42:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id xE21M0ZXJGv0QgAAD6G6ig
 (envelope-from <farosas@suse.de>); Thu, 17 Dec 2026 21:42:31 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Peter Xu <peterx@redhat.com>, qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, =?utf-8?Q?Daniel_P_=2E?=
 =?utf-8?Q?_Berrang=C3=A9?=
 <berrange@redhat.com>, Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 19/21] migration/handshake: Introduce sub-feature
 "channel-sync"
In-Reply-To: <20261207191644.1521268-20-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
 <20261207191644.1521268-20-peterx@redhat.com>
Date: Thu, 17 Dec 2026 18:42:24 -0300
Message-ID: <87cxqzvb27.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Queue-Id: EF6351FAA3
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-14.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[];
 RCPT_COUNT_SEVEN(0.00)[9]; MIME_TRACE(0.00)[0:+];
 MISSING_XM_UA(0.00)[]; MID_RHS_MATCH_FROM(0.00)[];
 RCVD_TLS_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; TO_DN_SOME(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 URIBL_BLOCKED(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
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

> Add the major, and essentially required, sub-feature "channel-sync".  Its
> job is to synchronously create all migration related channels.
>
> By following the protocol, no special extra header is required for each
> channel.  The old headers, if existed (like multifd), works like before.
>
> Protocol
> ========
>
> The sub-feature runs a protocol like this, which should hopefully be simple
> and clear:
>
>   # Source request for channel setup for a specific type
>   Send: { "type": "setup-channels-start",
>           "contents": { "channel-type": "multifd", "channel-num": 8 } }
>
>   # Dest responds, after this, source can safely start connect()s
>   Recv: { "type": "ok" }
>
>   (Source initiates connections to the other side...)
>
>   # Source sends ready event saying all connections initiated
>   Send: { "type": "setup-channels-ready" }
>
>   (Dest accept()s all the channels one by one until all done...)
>
>   # Dest ack, all connections are correctly established
>   Recv: { "type": "ok" }
>
>   (Source repeats setup all kinds of channels... finally...)
>
>   # This is the ending message
>   Send: { "type": "setup-channels-complete" }
>
>   # Dest ack
>   Recv: { "type": "ok" }
>
> It means, when there're multiple channels for one specific
> type (e.g. multifd), connect()s can happen concurrently and arrive out of
> order.  However, different types of channels will be established
> sequentially, in order that source QEMU specified (which shouldn't matter;
> source can decide the order).
>
> Currently, the main channel will always be created by default on its own,
> which is the first valid connection to the listen port.  All the rest
> channels will be established later within the channel-sync protocol, after
> the main channel, via the same port like before.
>
> This patch also changed when incoming side will start to kick off incoming
> migration process: we used to wait after both main + multifd channels
> established (but before preempt channel arriving), now it happens right
> away after the main channel is established.  The idea is that right after
> having main channel ready, we can kickoff migration handshake, then within
> the process the rest channels will be created.  Then there's no possible
> misorder problem anymore.
>
> About CoEvent
> =============
>

Separate patch please.

> One note is this patch introduced a small structure called CoEvent.  This
> is a helper struct that mimics a QemuEvent but used in coroutines.  We can
> replace this with a QemuEvent afterwards when the thread-ify loadvm series
> lands, all the codes can be gone.
>
> Right now, since loadvm is still in a coroutine, we need a way to wait on
> an event to trigger and yield ourselves until it happens.
>
> That's why I kept this in the handshake.c file alone: these codes are prone
> to be removed again hopefully soon.  Keeping it with the solo user makes it
> easier to both add and remove, especially when we have a plan to do both.
>
> About Postcopy Recovery
> =======================
>
> Postcopy recover will start to use the full handshake process when
> handshake feature is enabled.  It also means even the machine type can be
> very old (even QEMU 7.2, preempt_7_2 set), as long as handshake feature
> enabled (already prove new binary), it'll also use the new protocol.
>

I would prefer if we forgot multifd+postcopy entirely. I'd say trying to
fix this bug is influencing this series' design too much.

> With that, we can finally fix the awkward "multifd channels will be dead
> but not reconnected" even if postcopy is interrupted with multifd=on.  That
> was exactly what was happening with any old QEMU binaries, that when
> postcopy + multifd is interrupted, multifd channels (even if all
> interrupted together with main thread) will keep "fake alive" even after
> the new recovery channel is established.  That's almost wrong, except that
> so far multifd channels are never used yet in postcopy process, which makes
> it benign and the dangling multifd channels will ultimately be cleaned up
> when postcopy finally completes in that case.  But it's unwanted.
>
> This patch will fix it, by properly cleaning up multifd structures when
> postcopy interruption happens, then within handshake everything will be
> re-initiated.
>
> This should pave way for future when we want to enable multifd threads
> working during postcopy: this patch should make that one much easier now.
>
> That's also why it has postcopy_recover_enabled=1 set for the feature,
> likely should be 0 for most of the rest handshake features.
>
> Others
> ======
>
> While at this, moving the multifd + preempt channel creation legacy code
> from migration_thread() into migration_handshake_outgoing(), so the latter
> now process all channels, either legacy or new way.
>
> And, since the main channel is special, we'll see a hand-cooked invoke of
> migration_handshake_channel_prepare() in socket_connect_incoming().
>
> Signed-off-by: Peter Xu <peterx@redhat.com>
> ---
>  migration/handshake.h    |  42 +++++
>  migration/migration.h    |   4 +
>  migration/channel.c      |  34 ++++
>  migration/handshake.c    | 360 +++++++++++++++++++++++++++++++++++++++
>  migration/migration.c    |  58 +++++--
>  migration/postcopy-ram.c |   4 +-
>  migration/savevm.c       |  15 ++
>  migration/socket.c       |   5 +
>  migration/trace-events   |   1 +
>  9 files changed, 504 insertions(+), 19 deletions(-)
>
> diff --git a/migration/handshake.h b/migration/handshake.h
> index d27b4ca1b6..be96cafb11 100644
> --- a/migration/handshake.h
> +++ b/migration/handshake.h
> @@ -15,6 +15,44 @@ typedef bool (*outgoing_handler)(MigrationState *s, QIOChannel *ioc,
>  typedef bool (*incoming_handler)(MigrationIncomingState *mis, QIOChannel *ioc,
>                                   Error **errp);
>  
> +/*
> + * @MigEvent: A generic event that can be used in either a coroutine or a
> + * thread.  It contains one @CoEvent handling coroutine, and @QemuEvent
> + * handling thread.
> + *
> + * When event happens, we simply set both events to make sure no matter
> + * which context the caller is in, it got notified and kicked up.
> + *
> + * TBD: after we threadify loadvm, we can drop @CoEvent completely, IOW
> + * switch @MigEvent to a @QemuEvent.
> + */
> +typedef struct {
> +    EventNotifier e;
> +    AioContext *ctx;
> +    Coroutine *co;
> +} CoEvent;
> +
> +typedef struct {
> +    CoEvent co_event;
> +    QemuEvent thread_event;
> +} MigEvent;
> +
> +void mig_event_init(MigEvent *event);
> +void mig_event_reset(MigEvent *event);
> +void mig_event_set(MigEvent *event);
> +void mig_event_wait(MigEvent *event);
> +
> +typedef struct {
> +    /* The type of channel to be accepted */
> +    MigChannelType channel_current;
> +    /* The number of such channels to be accepted */
> +    unsigned int channel_remaining;
> +    /* Notified when all channels of this type is established */
> +    MigEvent channel_done;
> +} MigIncomingHandshakeState;

Does this need to be in the global state? I thought it was specifically
part of channel-sync.

> +
> +void migration_handshake_incoming_state_init(MigIncomingHandshakeState *s);
> +
>  /* Source QEMU entrance of handshake code, who drives the handshake */
>  bool migration_handshake_outgoing(MigrationState *s, Error **errp);
>  
> @@ -24,4 +62,8 @@ bool migration_handshake_incoming(MigrationIncomingState *s, Error **errp);
>  /* Enable handshake for socket migrations (if machine supports) */
>  void migration_handshake_enable(void);
>  
> +/* Prepare for the upcoming channel establish routines for one specific type */
> +void migration_handshake_channel_prepare(MigrationIncomingState *mis,
> +                                         MigChannelType ch, unsigned int num);
> +
>  #endif /* MIGRATION_HANDSHAKE_H */
> diff --git a/migration/migration.h b/migration/migration.h
> index 2693cba077..ed4578c9bb 100644
> --- a/migration/migration.h
> +++ b/migration/migration.h
> @@ -28,6 +28,7 @@
>  #include "postcopy-ram.h"
>  #include "system/runstate.h"
>  #include "migration/misc.h"
> +#include "handshake.h"
>  
>  #define  MIGRATION_THREAD_SNAPSHOT          "mig/snapshot"
>  #define  MIGRATION_THREAD_DIRTY_RATE        "mig/dirtyrate"
> @@ -290,6 +291,9 @@ struct MigrationIncomingState {
>       * then we can drop this.
>       */
>      MigEarlyIncomingChannels channels_early;
> +
> +    /* Used for handshake process */

Probably clear from having the handshake word all over the place. =)

> +    MigIncomingHandshakeState handshake;
>  };
>  
>  MigrationIncomingState *migration_incoming_get_current(void);
> diff --git a/migration/channel.c b/migration/channel.c
> index d41610e9b5..2386da7b0c 100644
> --- a/migration/channel.c
> +++ b/migration/channel.c
> @@ -539,6 +539,38 @@ migration_channel_process_incoming_one(MigrationIncomingState *mis,
>      }
>  }
>  
> +static void
> +migration_channel_process_handshake(MigrationIncomingState *mis,
> +                                    QIOChannel *ioc, Error **errp)
> +{
> +    MigChannelType ch = mis->handshake.channel_current;
> +
> +    /*
> +     * Whenever reaching here, the handshake core should be waiting for a
> +     * specific type of channel to arrive.
> +     */
> +    assert(ch != CH_NONE);
> +    assert(mis->handshake.channel_remaining != 0);
> +
> +    if (!migration_incoming_setup_channel(ioc, ch, errp)) {
> +        return;
> +    }
> +
> +    if (--mis->handshake.channel_remaining == 0) {
> +        /* Tell the handshake core that we're finished */
> +        mig_event_set(&mis->handshake.channel_done);
> +    }
> +
> +    /*
> +     * When handshake is enabled, kickoff incoming process right after
> +     * getting the main channel rather than waiting for anything else,
> +     * because handshake happens there.
> +     */

Please explain the point of this. It looks pretty much arbitrary to me.

> +    if (ch == CH_MAIN) {
> +        migration_start_incoming();
> +    }
> +}
> +
>  /**
>   * @migration_channel_process_incoming - Create new incoming migration channel
>   *
> @@ -557,6 +589,8 @@ void migration_channel_process_incoming(QIOChannel *ioc)
>  
>      if (migrate_channel_requires_tls_upgrade(ioc)) {
>          migration_tls_channel_process_incoming(ioc, &local_err);
> +    } else if (migrate_handshake()) {
> +        migration_channel_process_handshake(mis, ioc, &local_err);
>      } else {
>          migration_channel_process_incoming_one(mis, ioc, &local_err);
>      }
> diff --git a/migration/handshake.c b/migration/handshake.c
> index adc5473e83..438f0f848b 100644
> --- a/migration/handshake.c
> +++ b/migration/handshake.c
> @@ -11,7 +11,9 @@
>  #include "handshake.h"
>  #include "io/channel.h"
>  #include "migration.h"
> +#include "multifd.h"
>  #include "options.h"
> +#include "postcopy-ram.h"
>  #include "qapi/error.h"
>  #include "qemu-file.h"
>  #include "qemu/error-report.h"
> @@ -49,13 +51,106 @@ typedef struct {
>      bool incoming_enabled;
>  } MigHandshakeFeature;
>  
> +static bool handshake_channel_sync_outgoing(MigrationState *s,
> +                                            QIOChannel *ioc,
> +                                            Error **errp);
> +static bool handshake_channel_sync_incoming(MigrationIncomingState *mis,
> +                                            QIOChannel *ioc,
> +                                            Error **errp);
> +
>  static MigHandshakeFeature handshake_features[] = {
> +    {
> +        .name = "channel-sync",
> +        /* This feature needs to run during a postcopy recovery */

obvious comment

> +        .postcopy_recovery_enabled = true,
> +        .outgoing_handler = handshake_channel_sync_outgoing,
> +        .incoming_handler = handshake_channel_sync_incoming,
> +    },
>      { 0 },
>  };
>  
> +typedef struct {
> +    const char *name;
> +    bool setup_done;
> +    bool (*enabled)(void);
> +} MigChannelInfo;
> +
> +static MigChannelInfo handshake_channels[CH_NUM] = {
> +    [CH_MULTIFD] = {
> +        .name = "multifd",
> +        .enabled = migrate_multifd,
> +    },
> +    [CH_POSTCOPY] = {
> +        .name = "postcopy-preempt",
> +        .enabled = migrate_postcopy_preempt,
> +    },
> +};
> +
>  #define  HANDSHAKE_FEATURES_FOREACH(feature)  \
>      for (feature = handshake_features; feature->name; feature++)
>  
> +/*
> + * We don't care about MAIN channel here, only the rest, because handshake
> + * happens on the main channel.
> + */
> +#define  HANDSHAKE_CHANNEL_FOREACH(chan)            \
> +    for (chan = &handshake_channels[CH_MAIN + 1];   \
> +         chan <= &handshake_channels[CH_NUM - 1];    \
> +         chan++)
> +
> +static void co_event_ready(EventNotifier *e)
> +{
> +    CoEvent *ev = container_of(e, CoEvent, e);
> +
> +    aio_set_event_notifier(ev->ctx, &ev->e, NULL, NULL, NULL);
> +    aio_co_wake(ev->co);
> +}
> +
> +static void coroutine_fn co_event_wait(CoEvent *ev)
> +{
> +    assert(qemu_in_coroutine());
> +    ev->ctx = qemu_get_current_aio_context();
> +    ev->co = qemu_coroutine_self();
> +    aio_set_event_notifier(ev->ctx, &ev->e, co_event_ready, NULL, NULL);
> +    qemu_coroutine_yield();
> +}
> +
> +void mig_event_init(MigEvent *event)
> +{
> +    event_notifier_init(&event->co_event.e, 0);
> +    qemu_event_init(&event->thread_event, 0);
> +}
> +
> +void mig_event_reset(MigEvent *event)
> +{
> +    /* Always reset both... even if only one will be used depending on ctx */
> +    event_notifier_test_and_clear(&event->co_event.e);
> +    qemu_event_reset(&event->thread_event);
> +}
> +
> +void mig_event_set(MigEvent *event)
> +{
> +    event_notifier_set(&event->co_event.e);
> +    qemu_event_set(&event->thread_event);
> +}
> +
> +/* This works for either a coroutine or a thread! */
> +void mig_event_wait(MigEvent *event)
> +{
> +    if (qemu_in_coroutine()) {
> +        co_event_wait(&event->co_event);
> +    } else {
> +        qemu_event_wait(&event->thread_event);
> +    }
> +}
> +
> +void migration_handshake_incoming_state_init(MigIncomingHandshakeState *hs)
> +{
> +    hs->channel_current = CH_NONE;
> +    hs->channel_remaining = 0;
> +    mig_event_init(&hs->channel_done);
> +}
> +
>  /*
>   * Send one handshake message ({"type": TYPE, "contents": CONTENTS }).
>   * When @contents==NULL, will skip the field.
> @@ -310,6 +405,21 @@ static bool handshake_ok_recv(QIOChannel *ioc, Error **errp)
>      return true;
>  }
>  
> +/* Send a message, waiting for an OK message afterwards */
> +static bool handshake_msg_send_ack(QIOChannel *ioc, const char *type,
> +                                   Error **errp)
> +{
> +    if (!handshake_msg_send(ioc, type, NULL, errp)) {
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
>  static bool handshake_version_send(QIOChannel *ioc, int version, Error **errp)
>  {
>      g_autoptr(QDict) dict = qdict_new();
> @@ -874,3 +984,253 @@ bool migration_handshake_incoming(MigrationIncomingState *mis, Error **errp)
>  
>      return true;
>  }
> +
> +void migration_handshake_channel_prepare(MigrationIncomingState *mis,
> +                                         MigChannelType ch, unsigned int num)
> +{
> +    MigIncomingHandshakeState *hs = &mis->handshake;
> +
> +    hs->channel_current = ch;
> +    hs->channel_remaining = num;
> +    mig_event_reset(&hs->channel_done);
> +}
> +
> +/*
> + * After this function returns successfully, the dest QEMU should be ready
> + * to receive the connect()s from this specific type of channel.
> + */
> +static bool handshake_channel_sync_setup(QIOChannel *ioc, const char *type,
> +                                         int64_t num, Error **errp)
> +{
> +    g_autoptr(QDict) dict = qdict_new();
> +
> +    qdict_put_str(dict, "channel-type", type);
> +    qdict_put_int(dict, "channel-num", num);
> +
> +    if (!handshake_msg_send(ioc, "setup-channels-start", dict, errp)) {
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
> +/*
> + * After this function returns, all the channels of this type should have
> + * been established properly on both sides (including accept()s).
> + */
> +static bool handshake_channel_sync_ready(QIOChannel *ioc, Error **errp)
> +{
> +    return handshake_msg_send_ack(ioc, "setup-channels-ready", errp);
> +}
> +
> +static bool handshake_channel_sync_complete(QIOChannel *ioc, Error **errp)
> +{
> +    return handshake_msg_send_ack(ioc, "setup-channels-complete", errp);
> +}
> +
> +/*
> + * # Source request for channel setup for a specific type
> + * Send: { "type": "setup-channels-start",
> + *         "contents": { "channel-type": "multifd", "channel-num": 8 } }
> + *
> + * # Dest responds, after this, source can safely start connect()s
> + * Recv: { "type": "ok" }
> + *
> + * (Source initiates connections to the other side...)
> + *
> + * # Source sends ready event saying all connections initiated
> + * Send: { "type": "setup-channels-ready" }
> + *
> + * (Dest accept()s the channels one by one until all done...)
> + *
> + * # Dest ack, all connections are correctly established
> + * Recv: { "type": "ok" }
> + *
> + * (Source repeats setup all kinds of channels... finally...)
> + *
> + * # This is the ending message.
> + * Send: { "type": "setup-channels-complete" }
> + *
> + * # Dest ack
> + * Recv: { "type": "ok" }
> + */
> +static bool handshake_channel_sync_outgoing(MigrationState *s,
> +                                            QIOChannel *ioc,
> +                                            Error **errp)
> +{
> +    if (migrate_multifd()) {
> +        if (!handshake_channel_sync_setup(ioc, "multifd",
> +                                          migrate_multifd_channels(), errp)) {
> +            return false;
> +        }
> +
> +        if (!multifd_send_setup(errp)) {
> +            return false;
> +        }

I haven't fully reviewed the multifd change, but I'd really rather not
touch that part if it's just to make this error return possible. I don't
yet see why the current implementation doesn't work when called from the
handshake.

> +
> +        if (!handshake_channel_sync_ready(ioc, errp)) {
> +            return false;
> +        }
> +    }
> +
> +    if (migrate_postcopy_preempt()) {
> +        if (!handshake_channel_sync_setup(ioc, "postcopy-preempt",
> +                                          1, errp)) {
> +            return false;
> +        }
> +
> +        /*
> +         * Note: here we should only setup the channel, rather than
> +         * postcopy_preempt_channel_wait(): it's done later.
> +         */
> +        postcopy_preempt_setup(s);
> +
> +        if (!handshake_channel_sync_ready(ioc, errp)) {
> +            return false;
> +        }
> +    }
> +
> +    if (!handshake_channel_sync_complete(ioc, errp)) {
> +        return false;
> +    }
> +
> +    return true;
> +}
> +
> +static MigChannelInfo *handshake_channel_find(const char *name)
> +{
> +    MigChannelInfo *channel;
> +
> +    HANDSHAKE_CHANNEL_FOREACH(channel) {
> +        if (!strcmp(channel->name, name)) {
> +            return channel;
> +        }
> +    }
> +
> +    return NULL;
> +}
> +
> +static bool handshake_channel_sync_incoming(MigrationIncomingState *mis,
> +                                            QIOChannel *ioc,
> +                                            Error **errp)
> +{
> +    g_autofree const char *type = NULL;
> +    g_autoptr(QDict) dict = NULL;
> +    MigChannelInfo *channel;
> +
> +    /* Normally incoming shouldn't happen twice, but just in case */
> +    HANDSHAKE_CHANNEL_FOREACH(channel) {
> +        channel->setup_done = false;
> +    }
> +
> +    /* Establish all channels required, driven by source QEMU */
> +    while (1) {
> +        const char *channel_type;
> +        int64_t num;
> +
> +        if (!handshake_msg_recv(ioc, &type, &dict, errp)) {
> +            return false;
> +        }
> +
> +        if (!strcmp(type, "setup-channels-complete")) {

nit: use g_str_equal for these, otherwise people will immediately start
sending their "Use strncmp" patches.

> +            /* all done */
> +            break;
> +        } else if (strcmp(type, "setup-channels-start")) {
> +            error_setg(errp, "Unknown message: '%s'", type);
> +            return false;
> +        }
> +
> +        if (!dict) {
> +            error_setg(errp, "Expected parameters for 'setup-channels-start'");
> +            return false;
> +        }
> +
> +        channel_type = qdict_get_try_str(dict, "channel-type");

This reminds me btw, could the MigrationChannel be useful in some way
for the handshake? Maybe we could allow a dedicated HS channel to be
provided in advance.

Also, do we need to disambiguate between the two kinds of "channel
type"?

> +        if (!channel_type) {
> +            error_setg(errp, "Invalid 'channel-type' in 'setup-channels'");
> +            return false;
> +        }
> +
> +        num = qdict_get_try_int(dict, "channel-num", -1);
> +        if (num < 0) {
> +            error_setg(errp, "Invalid 'channel-num' in 'setup-channels'");
> +            return false;
> +        }
> +
> +        channel = handshake_channel_find(channel_type);
> +        if (!channel) {
> +            error_setg(errp, "Unknown channel type: '%s'", channel_type);
> +            return false;
> +        }
> +
> +        if (channel->setup_done) {
> +            error_setg(errp, "Channel '%s' already setup", channel_type);
> +            return false;
> +        }
> +
> +        if (!channel->enabled()) {
> +            error_setg(errp, "Feature '%s' not enabled", channel->name);
> +            return false;
> +        }
> +
> +        migration_handshake_channel_prepare(mis,
> +                                            channel - handshake_channels,
> +                                            num);
> +
> +        /*
> +         * Send OK only after listen ports all ready; source can start
> +         * connections right after getting it.
> +         */
> +        if (!handshake_ok_send(ioc, errp)) {
> +            return false;
> +        }
> +
> +        g_clear_pointer((char **)&type, g_free);
> +        if (!handshake_msg_recv(ioc, &type, NULL, errp)) {
> +            return false;
> +        }
> +
> +        if (strcmp(type, "setup-channels-ready")) {
> +            error_setg(errp, "Expecting 'setup-channels-ready', got '%s'",
> +                       type);
> +            return false;
> +        }
> +
> +        /* Now source sends all connect()s, wait for them to all establish */
> +        trace_mig_handshake_channel_wait(channel->name, 0);
> +        mig_event_wait(&mis->handshake.channel_done);
> +        trace_mig_handshake_channel_wait(channel->name, 1);
> +
> +        if (!handshake_ok_send(ioc, errp)) {
> +            return false;
> +        }
> +
> +        channel->setup_done = true;
> +
> +        qobject_unref(dict);
> +        dict = NULL;
> +        g_clear_pointer((char **)&type, g_free);
> +    }
> +
> +    /* At completion, making sure all required channels are setup */
> +    HANDSHAKE_CHANNEL_FOREACH(channel) {
> +        if (channel->enabled() && !channel->setup_done) {
> +            error_setg(errp, "Channel '%s' required but not setup",
> +                       channel->name);
> +            return false;
> +        }
> +    }
> +
> +    /* Reset channel info to catch bug */
> +    migration_handshake_channel_prepare(mis, CH_NONE, 0);
> +
> +    if (!handshake_ok_send(ioc, errp)) {
> +        return false;
> +    }
> +
> +    return true;
> +}
> diff --git a/migration/migration.c b/migration/migration.c
> index 5796d8813c..46dcbd91f0 100644
> --- a/migration/migration.c
> +++ b/migration/migration.c
> @@ -348,6 +348,7 @@ void migration_object_init(void)
>      current_incoming->channels_early.channels =
>          g_array_new(FALSE, TRUE, sizeof(MigEarlyIncomingChannel));
>      qemu_mutex_init(&current_incoming->channels_early.mutex);
> +    migration_handshake_incoming_state_init(&current_incoming->handshake);
>  
>      migration_object_check(current_migration, &error_fatal);
>  
> @@ -3105,6 +3106,12 @@ static bool postcopy_do_resume(MigrationState *s, Error **errp)
>          return false;
>      }
>  
> +    if (migrate_handshake()) {
> +        if (!migration_handshake_outgoing(s, errp)) {
> +            return false;
> +        }
> +    }
> +
>      migration_rate_set(migrate_max_postcopy_bandwidth());
>      open_return_path_on_source(s);
>  
> @@ -3157,6 +3164,20 @@ static MigThrError postcopy_pause(MigrationState *s)
>      while (true) {
>          QEMUFile *file;
>  
> +        if (migrate_handshake() && migrate_multifd()) {
> +            /*
> +             * NOTE: we should shutdown multifd channels / threads always,
> +             * but we only do it when handshake enabled.  Such misalignment
> +             * existed only because old binaries have this weird behavior
> +             * keeping dead threads / channels during postcopy recovery.
> +             *
> +             * Changing that will be an ABI change, so can only start to do
> +             * right with handshake feature, which is to properly shutdown
> +             * all channels, and re-initiate them when resume.
> +             */
> +            multifd_send_shutdown();
> +        }
> +
>          /*
>           * We're already pausing, so ignore any errors on the return
>           * path and just wait for the thread to finish. It will be
> @@ -3790,25 +3811,26 @@ static void *migration_thread(void *opaque)
>          if (!migration_handshake_outgoing(s, &local_err)) {
>              goto fail;
>          }
> -    }
> -
> -    if (!multifd_send_setup(&local_err)) {
> -        goto fail;
> -    }
> +    } else {
> +        /* Setup channel in legacy way */
> +        if (!multifd_send_setup(&local_err)) {
> +            goto fail;
> +        }
>  
> -    /*
> -     * Only for old 7.1/7.2 machine types (preempt mode supported since
> -     * 7.1).  Connect the preempt channel only after multifd channels,
> -     * because some QEMU versions (v10.1 to v11.1) will assume the order of
> -     * channels to be: (1) main, then (2) multifd channels, then (3)
> -     * preempt channel.  IOW, (3) must be after (2).
> -     *
> -     * multifd_send_setup() makes sure all multifd channels be connected
> -     * first, then initiate preempt channel here guarantees the ordering to
> -     * those QEMU binaries.
> -     */
> -    if (migrate_postcopy_preempt() && s->preempt_pre_7_2) {
> -        postcopy_preempt_setup(s);
> +        /*
> +         * Only for old 7.1/7.2 machine types (preempt mode supported since
> +         * 7.1).  Connect the preempt channel only after multifd channels,
> +         * because some QEMU versions (v10.1 to v11.1) will assume the order of
> +         * channels to be: (1) main, then (2) multifd channels, then (3)
> +         * preempt channel.  IOW, (3) must be after (2).
> +         *
> +         * multifd_send_setup() makes sure all multifd channels be connected
> +         * first, then initiate preempt channel here guarantees the ordering to
> +         * those QEMU binaries.
> +         */
> +        if (migrate_postcopy_preempt() && s->preempt_pre_7_2) {
> +            postcopy_preempt_setup(s);
> +        }
>      }
>  
>      bql_lock();
> diff --git a/migration/postcopy-ram.c b/migration/postcopy-ram.c
> index daa1daa4d8..510c3c7035 100644
> --- a/migration/postcopy-ram.c
> +++ b/migration/postcopy-ram.c
> @@ -2274,8 +2274,10 @@ int postcopy_preempt_establish_channel(MigrationState *s)
>       * Kick off async task to establish preempt channel.  Only do so with
>       * 8.0+ machines, because 7.1/7.2 require the channel to be created in
>       * setup phase of migration (even if racy in an unreliable network).
> +     *
> +     * When handshake is enabled, the channel should be there already.
>       */
> -    if (!s->preempt_pre_7_2) {
> +    if (!s->preempt_pre_7_2 && !migrate_handshake()) {
>          postcopy_preempt_setup(s);
>      }
>  
> diff --git a/migration/savevm.c b/migration/savevm.c
> index d1a95ad0c9..f61a73faf9 100644
> --- a/migration/savevm.c
> +++ b/migration/savevm.c
> @@ -2958,12 +2958,19 @@ void qemu_loadvm_state_cleanup(MigrationIncomingState *mis)
>  /* Return true if we should continue the migration, or false. */
>  static bool postcopy_pause_incoming(MigrationIncomingState *mis)
>  {
> +    Error *local_err = NULL;
>      int i;
>  
> +start:
>      trace_postcopy_pause_incoming();
>  
>      assert(migrate_postcopy_ram());
>  
> +    /* Keep the old behavior not closing multifd channels, fix it for new */
> +    if (migrate_multifd() && migrate_handshake()) {
> +        multifd_recv_cleanup();
> +    }
> +
>      /*
>       * Unregister yank with either from/to src would work, since ioc behind
>       * it is the same
> @@ -3029,6 +3036,14 @@ static bool postcopy_pause_incoming(MigrationIncomingState *mis)
>      /* Postcopy has standalone thread to do vm load */
>      qemu_file_set_blocking(mis->from_src_file, true, &error_abort);
>  
> +    if (migrate_handshake()) {
> +        if (!migration_handshake_incoming(mis, &local_err)) {
> +            /* Pause again, return path hasn't yet setup, but it's fine */
> +            g_clear_pointer(&local_err, error_report_err);
> +            goto start;
> +        }
> +    }
> +
>      /* Re-configure the return path */
>      mis->to_src_file = qemu_file_get_return_path(mis->from_src_file);
>  
> diff --git a/migration/socket.c b/migration/socket.c
> index 7ccd2edc6b..64113817c8 100644
> --- a/migration/socket.c
> +++ b/migration/socket.c
> @@ -168,6 +168,11 @@ void socket_connect_incoming(SocketAddress *saddr, Error **errp)
>  
>      migration_handshake_enable();
>  
> +    if (migrate_handshake()) {
> +        /* Setup the next channel to be the main channel */
> +        migration_handshake_channel_prepare(mis, CH_MAIN, 1);
> +    }
> +
>      qio_net_listener_set_name(listener, "migration-socket-listener");
>  
>      if (qio_net_listener_open_sync(listener, saddr, num, errp) < 0) {
> diff --git a/migration/trace-events b/migration/trace-events
> index d7b933a1bd..bb1757e2f4 100644
> --- a/migration/trace-events
> +++ b/migration/trace-events
> @@ -407,3 +407,4 @@ migration_block_activation(const char *name) "%s"
>  # handshake.c
>  mig_handshake_msg_send(const char *msg) "%s"
>  mig_handshake_msg_recv(const char *msg) "%s"
> +mig_handshake_channel_wait(const char *type, bool ready) "channel-type '%s' state %d"

