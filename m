Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B54606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W4QvHd3I;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XuBIzckX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdQuE-00043u-SH; Tue, 15 Dec 2026 06:41:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stirabos@redhat.com>)
 id 1xdQu8-00042p-Gz
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:41:13 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stirabos@redhat.com>)
 id 1xdQu1-00025a-GS
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 06:41:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797334863;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=q6oPqVghilz5e/N+9OGKMZ7PZ1XkAcex7/sxH51twtw=;
 b=W4QvHd3ITdBEkHsWMLFESyeHfusxOnjxZuMUQaNqzEFkQjNx2D1YTOMbWp3+Ibec9y2ipB
 W6t32UQwkQ3PrgOzHvrk1OL23hO3/BI3u5kOYZZsI22odZpwLiPUxziB0am4PxesqrRCpT
 iWLDJVP0rFr05zBCWOHtsiYyNbmXqyY=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-330-7Jf81QBlO2K9N1LOyyzoGg-1; Tue, 15 Dec 2026 11:41:01 +0000
X-MC-Unique: 7Jf81QBlO2K9N1LOyyzoGg-1
X-Mimecast-MFC-AGG-ID: 7Jf81QBlO2K9N1LOyyzoGg_1797334861
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b760a40501so7744417b3.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 03:41:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797334860; cv=none;
 d=google.com; s=arc-20260327;
 b=CbhIL2UYxuL3FpS3k1aS7ISxZGbkbe2NleygbuBlDhD7fskfhiWojH5TlSg+jmaMo+
 d2RjQClKmfwpbq0kTOLt4pJpD6Iiu+SO/Lw+hOg2czJDm015NQheiV3KH3davDXtH+eh
 a4x2Lah4+jy4sDTeNP5+uXitpMgDUuhDyFUrCpFL7I2NSL6bWKI/BRfvjsOAg2Y8c+KH
 Qry0OE/c6agH561k0q+e5ILpP7hI/ymLeyfxP+u0Bh+2HiZZbJ1TN4A6ar6v/+TemVMv
 kXoqXG/SY2fiTw66A6xnEl5+lx6e6nbW/wWJyPcIfZZeoL2oo0pcC9TB7BHEfzbmExPW
 IOoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=q6oPqVghilz5e/N+9OGKMZ7PZ1XkAcex7/sxH51twtw=;
 fh=HC8O0mIkIUjkPtqeBOvwRZ0TYRfo6eGLLqlM2L54CkQ=;
 b=fVXKW2UehlZwOxEXMZhtZWz0F+5ZqmbfW9nMQ4NK7ULQfjTr/iFTSHY/U9V4iyX+qp
 kXvp3Fo9UmAp9TCwf+IJhwzzqcv+1LwArz5sNIp1733+YIFVOzm2gGzlJzsqjaDS4Z3X
 Nv1y7EDdMOFxalTrcCAld9kmjH07gk/R4gfc+ZLM66mxrxaRGK2OJfeEf884rU1GgVDC
 oDXWWrTVF0LvvzoB6NLEi0TDby7hx657necKl4bh8cuaMe/PwnNWcYsZLiv6zD7FghgU
 XzXXGexCVaL94r8l12NyvOSnZwXcRo+HXW4H9VlYX/PynCSMJ57UPGa9KY51yum+XbQI
 f9oA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797334860; x=1797939660; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=q6oPqVghilz5e/N+9OGKMZ7PZ1XkAcex7/sxH51twtw=;
 b=XuBIzckXOOXd6FYGxVfTxboQzb80uq7YSdEQv3Q31uROJUT582qo/bMTa+YwDYjWrD
 gVSHdukTtuXvoAh5bLDTMKNVSpp8P/ThbziSExSIFyrsX1zjUm1ZNNLrMbQaKyf//Rie
 Be1JMPovYcdVcPV66CeAL1JDtQ7BNEXLbzHTacvSCZdhN9VH8A8uHTl3Vc5p8FEPOasp
 rnHknY275LlRxfbV3UFfIiqRy0yHp2w+UUCPGLjTyCVPWEBogn1SDpESTfLqsYAcDwr2
 lEmd4s1pzCNn4JGMTcsLAVPu+QhtW7/4wbJsRATBaXdglQ6wrfvZ79nTQxi5aewShtp3
 iAfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797334860; x=1797939660;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=q6oPqVghilz5e/N+9OGKMZ7PZ1XkAcex7/sxH51twtw=;
 b=l6EhPsZ4vtQnaCEmHwPOS+QxG6joRgqy2OTeFLOVz/9xtK1ff3Gt9I7kUxrXNjiqGF
 R5wrvScTHqcEPqxuIpRk4OGz3UzlXXbNJI4nbo0i42iSn6WKrnEu/gUGis0stb24nUYD
 VCFeSeq5AuhWCJ25VXTJlc7gVWft2G7Du/BFnjlO4zkS58VTSQvvaQeSEoPQVagochmO
 gdO9D3Ei7mnrRQnCJdinJ/Tr5I3k1QV4af4gDYejfqyVG+zhND2tgC1HkYioW1GEIUzh
 vXNTlBlwiTTcNU8HZlZ7urFa2rGa7GCT2Q6uOsF4B943J8UwBfvjvCvPQDkxIt9lNCPX
 uKIA==
