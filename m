Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98983606A685
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UhDMMG44
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhme-00052f-TC; Wed, 02 Dec 2026 05:41:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYhmd-00050E-Ni
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:41:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYhmb-00083p-Um
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:41:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796208113;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=VctO/MBOO1YTI6Zf56OsPU+Zbehd5t5sh9r0z+lQOKk=;
 b=UhDMMG44y5QFOoh5HNq6loy8icZQa+qmQ+ersqdmRmv+yOefWzDdySF5XLoIpZph0prlHV
 U+JOx+5gN0BJlh571CxJ0XJBhOdZAwx0TIFRxz6pThrSwq2dH4tIL9Gl0VfHrqQojM/NKU
 xn1igwgHBsISkvq81AS08zdDSRqNiDQ=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-567-xoixDI4RMx23JaIdONeoLQ-1; Wed,
 2 Dec 2026 10:41:48 +0000
X-MC-Unique: xoixDI4RMx23JaIdONeoLQ-1
X-Mimecast-MFC-AGG-ID: xoixDI4RMx23JaIdONeoLQ_1796208107
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8F8ED1829E14; Wed,  2 Dec 2026 10:41:46 +0000 (UTC)
Received: from circe.redhat.com (unknown [10.44.48.27])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C6E18197758E; Wed,  2 Dec 2026 10:41:44 +0000 (UTC)
From: =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@redhat.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>
Subject: [PATCH for-12.0 2/7] linux-user/arm: Drop unused sigreturn_fdpic_tramp
Date: Wed,  2 Dec 2026 11:41:33 +0100
Message-ID: <20261202104138.612069-3-clg@redhat.com>
In-Reply-To: <20261202104138.612069-1-clg@redhat.com>
References: <20261202104138.612069-1-clg@redhat.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sigreturn_fdpic_tramp lost its last reader with commit a9f495b93f14
("linux-user/arm: Add vdso"). clang 23 reports the leftover as unused:

  ../linux-user/arm/signal.c:98:16: error: variable 'sigreturn_fdpic_tramp' set but not used [-Werror,-Wunused-but-set-global]
  1 error generated.

Remove the global.

Cc: Laurent Vivier <laurent@vivier.eu>
Cc: Helge Deller <deller@gmx.de>
Signed-off-by: Cédric Le Goater <clg@redhat.com>
---
 linux-user/arm/signal.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/linux-user/arm/signal.c b/linux-user/arm/signal.c
index 3b387cd6d78f..3e847b5296d2 100644
--- a/linux-user/arm/signal.c
+++ b/linux-user/arm/signal.c
@@ -95,8 +95,6 @@ QEMU_BUILD_BUG_ON(offsetof(struct sigframe, retcode[3])
 QEMU_BUILD_BUG_ON(offsetof(struct rt_sigframe, sig.retcode[3])
                   != RT_SIGFRAME_RC3_OFFSET);
 
-static abi_ptr sigreturn_fdpic_tramp;
-
 /*
  * Up to 3 words of 'retcode' in the sigframe are code,
  * with retcode[3] being used by fdpic for the function descriptor.
@@ -565,7 +563,6 @@ void setup_sigtramp(abi_ulong sigtramp_page)
     write_arm_sigreturn(&tramp[2 * RETCODE_WORDS], TARGET_NR_rt_sigreturn);
     write_thm_sigreturn(&tramp[3 * RETCODE_WORDS], TARGET_NR_rt_sigreturn);
 
-    sigreturn_fdpic_tramp = sigtramp_page + 4 * RETCODE_BYTES;
     write_arm_fdpic_sigreturn(tramp + 4 * RETCODE_WORDS,
                               offsetof(struct sigframe, retcode[3]));
     write_thm_fdpic_sigreturn(tramp + 5 * RETCODE_WORDS,
-- 
2.56.1


