Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9588A606A339
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VwMHDxKZ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6x7hpZA3;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VwMHDxKZ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6x7hpZA3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdYIX-0003nt-7m; Tue, 15 Dec 2026 14:34:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xdYIO-0003lt-0C
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:34:45 -0500
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xdYIL-0004ql-Fp
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:34:43 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 3008021B3C;
 Tue, 15 Dec 2026 19:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797363276; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=n17vefOBTaXphuaVJmtvKtZcj9nQFdxXPAsj+8vVuqc=;
 b=VwMHDxKZR7EF+CCfIjIFXw+DNV2X+aC47/P1MXXpK0mltO4FFATa1bg9JHuOjb6tB1+17N
 lWUkcqyhbEIgbuW+lrlc+11cuSudgvb2VMcNykicz1tEMofhgOWCDZRKk2tvfAn/+7/CW3
 cz8P8rSUvWgDsr4E18OXauCnBMns7I0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797363276;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=n17vefOBTaXphuaVJmtvKtZcj9nQFdxXPAsj+8vVuqc=;
 b=6x7hpZA3EdH/HPmcapWNgufPE+SxzX+OUiFxCo4D2Lbi+hp3AjM2tBqDrW8URYxFkPp5Zm
 7YPFyRjSqUK4VbAA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797363276; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=n17vefOBTaXphuaVJmtvKtZcj9nQFdxXPAsj+8vVuqc=;
 b=VwMHDxKZR7EF+CCfIjIFXw+DNV2X+aC47/P1MXXpK0mltO4FFATa1bg9JHuOjb6tB1+17N
 lWUkcqyhbEIgbuW+lrlc+11cuSudgvb2VMcNykicz1tEMofhgOWCDZRKk2tvfAn/+7/CW3
 cz8P8rSUvWgDsr4E18OXauCnBMns7I0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797363276;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=n17vefOBTaXphuaVJmtvKtZcj9nQFdxXPAsj+8vVuqc=;
 b=6x7hpZA3EdH/HPmcapWNgufPE+SxzX+OUiFxCo4D2Lbi+hp3AjM2tBqDrW8URYxFkPp5Zm
 7YPFyRjSqUK4VbAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 920CB1344F;
 Tue, 15 Dec 2026 19:34:35 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id YZ4FC0uWIWvTPgAAD6G6ig
 (envelope-from <farosas@suse.de>); Tue, 15 Dec 2026 19:34:35 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Peter Xu <peterx@redhat.com>, qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, =?utf-8?Q?Daniel_P_=2E?=
 =?utf-8?Q?_Berrang=C3=A9?=
 <berrange@redhat.com>, Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 16/21] migration: Add "handshake" migration parameter
In-Reply-To: <20261207191644.1521268-17-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
 <20261207191644.1521268-17-peterx@redhat.com>
Date: Tue, 15 Dec 2026 16:34:33 -0300
Message-ID: <874icebanq.fsf@suse.de>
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
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:1;
 envelope-from=farosas@suse.de; helo=smtp-out1.suse.de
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

> Add a new migration parameter "handshake", which will allow source and
> destination QEMUs to talk to each other and settle the rest protocols to
> be used for the migration afterwards.
>
> Since we have ongoing work to make all capabilities to parameters, I used
> a parameter directly for the feature, rather than a new capability that we
> used to do.  This should hopefully make the concurrent work slightly
> easier.

Why should this be user-controlled at all? We can keep compatibility
with the property set via the machine-type.