X-Gm-Message-State: AB4q+uGu1prTIeWQgooHWthXEuBOZ3Fl3yxmURW4GheiSWqF+A7WTl/J
 TjjI3y1w7nU4O6x6YDByo9lAvMHvRwaDL4G4kTI00AB51/ugpCX2fY3yH1myFrFJXSJPQhinYUR
 nRNDO3vhSO8cX3eWI55cUNjS3NzHJypb/lI7umQcFfkWC6BhVokW9afkgzKQJ69pCvcdRb36J8t
 ewPHHhOJNpRdYnCcIDwxElXBBKhBmal0Y=
X-Gm-Gg: AZFdTZefmGEbFvmneI3OPNIpgGawfU5VOhuue5kymDEqzRZn0sb7zRM2qbkM/9coprG
 J0nLFRhQCeyeOoH3RWFCFADKfaOa3WulXRYodAd7I/gVrZ3GZhyX8yT1w7D0l4YU6J+9eym/YW+
 DxL2dQZObFEgdpUvs6A4DDf1WI3SZ4gW2OfFBBZMI63hhUC3MHXzpBgCckJG7VG2PuoFcMbM4cu
 GX5l33ynyQBy022F9E8ePcefMO3t0jKXyYGpPa33ChZZi/nRM22Fg==
X-Received: by 2002:a05:690c:60a:b0:8b4:ce97:ad73 with SMTP id
 00721157ae682-8b7a5b61ed7mr8102907b3.51.1797334860079; 
 Tue, 15 Dec 2026 03:41:00 -0800 (PST)
X-Received: by 2002:a05:690c:60a:b0:8b4:ce97:ad73 with SMTP id
 00721157ae682-8b7a5b61ed7mr8102807b3.51.1797334859264; Tue, 15 Dec 2026
 03:40:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212110449.490000-1-stirabos@redhat.com>
 <ayBN7xiLTDgzbvYo@zhexu-thinkpadt14gen5.rmtcaon.csb>
In-Reply-To: <ayBN7xiLTDgzbvYo@zhexu-thinkpadt14gen5.rmtcaon.csb>
From: Simone Tiraboschi <stirabos@redhat.com>
Date: Tue, 15 Dec 2026 12:40:33 +0100
X-Gm-Features: Aa3M54q71KNj2_XA9HJQh73lwBbl968Mzwc9WzvoTYU7vmx8e6t1jJJ8l6x0Og0
Message-ID: <CAN8-ONrY0XYHRYJixWmgDb+NJra3YweM9cwyfzE2AQFHDQZUGA@mail.gmail.com>
Subject: Re: [PATCH 0/2] migration/dirtyrate: avoid populating guest RAM
 during page sampling
