Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A90D9606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QzCIXczT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC3X-0005qa-JS; Wed, 09 Dec 2026 02:25:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3M-0005k1-Kt
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC3K-0003yK-N7
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801126;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=puknKxC/AL20bllJtMI0rSHLNPTGdHClcr04HIt2VLA=;
 b=QzCIXczTUEBmkR41c1DDddyjGwlBW2x/EsobYeNlwBQHqubzg200xEAfu8PVi6ZrgeWB4d
 /XI/6l2A7j2UiuH15X0JZB3If52zL+BmTZ8wRDbe/SEuPUcKLFYvF+/sxvxAfSSpuQmwKZ
 PnbO+/WBqmcWCikLLjQAJ2IM5TZit7c=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-503-b0BEeMV3OPGGwybiYD8ruQ-1; Wed,
 9 Dec 2026 07:25:20 +0000
X-MC-Unique: b0BEeMV3OPGGwybiYD8ruQ-1
X-Mimecast-MFC-AGG-ID: b0BEeMV3OPGGwybiYD8ruQ_1796801119
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7B18419365FD; Wed,  9 Dec 2026 07:25:19 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 772241956095; Wed,  9 Dec 2026 07:25:18 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 08/16] net/slirp: keep track of active host forwarding
 rules
From: marcandre.lureau@redhat.com
To: Adrian Freihofer <adrian.freihofer@siemens.com>
Cc: qemu-devel@nongnu.org, Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 marcandre.lureau@redhat.com
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-8-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-8-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108675.1222164.10509236844792092561.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=795;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=HfAt/+xLD/bhpZvtuf69MwB+QNxcVzGvLOwPYbn2lQw=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJCzBi+tFto/ywBG8QpcDuqLasOGPXPxRbdb
 bALu8p9yBiJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQgAKCRDa6OEJdZac
 5Xm9D/9Vq0AitsTMNhySdLUg9l4lCvlyjxYThZKErQVYWpqeyQJ5Y09tNkF3ama6MplHqTnFxGZ
 qmUX35uc90rZ3wr3V2WC/GO73WMATZSd89ehOOGCnvbIFxuW6P5j+vkC1i9EasgmEclzfnp4ip3
 YVr/GG/8yocYB8s6StNjx1mxjlQ9BMRZCABop/XIk6t2jzpJfwzKYrWT6+pltZcFxZHhlMVhhGi
 kb7jnCX2jKhEzfASXdmmtWxuJAuO10eRFjGkZ7pKdoeOxuWLUCf+7cq5cyJbsdmk03Yhol9ppbz
 mC7Tz7Fwzpwo+AsOc1w41nfqGow0QdkXe5xN3Or17UVLoGfBiYCw3zWzvvt7tm0KStZt2iu+WPq
 CClUcLHXeqNzeEIpgEF8kNIOZDZQM/fslCz7FXkGybltoInkD76o1q1o6mrqMMaThSB7+4/9TOJ
 9sj/Zbj5j5+xFWmEgtuJdwXXjYtY3ckxLBYSZDv69ksLRdlU0mYctW8aAxQ8D3ZmXIdBXVsKkQb
 JgrUeYwPhgtl3gyNwZMdLyQPGaLNtO4tLvRIjZdtDI6RhyYqEq7PNGBO0OM7qYBgEui5D8bwjGS
 XDK69bQzA7fHHsuHFt9AeBvOsdSJMV+0+ilcteFzt1NsoHqJrUdcRwKnAKwuI2zbN71DzmcD0x8
 xkfTSz0j3x/gXZA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 11:45:00 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> libslirp does not provide a way to enumerate the host forwarding rules
> of a stack other than the human readable output of
> slirp_connection_info(). Management applications that need to know
> which rules are active, e.g. because they let QEMU fall back to another
> host port when the preferred one is in use, have to parse that text.
> 
> Record every successfully added rule, from "-netdev user,hostfwd=..."
> as well as from "hostfwd_add", per stack, with the host address
> normalized. Remove the record again when the rule is removed.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


