Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0769606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtBjXa6m
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb3PZ-0001Mj-UF; Tue, 08 Dec 2026 17:11:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xb3PU-0001M2-07; Tue, 08 Dec 2026 17:11:44 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xb3PQ-0000vD-LK; Tue, 08 Dec 2026 17:11:43 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 30DDC412A1;
 Tue,  8 Dec 2026 22:11:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 453231F00936;
 Tue,  8 Dec 2026 22:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796767898;
 bh=LNuUQm/W/S2ksYd2e5w6Wj9+Qlg3wAxlk5YOvqCnuDA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=UtBjXa6mTTeZ83FNejDagQxh1ZP9bn3opiG+JiXDyOouf3QdUkYoiKqUztJV+C4F5
 ysMli6sumIeA9/o4z4iikZPClHB7sMKBjmRxRPet0n9GHXAClGglWRL0Tol7Di+W41
 aalLD7yG3bG28h1ZQV/YAMpGYS7gZKmXzbv2aGigCNTLK0Rlt4YimOUgHCYxbg2t4f
 FVuFU4U4E9/A32NgLtcCv+mA1zMe2dSEy8+lRknkAkUpr/RLBxYIixW97ezPq32rz3
 j0nczcuAwy6NOlAQ8hGzbtqyqpXWdZPLdYfSGf9Wy8KEMU8eNb21LnmynNKHWjFDJC
 TDfPmGXp89uOg==
Date: Tue, 8 Dec 2026 23:11:32 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: qemu-devel@nongnu.org, Damien Le Moal <dlemoal@kernel.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 Markus Armbruster <armbru@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Eric Blake <eblake@redhat.com>,
 qemu-block@nongnu.org, Sam Li <faithilikerun@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>,
 Jeuk Kim <jeuk20.kim@samsung.com>, Daejun Park <daejun7.park@samsung.com>
Subject: Re: [PATCH v19 06/11] qcow2: add zoned emulation capability
Message-ID: <axiAlB8Ovs07Zv-i@ryzen>
References: <20261127171108.3256778-1-cassel@kernel.org>
 <20261127171108.3256778-7-cassel@kernel.org>
 <20261208201119.GC302895@shajnocz.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208201119.GC302895@shajnocz.csb>
Received-SPF: pass client-ip=172.234.252.31; envelope-from=cassel@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Stefan,

As you probably know, I took over this patch series after v14.

On Tue, Dec 08, 2026 at 03:11:19PM -0500, Stefan Hajnoczi wrote:
> On Fri, Nov 27, 2026 at 06:11:03PM +0100, Niklas Cassel wrote:
> > diff --git a/block/qcow2-refcount.c b/block/qcow2-refcount.c
> > index df7f6d2f23..0f20fa353e 100644
> > --- a/block/qcow2-refcount.c
> > +++ b/block/qcow2-refcount.c
> > @@ -1239,6 +1239,13 @@ int qcow2_write_caches(BlockDriverState *bs)
> >          }
> >      }
> >  
> > +    if (s->wp_cache) {
> > +        ret = qcow2_cache_write(bs, s->wp_cache);
> 
> qcow2_cache_entry_flush() has special cases for the block and l2_table
> caches. It probably also needs special cases for the wp_cache.

It is only needed if you add a overlay check type.

> 
> The special cases over qcow2's overlap check mechanism and blkdebug
> support. Both probably need to be extended to handle wp metadata.

AFAICT, neither a overlap check type or a blkdebug event is mandatory.
Most extensions don't add them and nothing in docs/ asks for either.
Adding it would also require a new QAPI member.

I guess the strongest agument is that all existing caches (l2_table and
block cache) have its own overlap check type and blkdebug event, so I
guess it makes sense for wp_cache to also have the same.

Too bad no one commented on this for the first 18 versions, but I will
add a overlap check type and a blkdebug event for v20.


> 
> > +/*
> > + * Read/Write the new wp value for zone `index` through write pointer
> > + * cache. Reads return the value currently held in the cache, which may
> > + * be ahead of the on-disk value if the cache hasn't been flushed yet.
> > + * Writes update the cache and mark the entry dirty.
> > + */
> > +static int coroutine_fn GRAPH_RDLOCK
> > +qcow2_rw_wp_at(BlockDriverState *bs, uint64_t *wp,
> > +                  int32_t index, bool is_write)
> 
> Why is index int32_t? Existing zoned storage code uses unsigned int or
> uint32_t for write pointer indices and nr_zones. The callers in this
> patch are also unsigned.
> 
> I would prefer an unsigned type so we don't have to worry about negative
> values.

Sure, will change it to uint32_t in v20.


> 
> > +{
> > +    BDRVQcow2State *s = bs->opaque;
> > +    uint64_t wp_byte_off = sizeof(uint64_t) * index;
> > +    uint64_t cluster_file_off =
> > +        s->zoned_header.zonedmeta_offset +
> > +        (wp_byte_off & ~((uint64_t)s->cluster_size - 1));
> > +    size_t off_in_cluster = wp_byte_off & (s->cluster_size - 1);
> > +    void *cluster_buf;
> > +    uint64_t *slot;
> > +    int ret;
> > +
> > +    assert(s->wp_cache != NULL);
> > +
> > +    qemu_co_mutex_lock(&s->lock);
> > +    ret = qcow2_cache_get(bs, s->wp_cache, cluster_file_off, &cluster_buf);
> > +    if (ret < 0) {
> > +        qemu_co_mutex_unlock(&s->lock);
> > +        error_report("Failed to %s WP slot (zone %d): %s",
> > +                     is_write ? "write" : "read", index, strerror(-ret));
> > +        return ret;
> > +    }
> > +
> > +    slot = (uint64_t *)((char *)cluster_buf + off_in_cluster);
> > +    if (is_write) {
> > +        *slot = cpu_to_be64(*wp);
> > +        qcow2_cache_entry_mark_dirty(s->wp_cache, cluster_buf);
> > +    } else {
> > +        *wp = be64_to_cpu(*slot);
> > +    }
> > +    qcow2_cache_put(s->wp_cache, &cluster_buf);
> > +    qemu_co_mutex_unlock(&s->lock);
> 
> Other parts of this patch call
> qcow2_cache_set_dependency(bs, s->wp_cache, s->l2_table_cache) or
> qcow2_cache_depends_on_flush(s->wp_cache).
> 
> If I understand correctly, the caller is responsible for setting the
> cache dependency correctly (this should be covered by the doc comments).
> 
> The options are:
> 
> 1. The caller forgets to set a cache dependency. This is unsafe and can
> result in write pointers exposing blocks that have not been persisted to
> disk yet (bad in the event of power failure).
> 
> 2. l2_table_cache ensures that L2 table metadata is written to disk
> before the write pointers that would expose that data.
> 
> 3. qcow2_cache_depends_on_flush() is an option if you are 100% sure that
> the written data was located in already allocated clusters.
> 
> Maybe simplify this by always calling qcow2_cache_set_dependency(bs,
> s->wp_cache, s->l2_table_cache) inside qcow2_rw_wp_at() when is_write is
> true?

Sounds like a good idea, I like it.
It will also allow us to remove the qcow2_cache_depends_on_flush() in
qcow2_reset_zone().

Will implement your suggestion in v20.


Kind regards,
Niklas

