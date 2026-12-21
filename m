Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59596606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Mmk+u+dj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cxduvgO4;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=bsUzVJJf;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Z7pZOVev
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfeif-0008PA-5g; Mon, 21 Dec 2026 09:50:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xfeid-0008Kv-6Z
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:50:31 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xfeib-0002ww-A0
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:50:30 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 798911FCC0;
 Mon, 21 Dec 2026 14:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797864624; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=I1joCbEN4Fwho1p3kIJazoOW5ZsqJk0C/YjBIx/Rk3w=;
 b=Mmk+u+dj1YhMMyYPxvV8oFE2/a89vXepWf/bcBu6Z43UxTVcE2c1zOyz0bEVIG3rWiCY2F
 7OB6mopQWRUfoxz4SA9l22keAnCoLE6xeKTbhfGnFL7QA4rduOlBE3WynKcYD+Bm8PdJA1
 jyxwO/7jx64xjn+sP9bjmXn1HmrJZww=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797864624;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=I1joCbEN4Fwho1p3kIJazoOW5ZsqJk0C/YjBIx/Rk3w=;
 b=cxduvgO4q2RrNxqAteaxObjwsbM2rMd7zmjiQXNYIxft+L+qrJWA5j8ZjqeynSXYRuRgQd
 5b4tf0NsWuGHYQBA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797864623; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=I1joCbEN4Fwho1p3kIJazoOW5ZsqJk0C/YjBIx/Rk3w=;
 b=bsUzVJJfn83cGgrMM3e8NnzEIMwPfOin672ENVj/WcZYtfRCOYy7WeKfPfQZSsfOx9wXNL
 dc0WX0NokSRkf97sYjF0/u2NQo3105isofa6p/I2lrghWvQWu1gmp2EXux8EjCQLMv59Vx
 ljCQWnFGOyO2/YmvZ3Jkreezij3qs9I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797864623;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=I1joCbEN4Fwho1p3kIJazoOW5ZsqJk0C/YjBIx/Rk3w=;
 b=Z7pZOVevSy/htA6nYUNRs5JLdJy87oAMPrJi4vnsFcoGj7cvuO57P+LcHX7nkMAKaJyx01
 bjuiobpFy3U2P0CQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 072F51339F;
 Mon, 21 Dec 2026 14:50:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id cJ/BJK48KWuAJwAAD6G6ig
 (envelope-from <farosas@suse.de>); Mon, 21 Dec 2026 14:50:22 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Christian Schoenebeck <qemu_oss@crudebyte.com>, qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>
Subject: Re: [PATCH] tests/unit/forktest: disable core dumps for expected
 aborts
In-Reply-To: <E1xf0PR-00000000GNC-1jNS@kylie.crudebyte.com>
References: <E1xf0PR-00000000GNC-1jNS@kylie.crudebyte.com>
Date: Mon, 21 Dec 2026 11:50:11 -0300
Message-ID: <87sdzqu1r0.fsf@suse.de>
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
 RCPT_COUNT_THREE(0.00)[3]; FROM_HAS_DN(0.00)[];
 MISSING_XM_UA(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 TO_DN_SOME(0.00)[]; RCVD_COUNT_TWO(0.00)[2];
 RCVD_VIA_SMTP_AUTH(0.00)[]; MID_RHS_MATCH_FROM(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email, crudebyte.com:email,
 imap1.dmz-prg2.suse.org:helo]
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

Christian Schoenebeck <qemu_oss@crudebyte.com> writes:

> The test-9p-internals test suite is expecting certain individual tests to
> abort() the running (sub)process. So process abortion is the sane result.
>
> Therefore disable core dumps specifically for those subprocesses running
> those tests expected to abort(), to prevent them from spilling the
> test directory with useless core dumps.
>
> Core dumps are not disabled for tests that are not expected to abort. So
> these would still rightfully generate core dumps.
>
> Fixes: 02ef1ea11190 ("tests/unit: add test-9p-internals.c")
> Reported-by: Fabiano Rosas <farosas@suse.de>
> Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
> ---
>  tests/unit/forktest.h | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>
> diff --git a/tests/unit/forktest.h b/tests/unit/forktest.h
> index ece5ccd835..4cd9a310f1 100644
> --- a/tests/unit/forktest.h
> +++ b/tests/unit/forktest.h
> @@ -12,6 +12,9 @@
>  
>  #include <signal.h>
>  #include <sys/wait.h>
> +#ifdef CONFIG_POSIX
> +# include <sys/resource.h>
> +#endif
>  
>  /* Test case passed without aborting, as expected. */
>  #define FORKTEST_EXIT_OK 0
> @@ -30,6 +33,19 @@ static inline void forktest_exit(int code)
>      _exit(code);
>  }
>  
> +/* disable core dumps in caller's process */
> +static inline void forktest_disable_coredumps(void)
> +{
> +#ifdef CONFIG_POSIX
> +    struct rlimit rlim;
> +
> +    if (getrlimit(RLIMIT_CORE, &rlim) == 0) {
> +        rlim.rlim_cur = 0;

This doesn't work reliably. From man core:

   "However, RLIMIT_CORE will be ignored if the system is configured to
   pipe core dumps to a program."

If /proc/sys/kernel/core_pattern contains a pipe to a program or custom
script, then that program is still invoked to produce the coredump
file. I think prctl(PR_SET_DUMPABLE, 0) is the one we want here.

man 2 PR_SET_DUMPABLE:

   "Set the state of the "dumpable" attribute, which determines whether
   core dumps are produced for the calling process upon delivery of a
   signal whose default behavior is to produce a core dump."

> +        setrlimit(RLIMIT_CORE, &rlim);
> +    }
> +#endif
> +}
> +
>  /* Wraps the actual test code to run, forked into a subprocess. */
>  typedef struct {
>      /* entry point of the test case (to be executed on a subprocess) */
> @@ -63,6 +79,10 @@ static inline void forktest_run(ForkTest test)
>          g_error("fork failed: %s", g_strerror(errno));
>      }
>      if (pid == 0) {
> +        if (test.expect_abort) {
> +            /* prevent test's expected abort() from writing a core dump */
> +            forktest_disable_coredumps();
> +        }
>          test.child_fn(test.opaque);
>          forktest_exit(FORKTEST_EXIT_MISSED);
>      }

