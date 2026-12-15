Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05EFF606A322
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=eNb8A9dA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7TADyLjU;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=B2sSByGH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EakgcEw2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUZ1-0006ca-8H; Tue, 15 Dec 2026 10:35:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xdUYu-0006ap-O9
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:35:33 -0500
Received: from smtp-out1.suse.de ([195.135.223.130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xdUYt-0001KH-68
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:35:32 -0500
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id E274C22753;
 Tue, 15 Dec 2026 15:35:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797348929; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=K1erIh3I2H7ZhRa8O96YV4O0httZp+WFIIKqQazgH9Y=;
 b=eNb8A9dAMhn5qKwycBI38T2+4kgwrHVlTLR61+MmjCc4gtO5mb4RwueTlBu3y8xrrANjOF
 LRFJQ6/pPRw+AtjrukEREQNCbmAZ9jdap31xIRV2zLbMn22I4UEa4uH/Zz6wvVwWvBoEoW
 VDxNqFuVR42m5Re02Oo9OjnG9u/NPhU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797348929;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=K1erIh3I2H7ZhRa8O96YV4O0httZp+WFIIKqQazgH9Y=;
 b=7TADyLjUpRg/RpAxt+v+X633W8EFlrL+T6EmrSEjRIQibzZ7wdPgITj5zCjv0qnZVffkUx
 06guhfLMcZaOCuCQ==
Authentication-Results: smtp-out1.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=B2sSByGH;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=EakgcEw2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797348927; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=K1erIh3I2H7ZhRa8O96YV4O0httZp+WFIIKqQazgH9Y=;
 b=B2sSByGHOeHoV5dA9ecoqJqEXU8dtfMxI389G/qCmaA+Jlgwrs6z2lcmPLltRFnJYeeQd8
 jlMWb4YhdUkOCd3VWOq1/RtiZ4WmMZePcm3ehTgh6jcmxHlUaoqR4m48o6RCvAs9lxhSFm
 aAPeuc+rTs71U8suFHQie9I7ZMZXNMg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797348927;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=K1erIh3I2H7ZhRa8O96YV4O0httZp+WFIIKqQazgH9Y=;
 b=EakgcEw2k+cB6gw5PL4/hI3K1phKW1L+XGxH2Itnogc8ZqXdbLQ+rnvGyWnfJR/6CpHTtn
 /QLHNL55JVfI37BA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DB87E13518;
 Tue, 15 Dec 2026 15:35:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id mqwoHT5eIWs7IwAAD6G6ig
 (envelope-from <farosas@suse.de>); Tue, 15 Dec 2026 15:35:26 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Peter Xu <peterx@redhat.com>, qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, =?utf-8?Q?Daniel_P_=2E?=
 =?utf-8?Q?_Berrang=C3=A9?=
 <berrange@redhat.com>, Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 06/21] migration/postcopy: postcopy_pause_incoming()
 works without rp
In-Reply-To: <20261207191644.1521268-7-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
 <20261207191644.1521268-7-peterx@redhat.com>
Date: Tue, 15 Dec 2026 12:35:24 -0300
Message-ID: <877bhablqb.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Queue-Id: E274C22753
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[];
 MISSING_XM_UA(0.00)[]; RCPT_COUNT_SEVEN(0.00)[9];
 TO_DN_SOME(0.00)[]; MIME_TRACE(0.00)[0:+];
 MID_RHS_MATCH_FROM(0.00)[]; RCVD_TLS_ALL(0.00)[];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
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

> Let's pave way for when a resume handshake may fail, where rp may not be
> armed yet.  No functional change intended for now.
>
> Signed-off-by: Peter Xu <peterx@redhat.com>
> ---
>  migration/savevm.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)
>
> diff --git a/migration/savevm.c b/migration/savevm.c
> index 961b1e8da9..d1a95ad0c9 100644
> --- a/migration/savevm.c
> +++ b/migration/savevm.c
> @@ -2964,17 +2964,17 @@ static bool postcopy_pause_incoming(MigrationIncomingState *mis)
>  
>      assert(migrate_postcopy_ram());
>  
> -    assert(mis->from_src_file);
> -
>      /*
> -     * Unregister yank with either from/to src would work, since ioc behind it
> -     * is the same
> +     * Unregister yank with either from/to src would work, since ioc behind
> +     * it is the same
>       */
> -    migration_ioc_unregister_yank_from_file(mis->from_src_file);
> +    migration_ioc_unregister_yank_from_file(mis->to_src_file);
>  
> -    qemu_file_shutdown(mis->from_src_file);
> -    qemu_fclose(mis->from_src_file);
> -    mis->from_src_file = NULL;
> +    if (mis->from_src_file) {
> +        qemu_file_shutdown(mis->from_src_file);
> +        qemu_fclose(mis->from_src_file);
> +        mis->from_src_file = NULL;
> +    }
>  
>      assert(mis->to_src_file);
>      qemu_file_shutdown(mis->to_src_file);

Reviewed-by: Fabiano Rosas <farosas@suse.de>

