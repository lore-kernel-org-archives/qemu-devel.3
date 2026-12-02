Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28EA5606A33C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OhqNHp0h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhmf-00053A-6w; Wed, 02 Dec 2026 05:41:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYhma-0004wk-4o
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:41:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYhmY-0007iQ-Mg
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:41:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796208110;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=p2l1AL9i0t1/K3PsnFcY0QwAx4y61FeqKGANrXmBkeg=;
 b=OhqNHp0hrvOsPg2EsZTK9/mhoFwsZmnVzldMXtqtE35spbW0KEPwSJPunUcAF4/qIBXBXK
 jovzcj6rDpJUTqQScD20J4rt0bD4MhQ6PHR2N+haGck5aEXhf4ARLuPduob7q/vjNqrJhX
 7hpzsArqcNDYCPkyQ7XzxDyHVg2wMHc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-483-qCKeQKIvNq-FljlgT3hy7w-1; Wed,
 2 Dec 2026 10:41:44 +0000
X-MC-Unique: qCKeQKIvNq-FljlgT3hy7w-1
X-Mimecast-MFC-AGG-ID: qCKeQKIvNq-FljlgT3hy7w_1796208102
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 49956180AC7F; Wed,  2 Dec 2026 10:41:42 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D8AAA197758E; Wed,  2 Dec 2026 10:41:40 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
Subject: [PATCH for-12.0 0/7] Fix build with clang 23 (round 2)
Date: Wed,  2 Dec 2026 11:41:31 +0100
Message-ID: <20261202104138.612069-1-clg@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

clang 23 extended -Wunused-but-set-variable to file scope statics
(-Wunused-but-set-global), failing the build on five set-but-never-
read variables. 

Only build tested.

Cheers,

C.

Cédric Le Goater (7):
  disas/mips: Drop unused mips_isa and mips_processor
  linux-user/arm: Drop unused sigreturn_fdpic_tramp
  target/or1k: Drop unused TCG globals cpu_sr and fpcsr
  target/rx: Drop unused TCG global cpu_psw_pm
  target/i386/kvm: Restrict lm_capable_kernel to x86_64
  target/hppa: Restrict cpu_srH to system emulation
  target/tricore: Drop unused TCG globals cpu_PCXI and cpu_PSW

 disas/mips.c               | 12 +++---------
 linux-user/arm/signal.c    |  3 ---
 target/hppa/translate.c    |  4 ++++
 target/i386/kvm/kvm.c      |  6 ++++++
 target/or1k/translate.c    |  7 -------
 target/rx/translate.c      |  3 +--
 target/tricore/translate.c |  6 ------
 7 files changed, 14 insertions(+), 27 deletions(-)

-- 
2.56.1


