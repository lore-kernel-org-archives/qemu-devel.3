Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E57606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=dola0+7W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xff6x-0007t8-IT; Mon, 21 Dec 2026 10:15:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xff6n-0007rX-Fg
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:15:35 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xff6l-00013w-Od
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:15:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=TtWkPHm0xvnSQmJgLZ+4L9YHeBlkXN6z0jI7lL73sGg=; b=dola0+7WKjieAfkbvS3FgLIy6j
 QPV4yIB9BhmTYU2hZz0S5My1iZT7QmMXwOAS8cNivwBHRyCCknWGIYsnlYVru0cIUW5lVkwqzPxYS
 FxffwDvmVtAtYp1R5bOiYoUuxUi+9JuchJHtCJvJrCSwcTKk2pRaAnxa1iCE8uR0SLwwcpLHJf7gq
 BYZdFXil+KZPKSI4Q/AeLCTU8qFak+FMBuMpTImyjTwAtckv1y1bsC975ET0MUQ347ph/IzRsCBY4
 O8jpJx6YdIvUIELLI2LS82cGW8QWvfaI3U5VBM626343fJ6Gc1dbtUl5dgYkkigDiTKNQjN0shpjx
 NIMoEAIh56sPQilhUFx44c6mv7SVAxRssZJtgzxku0i/o9HwipQB1rhUtgdYFU21YpwFDT0YgeODx
 LQftkhJlbO4Z98US9WAPNSbx4XZuzrfIo00sHpgESxJEG+teelzptPNQ8xbAUoHvqTNI8VzGTkziI
 4LuiyhRrH9JifvZXZro7JwagHc2Oo5kJmVKQydE6Cfds1usVlE3cPZyFRnCtizpUucG70K1Intet3
 pL9e60q/mxBgIyxGioEWaCev0LWw4N4NdIvnxMac/tHR95perfAv/xPatY8fFJEw8RX8eH+fpRKGz
 WTHJtQD8AkGaRog9c4cUyQ1xztxNncWwZ6CWejjxY=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org, Fabiano Rosas <farosas@suse.de>
Cc: Greg Kurz <groug@kaod.org>
Subject: Re: [PATCH] tests/unit/forktest: disable core dumps for expected
 aborts
Date: Mon, 21 Dec 2026 16:15:14 +0100
Message-ID: <6057596.DvuYhMxLoT@weasel>
In-Reply-To: <87sdzqu1r0.fsf@suse.de>
References: <E1xf0PR-00000000GNC-1jNS@kylie.crudebyte.com>
 <87sdzqu1r0.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=qemu_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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

On Monday, 21 December 2026 15:50:11 CET Fabiano Rosas wrote:
> Christian Schoenebeck <qemu_oss@crudebyte.com> writes:
> > The test-9p-internals test suite is expecting certain individual tests to
> > abort() the running (sub)process. So process abortion is the sane result.
> > 
> > Therefore disable core dumps specifically for those subprocesses running
> > those tests expected to abort(), to prevent them from spilling the
> > test directory with useless core dumps.
> > 
> > Core dumps are not disabled for tests that are not expected to abort. So
> > these would still rightfully generate core dumps.
> > 
> > Fixes: 02ef1ea11190 ("tests/unit: add test-9p-internals.c")
> > Reported-by: Fabiano Rosas <farosas@suse.de>
> > Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
> > ---
> > 
> >  tests/unit/forktest.h | 20 ++++++++++++++++++++
> >  1 file changed, 20 insertions(+)
> > 
> > diff --git a/tests/unit/forktest.h b/tests/unit/forktest.h
> > index ece5ccd835..4cd9a310f1 100644
> > --- a/tests/unit/forktest.h
> > +++ b/tests/unit/forktest.h
> > @@ -12,6 +12,9 @@
> > 
> >  #include <signal.h>
> >  #include <sys/wait.h>
> > 
> > +#ifdef CONFIG_POSIX
> > +# include <sys/resource.h>
> > +#endif
> > 
> >  /* Test case passed without aborting, as expected. */
> >  #define FORKTEST_EXIT_OK 0
> > 
> > @@ -30,6 +33,19 @@ static inline void forktest_exit(int code)
> > 
> >      _exit(code);
> >  
> >  }
> > 
> > +/* disable core dumps in caller's process */
> > +static inline void forktest_disable_coredumps(void)
> > +{
> > +#ifdef CONFIG_POSIX
> > +    struct rlimit rlim;
> > +
> > +    if (getrlimit(RLIMIT_CORE, &rlim) == 0) {
> > +        rlim.rlim_cur = 0;
> 
> This doesn't work reliably. From man core:
> 
>    "However, RLIMIT_CORE will be ignored if the system is configured to
>    pipe core dumps to a program."
> 
> If /proc/sys/kernel/core_pattern contains a pipe to a program or custom
> script, then that program is still invoked to produce the coredump
> file. I think prctl(PR_SET_DUMPABLE, 0) is the one we want here.
> 
> man 2 PR_SET_DUMPABLE:
> 
>    "Set the state of the "dumpable" attribute, which determines whether
>    core dumps are produced for the calling process upon delivery of a
>    signal whose default behavior is to produce a core dump."
> 
> > +        setrlimit(RLIMIT_CORE, &rlim);
> > +    }
> > +#endif
> > +}
> > +

Right, but in turn from man 2 pr_set_dumpable:

    "Processes that are not dumpable can not be attached via ptrace(2) 
     PTRACE_ATTACH; see ptrace(2) for further details."

So you would loose debugging capability on that process.

So maybe better would be sticking to setrlimit and setting rlim_cur = 1 ?

> > 
> >  /* Wraps the actual test code to run, forked into a subprocess. */
> >  typedef struct {
> >  
> >      /* entry point of the test case (to be executed on a subprocess) */
> > 
> > @@ -63,6 +79,10 @@ static inline void forktest_run(ForkTest test)
> > 
> >          g_error("fork failed: %s", g_strerror(errno));
> >      
> >      }
> >      if (pid == 0) {
> > 
> > +        if (test.expect_abort) {
> > +            /* prevent test's expected abort() from writing a core dump
> > */
> > +            forktest_disable_coredumps();
> > +        }
> > 
> >          test.child_fn(test.opaque);
> >          forktest_exit(FORKTEST_EXIT_MISSED);
> >      
> >      }





