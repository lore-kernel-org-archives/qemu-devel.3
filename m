Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6BC606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWiLtqLc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbafT-0006cO-HP; Thu, 10 Dec 2026 04:42:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aagbaria@redhat.com>)
 id 1xbafO-0006Zw-9w
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:42:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aagbaria@redhat.com>)
 id 1xbafM-00009B-N4
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:42:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796895740;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=um1HQBbISlfAztf4c7Edm9DQlCi+Q4GTTk1+NpUVI7I=;
 b=fWiLtqLc4m8qUCSgclG3zW9jd9xEzlWnKGQfvbtambGMFQ1Pou+/0pPuvMmtRTx5kM+diw
 gZ972zSWPKLHqxOgWsaCRwibSwWsXdrz+O6yKxSr9yA8OAmQI43g8MdM2J7DNjr2ODeKsE
 XmNz+Ky1XYaQI1wvZ0gmWJ9IuVFp1bI=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-149-PqXNyZNxM7mk8xGF5Hvd9w-1; Thu,
 10 Dec 2026 09:42:16 +0000
X-MC-Unique: PqXNyZNxM7mk8xGF5Hvd9w-1
X-Mimecast-MFC-AGG-ID: PqXNyZNxM7mk8xGF5Hvd9w_1796895734
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7F5B11897D4A; Thu, 10 Dec 2026 09:42:14 +0000 (UTC)
Received: from aagbaria-thinkpadt14gen6.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id F0F6D18009BB; Thu, 10 Dec 2026 09:42:11 +0000 (UTC)
From: Abed Agbaria <aagbaria@redhat.com>
To: =?UTF-8?q?Valentinas=20=C4=8Cirba?= <fizikiukas@gmail.com>
Cc: qemu-devel@nongnu.org, Michael Roth <michael.roth@amd.com>,
 Kostiantyn Kostiuk <kkostiuk@redhat.com>, qemu-stable@nongnu.org,
 =?UTF-8?q?Valentinas=20=C4=8Cirba?= <valentinas.cirba@hostinger.com>
Subject: Re: [PATCH] qga: keep a trailing newline in authorized_keys
Date: Thu, 10 Dec 2026 11:42:08 +0200
Message-ID: <20261210094208.406553-1-aagbaria@redhat.com>
In-Reply-To: <20261105114242.35394-1-fizikiukas@gmail.com>
References: <20261105114242.35394-1-fizikiukas@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=aagbaria@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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

On Thu, Nov 05, 2026 at 01:41:50PM +0200, Valentinas Čirba wrote:
> After guest-ssh-add-authorized-keys the file has an empty line before the
> new key and no final newline, so a key appended later with ">>" is
> merged into the previous line.

Tested on top of current master (7223ad1c9b):

- Linux: qga-ssh-test passes (7/7, including the new
  add_keys_trailing_newline test). Reproduced the bug manually with
  qemu-ga in unix-listen mode (add a key, append another one with ">>",
  get, remove) and confirmed it is fixed with the patch.

- Windows 11 guest (mingw build of qemu-ga): same results for an admin
  user (administrators_authorized_keys) and a non-admin user
  (C:\Users\<user>\.ssh\authorized_keys). Also verified real sshd
  logins: without the patch, a key appended after
  guest-ssh-add-authorized-keys is rejected; with the patch both keys
  work, and guest-ssh-remove-authorized-keys revokes access as expected.

Tested-by: Abed Agbaria <aagbaria@redhat.com>


