Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29394606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UIRa7Idz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lURV/RUF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKIc-0002sg-P9; Thu, 17 Dec 2026 17:50:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xeIej-000869-HH
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:05:02 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xeIec-0004GJ-0T
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:04:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797541481;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=d2uNzRWECDCTPkaTAF7uLh/djdtF8FpSC7a4NC21XKA=;
 b=UIRa7IdzzJsErUrFd6+DAPsmrFL8rA760WwNs0AP3/DmWrzOuFRmAjgk2mOqxv1/E7IFua
 f7JOlx98x2eTSEuN+cGp8I4ql6k0cX1ImkZCmxtrRtDekUm53pjUHLe4WjohB7zxZJREdI
 87S5wy3Oa54cK8IDC8iojGba16YKSNc=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-404-6uFqgkwdMOCXMkrgqpRfnQ-1; Thu, 17 Dec 2026 21:04:39 +0000
X-MC-Unique: 6uFqgkwdMOCXMkrgqpRfnQ-1
X-Mimecast-MFC-AGG-ID: 6uFqgkwdMOCXMkrgqpRfnQ_1797541479
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5383d650f2dso21985881cf.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797541479; x=1798146279; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=d2uNzRWECDCTPkaTAF7uLh/djdtF8FpSC7a4NC21XKA=;
 b=lURV/RUFL49Alw017CssiJlHA8aBB5NzpKXH7g6pS09P4+M2sTRF/AiahWcgQOlwFa
 yK3cKYW8VVrecazzlVs4aZpFahK+0u69++YA9Etay5MPnEh4Ij7+ApM1unT/K+a6LWPj
 GyCUmUYODqVK+y0EC04Cg/2Qfvu5b+81g3+y8Zxb5ZOcC5r23Wki4mo0nbHppVUXyZGX
 F05wzIuKNDMsU7Rk4GKOCThLSlIfYUFs/f0Zrpg8JQT8DDSWAMgWeQrNzqmtvg6hqPEk
 HvdziQt/T7rzzN6deGfEghR6FXJcJP7rYRgZXOQCblvdqn3bz3ea0bKGD2VuU23VhlXT
 McNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797541479; x=1798146279;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d2uNzRWECDCTPkaTAF7uLh/djdtF8FpSC7a4NC21XKA=;
 b=HloC71kvjqyr4sbqhanyXGU6aVjBGGeqBxhm4JRGOovEyPxXpE9OMNUl32LFWnyCSw
 C+C/kCW0iYPU3ghsIENkIDymuq8Epj2cO1AwiSwpDVL2QetZUeR8Qe6YBR+8efdigDpk
 dinBF1K/SLZmOnVJyso4uGICK+KNpVuFLCXsoOtcwgK1NVcMksysHI3BzYvikgYz/hnZ
 m/5b8LCiLSRdQGh50z6Q5ZldtVjNGZUF9LDVSgdXvYDltTRXfLdyr9TSeZpfBwdd1Vb8
 rQWJI2DouB7fkyG0PBk2Xr6OhtU0awXTSYoZc7SEUj6+wqcKmwjSpPwsxG15diY5xO8Q
 C3mw==
X-Gm-Message-State: AB4q+uHPpfjuGxGUJ+xp6hedO9HREYrBzrKnBxGAmp/HNAb9L4qA6WC/
 9KpFti7bKzUo8H494TU91oQ7cOrop+dE3b0xHtJ3Qm+N0U9Dd8KER7lH29RZUNrBqSfQQG7CAeS
 eTa+G/1fDqq4RorNiUuTH48drKR0kBmBwD/noKji1uk/MzImpXizk/fcy
X-Gm-Gg: AZFdTZc3pxIX9UjMtpuV4Qa0q2txjs5EkrYiydgaCEw6OJisE3qCz3R4MdJdIQXmmKN
 5pE+9BDM0eFGoZLeCIqQZLi8Gr5ixrI4oCY5EzIHXoH5fbyhJ88E+sNVj7qNzXeD8m7O6EFiWTN
 stzmzvEGBZE/F1wWpLUnanXPkgK3pTgcurUfz4FM7vnWxt3pPSRiC7NnRCkIXQUlzqxkOAHoRLI
 E2r+G8rjPPZLeHek8M+MjdK9oPJcv5SWHDroLbqINhbmIxMoVyhwzBfkE7E5XH7Ya2YgveA0qO/
 s9eSx2fqv+eGG4cD0U94om4MOVs+EioT2N2PFl7TyWfo9mioZaPY8XMSRzI3/S48TQ2EzXCbcWS
 XHT+HpN7xrt9sZdi63NGIYih6wzUHV3yArjst9X7UxlM/LdLbC8WyCH8=
