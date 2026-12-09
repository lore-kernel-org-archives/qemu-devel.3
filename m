Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA855606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=z+/g1nv9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wTlX75jx;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=z+/g1nv9;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wTlX75jx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbJmc-0000tF-9u; Wed, 09 Dec 2026 10:40:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xbJmY-0000rv-Mo
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 10:40:40 -0500
Received: from smtp-out2.suse.de ([195.135.223.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xbJmW-0001WK-JZ
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 10:40:38 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 094601FBA8;
 Wed,  9 Dec 2026 15:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796830835; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=gwDre1YDx3ee87ECHynZHcoXAb2mV5YA+/5s8lPITBc=;
 b=z+/g1nv9KWpmbzLT92++e2bDuEc/oBYZo4oLzyIba5eHHqREkNbVFpPtmMtxG+O2IIBLNg
 Pn64GcRGEjoXX1f18+MEQfL5pS1B/HLB88PkefYT83PTfyeew7L/MLC/NsLNuVaH6bzds4
 OXU5XG1kwQMEN9LWuA07Nxa5oNB4lsg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796830835;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=gwDre1YDx3ee87ECHynZHcoXAb2mV5YA+/5s8lPITBc=;
 b=wTlX75jxwppwrqqj7UGxLKEEtKpOioir+gh2Ie8hTdkoINeThFMr2wvZ2YkqrmWTNAKr4H
 0nNNq1fFIMFeK8BA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1796830835; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=gwDre1YDx3ee87ECHynZHcoXAb2mV5YA+/5s8lPITBc=;
 b=z+/g1nv9KWpmbzLT92++e2bDuEc/oBYZo4oLzyIba5eHHqREkNbVFpPtmMtxG+O2IIBLNg
 Pn64GcRGEjoXX1f18+MEQfL5pS1B/HLB88PkefYT83PTfyeew7L/MLC/NsLNuVaH6bzds4
 OXU5XG1kwQMEN9LWuA07Nxa5oNB4lsg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1796830835;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=gwDre1YDx3ee87ECHynZHcoXAb2mV5YA+/5s8lPITBc=;
 b=wTlX75jxwppwrqqj7UGxLKEEtKpOioir+gh2Ie8hTdkoINeThFMr2wvZ2YkqrmWTNAKr4H
 0nNNq1fFIMFeK8BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 733AD134C6;
 Wed,  9 Dec 2026 15:40:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id FOSMA3J2GWvBDAAAD6G6ig
 (envelope-from <farosas@suse.de>); Wed, 09 Dec 2026 15:40:34 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Peter Xu <peterx@redhat.com>, qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, =?utf-8?Q?Daniel_P_=2E?=
 =?utf-8?Q?_Berrang=C3=A9?=
 <berrange@redhat.com>, Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 03/21] migration/postcopy: Convert
 postcopy_do_resume() to take errp
In-Reply-To: <20261207191644.1521268-4-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
 <20261207191644.1521268-4-peterx@redhat.com>
Date: Wed, 09 Dec 2026 12:40:27 -0300
Message-ID: <87ecbqlaxg.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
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

> Simple refactor to make it take an Error**.  No functional change intended.
>
> Signed-off-by: Peter Xu <peterx@redhat.com>
> ---
>  migration/migration.c | 23 ++++++++++++-----------
>  1 file changed, 12 insertions(+), 11 deletions(-)
>
> diff --git a/migration/migration.c b/migration/migration.c
> index 2b420c2140..28a3eeb330 100644
> --- a/migration/migration.c
> +++ b/migration/migration.c
> @@ -3107,7 +3107,7 @@ static bool migration_outgoing_resume(MigrationState *s, Error **errp)
>  }
>  
>  /* Return zero if success, or <0 for error */
> -static int postcopy_do_resume(MigrationState *s)
> +static bool postcopy_do_resume(MigrationState *s, Error **errp)
>  {
>      int ret;
>  
> @@ -3117,9 +3117,8 @@ static int postcopy_do_resume(MigrationState *s)
>       */
>      ret = qemu_savevm_state_resume_prepare(s);
>      if (ret) {
> -        error_report("%s: resume_prepare() failure detected: %d",
> -                     __func__, ret);
> -        return ret;
> +        error_setg(errp, "resume_prepare() failure detected: %d", ret);
> +        return false;
>      }
>  
>      /*
> @@ -3131,9 +3130,9 @@ static int postcopy_do_resume(MigrationState *s)
>       */
>      ret = postcopy_preempt_establish_channel(s);
>      if (ret) {
> -        error_report("%s: postcopy_preempt_establish_channel(): %d",
> -                     __func__, ret);
> -        return ret;
> +        error_setg(errp, "postcopy_preempt_establish_channel() fail: %d",
> +                   ret);
> +        return false;
>      }
>  
>      /*
> @@ -3142,11 +3141,11 @@ static int postcopy_do_resume(MigrationState *s)
>       */
>      ret = postcopy_resume_handshake(s);
>      if (ret) {
> -        error_report("%s: handshake failed: %d", __func__, ret);
> -        return ret;
> +        error_setg(errp, "handshake failed: %d", ret);

!!! There's already a handshake!

> +        return false;
>      }
>  
> -    return 0;
> +    return true;
>  }
>  
>  /*
> @@ -3203,10 +3202,11 @@ static MigThrError postcopy_pause(MigrationState *s)
>          } while (postcopy_is_paused(s->state));
>  
>          if (s->state == MIGRATION_STATUS_POSTCOPY_RECOVER) {
> +            Error *local_err = NULL;
>              /* Woken up by a recover procedure. Give it a shot */
>  
>              /* Do the resume logic */
> -            if (postcopy_do_resume(s) == 0) {
> +            if (postcopy_do_resume(s, &local_err)) {
>                  /* Let's continue! */
>                  trace_postcopy_pause_continued();
>                  return MIG_THR_ERR_RECOVERED;
> @@ -3216,6 +3216,7 @@ static MigThrError postcopy_pause(MigrationState *s)
>                   * pause again. Pause is always better than throwing
>                   * data away.
>                   */
> +                error_report_err(local_err);
>                  continue;
>              }
>          } else {

Reviewed-by: Fabiano Rosas <farosas@suse.de>

