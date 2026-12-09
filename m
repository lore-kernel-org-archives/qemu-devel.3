Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395C4606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=izyY8mHq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=btoaHDIr;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=izyY8mHq;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=btoaHDIr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbKCl-0006ux-8c; Wed, 09 Dec 2026 11:07:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xbKCj-0006uH-ED
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 11:07:41 -0500
Received: from smtp-out2.suse.de ([195.135.223.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xbKCg-0004E8-TI
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 11:07:40 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id B70301FDA2;
 Wed,  9 Dec 2026 16:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796832456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=9Or/aQRj0AZpj9W/mrp1TSV3dLPgr5meLtdq8/SGhHU=;
 b=izyY8mHqvKjd1ZnsX7vEbM1scKXbZyPoJPs9RU1J5ZqullFZDrdy5MNvhfehQjjEpTU2ww
 CH/6mHB5SjyjVZ7gn3wGTA8BeywFjeedtJ/pCU+tDHk5OsGWc97eMOdo1ho5PP7AzBijIm
 rW6vXBupe1p8Z3nQaqwo0FGL6Umb8xo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796832456;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=9Or/aQRj0AZpj9W/mrp1TSV3dLPgr5meLtdq8/SGhHU=;
 b=btoaHDIri5/RrFfJ1sZ9m2uCAtU19b2bC4PIXDs3muUYPPxrtO9ltaWGvRb0k6PlHPloB0
 SVx8wY1QAd2NlkBw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796832456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=9Or/aQRj0AZpj9W/mrp1TSV3dLPgr5meLtdq8/SGhHU=;
 b=izyY8mHqvKjd1ZnsX7vEbM1scKXbZyPoJPs9RU1J5ZqullFZDrdy5MNvhfehQjjEpTU2ww
 CH/6mHB5SjyjVZ7gn3wGTA8BeywFjeedtJ/pCU+tDHk5OsGWc97eMOdo1ho5PP7AzBijIm
 rW6vXBupe1p8Z3nQaqwo0FGL6Umb8xo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796832456;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=9Or/aQRj0AZpj9W/mrp1TSV3dLPgr5meLtdq8/SGhHU=;
 b=btoaHDIri5/RrFfJ1sZ9m2uCAtU19b2bC4PIXDs3muUYPPxrtO9ltaWGvRb0k6PlHPloB0
 SVx8wY1QAd2NlkBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 25E35134C6;
 Wed,  9 Dec 2026 16:07:35 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id yelOLMd8GWuNKAAAD6G6ig
 (envelope-from <farosas@suse.de>); Wed, 09 Dec 2026 16:07:35 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Peter Xu <peterx@redhat.com>, qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, =?utf-8?Q?Daniel_P_=2E?=
 =?utf-8?Q?_Berrang=C3=A9?=
 <berrange@redhat.com>, Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 04/21] migration/postcopy: Move resume path main
 channel setup to thread
In-Reply-To: <20261207191644.1521268-5-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
 <20261207191644.1521268-5-peterx@redhat.com>
Date: Wed, 09 Dec 2026 13:07:33 -0300
Message-ID: <87bj6ul9oa.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Spamd-Result: default: False [-13.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; MIME_TRACE(0.00)[0:+];
 MISSING_XM_UA(0.00)[]; RCPT_COUNT_SEVEN(0.00)[9];
 MID_RHS_MATCH_FROM(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FROM_HAS_DN(0.00)[]; TO_DN_SOME(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.30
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

> Postpone the main channel operations (including return path re-init) into
> the migration thread, paving way for handshake to happen for resume.
>
> Now migration_outgoing_resume() can't fail, remove Error** and retval.
>
> Signed-off-by: Peter Xu <peterx@redhat.com>
> ---
>  migration/migration.c | 26 +++++++++-----------------
>  1 file changed, 9 insertions(+), 17 deletions(-)
>
> diff --git a/migration/migration.c b/migration/migration.c
> index 28a3eeb330..6457d8025a 100644
> --- a/migration/migration.c
> +++ b/migration/migration.c
> @@ -3075,19 +3075,10 @@ static int postcopy_resume_handshake(MigrationState *s)
>      return -1;
>  }
>  
> -static bool migration_outgoing_resume(MigrationState *s, Error **errp)
> +static void migration_outgoing_resume(MigrationState *s)
>  {
> -    ERRP_GUARD();
> -
>      /* Resume only happens with postcopy */
> -    migration_rate_set(migrate_max_postcopy_bandwidth());
> -
> -    if (!qemu_file_set_blocking(s->to_dst_file, true, errp)) {
> -        return false;
> -    }
> -
>      assert(migrate_postcopy_ram());
> -    open_return_path_on_source(s);
>  
>      /*
>       * This needs to be done before resuming a postcopy.  Note: for newer
> @@ -3102,8 +3093,6 @@ static bool migration_outgoing_resume(MigrationState *s, Error **errp)
>      migrate_set_state(&s->state, MIGRATION_STATUS_POSTCOPY_RECOVER_SETUP,
>                        MIGRATION_STATUS_POSTCOPY_RECOVER);
>      qemu_sem_post(&s->postcopy_pause_sem);
> -
> -    return true;
>  }
>  
>  /* Return zero if success, or <0 for error */
> @@ -3111,6 +3100,13 @@ static bool postcopy_do_resume(MigrationState *s, Error **errp)
>  {
>      int ret;
>  
> +    if (!qemu_file_set_blocking(s->to_dst_file, true, errp)) {
> +        return false;
> +    }

Could we put this in migration_outgoing_setup()? I don't see a benefit
in allowing a gap between setting the file and making it blocking.

> +
> +    migration_rate_set(migrate_max_postcopy_bandwidth());
> +    open_return_path_on_source(s);

If we open RP here then:

- it needs to take the qemu_file_lock because migration_cancel() also
takes it.

- if the qemu_file_set_blocking above fails then the upper level loops
and we try to close an RP that was never opened.

I think it's best to leave this call out of the migration
thread. Currently, the postcopy_pause() routine does teardown of the RP
and QEMUFiles and waits at postcopy_pause_sem, after which everything is
ready to go again. With this change, some things are ready to go, some
still need to be setup.

> +
>      /*
>       * Call all the resume_prepare() hooks, so that modules can be
>       * ready for the migration resume.
> @@ -4098,10 +4094,7 @@ void migration_start_outgoing(MigrationState *s)
>      Error *local_err = NULL;
>  
>      if (s->state == MIGRATION_STATUS_POSTCOPY_RECOVER_SETUP) {
> -        if (!migration_outgoing_resume(s, &local_err)) {
> -            goto fail;
> -        }
> -        /* If resume succeeded, we're done */
> +        migration_outgoing_resume(s);
>          return;
>      }
>  
> @@ -4114,7 +4107,6 @@ void migration_start_outgoing(MigrationState *s)
>          return;
>      }
>  
> -fail:
>      migration_connect_error_propagate(s, local_err);
>      if (s->error) {
>          error_report_err(error_copy(s->error));

