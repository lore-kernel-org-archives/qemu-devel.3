Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D548F606A32E
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QX0ElJEq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JBz6XD77
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKC3-0001el-DC; Thu, 17 Dec 2026 17:43:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xeGeD-0005fT-Ot
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 13:56:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xeGeA-0000eS-Ft
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 13:56:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797533767;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=RjOGF4EbMZv/VWpLpjPNhR6BlhO3uTQlYEkI4RiJnSM=;
 b=QX0ElJEqGdaSVkZ305kAj8p1zpVbi4IMMGtzom/LuQwdZhrBCnmCTuRNmBViYjkXk6x866
 ZGDKFPjd5BluB26y/uQX/AwyrPVy5e2Qqdnoe6MEktWOMO6xk+fdLSxlX1J4FGEP18t/fT
 DO0KioCXZ4puDkdIvNYvAuc6eDiki6Y=
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-410-qbtK3AB5PEO0j1HiVqR1Pg-1; Thu, 17 Dec 2026 18:56:05 +0000
X-MC-Unique: qbtK3AB5PEO0j1HiVqR1Pg-1
X-Mimecast-MFC-AGG-ID: qbtK3AB5PEO0j1HiVqR1Pg_1797533765
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55db3f05536so18276101cf.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 10:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797533765; x=1798138565; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RjOGF4EbMZv/VWpLpjPNhR6BlhO3uTQlYEkI4RiJnSM=;
 b=JBz6XD77JpGVNJFy5/7PQVL5Ptr8dCJiGDCtqhA2xwfQDGkJ6oL1Iu67qLmykeot/v
 EoHchxhE+I6qvvId/VKc97WI56Rnwd18omLTKbjSZXCatbhjgtAHa01aXgE6BqyQkEaN
 QOQpKg9q45zvcoCwENmgf4FBG/cL0vGK0dELyLjILHLl/GyZH2svQ7WtTEbq+X7qouCr
 zcDzRKZUAFk2+LhF/kvelcTQku0k/1rbejLvHNZBElLLFYIRfs5vE62GMN9CIyOfuOU4
 QNPBVKUuzKdsdqlTqimuEfrZvk0dSi5sW9TaPnYWplMzOfFGqesIg+DsKKfAD0MRfpEy
 Pnyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533765; x=1798138565;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RjOGF4EbMZv/VWpLpjPNhR6BlhO3uTQlYEkI4RiJnSM=;
 b=kyFoRRIYNgUcvV6BYOyeA4efP7CvW4ehGM9wM7wN0I7alZ8qs31h2kvKvZzZoGYS2d
 hguG4y7r69vbEC48YTrV/eCWF5q1aBUuVZAaGf1FdHYdSkQTm2bPXAKyRj78Zen84xQX
 j/kMW9+48ZBlqT6tDksjcL2ZuqcgWBbdsfEJeMR0vNHAH24pD1yPgq9Ahw2CloFwkM9B
 Xyremy1JU2nKQOX5rDdxoT3k5IhrF2xKqAlF8qmtVkxwA8miDuAkJiH+xtsbR/T3Qkzu
 vgQ0+ev0Z42HCjCcIr6OeK14Edhut69jKy+VDjr2BrqMphKUpd1Ai8H3iewKJ9qwqv10
 Aw6w==
X-Gm-Message-State: AB4q+uHFMrCbhOyLVG1yoGVjF/6LlyH/wOIWuSTtER8ge7QwFzrdx4f2
 rqUEdaBiKHgqdEkJHMxkdr/e6Ef7MRYlMmql5jPHHPNZSU4WtUkJHQtHjbj+X+7UUe5bc79qrfy
 Z7FT7sqYxBOyTBi9vOxY3YelLAo8Y7+jCBxhUXCxu2Ozl87lOO/B7Y0t5
X-Gm-Gg: AZFdTZc71wN9XpCJa4sMAh3T5JfhXTnqp9gcJ3CXBD3KZ8SyhK2MsuS9InCZ4rbhEoC
 k3x/dy1I79XZk4Gc7hnaD+nZahsUdv+7ku998+Dn68r6P0WxOatnohlZ+jLyApc0+DWEOAIjH6h
 rKwPiOJEllB4JQyHwCDR/+MZ44g8iPRtxD95Z1HmY2loxtGL+I0kzdXrLKZYVRAlhI5w0pEvmLp
 SHSGeuMg55x/XhawzLHFGwo0sj0n1eJN2uyPwpnWJKa7Lzvr6Bf2VXiSLKMXZBWkIDpauX+TQQn
 sTYWx3Nx90r6U+Jj936t+1morWOF+u9Mv1GreZE+Ekr6nFI7V+4BZH6/f2Zv7NeYiqR6nA10g6Q
 owGBmKP0gSXy9PYvmFUwLftYWmYBV94PRpXwQUU/gFWCUkjftI69pyhU=
