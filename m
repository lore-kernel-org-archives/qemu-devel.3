Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1015F606A324
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QnesIuUl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdW53-0004vq-2M; Tue, 15 Dec 2026 12:12:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xdW50-0004vK-7U
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 12:12:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xdW4y-0004Ud-FC
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 12:12:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797354763;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Kb3QNC/oCPnzi4UBZ1uVTSFSfh4hrFany4hdRGAXURM=;
 b=QnesIuUlNMkLx4/WCLE75VDhDmn5dvfS8bAjH+GpG//GlhTDnAN6c1RLc+omDsSxo6jlUV
 QXMPArxW+RetgTEtTYX/vQ/fVaBEOyFavJkNQqzEmZtTTDpM4eGWQa0qcsoWh3LvcVDdnl
 OBqurMRdDSbEFV3uoTydaG6wWzEoRX0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-652-O14wDHvxN2WhAUwfNd1_zg-1; Tue,
 15 Dec 2026 17:12:41 +0000
X-MC-Unique: O14wDHvxN2WhAUwfNd1_zg-1
X-Mimecast-MFC-AGG-ID: O14wDHvxN2WhAUwfNd1_zg_1797354760
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C8A2D1800372; Tue, 15 Dec 2026 17:12:39 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 12B5E1956086; Tue, 15 Dec 2026 17:12:35 +0000 (UTC)
Date: Tue, 15 Dec 2026 11:12:33 -0600
From: Eric Blake <eblake@redhat.com>
To: Kevin Wolf <kwolf@redhat.com>
Cc: qemu-block@nongnu.org, hreitz@redhat.com, stefanha@redhat.com, 
 mst@redhat.com, cohuck@redhat.com, rjones@redhat.com, afishman@redhat.com, 
 atolani@redhat.com, manos.pitsidianakis@linaro.org, borntraeger@linux.ibm.com, 
 pkrempa@redhat.com, qemu-devel@nongnu.org
Subject: Re: [RFC PATCH 05/10] virtio-blk: Add long-serial property
Message-ID: <ayFyZmwMXI4nnfMO@redhat.com>
References: <20261214223600.183165-1-kwolf@redhat.com>
 <20261214223600.183165-6-kwolf@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214223600.183165-6-kwolf@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:35:55PM +0100, Kevin Wolf wrote:
> This option enables serials that are longer than the traditional
> 20 byte limit. The option is disabled by default to avoid breaking
> existing guests that were installed with a truncated serial number.
> 
> If the guest doesn't support VIRTIO_BLK_F_EXT_GET_ID and the serial is
> longer than 20 bytes, GET_ID requests return an error and a cleared data
> buffer now. It is better not to return any serial than a truncated one.
> 
> Signed-off-by: Kevin Wolf <kwolf@redhat.com>
> ---
>  docs/about/deprecated.rst      |  4 +++-
>  include/hw/virtio/virtio-blk.h |  1 +
>  hw/block/virtio-blk.c          | 44 +++++++++++++++++++++++++++-------
>  3 files changed, 39 insertions(+), 10 deletions(-)
> 

> +    if (conf->serial) {
> +        if (!s->long_serial && strlen(conf->serial) > VIRTIO_BLK_ID_BYTES) {
> +            char *truncated;
>  
> -        warn_report("serial is longer than %d characters and will be truncated "
> -                    "for the guest. This configuration is deprecated.",
> -                    VIRTIO_BLK_ID_BYTES);
> +            warn_report("serial is longer than %d characters and will be "
> +                        "truncated for the guest. This configuration is "
> +                        "deprecated.", VIRTIO_BLK_ID_BYTES);
> +            if (strlen(conf->serial) <= UINT8_MAX) {
> +                error_printf("Hint: Consider enabling long-serial=on if the "
> +                             "length of serial is intentional\n");

Making sure I am getting the spec proposal correct (I compared to
https://lore.kernel.org/virtio-comment/20261213092226-mutt-send-email-mst@kernel.org/T/#t
for the v1 spec, but don't expect v2 to change that part): when the
serial string is 255 bytes (not including a trailing NUL), it is still
compliant (and not the user is capped to 254 non-NUL bytes because the
trailing NUL must be part of an advertised size).

When long-serial is off, you warn unconditionally and still truncate,
at which point you can truncate anything larger than 255 (truncation
gets the same result regardless of how long you start), but the
warning output changes depending on if the truncation can be fixed by
turning long-serial on. When long-serial is on, it is a hard error if
the string is too long to match the spec.  Overall looks like a clean
match to the spec.

> +            }
>  
> -        truncated = g_strndup(conf->serial, VIRTIO_BLK_ID_BYTES);
> -        g_free(conf->serial);
> -        conf->serial = truncated;
> +            truncated = g_strndup(conf->serial, VIRTIO_BLK_ID_BYTES);
> +            g_free(conf->serial);
> +            conf->serial = truncated;
> +        } else if (strlen(conf->serial) > UINT8_MAX) {
> +            error_setg(errp, "serial must be at most %d characters",
> +                       UINT8_MAX);
> +            return;
> +        }
>      }
>  
>      if (!blkconf_apply_backend_options(&conf->conf,
> @@ -2101,6 +2126,7 @@ static const Property virtio_blk_properties[] = {
>      DEFINE_BLOCK_ERROR_PROPERTIES(VirtIOBlock, conf.conf),
>      DEFINE_BLOCK_CHS_PROPERTIES(VirtIOBlock, conf.conf),
>      DEFINE_PROP_STRING("serial", VirtIOBlock, conf.serial),
> +    DEFINE_PROP_BOOL("long-serial", VirtIOBlock, long_serial, false),
>      DEFINE_PROP_BIT64("ext-get-id", VirtIOBlock, host_features,
>                        VIRTIO_BLK_F_EXT_GET_ID, true),
>      DEFINE_PROP_BIT64("config-wce", VirtIOBlock, host_features,
> -- 
> 2.56.1

Reviewed-by: Eric Blake <eblake@redhat.com>

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


