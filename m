Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A58606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ANOnNsZR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VfvTuRIg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeDQ-0001nH-Hr; Mon, 07 Dec 2026 14:17:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCt-0001VL-UI
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xaeCr-00066k-7J
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 14:17:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796671021;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=2ipVscDffgazlOPt8plORt7DG9RMfj0XBprsOlz2kTg=;
 b=ANOnNsZR3+QR3xsKYWM0w66N4YJdL9Ld8G8zEBoKnRtxdDrxoPRHUnYJTNlTWq41/cf4RE
 UAlhZw8uluuykN9hyS/peeqCeT9NIpye3wKFd60smJAcYxT3Fb/NPRB8hMDE+snV7yTAxI
 E2fMRLyFMgwT1SvVyMnGWuB2WyspNu8=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-378-Uon7IuSqP8iqras3zDnwxg-1; Mon, 7 Dec 2026 19:16:58 +0000
X-MC-Unique: Uon7IuSqP8iqras3zDnwxg-1
X-Mimecast-MFC-AGG-ID: Uon7IuSqP8iqras3zDnwxg_1796671018
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55d846fd50aso89841971cf.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 11:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796671018; x=1797275818; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2ipVscDffgazlOPt8plORt7DG9RMfj0XBprsOlz2kTg=;
 b=VfvTuRIg3hnsN569cM40/SMrXt0vnwht/Sfy1O8WWFqadv/FfuR1poetj7eIwmC87a
 rY4Og+j+DbUF0A00CNpTqtqiHr+dU7xbLUblW2KvD7b3wE+g8qFebFUWz17jfa6H8VAR
 N7z+Cr55+0flZrFqj5Uz0mIojuoD4NWkgEnPZBvpsieo0kOIj0Q+sR3I2AAWhBRzN5qX
 58C9J97TNVmOmCRCt8w0AJt4rVzcL4DjaXU0u5XfukrgUz7Hv9+wRuIQ6292ETYwjr9K
 aYJix3NBoaC1mqkZI591nUSpG0EdCQcYZhh4eoTj94ggJnXXgU/9NNUnncc48MFHJNjC
 5e2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671018; x=1797275818;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2ipVscDffgazlOPt8plORt7DG9RMfj0XBprsOlz2kTg=;
 b=LS0rM0b46Tg4cSrrQBB/PyO1t67xVLWrhnRyy68uvS0p/Jk602ROFWfweWU/C4eOqy
 2SPozKW+7Pb4LZgROdbfS6zNyJmxHBvt9G5Q5JAFlQXbtxpa/R1E3TNaBf8ApZHj/cAC
 RPASyG9oViEg2kqUPXppZKgsW/SX6HJnuuTK/c4fBbeZk5KuPRiYPn2Cn5sOnjU4h6pw
 33C8e6pUUD0agrsf7NVjb9SDDxKGQlli0KupzBajIgZlu1yxPFROKEA7SdfciP5e7bd8
 f4GQ5cvMnvlNe7P2dYe2DGHUWaCBebDUuDrwAODoP7zeQ6MbRdsVAZXVxRx43Jm+/RHg
 xApA==
X-Gm-Message-State: APuU4Z/viA1iCIic9vVWnH7GKKJroMv6Uz3zahBsAmlFB1ZE29Fvuytj
 NVvdAqHMQb7RFMPpoe0UryTR1VkI+H4kkmcW1mRByAoBspjzalxVlvGNXPLLDq1Dhqaz0YP4Pbj
 zM6ERKrsdSrnIm7i4TW83PILW6KgMehOQut9/2go7+UZDgHenOn8APWoBFTnTJ3dT4Yeijwn8rj
 ACkn8l3JLBamDEjd8kFdkXt7KlG9BkjNRivavlkQ==
X-Gm-Gg: AZFdTZfnXS+4aoc1E/C2QREGNYFLiNLMcTaOiDoEGbmTJOD0dofIW1sJfNkBiwQNlXT
 hEWxMuvqyODOK7je9gv+D/xpYwOujTGZSyRgD5euqy4IxIFWNXbHyf5fGaN5SfvHB3KLVQA0B7a
 HLsQZxZ6Sb55DS578AOurJlbFhDa61OOhCRZObkUP6jDPDleA96uh+ztDbyT1yA27Keup5zd+ei
 9h1BThq4WWtTlYYXHzFbolcykcHVzrdwVIEUNp0Rz3FNMOyHFMAV1uegR0uascQzxMDvO+/sCDk
 H0GLaLkdyX6JgASu4wrArnTf6in7Az3QU9J8zF+gJrtHTs4SPIo9tXml/mnMq8GrsR53fiC8U43
 c0DTp+IFVsxEB3mB2DyfgZQ/IAyR0viv0/qpEMIghOLAn
X-Received: by 2002:ac8:6f05:0:b0:533:2717:6221 with SMTP id
 d75a77b69052e-55e38974bc2mr152833741cf.31.1796671018156; 
 Mon, 07 Dec 2026 11:16:58 -0800 (PST)
X-Received: by 2002:ac8:6f05:0:b0:533:2717:6221 with SMTP id
 d75a77b69052e-55e38974bc2mr152833281cf.31.1796671017600; 
 Mon, 07 Dec 2026 11:16:57 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e36626c03sm99146491cf.8.2026.12.07.11.16.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 11:16:57 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>,
 peterx@redhat.com,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Haresh Khandelwal <hakhande@redhat.com>
Subject: [PATCH RFC 06/21] migration/postcopy: postcopy_pause_incoming() works
 without rp
Date: Mon,  7 Dec 2026 14:16:29 -0500
Message-ID: <20261207191644.1521268-7-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207191644.1521268-1-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Let's pave way for when a resume handshake may fail, where rp may not be
armed yet.  No functional change intended for now.

Signed-off-by: Peter Xu <peterx@redhat.com>
---
 migration/savevm.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/migration/savevm.c b/migration/savevm.c
index 961b1e8da9..d1a95ad0c9 100644
--- a/migration/savevm.c
+++ b/migration/savevm.c
@@ -2964,17 +2964,17 @@ static bool postcopy_pause_incoming(MigrationIncomingState *mis)
 
     assert(migrate_postcopy_ram());
 
-    assert(mis->from_src_file);
-
     /*
-     * Unregister yank with either from/to src would work, since ioc behind it
-     * is the same
+     * Unregister yank with either from/to src would work, since ioc behind
+     * it is the same
      */
-    migration_ioc_unregister_yank_from_file(mis->from_src_file);
+    migration_ioc_unregister_yank_from_file(mis->to_src_file);
 
-    qemu_file_shutdown(mis->from_src_file);
-    qemu_fclose(mis->from_src_file);
-    mis->from_src_file = NULL;
+    if (mis->from_src_file) {
+        qemu_file_shutdown(mis->from_src_file);
+        qemu_fclose(mis->from_src_file);
+        mis->from_src_file = NULL;
+    }
 
     assert(mis->to_src_file);
     qemu_file_shutdown(mis->to_src_file);
-- 
2.56.0


