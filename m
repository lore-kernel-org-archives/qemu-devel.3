Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7BF606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 20:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WuNTsJcI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb1XD-0005qK-4s; Tue, 08 Dec 2026 15:11:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@redhat.com>)
 id 1xb1XA-0005q0-5J
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 15:11:33 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@redhat.com>)
 id 1xb1X8-0003x9-JV
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 15:11:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796760689;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=uJItNEoA4QX+UHMkrQniTDzyD15fE8VIGUyXy+ihzAc=;
 b=WuNTsJcICDeknASxfAv/wOlcBes6N1ubyKOJFZGWnevn3KS2NQo5gRnqsLVXqBFCgdrnBC
 BR+/OOJ1+IjW4ErnN35Fw+4jcFQ4U7WrcqLTcOlyQYAnz+7Mi7MZQQkWluIVweQucnLNUA
 75o3Hj47GDQIMLFFJP/gz81ad9UtVgU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-408-2L4a-8YEPdmtzIfMtLWdwA-1; Tue,
 8 Dec 2026 20:11:23 +0000
X-MC-Unique: 2L4a-8YEPdmtzIfMtLWdwA-1
X-Mimecast-MFC-AGG-ID: 2L4a-8YEPdmtzIfMtLWdwA_1796760682
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6FE1F1936057; Tue,  8 Dec 2026 20:11:21 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5A3E367A; Tue,  8 Dec 2026 20:11:20 +0000 (UTC)
Date: Tue, 8 Dec 2026 15:11:19 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Niklas Cassel <cassel@kernel.org>
Cc: qemu-devel@nongnu.org, Damien Le Moal <dlemoal@kernel.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 Markus Armbruster <armbru@redhat.com>,
 Kevin Wolf <kwolf@redhat.com>, Eric Blake <eblake@redhat.com>,
 qemu-block@nongnu.org, Sam Li <faithilikerun@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>,
 Jeuk Kim <jeuk20.kim@samsung.com>, Daejun Park <daejun7.park@samsung.com>
Subject: Re: [PATCH v19 06/11] qcow2: add zoned emulation capability
Message-ID: <20261208201119.GC302895@shajnocz.csb>
References: <20261127171108.3256778-1-cassel@kernel.org>
 <20261127171108.3256778-7-cassel@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127171108.3256778-7-cassel@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124; envelope-from=stefanha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

On Fri, Nov 27, 2026 at 06:11:03PM +0100, Niklas Cassel wrote:
> diff --git a/block/qcow2-refcount.c b/block/qcow2-refcount.c
> index df7f6d2f23..0f20fa353e 100644
> --- a/block/qcow2-refcount.c
> +++ b/block/qcow2-refcount.c
> @@ -1239,6 +1239,13 @@ int qcow2_write_caches(BlockDriverState *bs)
>          }
>      }
>  
> +    if (s->wp_cache) {
> +        ret = qcow2_cache_write(bs, s->wp_cache);

qcow2_cache_entry_flush() has special cases for the block and l2_table
caches. It probably also needs special cases for the wp_cache.

The special cases over qcow2's overlap check mechanism and blkdebug
support. Both probably need to be extended to handle wp metadata.

> +/*
> + * Read/Write the new wp value for zone `index` through write pointer
> + * cache. Reads return the value currently held in the cache, which may
> + * be ahead of the on-disk value if the cache hasn't been flushed yet.
> + * Writes update the cache and mark the entry dirty.
> + */
> +static int coroutine_fn GRAPH_RDLOCK
> +qcow2_rw_wp_at(BlockDriverState *bs, uint64_t *wp,
> +                  int32_t index, bool is_write)

Why is index int32_t? Existing zoned storage code uses unsigned int or
uint32_t for write pointer indices and nr_zones. The callers in this
patch are also unsigned.

I would prefer an unsigned type so we don't have to worry about negative
values.

> +{
> +    BDRVQcow2State *s = bs->opaque;
> +    uint64_t wp_byte_off = sizeof(uint64_t) * index;
> +    uint64_t cluster_file_off =
> +        s->zoned_header.zonedmeta_offset +
> +        (wp_byte_off & ~((uint64_t)s->cluster_size - 1));
> +    size_t off_in_cluster = wp_byte_off & (s->cluster_size - 1);
> +    void *cluster_buf;
> +    uint64_t *slot;
> +    int ret;
> +
> +    assert(s->wp_cache != NULL);
> +
> +    qemu_co_mutex_lock(&s->lock);
> +    ret = qcow2_cache_get(bs, s->wp_cache, cluster_file_off, &cluster_buf);
> +    if (ret < 0) {
> +        qemu_co_mutex_unlock(&s->lock);
> +        error_report("Failed to %s WP slot (zone %d): %s",
> +                     is_write ? "write" : "read", index, strerror(-ret));
> +        return ret;
> +    }
> +
> +    slot = (uint64_t *)((char *)cluster_buf + off_in_cluster);
> +    if (is_write) {
> +        *slot = cpu_to_be64(*wp);
> +        qcow2_cache_entry_mark_dirty(s->wp_cache, cluster_buf);
> +    } else {
> +        *wp = be64_to_cpu(*slot);
> +    }
> +    qcow2_cache_put(s->wp_cache, &cluster_buf);
> +    qemu_co_mutex_unlock(&s->lock);

Other parts of this patch call
qcow2_cache_set_dependency(bs, s->wp_cache, s->l2_table_cache) or
qcow2_cache_depends_on_flush(s->wp_cache).

If I understand correctly, the caller is responsible for setting the
cache dependency correctly (this should be covered by the doc comments).

The options are:

1. The caller forgets to set a cache dependency. This is unsafe and can
result in write pointers exposing blocks that have not been persisted to
disk yet (bad in the event of power failure).

2. l2_table_cache ensures that L2 table metadata is written to disk
before the write pointers that would expose that data.

3. qcow2_cache_depends_on_flush() is an option if you are 100% sure that
the written data was located in already allocated clusters.

Maybe simplify this by always calling qcow2_cache_set_dependency(bs,
s->wp_cache, s->l2_table_cache) inside qcow2_rw_wp_at() when is_write is
true?