X-Received: by 2002:a05:622a:552:b0:55d:c011:7a7f with SMTP id
 d75a77b69052e-560508de882mr50835941cf.22.1797533764517; 
 Thu, 17 Dec 2026 10:56:04 -0800 (PST)
X-Received: by 2002:a05:622a:552:b0:55d:c011:7a7f with SMTP id
 d75a77b69052e-560508de882mr50835141cf.22.1797533763617; 
 Thu, 17 Dec 2026 10:56:03 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924358475bfsm49928596d6.40.2026.12.17.10.56.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:56:03 -0800 (PST)
Date: Thu, 17 Dec 2026 13:56:01 -0500
From: Peter Xu <peterx@redhat.com>
To: Simone Tiraboschi <stirabos@redhat.com>
Cc: qemu-devel@nongnu.org, farosas@suse.de, infra.ai.cloud@bitdeer.com,
 pbonzini@redhat.com, berrange@redhat.com
Subject: Re: [PATCH 0/2] migration/dirtyrate: avoid populating guest RAM
 during page sampling
Message-ID: <ayQwQZhOiZKyxvbF@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261212110449.490000-1-stirabos@redhat.com>
 <ayBN7xiLTDgzbvYo@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <CAN8-ONrY0XYHRYJixWmgDb+NJra3YweM9cwyfzE2AQFHDQZUGA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAN8-ONrY0XYHRYJixWmgDb+NJra3YweM9cwyfzE2AQFHDQZUGA@mail.gmail.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:40:33PM +0100, Simone Tiraboschi wrote:
> On Mon, Dec 14, 2026 at 9:13 PM Peter Xu <peterx@redhat.com> wrote:
> >
> > Hi Simone,
> >
> > Thanks for the patch. Questions below.
> 
> Hi Peter,

Hi Simone,

> thanks for your really quick and detailed response.
> 
> > On Sat, Dec 12, 2026 at 12:04:47PM +0100, Simone Tiraboschi wrote:
> > > While investigating a performance issue on KubeVirt, where the dirty rate
> > > is sampled every 30 seconds for a Prometheus metric, we found that
> > > calc-dirty-rate in page-sampling mode populates large amounts of guest
> > > memory that the guest never touched.
> > >
> > > The sampling reads 512 random 4k pages per GiB. With THP, each of those
> > > reads installs the huge zero page over the whole 2 MB region it lands in,
> >
> > You mentioned huge zero page, so I assume you're using anonymous.
> 
> Yes, I'm talking about anonymous.
> 
> > > so one measurement is enough to populate a large fraction of an idle
> > > guest. Measured with /proc/pid/pagemap on an idle 1 GiB guest, one
> > > calc-dirty-rate with the default 512 samples and calc-time 2:
> > >
> > > before: 1536 -> 165376 present 4k pages (+640 MiB)
> > > after :  1056 ->   1056 present 4k pages (+0)
> >
> > But then, you reported 640MB page populated. Is it real?  Are they simply
> > zero pages? Or are you using shmem?
> >
> > IMO it's fine populating zero pages - why not? It doesn't consume resident
> > memory, and afaiu that's exactly what zero page is for..
> 
> It's basically just a performance issue caused by a supposedly innocent
> metric on hosts with older kernels.
> 
> From the guest's perspective, the memory is still unallocated, but that
> read forces the host to install the huge zero page for it. When the
> guest tries to write a small page there, on an old (< 6.13) host kernel
> this causes a PMD split plus up to 512 faults versus one THP fault. And
> the performance impact is real; I prepared a small micro-benchmark to
> reproduce it.
> 
> You are right, they are just zero pages for the guest, so everything
> seems trivial. But the cost isn't the population, it's what the next
> write then costs. And this is enough by itself to make the application
> initialization considerably slower.
> 
> Results:
> 
> CentOS Stream 9, 5.14.0-772.el9 (no 1ced09e0331f), 4 GiB:
> 
> arm        write_ms   GB/s  ns/acc  AnonHuge
> baseline      413.2  10.39   205.7     4096M
> readfirst    1430.4   3.00   360.9        0M
> 
> arm        thp_alloc  split_pmd     faults  read_popd
> baseline        2048          0       2048          -
> readfirst          0       2048    1048576    1048576
> 
> median first-touch write : baseline  413.2 ms  readfirst 1430.4 ms
>                            ratio 3.46x
> median random access     : baseline  205.7 ns  readfirst  360.9 ns
>                            ratio 1.75x
> 
> My laptop, kernel 7.3.8 with the fix, 1 GiB:
> 
> arm        write_ms   GB/s  ns/acc  AnonHuge
> baseline       92.0  11.67   150.1     1024M
> readfirst      91.7  11.71   149.5     1024M
> 
> arm        thp_alloc  split_pmd     faults  read_popd
> baseline         512          0        512          -
> readfirst        512          0        512     262144
> 
> median first-touch write : ratio 1.00x
> median random access     : ratio 1.00x
> 
> > > In 2, 3 cycles statistically almost all the guest memory is mapped.
> > > The guest then, on older kernels, pays 4k COW faults over all of that
> > > memory later on.
> >
> > Then here, you mentioned "CoW faults" for 4K all over. It sounds like your
> > workload did write to the "used to be 2M huge zero page" region, but then
> > if those pages are written very soon, I'm confused why mincore() matters at
> > all when sampling.. because even if sample code didn't populate them,
> > they'll be written..
> >
> > Would you please describe your use case slightly more?
> 
> I'm assuming that the VM will write the memory sooner or later. The only
> difference is that the page scan already read it once (with a huge-page
> multiplier), and this is enough by itself to make the first write
> considerably slower.
> 
> Let's focus on the performance regression from KubeVirt's perspective.
> KubeVirt executes VMs on a cloud-native platform that is expected to be
> highly dynamic, and so observability is a crucial requirement for
> monitoring and governing it. So for observability, about one year ago
> KubeVirt introduced a metric named
> kubevirt_vmi_dirty_rate_bytes_per_second that continuously (taking a
> sample every 30 seconds) monitors the dirty rate of running VMs (even
> when not migrating). So, one minute after boot, when the application
> running inside the VM is still starting/ramping up, the VM has already
> been sampled twice, and this is enough by itself to make the application
> initialization considerably slower.

