Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A94606A322
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nd4G+KKZ;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mk28Egiq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdCRp-0007bK-Ej; Mon, 14 Dec 2026 15:15:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdCQg-0006uE-Ls
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 15:13:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdCQc-0000Cv-8x
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 15:13:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797279222;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=6rsaM9fi0M4SAdw7MAUcz6C0tvtMcqhAYkKp8xpy0xw=;
 b=Nd4G+KKZic7dq3smYnTs9/hyVuASKUidODqsuAmQBYB6tMrmyCW4sn3APDzZxWH51eg87z
 0gHSy6pzrQza7odimL/p8G3DIY2NA8Iff357jH4qX3H9yJge32u8Mz2vB47Vgr+GazOeFT
 pDAuPN1GA64uFUa87bA8SCZAENKjoA0=
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-135-CRNzJiKkOQWcKw_Jd2cjdw-1; Mon, 14 Dec 2026 20:13:40 +0000
X-MC-Unique: CRNzJiKkOQWcKw_Jd2cjdw-1
X-Mimecast-MFC-AGG-ID: CRNzJiKkOQWcKw_Jd2cjdw_1797279219
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38355b03cb8so4716233eec.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 12:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797279219; x=1797884019; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6rsaM9fi0M4SAdw7MAUcz6C0tvtMcqhAYkKp8xpy0xw=;
 b=mk28EgiqA0M5moFKelgaF3Tko+fUv2PtpcbNKZ7Sxe+dutq56z5+HEYcihtUgDwPMi
 YWKSgqV0VJRJlmm6EQtQ6qzA21iYfO8a843u2f2VAGOpqLVc959yOjIkoK+sigTA22Cr
 JNBBrZle5+ARnK7Ag1xiRUIoYBGZiXh1ENSFqoksPI4pY3+ihzvb5puVsTTiVL4k8vmL
 PyNqz4r7vZ6QxwygbaN90KQXZZLWAGPhiiHiKLvqCTDbUEPI/Nghq8NI8tzkwv7rzOOt
 w0IeIbXwQVaXnag9MiK5yr7/6YXN0Bcs1csDDWsnkxNGtyHEjyrFl2Yq+cdWUoKiDMn3
 /g+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797279219; x=1797884019;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6rsaM9fi0M4SAdw7MAUcz6C0tvtMcqhAYkKp8xpy0xw=;
 b=eLQKRbXKw0sRrzHsrX+K20FpJu1Iw4WYFaRWSbzP+JeVAtoQsROD9bXlFyVHof8Ldx
 bnTUo/7pqpQC/a/jpPhirX7yyWNc1Akf/1RZGI77Np/EHjuP+tULG/O5UYwJB6WyX1eM
 lizMJ46aRVGEgozhirFu7U20+amqhzmW/PmTe8Wq00H4ifgTL2A0qABONIfCGeCjfYUs
 pJUl5SMNYV9d5AMOYy3req98ZO48kxL/fpNoDpnS0Q8z629+f3J/vPPg+kanNGrW1MXz
 ay7D3n5lFrVQ4bX28MZqNJrievseKtQkcm1AP9r0a1lWsuKhRpd0B9+31b5d7wrm/rF3
 s2gw==
X-Gm-Message-State: APuU4Z/8Vqiuiu0PdEZxhBJNsdLqolAW6V9rFlrH1AoT8/aa9b3V0gGV
 O8fGevWEYXN0sK54Mo4I92UAWqH5Hkz7rj4p8ZHww88as5gyXSwh14yX8CDlwK/mJFcbxAoxsuC
 2lamE3j31jbarpW1Kq8TbgpN6lUvp3CL4GY8k87Qgt8whx0mVevl9eVll
