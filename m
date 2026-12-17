Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB6A606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fm+8gB3j;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LLBRK4Gr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKIn-0003Tf-BY; Thu, 17 Dec 2026 17:50:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xeJj3-0002JG-SV
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 17:13:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xeJj0-0005N5-UW
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 17:13:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797545599;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=RPImfKncsknPmVw/otnZOyirpkAweEQLkbEsiosbYAs=;
 b=Fm+8gB3j6PyEbNYp8U/Rwt5LfaKVX1dNfRzuMEIxycyEeWq4+DhPjZHbSohFIawQWlosEr
 SfLQTUT2CUDnnraowKOdRk8DcON7y7Z1ZXX+bExCZ81b2Q87mvN2CArGlbDcw11LL8Xc/J
 Bw+AyWXGFOfNCTx5mI9jTUCZaculSyY=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-60-BE3uL96WNX2FdKl3x9WqLg-1; Thu, 17 Dec 2026 22:13:17 +0000
X-MC-Unique: BE3uL96WNX2FdKl3x9WqLg-1
X-Mimecast-MFC-AGG-ID: BE3uL96WNX2FdKl3x9WqLg_1797545597
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55f25154c37so22134281cf.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 14:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797545597; x=1798150397; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RPImfKncsknPmVw/otnZOyirpkAweEQLkbEsiosbYAs=;
 b=LLBRK4GrMc7FkoGnytqv2qvv9BSxKJ/GZzxPloMciiUJhnerb89rGBZrCtdaY5iGAU
 hggQ/EdBZJvG8SqfZZOv/e9COskZfEi1khtW67PglUKKShCRi/3+XiHKBJOV+me1THNl
 XtBKI11chKgc9mW74HD/8/OuhsrKZXgN3p71Y24fIXxQj2rQV91omLhmN/scgHBhN4vb
 n/w2SWS7cWpv9XQlA8s5E+ciuCwdjvfFIkUuPtaV8MW/Th26S7UflM0C7EhOzRL6HnZ+
 QyDKNl+6R901CXB9JN6KAZM9zhLlmEs9t7i3PelXdHEwsUT6iWIVkhD78KDjOk030nQf
 f5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797545597; x=1798150397;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RPImfKncsknPmVw/otnZOyirpkAweEQLkbEsiosbYAs=;
 b=lmM0gZmyCAJeYitgGmCT3gNdJ9VJS6zkEFL7GvziVKyz4onyK8XYwVzEvlBRbz7Jp2
 p+YFXLvBLVdxGQXXMYghy+qSB6VkJgRjj1ncQxLqhrGv6pNTRnvIclQ3lGfPdoHVad4k
 q6LgNLGJ4zuX/v4LdgSdVmHGft//vU+Lv1DebV55emUJOfk6cnEq6tv4ds3FcEThywQq
 ohlFaqbsmxc/Rx5380daoe9SF02ljMl1ps4JGiHa3t3ObJ/qyIlRNOxc98zH20WXTM2M
 2eaf/xO7ZGJZoKEPncL24nlgFLdezgHAXk6PFbPX5/ODnihsxvbpDaJwQeZHLRaoIs+H
 nYIQ==
X-Gm-Message-State: AB4q+uEWgQrzBbNsN6a8xWEQp1HEXO7e6+cRmGz/i5qtsoCY67iVw8me
 Uf7bjtr1CTPdCEHCgOGY4AZV0JchppyDv3z03/lnTTE+/jtWPB/4k8+bjg+olau6lC6D092+AUh
 eKRB7U40usQnaccR+4ouL3IxwrOFdBQr4qWs6Fu5bJkiujFY7zoBhmnzQ