To: Peter Xu <peterx@redhat.com>
Cc: qemu-devel@nongnu.org, farosas@suse.de, infra.ai.cloud@bitdeer.com, 
 pbonzini@redhat.com, berrange@redhat.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=stirabos@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 9:13 PM Peter Xu <peterx@redhat.com> wrote:
>
> Hi Simone,
>
> Thanks for the patch. Questions below.

Hi Peter,
thanks for your really quick and detailed response.

> On Sat, Dec 12, 2026 at 12:04:47PM +0100, Simone Tiraboschi wrote:
> > While investigating a performance issue on KubeVirt, where the dirty rate
> > is sampled every 30 seconds for a Prometheus metric, we found that
> > calc-dirty-rate in page-sampling mode populates large amounts of guest
> > memory that the guest never touched.
> >
> > The sampling reads 512 random 4k pages per GiB. With THP, each of those
> > reads installs the huge zero page over the whole 2 MB region it lands in,
>
> You mentioned huge zero page, so I assume you're using anonymous.

Yes, I'm talking about anonymous.

> > so one measurement is enough to populate a large fraction of an idle
> > guest. Measured with /proc/pid/pagemap on an idle 1 GiB guest, one
> > calc-dirty-rate with the default 512 samples and calc-time 2:
> >
> > before: 1536 -> 165376 present 4k pages (+640 MiB)
> > after :  1056 ->   1056 present 4k pages (+0)
>
> But then, you reported 640MB page populated. Is it real?  Are they simply
> zero pages? Or are you using shmem?
>
> IMO it's fine populating zero pages - why not? It doesn't consume resident
> memory, and afaiu that's exactly what zero page is for..

It's basically just a performance issue caused by a supposedly innocent
metric on hosts with older kernels.

From the guest's perspective, the memory is still unallocated, but that
read forces the host to install the huge zero page for it. When the
guest tries to write a small page there, on an old (< 6.13) host kernel
this causes a PMD split plus up to 512 faults versus one THP fault. And
the performance impact is real; I prepared a small micro-benchmark to
reproduce it.

You are right, they are just zero pages for the guest, so everything
seems trivial. But the cost isn't the population, it's what the next
write then costs. And this is enough by itself to make the application
initialization considerably slower.

Results:

CentOS Stream 9, 5.14.0-772.el9 (no 1ced09e0331f), 4 GiB:

arm        write_ms   GB/s  ns/acc  AnonHuge
baseline      413.2  10.39   205.7     4096M
readfirst    1430.4   3.00   360.9        0M

arm        thp_alloc  split_pmd     faults  read_popd
baseline        2048          0       2048          -
readfirst          0       2048    1048576    1048576

median first-touch write : baseline  413.2 ms  readfirst 1430.4 ms
                           ratio 3.46x
median random access     : baseline  205.7 ns  readfirst  360.9 ns
                           ratio 1.75x

My laptop, kernel 7.3.8 with the fix, 1 GiB:

arm        write_ms   GB/s  ns/acc  AnonHuge
baseline       92.0  11.67   150.1     1024M
readfirst      91.7  11.71   149.5     1024M

arm        thp_alloc  split_pmd     faults  read_popd
baseline         512          0        512          -
readfirst        512          0        512     262144

median first-touch write : ratio 1.00x
median random access     : ratio 1.00x

> > In 2, 3 cycles statistically almost all the guest memory is mapped.
> > The guest then, on older kernels, pays 4k COW faults over all of that
> > memory later on.
>
> Then here, you mentioned "CoW faults" for 4K all over. It sounds like your
> workload did write to the "used to be 2M huge zero page" region, but then
> if those pages are written very soon, I'm confused why mincore() matters at
> all when sampling.. because even if sample code didn't populate them,
> they'll be written..
>
> Would you please describe your use case slightly more?

I'm assuming that the VM will write the memory sooner or later. The only
difference is that the page scan already read it once (with a huge-page
multiplier), and this is enough by itself to make the first write
considerably slower.

