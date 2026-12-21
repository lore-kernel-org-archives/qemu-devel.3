Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D79E606A683
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=utc53eQk;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=F0ItRFF3;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BypBSG8Y;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GeeouyGQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xffUN-0005lu-Gy; Mon, 21 Dec 2026 10:39:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xffUM-0005lj-25
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:39:50 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xffUK-0002z8-94
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:39:49 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id C9F4C1FD8A;
 Mon, 21 Dec 2026 15:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797867587; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=YlJo76Yq8ol/69G07clN4xtv1BzWqIhU2Wbps+AG6+k=;
 b=utc53eQkG3HgwriBOIRL8zZ9mx25Vfo/5d9pGqK7MijTTQNGr5DGrXv79T8vIDrZDwo5y+
 HV323SKKZPCMjzIVJSiqqdinGg/LJJ7huYCpjY8PTOJBrPXn7lIU5nwgsRWDp9/Duha63e
 xdL3fLi64rBSCaT4JyZq6OeNkBzofy4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797867587;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=YlJo76Yq8ol/69G07clN4xtv1BzWqIhU2Wbps+AG6+k=;
 b=F0ItRFF3a9CRT0J9jwQseXmXiD/pj46jKXZ/SZS25nW+yF+eqrh9/RKlLRLn7Is4iRMSf5
 0syGB4CQ/gGC6iDA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797867585; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=YlJo76Yq8ol/69G07clN4xtv1BzWqIhU2Wbps+AG6+k=;
 b=BypBSG8Y7fk1Rv5GdRdVoKXaZ3lNxKTNcvGKDcHe15tbuos1fSB3i6toWK7Z5E5jgLB8Jp
 eStv7SueuM2Uv307W3pHd5nKbaeiq7fyJpBba6CckRmg/zyJqd/EH7LVY6v3HeLtM1SDNI
 vqU4BPNanFRzfEVJMP4SuQSZuGzZwuw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797867585;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=YlJo76Yq8ol/69G07clN4xtv1BzWqIhU2Wbps+AG6+k=;
 b=GeeouyGQKdJ18jZLhZ0dP5icEJfN9jwwuOKOVG5u0eqzPQa47gTzTaK1s3NWkNxMmgd7P8
 cfnQgmmMZVMjyyAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5266C134B1;
 Mon, 21 Dec 2026 15:39:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 9SQYN0BIKWvqVAAAD6G6ig
 (envelope-from <farosas@suse.de>); Mon, 21 Dec 2026 15:39:45 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Christian Schoenebeck <qemu_oss@crudebyte.com>, qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>
Subject: Re: [PATCH] tests/unit/forktest: disable core dumps for expected
 aborts
In-Reply-To: <6057596.DvuYhMxLoT@weasel>
References: <E1xf0PR-00000000GNC-1jNS@kylie.crudebyte.com>
 <87sdzqu1r0.fsf@suse.de> <6057596.DvuYhMxLoT@weasel>
Date: Mon, 21 Dec 2026 12:39:38 -0300
Message-ID: <87ik0mprr9.fsf@suse.de>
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
 FROM_HAS_DN(0.00)[]; RCPT_COUNT_THREE(0.00)[3];
 FROM_EQ_ENVFROM(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[crudebyte.com:email,
 imap1.dmz-prg2.suse.org:helo, suse.de:email]
X-Spam-Score: -13.30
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

> On Monday, 21 December 2026 15:50:11 CET Fabiano Rosas wrote:
>> Christian Schoenebeck <qemu_oss@crudebyte.com> writes:
>> > The test-9p-internals test suite is expecting certain individual tests to
>> > abort() the running (sub)process. So process abortion is the sane result.
>> > 
>> > Therefore disable core dumps specifically for those subprocesses running
>> > those tests expected to abort(), to prevent them from spilling the
>> > test directory with useless core dumps.
>> > 
>> > Core dumps are not disabled for tests that are not expected to abort. So
>> > these would still rightfully generate core dumps.
>> > 
>> > Fixes: 02ef1ea11190 ("tests/unit: add test-9p-internals.c")
>> > Reported-by: Fabiano Rosas <farosas@suse.de>
>> > Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
>> > ---
>> > 
>> >  tests/unit/forktest.h | 20 ++++++++++++++++++++
>> >  1 file changed, 20 insertions(+)
>> > 
>> > diff --git a/tests/unit/forktest.h b/tests/unit/forktest.h
>> > index ece5ccd835..4cd9a310f1 100644
>> > --- a/tests/unit/forktest.h
>> > +++ b/tests/unit/forktest.h
>> > @@ -12,6 +12,9 @@
>> > 
>> >  #include <signal.h>
>> >  #include <sys/wait.h>
>> > 
>> > +#ifdef CONFIG_POSIX
>> > +# include <sys/resource.h>
>> > +#endif
>> > 
>> >  /* Test case passed without aborting, as expected. */
>> >  #define FORKTEST_EXIT_OK 0
>> > 
>> > @@ -30,6 +33,19 @@ static inline void forktest_exit(int code)
>> > 
>> >      _exit(code);
>> >  
>> >  }
>> > 
>> > +/* disable core dumps in caller's process */
>> > +static inline void forktest_disable_coredumps(void)
>> > +{
>> > +#ifdef CONFIG_POSIX
>> > +    struct rlimit rlim;
>> > +
>> > +    if (getrlimit(RLIMIT_CORE, &rlim) == 0) {
>> > +        rlim.rlim_cur = 0;
>> 
>> This doesn't work reliably. From man core:
>> 
>>    "However, RLIMIT_CORE will be ignored if the system is configured to
>>    pipe core dumps to a program."
>> 
>> If /proc/sys/kernel/core_pattern contains a pipe to a program or custom
>> script, then that program is still invoked to produce the coredump
>> file. I think prctl(PR_SET_DUMPABLE, 0) is the one we want here.
>> 
>> man 2 PR_SET_DUMPABLE:
>> 
>>    "Set the state of the "dumpable" attribute, which determines whether
>>    core dumps are produced for the calling process upon delivery of a
>>    signal whose default behavior is to produce a core dump."
>> 
>> > +        setrlimit(RLIMIT_CORE, &rlim);
>> > +    }
>> > +#endif
>> > +}
>> > +
>
> Right, but in turn from man 2 pr_set_dumpable:
>
>     "Processes that are not dumpable can not be attached via ptrace(2) 
>      PTRACE_ATTACH; see ptrace(2) for further details."
>
> So you would loose debugging capability on that process.
>
> So maybe better would be sticking to setrlimit and setting rlim_cur = 1 ?
>

It still pollutes dmesg. Every developer running 'make check' will see
it, whereas the amount of people impacted by losing ptrace on the 9p
test is quite small.

For my particular usage, I can live with it. I'll accept anything that
doesn't put extra files on my filesystem.

>> > 
>> >  /* Wraps the actual test code to run, forked into a subprocess. */
>> >  typedef struct {
>> >  
>> >      /* entry point of the test case (to be executed on a subprocess) */
>> > 
>> > @@ -63,6 +79,10 @@ static inline void forktest_run(ForkTest test)
>> > 
>> >          g_error("fork failed: %s", g_strerror(errno));
>> >      
>> >      }
>> >      if (pid == 0) {
>> > 
>> > +        if (test.expect_abort) {
>> > +            /* prevent test's expected abort() from writing a core dump
>> > */
>> > +            forktest_disable_coredumps();
>> > +        }
>> > 
>> >          test.child_fn(test.opaque);
>> >          forktest_exit(FORKTEST_EXIT_MISSED);
>> >      
>> >      }