X-Gm-Gg: AZFdTZfsY/XwW/uDojWVtmq/9PLgSZiR4uIac2cTHfgZjAIr8FWfbsxsDrKEra+kgdD
 urM2xuqP8tKYnw2mlePQDNNPcEeKm57cHvubENbjNgxiKcF9lT1CK3lb1xpmQPztYeUJ3rr7wwe
 mXj30WHyYWJFDFfrzGYVH56iwoGqSkWMz6dv5OJjPpbUzLa8XyrhhJcGURUz9bSMPfkbwVxhf7d
 l8bW4uXUsK+AGsAi4qmkydzTtgcKRbjSIsTSxEHEskGQfVgXX8FKE5Ovgns1n6EbCwi6cQ9Y29J
 qqQRUwYZlE1tenTFeAlCelGkjUP+PKiwR0acvHMd5dekb6aHlefhedaLAQMIam8dSi0Bvtg7xrO
 h68s2gYZcXZCRzqrLwc9oGeCwGOUzy50dfuRznOMgkzmP
X-Received: by 2002:a05:701a:cc81:10b0:1b7:5dfe:be22 with SMTP id
 a92af1059eb24-1b75dfebfc2mr3028211c88.40.1797279218518; 
 Mon, 14 Dec 2026 12:13:38 -0800 (PST)
X-Received: by 2002:a05:701a:cc81:10b0:1b7:5dfe:be22 with SMTP id
 a92af1059eb24-1b75dfebfc2mr3028188c88.40.1797279217756; 
 Mon, 14 Dec 2026 12:13:37 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7755ce247sm6966579c88.12.2026.12.14.12.13.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:13:37 -0800 (PST)
Date: Mon, 14 Dec 2026 15:13:35 -0500
From: Peter Xu <peterx@redhat.com>
To: Simone Tiraboschi <stirabos@redhat.com>
Cc: qemu-devel@nongnu.org, farosas@suse.de, infra.ai.cloud@bitdeer.com,
 pbonzini@redhat.com, berrange@redhat.com
Subject: Re: [PATCH 0/2] migration/dirtyrate: avoid populating guest RAM
 during page sampling
Message-ID: <ayBN7xiLTDgzbvYo@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261212110449.490000-1-stirabos@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212110449.490000-1-stirabos@redhat.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Simone,

Thanks for the patch.  Questions below.

On Sat, Dec 12, 2026 at 12:04:47PM +0100, Simone Tiraboschi wrote:
> While investigating a performance issue on KubeVirt, where the dirty rate
> is sampled every 30 seconds for a Prometheus metric, we found that
> calc-dirty-rate in page-sampling mode populates large amounts of guest
> memory that the guest never touched.
> 
> The sampling reads 512 random 4k pages per GiB.  With THP, each of those
> reads installs the huge zero page over the whole 2 MB region it lands in,

You mentioned huge zero page, so I assume you're using anonymous.

> so one measurement is enough to populate a large fraction of an idle
> guest.  Measured with /proc/pid/pagemap on an idle 1 GiB guest, one
> calc-dirty-rate with the default 512 samples and calc-time 2:
> 
>   before: 1536 -> 165376 present 4k pages (+640 MiB)
>   after :  1056 ->   1056 present 4k pages (+0)

But then, you reported 640MB page populated.  Is it real?  Are they simply
zero pages?  Or are you using shmem?

IMO it's fine populating zero pages - why not?  It doesn't consume resident
memory, and afaiu that's exactly what zero page is for..

> 
> In 2, 3 cycles statistically almost all the guest memory is mapped.
> The guest then, on older kernels, pays 4k COW faults over all of that
> memory later on.

Then here, you mentioned "CoW faults" for 4K all over.  It sounds like your
workload did write to the "used to be 2M huge zero page" region, but then
if those pages are written very soon, I'm confused why mincore() matters at
all when sampling.. because even if sample code didn't populate them,
they'll be written..

Would you please describe your use case slightly more?

One thing to mention is, I normally treat "most of the guest pgtable empty"
simple case and uncommon, not only because Windows should populate all
pages and zero them upfront.. but also because even if a Linux system in
series use it shouldn't have most of the memory idle: page cache can be
pretty aggressive eating most of it too, even if most of them are clean.