I see the problem you're tackling with now, and I definitely didn't know
kubevirt has this behavior before.

I'm not sure it's wise to unconditionally do it, actually.  I hope there
was performance evaluation even with the newer kernel that is not suffered
from the "read 2m then write splits huge zero" problem.  Hopefully, there's
way that an user can still opt-out this feature when they really care about
performance. After all, any kind of sampling will be an overhead.

But I can also see that observability is important in kubevirt on cluster
management, thanks for sharing that point, it's important to know.

> 
> > One thing to mention is, I normally treat "most of the guest pgtable empty"
> > simple case and uncommon, not only because Windows should populate all
> > pages and zero them upfront.. but also because even if a Linux system in
> > series use it shouldn't have most of the memory idle: page cache can be
> > pretty aggressive eating most of it too, even if most of them are clean.
> >
> > It's still good to think about optimizing very idle cases for special use
> > case (maybe VDI? I'm not sure), but please kindly spell out what is the
> > major use case for you.
> >
> > >
> > > Performance is a wash or better: the sampling pass gets substantially
> > > cheaper on guests with a lot of untouched memory, and somewhat more
> > > expensive on fully populated ones, in both cases by an amount that is
> > > small against the calc-time. Numbers are in patch 2.
> > >
> > > How much the guest suffers depends on the host kernel. On kernels
> > > without commit 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault",
> > > merged in v6.13), the first guest write into a 2 MB region that sampling
> >
> > This is a question for kernel, IMHO we should avoid QEMU change to
> > cooperate something kernel mm assumes transparent, unless we have very good
> > reason..
> 
> The performance impact is caused by a sum of contributions:
> - the behaviour of QEMU's page scan algorithm
> - splitting of the huge zero page into small pages on the first write by
>   older kernels
> 
> As I measured with my microbenchmark, after "mm: allocate THP on
> hugezeropage wp-fault" on the kernel side, the issue is basically gone.
> But I think that there is still a considerable number of hosts running
> older kernels, so preventing it on the QEMU side is still worthwhile.

Considering that even if you fix this in QEMU, you'll need to have it land
upstream, port to downstream, upgrade QEMU binary on the users' systems to
make it functional, papering over this kernel behavior.

Then, my honest question is: why not we urge the kernel fix to land into
RHEL kernel zstreams instead?

