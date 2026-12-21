Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D03B606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IedvX9Mk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfbGX-0004z8-EB; Mon, 21 Dec 2026 06:09:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aagbaria@redhat.com>)
 id 1xfbGW-0004yx-5q
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:09:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aagbaria@redhat.com>)
 id 1xfbGU-00056P-8E
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 06:09:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797851351;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cRXtHGAYbszIiNkAiRDuWagSYhV/pHSY+Rv8Xwktu1c=;
 b=IedvX9MkjSKRokXYUeIhhvrZPTMaM6q+u5uPETRVivqIFnNKMcfRswE0zXA1Z9EggwsHpN
 woZqrgWhuT8jobTFKPmtuL2TqiLFBCIjh7RbO1TTIB8nNttiG0l0mABRU6qdA4T7fQ5U0h
 djy0VWSBHpqOhWOJ4UeVOhepWPqrJ1M=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-561-riRdwF04MW-0_42W0ydlIA-1; Mon,
 21 Dec 2026 11:09:09 +0000
X-MC-Unique: riRdwF04MW-0_42W0ydlIA-1
X-Mimecast-MFC-AGG-ID: riRdwF04MW-0_42W0ydlIA_1797851348
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C059618004F5; Mon, 21 Dec 2026 11:09:07 +0000 (UTC)
Received: from aagbaria-thinkpadt14gen6.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A330E1800257; Mon, 21 Dec 2026 11:09:05 +0000 (UTC)
From: Abed Agbaria <aagbaria@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Valentinas=20=C4=8Cirba?= <fizikiukas@gmail.com>,
 =?UTF-8?q?Valentinas=20=C4=8Cirba?= <valentinas.cirba@hostinger.com>,
 Michael Roth <michael.roth@amd.com>,
 Kostiantyn Kostiuk <kkostiuk@redhat.com>, qemu-stable@nongnu.org
Subject: Re: [PATCH] qga: keep a trailing newline in authorized_keys
Date: Mon, 21 Dec 2026 13:09:02 +0200
Message-ID: <20261221110902.1265361-1-aagbaria@redhat.com>
In-Reply-To: <20261105114242.35394-1-fizikiukas@gmail.com>
References: <20261105114242.35394-1-fizikiukas@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124; envelope-from=aagbaria@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While testing this patch I found a separate, pre-existing issue (same
on master 7223ad1c9b, not caused by this patch):

If authorized_keys has CRLF line endings (e.g. edited in Notepad),
read_authkeys() splits on "\n" only, so lines keep a trailing "\r".
get strips it (g_strstrip), but add and remove compare the raw line:

- adding a key that is already present adds it again
- get lists that key twice
- remove deletes only the LF copy; the CRLF line can never be removed,
  yet the command returns success

So a key can't be revoked via guest-ssh-remove-authorized-keys.

A possible fix is to strip a trailing "\r" in read_authkeys(), plus a
unit test with a CRLF file.

Thanks,
Abed Agbaria