It's still good to think about optimizing very idle cases for special use
case (maybe VDI?  I'm not sure), but please kindly spell out what is the
major use case for you.

> 
> Performance is a wash or better: the sampling pass gets substantially
> cheaper on guests with a lot of untouched memory, and somewhat more
> expensive on fully populated ones, in both cases by an amount that is
> small against the calc-time. Numbers are in patch 2.
> 
> How much the guest suffers depends on the host kernel. On kernels
> without commit 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault",
> merged in v6.13), the first guest write into a 2 MB region that sampling

This is a question for kernel, IMHO we should avoid QEMU change to
cooperate something kernel mm assumes transparent, unless we have very good
reason..

The other thing is, I personally don't like the approach ignoring swapped
out pages, assuming they're not changed.  On a QMP command it means it can
also mean regressing if a page swapped out, written and swapped out again.

> had backed with the huge zero page shatters the PMD, costing 512 extra
> faults for that region plus khugepaged work to undo it.
> On v6.13 and later the wp-fault installs a THP directly:
> I confirmed on a v7.3 host that thp_split_pmd does not move.
> So, although already mitigated in the kernel, I think that the QEMU-side
> fix is still worth having: it avoids populating memory nobody asked for
> regardless of kernel version, and it makes the sampling pass cheaper
> on sparsely allocated guests.

What I think could be a more solid problem is, when in a tiered VM reading
swapped out pages can indeed cause unwanted fault ins, rather than zero
pages.  I'm not sure if that's part of issue you want to fix, but if so IMO
maybe the memtier approach in general that was discussed here may help:

https://www.youtube.com/watch?v=sF3KnofG-Bg

Said that, I agree zero population and reading code page is different.  I
still want to understand the real problem you're tackling with first.  Say,
have you tried to monitor the VMs and do you see a lot of real idle guest
in a production deployment (or did you just try sampling with a fresh boot
VM but it may or may not happen in production)?

PS: just FYI, something similar concept like this was on a todo list of
migration, here:

https://wiki.qemu.org/ToDo/LiveMigration#Avoid_page_population_when_page_is_not_populated

But that requires a change in mincore() syscall to report real presence,
rather than ignoring swapped.  IMO that may be more helpful if something
like that available.

Thanks,

> 
> Patch 1 adds a qemu_page_resident() helper wrapping mincore(2).
> Patch 2 uses it in the page-sampling path to skip pages the host has not
> populated, instead of reading them.
> 
> Two things I would like feedback on:
> 
> - With this change, pages that are not resident at the end of the
>   measurement are counted clean.  That covers never-populated pages, but
>   also pages discarded by ballooning or free page reporting, and pages
>   the host has swapped out; mincore(2) cannot distinguish them.  Counting
>   them clean looks right to me for a metric that estimates migration
>   cost, but it does change what the metric reports on a host under memory
>   pressure or with ballooning active.
> 
> - More generally, dirty-bitmap and dirty-ring modes are implicitly not
>   affected because they do not read guest memory at all.
>   So valid alternatives are already available. That said, I am
>   happy to treat this series as hardening for people who cannot use them.
> 
> The problem was originally spotted with Luiz Capitulino, and Andrea
> Arcangeli suggested checking residency rather than reading page contents.
> 
> I am aware the tree is in freeze; this is not a regression fix, so it is
> aimed at the next cycle.
> 
> Simone Tiraboschi (2):
>   util/osdep: add qemu_page_resident()
>   migration/dirtyrate: do not populate guest RAM while sampling
> 
>  include/qemu/osdep.h  | 21 +++++++++++++++++
>  meson.build           |  4 ++++
>  migration/dirtyrate.c | 54 +++++++++++++++++++++++++++++++++++++++----
>  util/osdep.c          | 29 +++++++++++++++++++++++
>  4 files changed, 104 insertions(+), 4 deletions(-)
> 
> -- 
> 2.56.1
> 

-- 
Peter Xu