Let's focus on the performance regression from KubeVirt's perspective.
KubeVirt executes VMs on a cloud-native platform that is expected to be
highly dynamic, and so observability is a crucial requirement for
monitoring and governing it. So for observability, about one year ago
KubeVirt introduced a metric named
kubevirt_vmi_dirty_rate_bytes_per_second that continuously (taking a
sample every 30 seconds) monitors the dirty rate of running VMs (even
when not migrating). So, one minute after boot, when the application
running inside the VM is still starting/ramping up, the VM has already
been sampled twice, and this is enough by itself to make the application
initialization considerably slower.

> One thing to mention is, I normally treat "most of the guest pgtable empty"
> simple case and uncommon, not only because Windows should populate all
> pages and zero them upfront.. but also because even if a Linux system in
> series use it shouldn't have most of the memory idle: page cache can be
> pretty aggressive eating most of it too, even if most of them are clean.
>
> It's still good to think about optimizing very idle cases for special use
> case (maybe VDI? I'm not sure), but please kindly spell out what is the
> major use case for you.
>
> >
> > Performance is a wash or better: the sampling pass gets substantially
> > cheaper on guests with a lot of untouched memory, and somewhat more
> > expensive on fully populated ones, in both cases by an amount that is
> > small against the calc-time. Numbers are in patch 2.
> >
> > How much the guest suffers depends on the host kernel. On kernels
> > without commit 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault",
> > merged in v6.13), the first guest write into a 2 MB region that sampling
>
> This is a question for kernel, IMHO we should avoid QEMU change to
> cooperate something kernel mm assumes transparent, unless we have very good
> reason..

The performance impact is caused by a sum of contributions:
- the behaviour of QEMU's page scan algorithm
- splitting of the huge zero page into small pages on the first write by
  older kernels

As I measured with my microbenchmark, after "mm: allocate THP on
hugezeropage wp-fault" on the kernel side, the issue is basically gone.
But I think that there is still a considerable number of hosts running
older kernels, so preventing it on the QEMU side is still worthwhile.

And as you also noticed, on a host with swap under memory pressure,
reading random pages from the whole guest memory is realistically going
to hit swapped-out pages too, causing unwanted fault-ins.
In a small test with 4 GiB pushed to swap and just one sampling pass,
I got 2043 major faults vs 0.
And the kernel change on the other side is not going to save us from
this.


> The other thing is, I personally don't like the approach ignoring swapped
> out pages, assuming they're not changed. On a QMP command it means it can
> also mean regressing if a page swapped out, written and swapped out again.

This is definitely a good point. For a rough statistic for a running VM,
it may be something we can tolerate, while it is obviously not
acceptable for real migrations. On the other hand, calc-dirty-rate isn't
used during real migrations but only for statistics, and it is already
implicitly an approximation, drawing random pages.

Maybe an interesting alternative is checking /proc/<pid>/pagemap,
which already distinguishes the two cases today and lets us
skip only never-populated pages.

This is available today, requires no kernel changes, and is
unprivileged. In a small test (256 MiB written then MADV_PAGEOUT versus
256 MiB never touched):

region                 pagemap                      mincore
written, swapped out   present=0 swapped=65536      not resident
never touched          present=0 swapped=0          not resident

I can work on a v2 based on pagemap to skip only never-populated pages.

> > had backed with the huge zero page shatters the PMD, costing 512 extra
> > faults for that region plus khugepaged work to undo it.
> > On v6.13 and later the wp-fault installs a THP directly:
> > I confirmed on a v7.3 host that thp_split_pmd does not move.
> > So, although already mitigated in the kernel, I think that the QEMU-side
> > fix is still worth having: it avoids populating memory nobody asked for
> > regardless of kernel version, and it makes the sampling pass cheaper
> > on sparsely allocated guests.
>
> What I think could be a more solid problem is, when in a tiered VM reading
> swapped out pages can indeed cause unwanted fault ins, rather than zero
> pages. I'm not sure if that's part of issue you want to fix, but if so IMO
> maybe the memtier approach in general that was discussed here may help:
>
> https://www.youtube.com/watch?v=sF3KnofG-Bg
>
> Said that, I agree zero population and reading code page is different. I
> still want to understand the real problem you're tackling with first. Say,
> have you tried to monitor the VMs and do you see a lot of real idle guest
> in a production deployment (or did you just try sampling with a fresh boot
> VM but it may or may not happen in production)?

