Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3071606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ib+Gc24E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC3D-0005av-HA; Wed, 09 Dec 2026 02:25:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC33-0005Xc-3U
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC31-00033Z-I9
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801107;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=BJnUECQ4vxqh+LO1yQA+xyyAWPESTj1yveD0BMIjQD8=;
 b=ib+Gc24E6DZQTnq/tnCIY9b3epQgdogPISJ0WzCnLLBl5Q6slm3BFGyqhDqN7G6LbTUa42
 zRrdfzXajpV565OVDL1S2tIo7x0tHlglM60LkueASXqxy2rPfMga1dLe2v4IMX3AMSpskt
 VPAuQr903uO9z02qKJcKQl8QRrXeBy0=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-50--CweaQeZNNGdAAWmeMXs2g-1; Wed,
 9 Dec 2026 07:25:01 +0000
X-MC-Unique: -CweaQeZNNGdAAWmeMXs2g-1
X-Mimecast-MFC-AGG-ID: -CweaQeZNNGdAAWmeMXs2g_1796801099
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2C3AD191DAD3; Wed,  9 Dec 2026 07:24:59 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D281818005AD; Wed,  9 Dec 2026 07:24:57 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 02/16] net/slirp: report why a host forwarding rule
 could not be set up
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
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-2-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-2-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108670.1222164.15937126733782353995.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=753;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=n8lW9wikPIPwAvYjhY+0HHCOrVIGvUgwgF5wenxiRsg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJBYmw22bPaoug/kLUWyClabi0qWbli6kiBo
 qzEAgT8u3+JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQQAKCRDa6OEJdZac
 5aJoD/0YTyk4i+cwRUzgyV8nHXxjeKvBbvBzk2r/tNxGN2tD+w3NwGPy0wFkjbpVxlMQNzuyvjI
 ItoD2U2PBK4JjNsYdTa8ub5bImg4nAnbSHapzTeNRfk1sRTluVKhQqexwn1UXQGMO/NK03n6zwT
 5QTyk0qeDvEi8BW1vjxgKeLOypsbiNjDYPV+ofYFnFU8eht1bORQVecIDX62CHfCkksSNFKbmKx
 +3NipoMEg8G5Hp4lk5T/3edPwcGMzodtVsf7LfI6e7MrgUd/MpZRYD0FS3R5yBXvxwtXc6/B13t
 vAZjrH4UGrZrTCPvPP6wHduMCTdmebmoohUHS9i+JA/okH6Xm5cCA+czseMZtIurdLjUDYYKyuN
 Wb+bdXjQFPP1ykB10lrR28t68rjvr0gjoiUKHi7Q8VuwbN85PFjSAXUVjz+5bs2tUj5AdlB6dDl
 lB28rQMEVr6ojdjdVG3PlxefK+5M4+6eZx2Hle74XI28pBnV5rhu969/bBk7cKyWS1vU9cf4aew
 uV+Ww3ng4YbmeXpwqVyxJotyRrkMesblKM6E2m+BpU9pTHFKPvwRcoAV5c0YTWLUhf74reepjWm
 /Wv3toHAGh1AihFR6WGBprAn09qEJ2CaRgaTwcfRtn7p9j31XsTA3iDD4p5AMRk60kfekryT7np
 uv/C5GngXMXoekw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 11:44:54 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> When libslirp fails to set up a host forwarding rule, e.g. because the
> host port is already in use, the error only says "Could not set up host
> forwarding rule". libslirp leaves the reason in errno, so include it,
> e.g. "Address already in use".
> 
> libslirp does not promise to set errno on every failure, so clear it
> before the call; otherwise a stale value from an unrelated earlier
> failure could be reported as the reason. If errno is still 0,
> error_setg_errno() leaves the reason out.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


