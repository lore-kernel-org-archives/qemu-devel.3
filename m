Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC47606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=AP5DydjC;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=5nVAkxA6;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=N/KS27Lq;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kBP8nUVH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeeEk-0005g8-Vg; Fri, 18 Dec 2026 15:07:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>)
 id 1xeeEf-0005fp-NV; Fri, 18 Dec 2026 15:07:25 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>)
 id 1xeeEc-00073t-Ak; Fri, 18 Dec 2026 15:07:24 -0500
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id C7DEB1FBA5;
 Fri, 18 Dec 2026 20:07:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797624438; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3FFJT3sN70+4YIDqAjxpyt4gxRdRvLCYV3y0KaqQMak=;
 b=AP5DydjCg6tVuiox3NaOFHo6j4OsiXk1Exc0qw3ryGFreC/SOksKFgAVaVfM/RibhSfO70
 UfPvhLS5naExcL9aDTKWsh7bIRicoeRjbJzm9tMjXUT6fGVtJ/lhERU1IKNLvja41LksoZ
 WGT6iZaC6WTYjz5IKDFaw1qXJgqvSH0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797624438;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3FFJT3sN70+4YIDqAjxpyt4gxRdRvLCYV3y0KaqQMak=;
 b=5nVAkxA6ouIAaCnehlVlhZfZGJjY9oIbj9PKMo0q6sIwqbcTqgvJv0QzaSAaNgp4aFGxtF
 I42EGhbBAe+h48AA==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b="N/KS27Lq";
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=kBP8nUVH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797624436; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3FFJT3sN70+4YIDqAjxpyt4gxRdRvLCYV3y0KaqQMak=;
 b=N/KS27LqamIU457ly8mzyPwWKa9XxMFv5Zk29Zd0HBB8trWV5HJjX5OtW2m9EJ61imVqzJ
 f+5QvTqtxD4Auwx2LFVRzuOUQD74Nc0t7qbv3xqraMCbV9hYG0bNT292DwuukEPCp4HyU7
 GbN2rdf6SC9GfR/Aof1zdB+6ecVc4uU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797624436;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3FFJT3sN70+4YIDqAjxpyt4gxRdRvLCYV3y0KaqQMak=;
 b=kBP8nUVHPP9k3X7icWyfsAmcwQD7MX8idQuscEo+GK0pVGNQIW/mwfxBtgNFmxaljTZHR6
 uLnUYzEVScSSZdBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 54EA21348F;
 Fri, 18 Dec 2026 20:07:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id AUOTN3OSJWuOQgAAD6G6ig
 (envelope-from <farosas@suse.de>); Fri, 18 Dec 2026 20:07:16 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Yanfei Xu <yanfei.xu@bytedance.com>, qemu-devel@nongnu.org
Cc: peterx@redhat.com, isyanfei.xu@gmail.com, Yanfei Xu
 <yanfei.xu@bytedance.com>, qemu-stable@nongnu.org
Subject: Re: [PATCH] migration/multifd: Unblock receive synchronization on
 thread exit