Obviously I reproduced it on a freshly booted VM to isolate the use
case, but we noticed in production that simply introducing an innocent
metric made application ramp-up around 3 times slower.

> PS: just FYI, something similar concept like this was on a todo list of
> migration, here:
>
> https://wiki.qemu.org/ToDo/LiveMigration#Avoid_page_population_when_page_is_not_populated
>
> But that requires a change in mincore() syscall to report real presence,
> rather than ignoring swapped. IMO that may be more helpful if something
> like that available.

---8<--- thp-sampling-bench.c ---8<---
// SPDX-License-Identifier: GPL-2.0-or-later
/*
 * thp-sampling-bench - measure what a QEMU-style page sampling
 * read costs a process that later uses the memory.
 *
 * QEMU's calc-dirty-rate "page-sampling" mode reads a small number
 * of random 4k pages per GiB of guest RAM.  On a THP-backed
 * anonymous mapping each such read installs the huge zero page over
 * the whole 2 MB region it lands in.  On kernels before v6.13 (i.e.
 * without commit 1ced09e0331f, "mm: allocate THP on hugezeropage
 * wp-fault") the first write into such a region then splits the PMD,
 * and the region stays 4k-backed.
 *
 * This benchmark runs two arms over an identical anonymous
 * MADV_HUGEPAGE mapping and reports both the one-off and the
 * lasting cost:
 *
 *   baseline  : write-fault the whole region
 *   readfirst : read one byte per 2 MB region, then write-fault
 *               the whole region
 *
 * For each arm it measures
 *   - first-touch write time and throughput
 *   - sustained dependent random-access latency afterwards
 * and reports thp_fault_alloc, thp_split_pmd (/proc/vmstat,
 * system-wide), this process' fault count (/proc/self/stat, not
 * system-wide) and the mapping's AnonHugePages (/proc/self/smaps).
 *
 * Build: cc -O2 -o thp-sampling-bench thp-sampling-bench.c
 * Run:   ./thp-sampling-bench [size_MiB] [repeats] [access_Miters]
 *        defaults: 4096 3 20
 *
 * No privileges required.  Needs enough free memory for size_MiB,
 * and a reasonably unfragmented host, or the baseline will not get
 * its THPs - the tool warns when that happens.
 */
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#include <sys/mman.h>

#define PAGE  4096UL
#define HPAGE (2UL << 20)

static double now(void)
{
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return t.tv_sec + t.tv_nsec / 1e9;
}

/* system-wide counter from /proc/vmstat */
static long vmstat(const char *key)
{
    char line[256];
    FILE *f = fopen("/proc/vmstat", "r");
    long v = 0;
    size_t n = strlen(key);

    if (!f)
        return 0;
    while (fgets(line, sizeof line, f))
        if (!strncmp(line, key, n) && line[n] == ' ') {
            v = atol(line + n + 1);
            break;
        }
    fclose(f);
    return v;
}

/* this process only: minor + major faults */
static long self_faults(void)
{
    FILE *f = fopen("/proc/self/stat", "r");
    char buf[1024];
    long minflt = 0, majflt = 0;
    char *p;
    int field = 2;      /* first token after ") " is field 3 */

    if (!f)
        return 0;
    if (!fgets(buf, sizeof buf, f)) {
        fclose(f);
        return 0;
    }
    fclose(f);
    p = strrchr(buf, ')');            /* comm may contain spaces */
    if (!p)
        return 0;
    for (p = strtok(p + 2, " "); p; p = strtok(NULL, " ")) {
        field++;                      /* field 3 is state */
        if (field == 10) minflt = atol(p);
        if (field == 12) majflt = atol(p);
        if (field > 12) break;
    }
    return minflt + majflt;
}

