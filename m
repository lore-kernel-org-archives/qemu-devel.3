Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9D2606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=a8WSOKXD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1hS1SmdE;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=a8WSOKXD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1hS1SmdE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbJh8-0008Cq-9j; Wed, 09 Dec 2026 10:35:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xbJh6-0008CW-EQ
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 10:35:00 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xbJh4-0005Lg-JB
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 10:35:00 -0500
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 892731FA8F;
 Wed,  9 Dec 2026 15:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796830494; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Ztcy+StqVSJXIElz4xpUJLp6X8Sud2yd2lGoV/Pm4m4=;
 b=a8WSOKXDyOJ4zNAUNF00FkggznAuZJk92alYnQeQG5bD+3kSZoyFrHbcjoHFFWUdMW7ZGe
 fkoKyfPQqBnDbwWFyORYd76yi3RZ/k9zY/wCLEP7Bi9//0ZONxZX1FbFnA2LhZ2bIOfJ0j
 MHtnQqRwVWXwKY1spz+PswUEzLdK930=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796830494;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Ztcy+StqVSJXIElz4xpUJLp6X8Sud2yd2lGoV/Pm4m4=;
 b=1hS1SmdEPabxUYeu/PWRrvKNAWM8nauRq/AMCY3ktv9S/rZboC6WVfDxJKUnSsGf0ODAIB
 j3ybKc7kJw3Jx/AA==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=a8WSOKXD;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=1hS1SmdE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796830494; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Ztcy+StqVSJXIElz4xpUJLp6X8Sud2yd2lGoV/Pm4m4=;
 b=a8WSOKXDyOJ4zNAUNF00FkggznAuZJk92alYnQeQG5bD+3kSZoyFrHbcjoHFFWUdMW7ZGe
 fkoKyfPQqBnDbwWFyORYd76yi3RZ/k9zY/wCLEP7Bi9//0ZONxZX1FbFnA2LhZ2bIOfJ0j
 MHtnQqRwVWXwKY1spz+PswUEzLdK930=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796830494;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Ztcy+StqVSJXIElz4xpUJLp6X8Sud2yd2lGoV/Pm4m4=;
 b=1hS1SmdEPabxUYeu/PWRrvKNAWM8nauRq/AMCY3ktv9S/rZboC6WVfDxJKUnSsGf0ODAIB
 j3ybKc7kJw3Jx/AA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F19A6134C6;
 Wed,  9 Dec 2026 15:34:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id XaJjIh11GWsVBwAAD6G6ig
 (envelope-from <farosas@suse.de>); Wed, 09 Dec 2026 15:34:53 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Peter Xu <peterx@redhat.com>, qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, =?utf-8?Q?Daniel_P_=2E?=
 =?utf-8?Q?_Berrang=C3=A9?=
 <berrange@redhat.com>, Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 02/21] migration: Split migration_start_outgoing()
 logic into two parts
In-Reply-To: <20261207191644.1521268-3-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
 <20261207191644.1521268-3-peterx@redhat.com>
