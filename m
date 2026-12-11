Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3327F606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ig+8xJqC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbzws-0004Jk-BP; Fri, 11 Dec 2026 07:42:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xbzwT-0003HQ-Aq
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:41:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xbzwR-0006nV-Pj
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:41:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796992899;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+1lj0QuB1EJGNsBpXvfBzE+/cNivzpNAUzWdUSoxg8w=;
 b=Ig+8xJqC1OPlESuN2opCCcSsD9xNW72yvFJ0PNqOnoZ/GSvY2Gxt5+g9UtjW//wTZiNuLJ
 IoG72vwvK9ucKxaS/B5ti0f5Imj0bRce626FYOrAI2qr9etEeGhy+Gc6xTqeHiayix3ExP
 epq2o9bc0ExKJiLB72poLCLhNQ/Pwv0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-624-X1dNkUMLMz2RswXpBuqAtQ-1; Fri,
 11 Dec 2026 12:41:35 +0000
X-MC-Unique: X1dNkUMLMz2RswXpBuqAtQ-1
X-Mimecast-MFC-AGG-ID: X1dNkUMLMz2RswXpBuqAtQ_1796992894
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 598591956095; Fri, 11 Dec 2026 12:41:34 +0000 (UTC)
Received: from berrange.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id DA4131956086; Fri, 11 Dec 2026 12:41:32 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: Yonggang Luo <luoyonggang@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH v2 35/48] include/qemu: add QEMU_ARCH(...) macro
Date: Fri, 11 Dec 2026 12:40:13 +0000
Message-ID: <20261211124026.1712681-36-berrange@redhat.com>
In-Reply-To: <20261211124026.1712681-1-berrange@redhat.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.842,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a QEMU_ARCH(...) macro that takes a list of arch names and turns
them into a QEMU arch bit mask. The arch names correspond to the
suffixes of the SYS_EMU_TARGET_xxx constants.

IOW,

    QEMU_ARCH(ARM, AARCH64)

is equivalent to

    QEMU_ARCH_BIT(SYS_EMU_TARGET_ARM) |
    QEMU_ARCH_BIT(SYS_EMU_TARGET_AARCH64)

The macro supports selecting upto 8 arches, on the basis that
the common usage will be either to create a bitmask of a small
number of arches, or to use QEMU_ARCH_ALL for everything.

Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 include/qemu/base-arch-defs.h | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/include/qemu/base-arch-defs.h b/include/qemu/base-arch-defs.h
index f2e3bc54203..0756230ba66 100644
--- a/include/qemu/base-arch-defs.h
+++ b/include/qemu/base-arch-defs.h
@@ -9,8 +9,28 @@
 
 #include "qapi/qapi-types-machine.h"
 
+/* Takes an integer value for SYS_EMU_TARGET_xxx constant */
 #define QEMU_ARCH_BIT(target) (1ULL << (target))
 
+#define _QEMU_ARCH_1(a) QEMU_ARCH_BIT(SYS_EMU_TARGET_##a)
+#define _QEMU_ARCH_2(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_1(__VA_ARGS__))
+#define _QEMU_ARCH_3(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_2(__VA_ARGS__))
+#define _QEMU_ARCH_4(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_3(__VA_ARGS__))
+#define _QEMU_ARCH_5(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_4(__VA_ARGS__))
+#define _QEMU_ARCH_6(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_5(__VA_ARGS__))
+#define _QEMU_ARCH_7(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_6(__VA_ARGS__))
+#define _QEMU_ARCH_8(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_7(__VA_ARGS__))
+
+#define _QEMU_ARCH_SELECT(_1, _2, _3, _4, _5, _6, _7, _8, NAME, ...) NAME
+
+/* Takes a list of SYS_EMU_TARGET_ suffixes */
+#define QEMU_ARCH(...) \
+    (_QEMU_ARCH_SELECT(__VA_ARGS__, \
+                       _QEMU_ARCH_8, _QEMU_ARCH_7, \
+                       _QEMU_ARCH_6, _QEMU_ARCH_5, \
+                       _QEMU_ARCH_4, _QEMU_ARCH_3, \
+                       _QEMU_ARCH_2, _QEMU_ARCH_1)(__VA_ARGS__))
+
 enum {
     QEMU_ARCH_ALPHA =       QEMU_ARCH_BIT(SYS_EMU_TARGET_ALPHA),
     QEMU_ARCH_ARM =         QEMU_ARCH_BIT(SYS_EMU_TARGET_ARM) |
-- 
2.56.1