X-Gm-Gg: AZFdTZcqd/ZVcmLpgw3qG1166NJrJi24CXcdGgc7gs7f9SRAgfTP9dNEZxnEFkATvE5
 kjSuRg4yJd8qNikzXrbAVuv4rODiy0PSEhf5pIJBzTzDBPvS2PU8x8YaPqpnkynjCxH5cPXc002
 stHnKRLxmYciJT1qUlSuwtMu0YC4P7qdfLtp9/gqnDgC9INkvmuzu8e2qUWNVi/FuFGWO6Zo8GP
 s8WJCrmblfECkXROJDc9bGSXhVyHAmci6CPQXaDLeVbkIvelrYth7axtvDmAMVnMvtOZlBQLswp
 E2Gn/44vqOuBhp7UF6bL3mPNPaAxYY+DZc2MYXGQbqFOtxG+YhIRPk9i+q06EL7R1H62mKsLNe8
 6N+IssRdPGXJFWaORrBMj5iAzolqgGw493zgul8grdyjQAqUyVSouEIY=
X-Received: by 2002:a05:622a:4c8b:b0:560:49a:3f82 with SMTP id
 d75a77b69052e-560508e2028mr52454391cf.8.1797545596671; 
 Thu, 17 Dec 2026 14:13:16 -0800 (PST)
X-Received: by 2002:a05:622a:4c8b:b0:560:49a:3f82 with SMTP id
 d75a77b69052e-560508e2028mr52453831cf.8.1797545595966; 
 Thu, 17 Dec 2026 14:13:15 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e086ed9sm54877241cf.4.2026.12.17.14.13.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:13:15 -0800 (PST)
Date: Thu, 17 Dec 2026 17:13:13 -0500
From: Peter Xu <peterx@redhat.com>
To: "Denis V. Lunev" <den@openvz.org>
Cc: qemu-devel@nongnu.org, Fabiano Rosas <farosas@suse.de>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Philippe Mathieu-Daude <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, Marcelo Tosatti <mtosatti@redhat.com>,
 "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>,
 "Denis V. Lunev" <den@virtuozzo.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: Re: [PATCH v2 0/6] migration: cut destination-side downtime on a big
 guest
Message-ID: <ayReeVmUUxc64OuI@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20260911142345.3999518-1-den@openvz.org>
 <20261105172244.2804598-1-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261105172244.2804598-1-den@openvz.org>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 05, 2026 at 06:22:38PM +0100, Denis V. Lunev wrote:
> Patch 3 helps every guest; its saving tracks device count. Patch 6
> scales with vCPUs: 21 ms on the large guest, 1 ms on the small one.
> Both guests map only the SynIC message page; one which also maps the
> event page saves about twice as much.

Somehow patch 3 is not in my inbox, nor can I find it in my qemu-devel
directory.. I'll comment by replying here directly.

The patch can be seen on lore, this one:

https://lore.kernel.org/qemu-devel/20261105172244.2804598-4-den@openvz.org

One thing I want to raise attention is, I think we need someone from TCG
side to have a look at whether we can assume tlb_set_page_full() won't be
used during early boot and migration loadvm in progress.  For that, I'm
copying PeterM and Richard.

PS: the English reads weird all over.. I bet it's obvious to most.  But
it's ok at least to me; this is a good piece of work and will help a lot
for QEMU's migration or boot.  Let's land it sooner, hopefully early 12.0.

========= patch 3 review starts ===========

Commit log:

> Regenerating a flatview spends most of its time building the radix tree
> used to translate addresses through it, not rendering the view.

Please in this part of commit log, attach profiling results of how much
used for building the array, and how much is for the radix dispatcher.  IMO
that's important info.  I think your final results proved it worthwhile,
but still this part is helpful to justify in form of micro benchmark.  And

it's important too because AFAIU this this the core on why the trick could
help, or it won't.

> The array answers the question the tree does except for one caller: a
> lookup which asks for the page a subpage container stands for, rather
> than the range covering the address, still needs the tree and builds it.
> That is the softmmu TLB fill and the iotlb entry lookup.

Please help extend a bit here on why the softmmu TLB fill requires the
subpage container.

I am not familiar with TCG but I followed the caller indeed
address_space_translate_for_iotlb() does invoke the translation without
resolve_subpage selected, hence it'll, IIUC, be the only one that can see
the subpage container.

IOW, I think the statement seems off too in that I'm not sure what is the
"and iotlb entry lookup" part was talking about: TCG seems to be the only
user of subpage container and that API.

