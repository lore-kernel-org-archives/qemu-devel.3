Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE442606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AYLpuOtE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbC3E-0005gs-Si; Wed, 09 Dec 2026 02:25:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC36-0005Ym-QE
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:13 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbC35-0003N4-7k
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 02:25:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796801111;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HMPpSs8XoNIoD2TmG847PaU5/LqO6AUgVNIIR39MaiE=;
 b=AYLpuOtEqcNEkTgPakYfFsy9yLER/sMb6cvmc6eRzcqG31dNBtfsgYvryr7a4B/pRDxSCF
 t25Mc94CHeAqPkgCK4wigKdUE0ZfHJIoP1QYAVD8mj8+4GAsRcDRNFttz3xosbGyQSbawT
 CPhu2S0ReSavhRdNSdB2d8vu1DTPgQ8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-140-I7m3wagAO0CuJiBSZYoSsg-1; Wed,
 9 Dec 2026 07:25:05 +0000
X-MC-Unique: I7m3wagAO0CuJiBSZYoSsg-1
X-Mimecast-MFC-AGG-ID: I7m3wagAO0CuJiBSZYoSsg_1796801103
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0DA7B18007ED; Wed,  9 Dec 2026 07:25:03 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C505B1956052; Wed,  9 Dec 2026 07:25:01 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 03/16] net/slirp: move slirp_lookup() and
 hmp_hostfwd_remove() down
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
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-3-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
 <20261204-adrianf-netdev-user-hostfwd-v1-3-4b4c3b50290f@siemens.com>
Date: Wed, 09 Dec 2026 11:24:46 +0400
Message-Id: <179680108672.1222164.16491139139412057166.b4-review@b4>
X-Developer-Signature: v=1; a=openpgp-sha256; l=548;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=2ZLXPS4GZDhDJO3vXTZC3C78IhkaqznWDjiFgcQ+dS4=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGQJCbOCYD0RTlXynurEhvvZi3X5zDgsuWs66H
 NzNGpt5rHaJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxkCQgAKCRDa6OEJdZac
 5bunD/9i39oWKNvSIWRWFvHzCWeFiNVqCliYbePrU6s6YeEyMz12IZ8ws7hYyMY0QqFO9l4N3Gu
 HFS4Lqnqqlj1n0mJALJtRc0Wlf3Km5fML0tSv7/pnG7NTBrDtGhh22cZibC18S4fQAaJ/cuvc+D
 SUtIFdy7acTYHl3YJ5o7nrDIWPMeO5rO/qscSGrqDNE/P3x01hcDOQ4P8l1k4rL/aqYVUWQO5MY
 IyIOKcqnY/a2OgACtb4npw7LW7OgMyp5YqCmF0P5v5ZoxnnIRgAj0kWPaoXzWGg0cJsEnWnX7Ol
 5VLM32u4++gi2rscgjgxVeQjxSCTZ5IICPBuynulekUL8xVB71LxCywaWf41N5VvA5ldgYsoQ6d
 oh/T/DBT0kVD6V31CT+eZoFFMZvw0IgbWnv52FuUVjWCIp30xfbTldUn7HKSIDOugDrrnSMyC+o
 6jl02IZ0bhkpUXVs+12r6UC5OUper18AnFZzqf6qY6mlkdiQEEUijAhMPENSnbQsSzHAU/C1Il+
 BirJOaqtx+mPfmrm8RhhOVO8H2R7fYbXVDu6y8dz7OhE0oW0NkLNwv5Zfb7LkHMn6rflC8c24Hs
 +uo5dzut8oEA//f/YcFw2QI2oRgVeVkQcTnLE9YoASrRQP5Ptewymzn5U5gm+9BFFZgWiY/Lm3n
 yFJEo+RN2rdApyw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 11:44:55 +0100, Adrian Freihofer via qemu development <qemu-devel@nongnu.org> wrote:
> Move slirp_lookup() and hmp_hostfwd_remove() below slirp_hostfwd(), into
> the CONFIG_HMP block of hmp_hostfwd_add(), so that the HMP host
> forwarding commands are next to each other and can use helpers defined
> after slirp_hostfwd() in later patches.
> 
> Pure code motion, no functional change.
> 
> [...]

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>

-- 
Marc-André Lureau <marcandre.lureau@redhat.com>