>
> This patch only adds the parameter and the rule to enable it: the feature
> is enabled only when (1) the user selected it (e.g. old machine types
> should never enable it), and (2) the migration is socket based.  Nothing
> consumes it yet.
>
> Signed-off-by: Peter Xu <peterx@redhat.com>
> ---
>  qapi/migration.json            |  8 ++++++++
>  migration/handshake.h          | 14 ++++++++++++++
>  migration/migration.h          |  8 ++++++++
>  migration/options.h            |  1 +
>  migration/handshake.c          | 22 ++++++++++++++++++++++
>  migration/migration-hmp-cmds.c |  4 ++++
>  migration/migration.c          |  2 ++
>  migration/options.c            | 10 ++++++++++
>  migration/socket.c             |  5 +++++
>  migration/meson.build          |  1 +
>  10 files changed, 75 insertions(+)
>  create mode 100644 migration/handshake.h
>  create mode 100644 migration/handshake.c
>
> diff --git a/qapi/migration.json b/qapi/migration.json
> index 889a9b89c2..be03161a1b 100644
> --- a/qapi/migration.json
> +++ b/qapi/migration.json
> @@ -820,6 +820,7 @@
>             'direct-io',
>             { 'name': 'x-rdma-chunk-size', 'features': [ 'unstable' ] },
>             'cpr-exec-command',
> +           'handshake',
>             { 'name': 'local', 'features': [ 'unstable' ] } ] }
>  
>  ##
> @@ -1011,6 +1012,12 @@
>  #     local migration optimizations.  This will be documented against
>  #     the device backends where it applies.  (Since 11.2)
>  #
> +# @handshake: Enable the handshake process at setup phase.  Only
> +#     used in socket based migrations and ignored otherwise.  During
> +#     the handshake phase, both source and destination QEMUs will
> +#     communicate and define the protocols to be used in the follow
> +#     up migration procedure.  (Since 12.0)
> +#
>  # Features:
>  #
>  # @unstable: Members @local, @x-checkpoint-delay, @x-rdma-chunk-size,
> @@ -1053,6 +1060,7 @@
>              '*x-rdma-chunk-size': { 'type': 'uint64',
>                                      'features': [ 'unstable' ] },
>              '*cpr-exec-command': [ 'str' ],
> +            '*handshake': 'bool',
>              '*local': { 'type': 'bool',
>                          'features': [ 'unstable' ] } } }
>  
> diff --git a/migration/handshake.h b/migration/handshake.h
> new file mode 100644
> index 0000000000..5cfbae71a4
> --- /dev/null
> +++ b/migration/handshake.h
> @@ -0,0 +1,14 @@
> +/*
> + * Migration handshake logic.
> + *
> + * Copyright (c) 2026 Red Hat Inc
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +#ifndef MIGRATION_HANDSHAKE_H
> +#define MIGRATION_HANDSHAKE_H
> +
> +/* Enable handshake for socket migrations (if machine supports) */

"Enable handshake if the machine-type supports it"

Let's keep the implementation details somewhere else.