In-Reply-To: <20261217112024.1989663-1-yanfei.xu@bytedance.com>
References: <20261217112024.1989663-1-yanfei.xu@bytedance.com>
Date: Fri, 18 Dec 2026 17:07:13 -0300
Message-ID: <87y09mtksu.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Queue-Id: C7DEB1FBA5
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-8.21 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 SEM_URIBL(3.50)[bytedance.com:email];
 BAYES_HAM(-3.00)[100.00%]; SUSPICIOUS_RECIPS(1.50)[];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; BAD_REP_POLICIES(0.10)[];
 MIME_GOOD(-0.10)[text/plain]; MX_GOOD(-0.01)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; MIME_TRACE(0.00)[0:+];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 TO_DN_SOME(0.00)[];
 R_DKIM_ALLOW(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 ARC_NA(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FREEMAIL_ENVRCPT(0.00)[gmail.com]; DKIM_TRACE(0.00)[suse.de:+];
 RCVD_TLS_ALL(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 FREEMAIL_CC(0.00)[redhat.com,gmail.com,bytedance.com,nongnu.org];
 MID_RHS_MATCH_FROM(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 TAGGED_RCPT(0.00)[]; RCPT_COUNT_FIVE(0.00)[6];
 MISSING_XM_UA(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim, bytedance.com:email,
 imap1.dmz-prg2.suse.org:helo, imap1.dmz-prg2.suse.org:rdns, nongnu.org:email]
X-Spam-Score: -8.21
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

"Yanfei Xu" <yanfei.xu@bytedance.com> writes:

> During migration cancellation, a receive thread can exit on EOF before
> reaching SYNC. Without its notification, the destination can remain
> blocked in multifd_recv_sync_main() indefinitely.
>

I don't see it. Could you clarify which window is this? Why is the
incoming side cleanup not kicking the main thread?

> Wake the main thread on receive thread exit and propagate a sync failure
> through RAM loading. Check the exit flag before releasing the channels so
> that normal EOF after the final SYNC remains valid.
>
> Fixes: 8b2db7f5fd95 ("migration: Start sending messages")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Yanfei Xu <yanfei.xu@bytedance.com>
> ---
>  migration/multifd.c | 28 ++++++++++++++++++++++++----
>  migration/multifd.h |  2 +-
>  migration/ram.c     |  8 ++++----
>  3 files changed, 29 insertions(+), 9 deletions(-)
>
> diff --git a/migration/multifd.c b/migration/multifd.c
> index 503014f76b..013f2cb11d 100644
> --- a/migration/multifd.c
> +++ b/migration/multifd.c
> @@ -90,6 +90,8 @@ struct {
>      /* global number of generated multifd packets */
>      uint64_t packet_num;
>      int exiting;
> +    /* Set atomically when any receive thread exits, including normal EOF. */
> +    bool thread_exit;
>      /* multifd ops */
>      const MultiFDMethods *ops;
>  } *multifd_recv_state;
> @@ -1172,14 +1174,14 @@ void multifd_recv_cleanup(void)
>      multifd_recv_cleanup_state();
>  }
>  
> -void multifd_recv_sync_main(void)
> +int multifd_recv_sync_main(void)
>  {
>      int thread_count = migrate_multifd_channels();
>      bool file_based = !multifd_use_packets();
>      int i;
>  
>      if (!migrate_multifd()) {
> -        return;
> +        return 0;
>      }
>  
>      /*
> @@ -1207,6 +1209,16 @@ void multifd_recv_sync_main(void)
>      for (i = 0; i < thread_count; i++) {
>          trace_multifd_recv_sync_main_wait(i);
>          qemu_sem_wait(&multifd_recv_state->sem_sync);
> +
> +        /* A notification can also come from an exiting thread. */
> +        if (qatomic_read(&multifd_recv_state->thread_exit)) {
> +            error_report("multifd: receive thread exited before "
> +                         "synchronization completed");
> +            return -EIO;
> +        }
> +        if (multifd_recv_should_exit()) {
> +            return -EIO;
> +        }
>      }
>  
>      if (file_based) {
> @@ -1214,11 +1226,13 @@ void multifd_recv_sync_main(void)
>           * For file-based loading is done in one iteration. We're
>           * done.
>           */
> -        return;
> +        return 0;
>      }
>  
>      /*
> -     * Sync done. Release the channels for the next iteration.
> +     * Sync done. Release the channels for the next iteration. Do not check
> +     * thread_exit after this point: a released channel may see a normal
> +     * EOF after the final SYNC.

Final sync?

>       */
>      for (i = 0; i < thread_count; i++) {
>          MultiFDRecvParams *p = &multifd_recv_state->params[i];
> @@ -1232,6 +1246,8 @@ void multifd_recv_sync_main(void)
>          qemu_sem_post(&p->sem_sync);
>      }
>      trace_multifd_recv_sync_main(multifd_recv_state->packet_num);
> +
> +    return 0;
>  }
>  
>  static int multifd_device_state_recv(MultiFDRecvParams *p, Error **errp)
> @@ -1449,6 +1465,10 @@ static void *multifd_recv_thread(void *opaque)
>          multifd_recv_terminate_threads(local_err);
>      }
>  
> +    /* Wake the main thread if it is waiting for this channel to sync. */
> +    qatomic_set(&multifd_recv_state->thread_exit, true);
> +    qemu_sem_post(&multifd_recv_state->sem_sync);
> +
>      rcu_unregister_thread();
>      trace_multifd_recv_thread_end(p->id, p->packets_recved);
>  
> diff --git a/migration/multifd.h b/migration/multifd.h
> index fbc35702b0..65ba979992 100644
> --- a/migration/multifd.h
> +++ b/migration/multifd.h
> @@ -43,7 +43,7 @@ void multifd_recv_cleanup(void);
>  void multifd_recv_shutdown(void);
>  bool multifd_recv_all_channels_created(void);
>  bool multifd_recv_new_channel(QIOChannel *ioc, Error **errp);
> -void multifd_recv_sync_main(void);
> +int multifd_recv_sync_main(void);
>  int multifd_send_sync_main(MultiFDSyncReq req);
>  bool multifd_queue_page(RAMBlock *block, ram_addr_t offset);
>  bool multifd_recv(void);
> diff --git a/migration/ram.c b/migration/ram.c
> index e6db3bf523..e3c699a69f 100644
> --- a/migration/ram.c
> +++ b/migration/ram.c
> @@ -4485,8 +4485,8 @@ static int ram_load_precopy(QEMUFile *f)
>               * (including all the guest memory pages within) are fully
>               * loaded after this sync returns.
>               */
> -            if (migrate_mapped_ram()) {
> -                multifd_recv_sync_main();
> +            if (migrate_mapped_ram() && !ret) {
> +                ret = multifd_recv_sync_main();
>              }
>              break;
>  
> @@ -4513,7 +4513,7 @@ static int ram_load_precopy(QEMUFile *f)
>              }
>              break;
>          case RAM_SAVE_FLAG_MULTIFD_FLUSH:
> -            multifd_recv_sync_main();
> +            ret = multifd_recv_sync_main();
>              break;
>          case RAM_SAVE_FLAG_EOS:
>              /* normal exit */
> @@ -4524,7 +4524,7 @@ static int ram_load_precopy(QEMUFile *f)
>                   * parsing ramblocks. Always ignore EOS for it.
>                   */
>                  !migrate_mapped_ram()) {
> -                multifd_recv_sync_main();
> +                ret = multifd_recv_sync_main();
>              }
>              break;
>          case RAM_SAVE_FLAG_HOOK:

