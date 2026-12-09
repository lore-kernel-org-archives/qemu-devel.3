Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6603606A33C
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NsjjWUiP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iT5k4JJp;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NsjjWUiP;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=iT5k4JJp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbLSj-0006fL-1H; Wed, 09 Dec 2026 12:28:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xbLSd-0006f5-3D
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:28:11 -0500
Received: from smtp-out1.suse.de ([195.135.223.130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xbLSY-0003gX-7K
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 12:28:09 -0500
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 5286122163;
 Wed,  9 Dec 2026 17:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796837284; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=+k0TxfdPme4ydYx6IA4svBYPgYpDKLPxChUWPvUZz5E=;
 b=NsjjWUiP/8UbK6RSPTaZAhQs6rTz8v+DzokGE+X/A9r6zKZeInPtzC5mS0WvJNC+fZE8q+
 9tUMboKYeImJqHqvQjO1HbOklQjch9ZqmVgCi7znu7S5upeiFRyPK/aGlKPc3EYpsPSmm8
 nSiLYLZHlY50nw+NWZFmtHimnadlH7E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796837284;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=+k0TxfdPme4ydYx6IA4svBYPgYpDKLPxChUWPvUZz5E=;
 b=iT5k4JJp0MQaStdidV2Sok1nEUYUxJKFmjDKAQfDBVD5j7pRzDCJcF+Gn874PEhPVFslH5
 9vGQwnvo86VnhtBg==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=NsjjWUiP;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=iT5k4JJp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796837284; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=+k0TxfdPme4ydYx6IA4svBYPgYpDKLPxChUWPvUZz5E=;
 b=NsjjWUiP/8UbK6RSPTaZAhQs6rTz8v+DzokGE+X/A9r6zKZeInPtzC5mS0WvJNC+fZE8q+
 9tUMboKYeImJqHqvQjO1HbOklQjch9ZqmVgCi7znu7S5upeiFRyPK/aGlKPc3EYpsPSmm8
 nSiLYLZHlY50nw+NWZFmtHimnadlH7E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796837284;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=+k0TxfdPme4ydYx6IA4svBYPgYpDKLPxChUWPvUZz5E=;
 b=iT5k4JJp0MQaStdidV2Sok1nEUYUxJKFmjDKAQfDBVD5j7pRzDCJcF+Gn874PEhPVFslH5
 9vGQwnvo86VnhtBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BC90F134C6;
 Wed,  9 Dec 2026 17:28:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 3tqKFaOPGWs1ewAAD6G6ig
 (envelope-from <farosas@suse.de>); Wed, 09 Dec 2026 17:28:03 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Peter Xu <peterx@redhat.com>, qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, =?utf-8?Q?Daniel_P_=2E?=
 =?utf-8?Q?_Berrang=C3=A9?=
 <berrange@redhat.com>, Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 05/21] migration/postcopy: Postpone dest resume path
 main channel process
In-Reply-To: <20261207191644.1521268-6-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
 <20261207191644.1521268-6-peterx@redhat.com>
Date: Wed, 09 Dec 2026 14:27:57 -0300
Message-ID: <878q1yl5ya.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Queue-Id: 5286122163
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-13.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; ARC_NA(0.00)[]; RCPT_COUNT_SEVEN(0.00)[9];
 MID_RHS_MATCH_FROM(0.00)[]; MIME_TRACE(0.00)[0:+];
 MISSING_XM_UA(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 RCVD_TLS_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 TO_DN_SOME(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -13.51
Received-SPF: pass client-ip=195.135.223.130; envelope-from=farosas@suse.de;
 helo=smtp-out1.suse.de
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

> Delay it until postcopy_pause_incoming(), so as to leave room for adding
> the handshake logic soon.
>
> Signed-off-by: Peter Xu <peterx@redhat.com>
> ---
>  migration/migration.c | 8 --------
>  migration/savevm.c    | 8 ++++++++
>  2 files changed, 8 insertions(+), 8 deletions(-)
>
> diff --git a/migration/migration.c b/migration/migration.c
> index 6457d8025a..76a798f1c9 100644
> --- a/migration/migration.c
> +++ b/migration/migration.c
> @@ -919,14 +919,6 @@ static bool postcopy_try_recover(void)
>      if (mis->state == MIGRATION_STATUS_POSTCOPY_PAUSED) {
>          /* Resumed from a paused postcopy migration */
>  
> -        /* This should be set already in migration_incoming_setup() */
> -        assert(mis->from_src_file);
> -        /* Postcopy has standalone thread to do vm load */
> -        qemu_file_set_blocking(mis->from_src_file, true, &error_abort);
> -
> -        /* Re-configure the return path */
> -        mis->to_src_file = qemu_file_get_return_path(mis->from_src_file);
> -
>          migrate_set_state(&mis->state, MIGRATION_STATUS_POSTCOPY_PAUSED,
>                            MIGRATION_STATUS_POSTCOPY_RECOVER);

migration_postcopy_is_alive() now returns true with
mis->to_src_file=NULL, this could maybe cause issues with
qmp_migrate_pause() or cleanup routines. I haven't found a concrete
issue yet, so just a heads up.

>  
> diff --git a/migration/savevm.c b/migration/savevm.c
> index fe94ba96e4..961b1e8da9 100644
> --- a/migration/savevm.c
> +++ b/migration/savevm.c
> @@ -3024,6 +3024,14 @@ static bool postcopy_pause_incoming(MigrationIncomingState *mis)
>  
>      trace_postcopy_pause_incoming_continued();
>  
> +    /* This should be set already in migration_incoming_setup() */
> +    assert(mis->from_src_file);
> +    /* Postcopy has standalone thread to do vm load */
> +    qemu_file_set_blocking(mis->from_src_file, true, &error_abort);
> +
> +    /* Re-configure the return path */
> +    mis->to_src_file = qemu_file_get_return_path(mis->from_src_file);
> +
>      return true;
>  }

Reviewed-by: Fabiano Rosas <farosas@suse.de>