X-Received: by 2002:ac8:570e:0:b0:560:2999:ed4c with SMTP id
 d75a77b69052e-56050aa0b95mr44563261cf.15.1797541478501; 
 Thu, 17 Dec 2026 13:04:38 -0800 (PST)
X-Received: by 2002:ac8:570e:0:b0:560:2999:ed4c with SMTP id
 d75a77b69052e-56050aa0b95mr44562651cf.15.1797541477898; 
 Thu, 17 Dec 2026 13:04:37 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e0b1e4dsm52866251cf.19.2026.12.17.13.04.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:04:37 -0800 (PST)
Date: Thu, 17 Dec 2026 16:04:36 -0500
From: Peter Xu <peterx@redhat.com>
To: "Denis V. Lunev" <den@openvz.org>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Philippe Mathieu-Daude <philmd@oss.qualcomm.com>,
 Fabiano Rosas <farosas@suse.de>, "Denis V. Lunev" <den@virtuozzo.com>
Subject: Re: [PATCH v2 1/6] memory: publish a dispatch tree only once it is
 complete
Message-ID: <ayROZLx0_jKsBS6u@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20260911142345.3999518-1-den@openvz.org>
 <20261105172244.2804598-2-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261105172244.2804598-2-den@openvz.org>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 05, 2026 at 06:22:39PM +0100, Denis V. Lunev wrote:
