Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7249606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BFhBfMnn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdOlP-0004ke-32; Tue, 15 Dec 2026 04:24:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1xdOlM-0004jX-EK
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 04:24:00 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kraxel@redhat.com>) id 1xdOlK-0006X5-Jz
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 04:24:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797326637;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5fPFWxxRKbhjj/0Qvjmmype3oioH4Dtyjk/IvtgPoyw=;
 b=BFhBfMnn1wlLi2bWjh78lIX79fG5X9SwBUJZxNKvbwW0K0WSzWO9F2nuCYmROykQkIMNBc
 y8/MJbHQZuCqpsAmH/E2sY4CaQ72zHBoZ+lkqugedNamm/8NVmxFBgqm7N3ogC4RYRUsJ2
 TpLcZy+RTr94E1xgUYWr3tK91EnxyqI=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-423-J1brpC1pPiiwxtBJPl4pQQ-1; Tue,
 15 Dec 2026 09:23:55 +0000
X-MC-Unique: J1brpC1pPiiwxtBJPl4pQQ-1
X-Mimecast-MFC-AGG-ID: J1brpC1pPiiwxtBJPl4pQQ_1797326635
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id F1EDA19560AD
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 09:23:54 +0000 (UTC)
Received: from sirius.home.kraxel.org (unknown [10.44.48.48])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5ED151956086; Tue, 15 Dec 2026 09:23:54 +0000 (UTC)
Received: by sirius.home.kraxel.org (Postfix, from userid 1000)
 id BF5091800916; Tue, 15 Dec 2026 10:18:28 +0100 (CET)
From: Gerd Hoffmann <kraxel@redhat.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>
Subject: [PATCH 1/2] roms/edk2: add edk2-x86_64-vars.fd (build config &
 descriptors)
Date: Tue, 15 Dec 2026 10:18:27 +0100
Message-ID: <20261215091828.216006-2-kraxel@redhat.com>
In-Reply-To: <20261215091828.216006-1-kraxel@redhat.com>
References: <20261215091828.216006-1-kraxel@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=kraxel@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Removing the 32-bit edk2 builds did also remove the variable store
template which was shared between i386 and x86_64.  Restore it.
Also rename to edk2-x86_64-vars.fd to avoid confusion.

Fixes: 1f03378bb49f ("edk2: drop 32-bit build config (ia32 and arm), update aarch64 vars")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4883
Signed-off-by: Gerd Hoffmann <kraxel@redhat.com>
---
 pc-bios/descriptors/50-edk2-x86_64-secure.json | 2 +-
 pc-bios/descriptors/60-edk2-x86_64.json        | 2 +-
 roms/edk2-build.config                         | 1 +
 3 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pc-bios/descriptors/50-edk2-x86_64-secure.json b/pc-bios/descriptors/50-edk2-x86_64-secure.json
index 387eb356236b..9f1a39b7244c 100644
--- a/pc-bios/descriptors/50-edk2-x86_64-secure.json
+++ b/pc-bios/descriptors/50-edk2-x86_64-secure.json
@@ -10,7 +10,7 @@
             "format": "raw"
         },
         "nvram-template": {
-            "filename": "@DATADIR@/edk2-i386-vars.fd",
+            "filename": "@DATADIR@/edk2-x86_64-vars.fd",
             "format": "raw"
         }
     },
diff --git a/pc-bios/descriptors/60-edk2-x86_64.json b/pc-bios/descriptors/60-edk2-x86_64.json
index 4599c63f14ec..6ba73a355a96 100644
--- a/pc-bios/descriptors/60-edk2-x86_64.json
+++ b/pc-bios/descriptors/60-edk2-x86_64.json
@@ -10,7 +10,7 @@
             "format": "raw"
         },
         "nvram-template": {
-            "filename": "@DATADIR@/edk2-i386-vars.fd",
+            "filename": "@DATADIR@/edk2-x86_64-vars.fd",
             "format": "raw"
         }
     },
diff --git a/roms/edk2-build.config b/roms/edk2-build.config
index 96ebc3bcd9e7..5684f375cbca 100644
--- a/roms/edk2-build.config
+++ b/roms/edk2-build.config
@@ -44,6 +44,7 @@ opts = common
 plat = OvmfX64
 dest = ../pc-bios
 cpy1 = FV/OVMF_CODE.fd edk2-x86_64-code.fd
+cpy2 = FV/OVMF_VARS.fd edk2-x86_64-vars.fd
 
 [build.ovmf.x86_64.secure]
 desc = ovmf build (64-bit, secure boot)
-- 
2.56.1


