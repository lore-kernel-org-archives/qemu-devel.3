Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61AA606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QuSqsGjG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC32-0005XL-H3; Wed, 09 Dec 2026 02:25:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC2y-0005X4-Vt
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:05 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC2x-0002P4-5C
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801103;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JKh4p4mT3eU/Tmehutx68ipXd7TOIu+DPJ3YyEuI0Os=;
 b=QuSqsGjG8bbzD1YFCYkxJXBEdc1g5H0kENnVG3AMfafKm2tYmUVjogV3qoJv2ne7w5RHYh
 L0hHnB4yt4gk8l5KZQfqdTX5AT7F+mvPBzQRWiJSg9jyiKDbZKLn39fj/OwrjOaZG5EExp
 gp9DOKh8uG3hx5KGc73/LnrEyX34dOg=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-543-grYSzLPwNSGwMDJzqru43Q-1; Wed,
 9 Dec 2026 07:24:57 +0000
X-MC-Unique: grYSzLPwNSGwMDJzqru43Q-1
X-Mimecast-MFC-AGG-ID: grYSzLPwNSGwMDJzqru43Q_1796801096
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 54807196C9B9; Wed,  9 Dec 2026 07:24:55 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B37FF1956095; Wed,  9 Dec 2026 07:24:53 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 01/16] net/slirp: don't set the error twice when
 unlinking a Unix socket fails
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
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-1-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-1-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108668.1222164.5464846921368254255.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=569;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=J9GYbxUUkQcjzpHz9tFPo/SS0J7zf5B6dFToVmOx07Y=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJBwYbKBXJc92/d2yV3/aHZSm0BZf4WAlu9/
 7fwmCQgziCJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQQAKCRDa6OEJdZac
 5bZUEAC1yW/XPMpsn2DELfpR9jqmwD8Ye/m1O39LP76XF55fU8lMEJ0eRIEG6YG3bXBl325usbV
 N9F/pNW/SwdgUrm6g7C25Fmx6vC73wjtxIonRkCOlTBm0h0rOi8x3CK7vOguL4nw0Sc9noPBIOn
 fCLDzlRjLn4IiuC4icwn5xHD8Kai015rBMbE2Oa7yQvs7VHoMHyCU28P4KQ94cGJ3xrp+WZI8lj
 9+P6vvU2Z7nY8JW2YZzYjBSmPq78BFeU7epgtKWX5f+bNj/UZqU0Bi5eJtdoFhYpYH19gAeSd3U
 4523mFYAJRa0HgkMpG4Q92Myzzifutt1X5aQMNfMKe1cF5bHUei8Yul3WcDWYLx+DBEwjYeeplh
 e/py1vTmP5cxJ+FbupJceVp0rZJNiykYcZOqKx/+EVIp1BvYYQ/7dHy8BntpZFUqhmms4IN7T/U
 +ezfJ9s1M5uTVOEQCvCUUl7lG1bmWPUxE0ESvdLTWTvXfzGYbM5HBlS4AsXRbE8ZFod87FjmxPE
 V839kUssSBQv8AZaAbTZRi6a2/Jx7qJ5MDsYBoYT7c8rQVzzg01oYFwP2Kgb5W5ZoG5qofvkhhw
 nny1+2nrtLLVTpbIjlbQCIiaJJHZKEUBhauYnh4j22YOa0rw0aQpKXd+Be0ImokyVKZX3gbTvX2
 iOzybGTtN33FGqA==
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

On Fri, 04 Dec 2026 11:44:53 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> If a stale Unix domain socket of a "hostfwd=unix:..." rule can't be
> unlinked, slirp_hostfwd() sets an error and then jumps to fail_syntax,
> which sets another one. error_setg() asserts that the error isn't set
> yet, so QEMU aborts instead of reporting the failure.
> 
> Return right after setting the error instead.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