> From: Denis V. Lunev <den@openvz.org>
> 
> generate_memory_topology() assigns view->dispatch and then fills the tree
> through it, because flatview_add_to_dispatch() reaches the dispatch back
> through the view. Nothing can observe the half-built tree today, since
> the view is not published to an address space until the render returns,
> but the ordering is there to trip over the moment anything builds a tree
> for a view which is already visible.
> 
> Pass the dispatch down instead of routing it through the view, and store
> it into the view once it is built. Extract the build into
> flatview_build_dispatch() while doing so, since that is the natural unit
> to publish.
> 
> CC: Paolo Bonzini <pbonzini@redhat.com>
> CC: Peter Xu <peterx@redhat.com>
> CC: Philippe Mathieu-Daude <philmd@oss.qualcomm.com>
> CC: Fabiano Rosas <farosas@suse.de>
> Signed-off-by: Denis V. Lunev <den@virtuozzo.com>
> ---
>  system/memory-internal.h |  4 +++-
>  system/memory.c          | 27 +++++++++++++++++++--------
>  system/physmem.c         | 16 ++++++++--------
>  3 files changed, 30 insertions(+), 17 deletions(-)
> 
> diff --git a/system/memory-internal.h b/system/memory-internal.h
> index b2b9b5b0c5..d06c136744 100644
> --- a/system/memory-internal.h
> +++ b/system/memory-internal.h
> @@ -32,7 +32,9 @@ void flatview_unref(FlatView *view);
>  
>  extern const MemoryRegionOps unassigned_mem_ops;
>  
> -void flatview_add_to_dispatch(FlatView *fv, MemoryRegionSection *section);
> +void flatview_build_dispatch(FlatView *fv);
> +void flatview_add_to_dispatch(FlatView *fv, AddressSpaceDispatch *d,
> +                              MemoryRegionSection *section);
>  AddressSpaceDispatch *address_space_dispatch_new(FlatView *fv);
>  void address_space_dispatch_compact(AddressSpaceDispatch *d);
>  void address_space_dispatch_free(AddressSpaceDispatch *d);
> diff --git a/system/memory.c b/system/memory.c
> index 56c5dd6c8a..33bd97c9a3 100644
> --- a/system/memory.c
> +++ b/system/memory.c
> @@ -745,10 +745,27 @@ static MemoryRegion *memory_region_get_flatview_root(MemoryRegion *mr)
>      return NULL;
>  }
>  
> +void flatview_build_dispatch(FlatView *view)
> +{
> +    AddressSpaceDispatch *d;
> +    int i;
> +
> +    assert(!view->dispatch);
> +
> +    d = address_space_dispatch_new(view);
> +    for (i = 0; i < view->nr; i++) {
> +        MemoryRegionSection mrs =
> +            section_from_flat_range(&view->ranges[i], view);
> +        flatview_add_to_dispatch(view, d, &mrs);
> +    }
> +    address_space_dispatch_compact(d);
> +
> +    qatomic_rcu_set(&view->dispatch, d);

IIUC rcu_set is not needed at least for now, as the flatview is a newly
allocated, better drop to be clear if correct.  The as->current_map is the
one real being protected, afaiu.

> +}
> +
>  /* Render a memory topology into a list of disjoint absolute ranges. */
>  static FlatView *generate_memory_topology(MemoryRegion *mr)
>  {
> -    int i;
>      FlatView *view;
>  
>      view = flatview_new(mr);
> @@ -760,13 +777,7 @@ static FlatView *generate_memory_topology(MemoryRegion *mr)
>      }
>      flatview_simplify(view);
>  
> -    view->dispatch = address_space_dispatch_new(view);
> -    for (i = 0; i < view->nr; i++) {
> -        MemoryRegionSection mrs =
> -            section_from_flat_range(&view->ranges[i], view);
> -        flatview_add_to_dispatch(view, &mrs);
> -    }
> -    address_space_dispatch_compact(view->dispatch);
> +    flatview_build_dispatch(view);
>      g_hash_table_replace(flat_views, mr, view);
>  
>      return view;
> diff --git a/system/physmem.c b/system/physmem.c
> index a7300bb9d9..2cfdb1e6b4 100644
> --- a/system/physmem.c
> +++ b/system/physmem.c
> @@ -1350,9 +1350,9 @@ static void phys_sections_free(PhysPageMap *map)
>      g_free(map->nodes);
>  }
>  
> -static void register_subpage(FlatView *fv, MemoryRegionSection *section)
> +static void register_subpage(FlatView *fv, AddressSpaceDispatch *d,
> +                             MemoryRegionSection *section)
>  {
> -    AddressSpaceDispatch *d = flatview_to_dispatch(fv);
>      subpage_t *subpage;
>      hwaddr base = section->offset_within_address_space
>          & TARGET_PAGE_MASK;
> @@ -1381,10 +1381,9 @@ static void register_subpage(FlatView *fv, MemoryRegionSection *section)
>  }
>  
>  
> -static void register_multipage(FlatView *fv,
> +static void register_multipage(FlatView *fv, AddressSpaceDispatch *d,
>                                 MemoryRegionSection *section)

Trivial, but I think we can drop fv here directly, it never users it
(already set in the MRS).

>  {
> -    AddressSpaceDispatch *d = flatview_to_dispatch(fv);
>      hwaddr start_addr = section->offset_within_address_space;
>      uint16_t section_index = phys_section_add(&d->map, section);
>      uint64_t num_pages = int128_get64(int128_rshift(section->size,
> @@ -1401,7 +1400,8 @@ static void register_multipage(FlatView *fv,
>   *
>   * where s stands for subpage and P for page.
>   */
> -void flatview_add_to_dispatch(FlatView *fv, MemoryRegionSection *section)
> +void flatview_add_to_dispatch(FlatView *fv, AddressSpaceDispatch *d,
> +                              MemoryRegionSection *section)
>  {
>      MemoryRegionSection remain = *section;
>      Int128 page_size = int128_make64(TARGET_PAGE_SIZE);
> @@ -1413,7 +1413,7 @@ void flatview_add_to_dispatch(FlatView *fv, MemoryRegionSection *section)
>  
>          MemoryRegionSection now = remain;
>          now.size = int128_min(int128_make64(left), now.size);
> -        register_subpage(fv, &now);
> +        register_subpage(fv, d, &now);
>          if (int128_eq(remain.size, now.size)) {
>              return;
>          }
> @@ -1426,7 +1426,7 @@ void flatview_add_to_dispatch(FlatView *fv, MemoryRegionSection *section)
>      if (int128_ge(remain.size, page_size)) {
>          MemoryRegionSection now = remain;
>          now.size = int128_and(now.size, int128_neg(page_size));
> -        register_multipage(fv, &now);
> +        register_multipage(fv, d, &now);
>          if (int128_eq(remain.size, now.size)) {
>              return;
>          }
> @@ -1436,7 +1436,7 @@ void flatview_add_to_dispatch(FlatView *fv, MemoryRegionSection *section)
>      }
>  
>      /* register last subpage */
> -    register_subpage(fv, &remain);
> +    register_subpage(fv, d, &remain);
>  }
>  
>  void qemu_flush_coalesced_mmio_buffer(void)
> -- 
> 2.53.0
> 

-- 
Peter Xu