> +void migration_handshake_enable(void);
> +
> +#endif /* MIGRATION_HANDSHAKE_H */
> diff --git a/migration/migration.h b/migration/migration.h
> index 2cd2d5beae..2693cba077 100644
> --- a/migration/migration.h
> +++ b/migration/migration.h
> @@ -584,6 +584,14 @@ struct MigrationState {
>       * anything as input.
>       */
>      bool has_block_bitmap_mapping;
> +
> +    /*
> +     * NOTE: the @handshake parameter in migration parameters controls
> +     * general enablement of the feature.  Here, @handshake_enabled is set
> +     * only if finally enabled in this migration (e.g. only set on socket
> +     * migrations).
> +     */
> +    bool handshake_enabled;

Good time to create a global object that is shared between the two
sides. Otherwise I imagine we'll start sprinkling migrate_get_current()
in the incoming code just for this.

struct MigrationSharedState {
    bool handshake_enabled;                     
}

(we can rename later)

>  };
>  
>  void migrate_set_state(MigrationStatus *state, MigrationStatus old_state,
> diff --git a/migration/options.h b/migration/options.h
> index c7da2d0b5b..8069b844c1 100644
> --- a/migration/options.h
> +++ b/migration/options.h
> @@ -88,6 +88,7 @@ const char *migrate_tls_hostname(void);
>  uint64_t migrate_xbzrle_cache_size(void);
>  ZeroPageDetection migrate_zero_page_detection(void);
>  uint64_t migrate_rdma_chunk_size(void);
> +bool migrate_handshake(void);
>  
>  /* parameters helpers */
>  
> diff --git a/migration/handshake.c b/migration/handshake.c
> new file mode 100644
> index 0000000000..eceafe3da4
> --- /dev/null
> +++ b/migration/handshake.c
> @@ -0,0 +1,22 @@
> +/*
> + * Migration handshake logic.
> + *
> + * Copyright (c) 2026 Red Hat Inc
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +
> +#include "handshake.h"
> +#include "migration.h"
> +
> +void migration_handshake_enable(void)
> +{
> +    MigrationState *s = migrate_get_current();
> +
> +    /* Only enable if the user selected */
> +    if (s->parameters.handshake) {
> +        s->handshake_enabled = true;
> +    }
> +}
> diff --git a/migration/migration-hmp-cmds.c b/migration/migration-hmp-cmds.c
> index 27b38d0e5f..fccdff1791 100644
> --- a/migration/migration-hmp-cmds.c
> +++ b/migration/migration-hmp-cmds.c
> @@ -754,6 +754,10 @@ void hmp_migrate_set_parameter(MonitorHMP *hmp, const QDict *qdict)
>          p->has_x_rdma_chunk_size = true;
>          visit_type_size(v, param, &p->x_rdma_chunk_size, &err);
>          break;
> +    case MIGRATION_PARAMETER_HANDSHAKE:
> +        p->has_handshake = true;
> +        visit_type_bool(v, param, &p->handshake, &err);
> +        break;
>      case MIGRATION_PARAMETER_CPR_EXEC_COMMAND: {
>          /*
>           * NOTE: g_autofree will only auto g_free() the strv array when
> diff --git a/migration/migration.c b/migration/migration.c
> index f87d987b86..355fe027b0 100644
> --- a/migration/migration.c
> +++ b/migration/migration.c
> @@ -669,6 +669,7 @@ migration_incoming_state_setup(MigrationIncomingState *mis, Error **errp)
>          return false;
>      }
>  
> +    migrate_get_current()->handshake_enabled = false;
>      migrate_set_state(&mis->state, current, MIGRATION_STATUS_SETUP);
>      return true;
>  }
> @@ -1784,6 +1785,7 @@ int migrate_init(MigrationState *s, Error **errp)
>      migration_reset_vfio_bytes_transferred();
>  
>      s->postcopy_package_loaded = false;
> +    s->handshake_enabled = false;
>  
>      return 0;
>  }
> diff --git a/migration/options.c b/migration/options.c
> index bd40394aa7..1483e51499 100644
> --- a/migration/options.c
> +++ b/migration/options.c
> @@ -134,6 +134,8 @@ const Property migration_properties[] = {
>                        DEFAULT_MIGRATE_CPU_THROTTLE_INCREMENT),
>      DEFINE_PROP_BOOL("x-cpu-throttle-tailslow", MigrationState,
>                        parameters.cpu_throttle_tailslow, false),
> +    DEFINE_PROP_BOOL("handshake", MigrationState,
> +                     parameters.handshake, false),
>      DEFINE_PROP_SIZE("x-max-bandwidth", MigrationState,
>                        parameters.max_bandwidth, MAX_THROTTLE),
>      DEFINE_PROP_SIZE("avail-switchover-bandwidth", MigrationState,
> @@ -974,6 +976,13 @@ int migrate_multifd_zlib_level(void)
>      return s->parameters.multifd_zlib_level;
>  }
>  
> +bool migrate_handshake(void)
> +{
> +    MigrationState *s = migrate_get_current();
> +
> +    return s->handshake_enabled;
> +}
> +
>  int migrate_multifd_qatzip_level(void)
>  {
>      MigrationState *s = migrate_get_current();
> @@ -1163,6 +1172,7 @@ static void migrate_mark_all_params_present(MigrationParameters *p)
>          &p->has_x_vcpu_dirty_limit_period, &p->has_vcpu_dirty_limit,
>          &p->has_mode, &p->has_zero_page_detection, &p->has_direct_io,
>          &p->has_x_rdma_chunk_size, &p->has_cpr_exec_command, &p->has_local,
> +        &p->has_handshake,
>      };
>  
>      len = ARRAY_SIZE(has_fields);
> diff --git a/migration/socket.c b/migration/socket.c
> index 31bfa1eeeb..7ccd2edc6b 100644
> --- a/migration/socket.c
> +++ b/migration/socket.c
> @@ -30,6 +30,7 @@
>  #include "options.h"
>  #include "qapi/clone-visitor.h"
>  #include "qapi/qapi-visit-sockets.h"
> +#include "handshake.h"
>  
>  struct SocketOutgoingArgs {
>      SocketAddress *saddr;
> @@ -87,6 +88,8 @@ void socket_connect_outgoing(MigrationState *s, SocketAddress *saddr,
>      struct SocketConnectData *data = g_new0(struct SocketConnectData, 1);
>      SocketAddress *addr = QAPI_CLONE(SocketAddress, saddr);
>  
> +    migration_handshake_enable();
> +

Hm, isn't this already super late? This thing should be in qmp_migrate()
and then we work around all the TLS and CPR issues and whatnot. There's
several options already consumed at this point that we might want to
include in the handshake in the future.

To be clear, I do think we should keep the handshake as socket-only, but
just as a matter of design decision. We could still conceivably find
ways to include the other transports in the future. It's not like we
don't already check the transport type very early.

I think something like migration_transport_can_handshake() right at the
beginning would be ideal.

>      data->s = s;
>  
>      /* in case previous migration leaked it */
> @@ -163,6 +166,8 @@ void socket_connect_incoming(SocketAddress *saddr, Error **errp)
>      size_t i;
>      int num = socket_get_max_channels();
>  
> +    migration_handshake_enable();
> +
>      qio_net_listener_set_name(listener, "migration-socket-listener");
>  
>      if (qio_net_listener_open_sync(listener, saddr, num, errp) < 0) {
> diff --git a/migration/meson.build b/migration/meson.build
> index 4ab9d99cea..6c0cc61d29 100644
> --- a/migration/meson.build
> +++ b/migration/meson.build
> @@ -23,6 +23,7 @@ system_ss.add(files(
>    'fd.c',
>    'file.c',
>    'global_state.c',
> +  'handshake.c',
>    'migration.c',
>    'multifd.c',
>    'multifd-device-state.c',