> @@ -3147,7 +3147,17 @@ int qemu_loadvm_state(QEMUFile *f, Error **errp)
>  
>      cpu_synchronize_all_pre_loadvm();
>  
> +    /*
> +     * A load which follows a run, such as a snapshot, starts with the window
> +     * already closed. Reopen it: the guest is stopped for the whole load, and
> +     * vm_prepare_start() closes it again before anything runs.
> +     */
> +    flatview_dispatch_defer_begin();

Here I'd remove the comment.  One thing is, if we have nested I'd prefer a
depth++ like thing, not blindly set true/false and comment on why it works.

The other thing is, "start with the window already closed" is so
unobvious... I believe the comment meant this part:

> +static bool flatview_dispatch_deferred = true;

Where it was initialized true.  IMHO when we have both begin/end functions,
let's use it explicitly, so I prefer begin() at boot, and end() it
properly, so whoever reads these helpers can find them paired.

> +static void flatview_build_sections(FlatView *view)
> +{
> +    unsigned i;
> +    MemoryRegionSection *sections;
> +
> +    assert(!view->sections);
> +
> +    sections = g_new(MemoryRegionSection, view->nr + 1);
> +    sections[0] = (MemoryRegionSection) {
> +        .fv = view,
> +        .mr = &io_mem_unassigned,
> +        .size = int128_2_64(),
> +    };

IMHO there's no need to build sections[0] every time, instead it can be put
into flatview_lookup_section() as a static structure whenever
flatview_lookup() fails the hit.

> +    for (i = 0; i < view->nr; i++) {
> +        sections[i + 1] = section_from_flat_range(&view->ranges[i], view);
> +    }
> +
> +    qatomic_rcu_set(&view->sections, sections);
> +}

[...]

> +void flatview_dispatch_defer_end(void)
> +{
> +    unsigned n_views = 0, n_ranges = 0;
> +    GHashTableIter iter;
> +    gpointer value;
> +
> +    assert(bql_locked());
> +
> +    if (!flatview_dispatch_deferred) {
> +        return;
> +    }
> +    flatview_dispatch_deferred = false;

Commented before: IMHO a deferred-- would be better and clearer.

> +
> +    if (!flat_views) {
> +        return;
> +    }
> +
> +    g_hash_table_iter_init(&iter, flat_views);
> +    while (g_hash_table_iter_next(&iter, NULL, &value)) {
> +        FlatView *view = value;
> +
> +        if (!view->dispatch) {
> +            flatview_build_dispatch(view);
> +            n_views++;
> +            n_ranges += view->nr;
> +        }
> +    }
> +
> +    trace_flatview_dispatch_drain(n_views, n_ranges);

IMHO this is an overkill.  Can we simply re-kick-off the topology update
code to rebuild everything?

This will partly matter too on whether fv->dispatcher needs to be rcu
protected at all: if we always rebuild the whole flatviews, IMHO we don't
need rcu protection for fv->dispatcher, because fvs are already protected
with rcu.

> +}

[...]


> +static AddressSpaceDispatch *flatview_dispatch(FlatView *fv)
> +{
> +    AddressSpaceDispatch *d = qatomic_rcu_read(&fv->dispatch);
> +
> +    if (unlikely(!d)) {
> +        flatview_build_dispatch(fv);

This is the most dangerous change to me, and this is the part that I want
TCG people to check.

This path can be invoked in TCG's tlb_set_page_full(), AFAICT.  But I think
it's buggy, because I never saw where tlb_set_page_full() took BQL.  Here
your "dynamically create dispatcher" idea _only_ works if the caller that
needs a boost always holds the BQL.  Nothing guarantees it so far.

My guess is TCG didn't yet crash only because tlb_set_page_full() is never
run during deferred phase (either boot, or migration loadvm).

But in that case, we'd want to check with TCG people to see if we can
simply add an assertion in tlb_set_page_full() to assert(deferred==0) so
the subpage container is valid.

Then IIUC with above, we can completely drop the "dynamically generate
dispatcher", or "let's upgrade RCU read lock to BQL lock, assuming the
caller always have it" idea, relying on the end() to rebuild dispatchers in
one shot only.

> +        d = fv->dispatch;
> +    }
> +
> +    return d;
> +}

-- 
Peter Xu