/* AnonHugePages, in MiB, of the mapping containing @addr */
static long anon_huge_mb(unsigned long addr)
{
    char line[512];
    FILE *f = fopen("/proc/self/smaps", "r");
    unsigned long lo, hi;
    int inside = 0;
    long v = -1;

    if (!f)
        return -1;
    while (fgets(line, sizeof line, f)) {
        if (sscanf(line, "%lx-%lx", &lo, &hi) == 2)
            inside = (addr >= lo && addr < hi);
        else if (inside && !strncmp(line, "AnonHugePages:", 14)) {
            v = atol(line + 14) / 1024;
            break;
        }
    }
    fclose(f);
    return v;
}

static unsigned long rnd_state = 88172645463325252UL;
static unsigned long rnd(void)
{
    rnd_state ^= rnd_state << 13;
    rnd_state ^= rnd_state >> 7;
    rnd_state ^= rnd_state << 17;
    return rnd_state;
}

struct result {
    double write_ms, gbps, ns_access;
    long thp_alloc, split_pmd, faults, anon_huge_mb, populated_by_read;
};

/* count pages mincore(2) reports resident */
static long resident_pages(char *m, size_t len)
{
    size_t n = len / PAGE, i, c = 0;
    unsigned char *vec = malloc(n);

    if (!vec)
        return -1;
    if (mincore(m, len, (void *)vec) < 0) {
        free(vec);
        return -1;
    }
    for (i = 0; i < n; i++)
        if (vec[i] & 1)
            c++;
    free(vec);
    return c;
}

static void run_arm(int readfirst, size_t len, size_t iters,
                    struct result *r)
{
    char *m;
    size_t n = len / PAGE, i;
    size_t *idx, p = 0;
    volatile unsigned long sink = 0;
    long a0, s0, f0;
    double t;

