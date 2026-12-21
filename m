Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563E0606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VMIoy3nT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zhaoXuGA;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VMIoy3nT;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zhaoXuGA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfmBh-00073Z-D0; Mon, 21 Dec 2026 17:49:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xfmBe-00073G-Mn
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:48:58 -0500
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xfmBc-0006Y5-Bn
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 17:48:58 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 2648F21F42;
 Mon, 21 Dec 2026 22:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797893332; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Vsxk4VpYZhZXoBigEv44UFEt8sngCiz277yRZ9Sonqo=;
 b=VMIoy3nT+9AKI5NZnCCv1ZkNo2cX0nRtXrfIfVWqXOepKedfGt7iSiB5qCnun4ewzd4Km6
 eYJ3OITtW4fCEn4LQIRDGCPbXtzzKPxDfup+ieuvcodnpTbD7dzO64B/5l7drid+YxpTjK
 fedMtelGVuZpRZ4Ftia1W6PGtXH3fMI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797893332;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Vsxk4VpYZhZXoBigEv44UFEt8sngCiz277yRZ9Sonqo=;
 b=zhaoXuGA/zk1BSPQ2jLRFvqRcn5jPj81pEgWbJZq2Y1BRhYrjLMS6zqHYJxZzg+EHCGvxg
 giR+/cQ/zjL4BaBQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797893332; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Vsxk4VpYZhZXoBigEv44UFEt8sngCiz277yRZ9Sonqo=;
 b=VMIoy3nT+9AKI5NZnCCv1ZkNo2cX0nRtXrfIfVWqXOepKedfGt7iSiB5qCnun4ewzd4Km6
 eYJ3OITtW4fCEn4LQIRDGCPbXtzzKPxDfup+ieuvcodnpTbD7dzO64B/5l7drid+YxpTjK
 fedMtelGVuZpRZ4Ftia1W6PGtXH3fMI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797893332;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Vsxk4VpYZhZXoBigEv44UFEt8sngCiz277yRZ9Sonqo=;
 b=zhaoXuGA/zk1BSPQ2jLRFvqRcn5jPj81pEgWbJZq2Y1BRhYrjLMS6zqHYJxZzg+EHCGvxg
 giR+/cQ/zjL4BaBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 73EBA1339F;
 Mon, 21 Dec 2026 22:48:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id tYa0AtOsKWvDVgAAD6G6ig
 (envelope-from <farosas@suse.de>); Mon, 21 Dec 2026 22:48:51 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Christian Schoenebeck <qemu_oss@crudebyte.com>, qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>, Paolo Bonzini <pbonzini@redhat.com>,
 =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>
Subject: Re: [PATCH v2] tests/unit/forktest: disable core dumps for expected
 aborts
In-Reply-To: <E1xfiyN-00000000VEb-1Vdp@kylie.crudebyte.com>
References: <E1xfiyN-00000000VEb-1Vdp@kylie.crudebyte.com>
Date: Mon, 21 Dec 2026 19:48:39 -0300
Message-ID: <87fqvqp7w8.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Spamd-Result: default: False [-13.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; TO_DN_SOME(0.00)[];
 RCVD_TLS_ALL(0.00)[]; MID_RHS_MATCH_FROM(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FROM_HAS_DN(0.00)[]; RCPT_COUNT_FIVE(0.00)[5];
 FROM_EQ_ENVFROM(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email]
X-Spam-Score: -13.30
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
> To actually disable the core dumps:
>
>   - Linux: call prctl(PR_SET_DUMPABLE, 0)
>
>   - other POSIX systems: call setrlimit(RLIMIT_CORE, ...) to set it to 0
>
> This distinguishment addresses a quirk with the Linux kernel. The latter
> supports setting RLIMIT_CORE as well, however by setting it to zero it
> would cause the Linux kernel to ignore this setting if core dumps are
> piped (i.e. if /proc/sys/kernel/core_pattern contains a pipe command).
>
> An alternative would be setting RLIMIT_CORE to one, which would disable
> core dumps also with piped dumps, however that would still cause them to
> generate messages in dmesg on Linux.
>
> One downside of prctl(PR_SET_DUMPABLE, 0): it also disallows attaching
> to the running process for debugging purposes. Already attached ones
> should not be affected though, so we should be fine.
>
> And prctl() is a Linux-specific API. So we can't use it on other systems,
> therefore the used fallback to setrlimit(RLIMIT_CORE, ...).
>
> Fixes: 02ef1ea11190 ("tests/unit: add test-9p-internals.c")
> Reported-by: Fabiano Rosas <farosas@suse.de>
> Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
> ---
>  v2: use prctl(PR_SET_DUMPABLE, 0) on Linux
> ---
>  meson.build           |  2 ++
>  tests/unit/forktest.h | 25 +++++++++++++++++++++++++
>  2 files changed, 27 insertions(+)
>
> diff --git a/meson.build b/meson.build
> index eda80b899a..38d894f576 100644
> --- a/meson.build
> +++ b/meson.build
> @@ -2707,6 +2707,8 @@ config_host_data.set('CONFIG_GETCPU',
>  config_host_data.set('CONFIG_GETRANDOM',
>                       cc.has_function('getrandom') and
>                       cc.has_header_symbol('sys/random.h', 'GRND_NONBLOCK'))
> +config_host_data.set('CONFIG_PRCTL_PR_SET_DUMPABLE',
> +                     cc.has_header_symbol('sys/prctl.h', 'PR_SET_DUMPABLE'))
>  config_host_data.set('CONFIG_PRCTL_PR_SET_TIMERSLACK',
>                       cc.has_header_symbol('sys/prctl.h', 'PR_SET_TIMERSLACK'))
>  config_host_data.set('CONFIG_RTNETLINK',
> diff --git a/tests/unit/forktest.h b/tests/unit/forktest.h
> index ece5ccd835..149d5b2e00 100644
> --- a/tests/unit/forktest.h
> +++ b/tests/unit/forktest.h
> @@ -12,6 +12,12 @@
>  
>  #include <signal.h>
>  #include <sys/wait.h>
> +#ifdef CONFIG_POSIX
> +# include <sys/resource.h>
> +#endif
> +#ifdef CONFIG_PRCTL_PR_SET_DUMPABLE
> +# include <sys/prctl.h>
> +#endif
>  
>  /* Test case passed without aborting, as expected. */
>  #define FORKTEST_EXIT_OK 0
> @@ -30,6 +36,21 @@ static inline void forktest_exit(int code)
>      _exit(code);
>  }
>  
> +/* disable core dumps in caller's process */
> +static inline void forktest_disable_coredumps(void)
> +{
> +#ifdef CONFIG_PRCTL_PR_SET_DUMPABLE
> +    prctl(PR_SET_DUMPABLE, 0L);
> +#elif defined(CONFIG_POSIX)
> +    struct rlimit rlim;
> +
> +    if (getrlimit(RLIMIT_CORE, &rlim) == 0) {
> +        rlim.rlim_cur = 0;
> +        setrlimit(RLIMIT_CORE, &rlim);
> +    }
> +#endif
> +}
> +
>  /* Wraps the actual test code to run, forked into a subprocess. */
>  typedef struct {
>      /* entry point of the test case (to be executed on a subprocess) */
> @@ -63,6 +84,10 @@ static inline void forktest_run(ForkTest test)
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

Thanks!

Tested-by: Fabiano Rosas <farosas@suse.de>