To me, there're two factors I think it shouldn't be fixed in QEMU (I'll add
a 3rd reason below, though, for later):

  a) The "write split 2M huge zero page" is a kernel behavior, which should
     be, theoretically, 100% transparent to userspace.  If we treat it as a
     regression of kernel and just got fixed, we should ideally fix it only
     in the kerenl.  QEMU shouldn't have any assumption on such trivial
     behavior on what a kernel would do to manipulate page tables, and also
     how memory access performs.  That is irrelevant of which one is easier
     to fix.

  b) Even if it is a regression, you also mentioned kernel has khugepaged
     doing the merging afterwards.  To me, a VM's performance is more
     important in daily use rather than when boot.  My understanding is,
     this problem, even if happens on an old kernel, should be hopefully
     remedied afterwards by khugepaged doing the right thing merging them
     into THP again whenever the system has available THPs.

> 
> And as you also noticed, on a host with swap under memory pressure,
> reading random pages from the whole guest memory is realistically going
> to hit swapped-out pages too, causing unwanted fault-ins.
> In a small test with 4 GiB pushed to swap and just one sampling pass,
> I got 2043 major faults vs 0.
> And the kernel change on the other side is not going to save us from
> this.

Let's separate this requirement: this is very different, and this one I
agree with you we should fix it in QEMU, because this has nothing to do
with kernel behavior.  That's almost also why I mentioned the memtier
thing, because I'd agree on this one.

It's the sampling process that confused kernel reclaim logic that we need
to fix one way or another from QEMU, or at least cooperated with QEMU.

> 
> 
> > The other thing is, I personally don't like the approach ignoring swapped
> > out pages, assuming they're not changed. On a QMP command it means it can
> > also mean regressing if a page swapped out, written and swapped out again.
> 
> This is definitely a good point. For a rough statistic for a running VM,
> it may be something we can tolerate, while it is obviously not
> acceptable for real migrations. On the other hand, calc-dirty-rate isn't
> used during real migrations but only for statistics, and it is already
> implicitly an approximation, drawing random pages.
> 
> Maybe an interesting alternative is checking /proc/<pid>/pagemap,
> which already distinguishes the two cases today and lets us
> skip only never-populated pages.
> 
> This is available today, requires no kernel changes, and is
> unprivileged. In a small test (256 MiB written then MADV_PAGEOUT versus
> 256 MiB never touched):
> 
> region                 pagemap                      mincore
> written, swapped out   present=0 swapped=65536      not resident
> never touched          present=0 swapped=0          not resident
> 
> I can work on a v2 based on pagemap to skip only never-populated pages.

True, this will work, but here comes my 3rd reason on why I still want to
see if we can skip, that is

  c) this only works for anonymous.

We should need strong justification to introduce a QEMU workaround for a
kernel performance-only regression (that is already fixed in kernel after
all...), that further only works for anonymous.

> 
> > > had backed with the huge zero page shatters the PMD, costing 512 extra
> > > faults for that region plus khugepaged work to undo it.
> > > On v6.13 and later the wp-fault installs a THP directly:
> > > I confirmed on a v7.3 host that thp_split_pmd does not move.
> > > So, although already mitigated in the kernel, I think that the QEMU-side
> > > fix is still worth having: it avoids populating memory nobody asked for
> > > regardless of kernel version, and it makes the sampling pass cheaper
> > > on sparsely allocated guests.
> >
> > What I think could be a more solid problem is, when in a tiered VM reading
> > swapped out pages can indeed cause unwanted fault ins, rather than zero
> > pages. I'm not sure if that's part of issue you want to fix, but if so IMO
> > maybe the memtier approach in general that was discussed here may help:
> >
> > https://www.youtube.com/watch?v=sF3KnofG-Bg
> >
> > Said that, I agree zero population and reading code page is different. I
> > still want to understand the real problem you're tackling with first. Say,
> > have you tried to monitor the VMs and do you see a lot of real idle guest
> > in a production deployment (or did you just try sampling with a fresh boot
> > VM but it may or may not happen in production)?
> 
> Obviously I reproduced it on a freshly booted VM to isolate the use
> case, but we noticed in production that simply introducing an innocent
> metric made application ramp-up around 3 times slower.

Another thought is, if we need a workaround, can kubevirt not doing the
sampling but at least after the VM boots up for a while?

Personally I still think we should just patch the kernels.  I could miss
some challenge of urging people switch a kernel, but I assumed it's not a
major jump, but trivial upgrade like other CVE updates, so I was assuming
it's very doable and not requesting the user to do major jumps (unlike a
jump from RHEL-10.2 to RHEL-10.4 or even across major versions).

Thanks,

-- 
Peter Xu