Date: Wed, 09 Dec 2026 12:34:51 -0300
Message-ID: <87h5gmlb6s.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Queue-Id: 892731FA8F
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-13.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[];
 RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from]; 
 RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[];
 RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
 MIME_TRACE(0.00)[0:+]; MISSING_XM_UA(0.00)[];
 RCPT_COUNT_SEVEN(0.00)[9]; RCVD_TLS_ALL(0.00)[];
 TO_DN_SOME(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; MID_RHS_MATCH_FROM(0.00)[];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -13.51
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

> Split it into two pieces:
>
> a) migration_outgoing_setup_qemufiles(), responsible for setting up
>    qemufiles and throttle values
>
> b) migration_outgoing_kickoff(), responsible for finally do the rest things
>    and kickoff the thread
>
> I did such a split not only I want to separate the channel operations so
> it's better readable, but also paving way for handshake, because for a
> handshake process, it'll be bi-directional, so we can't handover ownership
> of the other qemufile to return path yet.  We need full ownership of the
> iochannel.
>
> It means, for handshake, we need to do b) first, do whatever handshake
> procedure we want, then do a) finally.
>
> There might be slight reorder of what we do in migration_start_outgoing()
> helper, but no user-visible functional change intended (aka, the re-order
> shouldn't matter).
>
> Signed-off-by: Peter Xu <peterx@redhat.com>
> ---
>  migration/migration.c | 80 ++++++++++++++++++++++++++++---------------
>  1 file changed, 52 insertions(+), 28 deletions(-)
>
> diff --git a/migration/migration.c b/migration/migration.c
> index bfb62a837e..2b420c2140 100644
> --- a/migration/migration.c
> +++ b/migration/migration.c
> @@ -3749,6 +3749,28 @@ static void qemu_savevm_wait_unplug(MigrationState *s, int old_state,
>      }
>  }
>  
> +static bool migration_outgoing_setup_qemufiles(MigrationState *s, Error **errp)
> +{
> +    ERRP_GUARD();

Not needed.

> +
> +    migration_rate_set(migrate_max_bandwidth());

This line feels out of place, the bandwidth is independent from
QEMUFile.

> +
> +    if (!qemu_file_set_blocking(s->to_dst_file, true, errp)) {
> +        return false;
> +    }
> +
> +    /*
> +     * Open the return path. For postcopy, it is used exclusively. For

s/exclusively/unconditionally/ ?

> +     * precopy, only if user specified "return-path" capability would

I think we can stop the sentence at "capability" and drop the rest.

> +     * QEMU uses the return path.
> +     */
> +    if (migrate_postcopy_ram() || migrate_return_path()) {
> +        open_return_path_on_source(s);
> +    }
> +
> +    return true;
> +}
> +
>  /*
>   * Master migration thread on the source VM.
>   * It drives the migration and pumps the data down the outgoing channel.
> @@ -4031,43 +4053,22 @@ done:
>      return NULL;
>  }
>  
> -void migration_start_outgoing(MigrationState *s)
> +static bool migration_outgoing_kickoff(MigrationState *s, Error **errp)
>  {
> -    Error *local_err = NULL;
>      int ret;

ret could go into migrate_mode_is_cpr() block below. Up to you.

>  
> -    if (s->state == MIGRATION_STATUS_POSTCOPY_RECOVER_SETUP) {
> -        if (!migration_outgoing_resume(s, &local_err)) {
> -            goto fail;
> -        }
> -        /* If resume succeeded, we're done */
> -        return;
> -    }
> +    ERRP_GUARD();

Not needed.

>  
>      /* Notify before starting migration thread */
> -    if (migration_call_notifiers(MIG_EVENT_SETUP, &local_err)) {
> -        goto fail;
> -    }
> -
> -    migration_rate_set(migrate_max_bandwidth());
> -    if (!qemu_file_set_blocking(s->to_dst_file, true, &local_err)) {
> -        goto fail;
> -    }
> -
> -    /*
> -     * Open the return path. For postcopy, it is used exclusively. For
> -     * precopy, only if user specified "return-path" capability would
> -     * QEMU uses the return path.
> -     */
> -    if (migrate_postcopy_ram() || migrate_return_path()) {
> -        open_return_path_on_source(s);
> +    if (migration_call_notifiers(MIG_EVENT_SETUP, errp)) {
> +        return false;
>      }
>  
>      if (migrate_mode_is_cpr()) {
>          ret = migration_stop_vm(s, RUN_STATE_FINISH_MIGRATE);
>          if (ret < 0) {
> -            error_setg(&local_err, "migration_stop_vm failed, error %d", -ret);
> -            goto fail;
> +            error_setg(errp, "migration_stop_vm failed, error %d", -ret);
> +            return false;
>          }
>      }
>  
> @@ -4087,7 +4088,30 @@ void migration_start_outgoing(MigrationState *s)
>                  migration_thread, s, QEMU_THREAD_JOINABLE);
>      }
>      s->migration_thread_running = true;
> -    return;
> +
> +    return true;
> +}
> +
> +void migration_start_outgoing(MigrationState *s)
> +{
> +    Error *local_err = NULL;
> +
> +    if (s->state == MIGRATION_STATUS_POSTCOPY_RECOVER_SETUP) {
> +        if (!migration_outgoing_resume(s, &local_err)) {
> +            goto fail;
> +        }
> +        /* If resume succeeded, we're done */
> +        return;
> +    }
> +
> +    if (!migration_outgoing_setup_qemufiles(s, &local_err)) {
> +        goto fail;
> +    }
> +
> +    if (migration_outgoing_kickoff(s, &local_err)) {
> +        /* If succeeded, we're done; otherwise, fallthrough */
> +        return;
> +    }
>  
>  fail:
>      migration_connect_error_propagate(s, local_err);