    m = mmap(NULL, len, PROT_READ | PROT_WRITE,
             MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    if (m == MAP_FAILED) {
        perror("mmap");
        exit(1);
    }
    if (madvise(m, len, MADV_HUGEPAGE)) {
        perror("madvise(MADV_HUGEPAGE)");
        exit(1);
    }

    r->populated_by_read = 0;
    if (readfirst) {
        /* what page sampling does: one read per 2 MB region */
        for (size_t o = 0; o < len; o += HPAGE)
            sink += *(volatile unsigned char *)(m + o + 7 * PAGE);
        r->populated_by_read = resident_pages(m, len);
    }

    a0 = vmstat("thp_fault_alloc");
    s0 = vmstat("thp_split_pmd");
    f0 = self_faults();

    t = now();
    for (size_t o = 0; o < len; o += PAGE)     /* first-touch write */
        m[o] = 1;
    r->write_ms = (now() - t) * 1e3;
    r->gbps = (double)len / (r->write_ms / 1e3) / 1e9;

    r->thp_alloc = vmstat("thp_fault_alloc") - a0;
    r->split_pmd = vmstat("thp_split_pmd") - s0;
    r->faults = self_faults() - f0;
    r->anon_huge_mb = anon_huge_mb((unsigned long)m);

    /* sustained cost: dependent random accesses, one per 4k page */
    idx = malloc(n * sizeof(*idx));
    if (!idx) {
        perror("malloc");
        exit(1);
    }
    for (i = 0; i < n; i++)
        idx[i] = i;
    for (i = n - 1; i > 0; i--) {              /* Fisher-Yates */
        size_t j = rnd() % (i + 1), tmp = idx[i];
        idx[i] = idx[j];
        idx[j] = tmp;
    }
    for (i = 0; i < n; i++)
        *(size_t *)(m + idx[i] * PAGE) = idx[(i + 1) % n] * PAGE;
    free(idx);

    t = now();
    for (i = 0; i < iters; i++)
        p = *(size_t *)(m + p);
    r->ns_access = (now() - t) * 1e9 / iters;
    sink += p;

    (void)sink;
    munmap(m, len);
}

static void print_env(void)
{
    const char *files[] = {
        "/sys/kernel/mm/transparent_hugepage/enabled",
        "/sys/kernel/mm/transparent_hugepage/defrag",
        "/sys/kernel/mm/transparent_hugepage/use_zero_page",
    };
    char buf[256];
    FILE *f;

    f = popen("uname -r", "r");
    if (f) {
        if (fgets(buf, sizeof buf, f))
            printf("kernel            : %s", buf);
        pclose(f);
    }
    for (size_t i = 0; i < sizeof files / sizeof files[0]; i++) {
        f = fopen(files[i], "r");
        if (!f)
            continue;
        if (fgets(buf, sizeof buf, f))
            printf("%-18s: %s", strrchr(files[i], '/') + 1, buf);
        fclose(f);
    }
    f = fopen("/proc/meminfo", "r");
    if (f) {
        while (fgets(buf, sizeof buf, f))
            if (!strncmp(buf, "MemAvailable:", 13)) {
                printf("MemAvailable      : %.1f GiB\n",
                       atol(buf + 13) / 1048576.0);
                break;
            }
        fclose(f);
    }
}

static int cmp_d(const void *a, const void *b)
{
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

int main(int argc, char **argv)
{
    size_t mib = argc > 1 ? (size_t)atol(argv[1]) : 4096;
    int reps = argc > 2 ? atoi(argv[2]) : 3;
    size_t iters = (argc > 3 ? (size_t)atol(argv[3]) : 20) * 1000000UL;
    size_t len = mib << 20;
    size_t regions = len / HPAGE, pages = len / PAGE;
    double *bw = calloc(reps, sizeof(double));
    double *rw = calloc(reps, sizeof(double));
    double *ba = calloc(reps, sizeof(double));
    double *ra = calloc(reps, sizeof(double));
    int warned = 0;

    printf("thp-sampling-bench: %zu MiB, %d repeats, %zu M accesses\n",
           mib, reps, iters / 1000000);
    print_env();
    printf("\nexpected if THP works: thp_alloc %zu, split_pmd %zu,"
           " faults %zu\n", regions, regions, pages);
    printf("%-10s %11s %9s %11s %10s %10s %11s %9s %10s\n", "arm",
           "write(ms)", "GB/s", "ns/access", "thp_alloc", "split_pmd",
           "faults", "AnonHuge", "read-popd");

    for (int i = 0; i < reps; i++) {
        struct result b, r;

        run_arm(0, len, iters, &b);
        run_arm(1, len, iters, &r);
        bw[i] = b.write_ms; rw[i] = r.write_ms;
        ba[i] = b.ns_access; ra[i] = r.ns_access;

        printf("%-10s %11.1f %9.2f %11.1f %10ld %10ld %11ld"
               " %8ldM %10s\n", "baseline", b.write_ms, b.gbps,
               b.ns_access, b.thp_alloc, b.split_pmd, b.faults,
               b.anon_huge_mb, "-");
        printf("%-10s %11.1f %9.2f %11.1f %10ld %10ld %11ld"
               " %8ldM %10ld\n", "readfirst", r.write_ms, r.gbps,
               r.ns_access, r.thp_alloc, r.split_pmd, r.faults,
               r.anon_huge_mb, r.populated_by_read);
        fflush(stdout);

        if (!warned && b.thp_alloc < (long)regions * 9 / 10) {
            warned = 1;
            fprintf(stderr,
                "\nWARNING: baseline got %ld of %zu THPs - the host\n"
                "is too fragmented or short of memory for this result\n"
                "to mean anything.  Free memory or use a smaller\n"
                "size.\n\n",
                b.thp_alloc, regions);
        }
    }

    qsort(bw, reps, sizeof(double), cmp_d);
    qsort(rw, reps, sizeof(double), cmp_d);
    qsort(ba, reps, sizeof(double), cmp_d);
    qsort(ra, reps, sizeof(double), cmp_d);
    printf("\nmedian first-touch write : baseline %8.1f ms"
           "  readfirst %8.1f ms   ratio %.2fx\n",
           bw[reps/2], rw[reps/2], rw[reps/2] / bw[reps/2]);
    printf("median random access     : baseline %8.1f ns"
           "  readfirst %8.1f ns   ratio %.2fx\n",
           ba[reps/2], ra[reps/2], ra[reps/2] / ba[reps/2]);
    return 0;
}
---8<--- end ---8<---

