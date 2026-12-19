Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93DD606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KAHw02M1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKZ-0001AE-9l; Sat, 19 Dec 2026 08:18:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKK-00017X-Jk
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKI-0000ro-K6
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686297;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=oAyzewyGDmLGT3B3wN7iDQkPCcYwU8EqKb3XUll9Kvc=;
 b=KAHw02M1Ou2+Bm+5AxbkQxxWPnErF4MaK0DVdDWJTectMFOh1TNC5doaMD2FTuL/xGd3mM
 +YyvoYP0Yo2pw75aMxGZ+YpxfNKf7rdxn4SAPcEVATFJVi3WoI9U1G3trgI3E02esa9ORs
 +meOvbl5XtTn+uPRXGO8GbKqTeOYnmQ=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-447-1e7-plLeN0GAqTnUfD2XXg-1; Sat,
 19 Dec 2026 13:18:16 +0000
X-MC-Unique: 1e7-plLeN0GAqTnUfD2XXg-1
X-Mimecast-MFC-AGG-ID: 1e7-plLeN0GAqTnUfD2XXg_1797686295
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3C7DE195608D
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:15 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 59B3E300144B; Sat, 19 Dec 2026 13:18:14 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:44 +0400
Subject: [PATCH 09/23] ui/vdagent: restore clipboard serial on migration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-9-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1344;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=YVXxJkcIj0k6sFKYUqXZ9XUXdd+VNIEe4Pc7W1aUmlM=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP3LLT+W/rRjX+z7rhn9hEBHH1NMCuwHxC4b
 sL6lLVLWbyJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9wAKCRDa6OEJdZac
 5R/+D/0Y731b4vIOK6juYa0Tej4FvsOz9+WegVk5fYolawtheu48W9bJ/gLSV55JiGCuSKjVPE4
 4FkQQcUc7uTq7245AX/mV33jk7XAYi7Rv3gDDHo5K1yGQ3DWzPq9BCDS24WA7gQuc0CYRU60f2K
 Mcf1UpTX1S56iWtxB0hRSkWtWRUMJqd6F1l3q7ERDZ9oNuRO2OhwpMC2s+8q/8bFoXKcEC8S+W4
 IReQpBY6lpRvA3V/xSKZvvEsgLCEAW0eZOFfC8q7GrW0KDLe/Iua1UlMxkvFgrv9+23NZkxHxcw
 JryzawY/KBztcXUVPh2DkzyEUDEQvxRK/Bp7457nXTGHDZK5rUjTJW1xxBkLh0kxdFzXMySmDUo
 GCwrzoDj53A85VYy0EKArho2JY+Jdtzwmx0iwfMKd7V4H1yHFpHUnLAiEsYLFSSP8CzWe1AbNt+
 ByWTaOqGuBLoLzvUxRaKDCK+ofpT5RkpA90XNVUjsd5elCe8qCBFjfW/y7nHAmDGNtlIV7Xd2Nj
 OFEg7d4bT1aDuq6rbJyVXYLPOZSRmoHRqgnVnw1iJk7wCusjdxE/FiGNX2ftmbMTtOY5Qg7xYAl
 KrgA7L5ewqDb/YerRRBVxltMu3xCnDHrfC43g3/jk2aIAZ6fiYq/lB5O3mKUycb/Sr93biGc6Pr
 onU423LUb+C9QPQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_cbinfo() creates a fresh QemuClipboardInfo and copies only the types
from the migrated state. vmstate_cbinfo also saves has_serial and
serial, but the loaded values are dropped, so the destination believes
the restored grab has no serial.

vdagent_send_clipboard_grab() then assigns a new serial from last_serial
instead of reusing the migrated one, and qemu_clipboard_check_serial()
stops rejecting stale grabs because the local info has no serial.

Copy has_serial and serial as well.

Fixes: 5d56bff11e3d ("ui/vdagent: add migration support")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 31e694c34ce3..f205f5f42cbf 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -1112,6 +1112,8 @@ static int get_cbinfo(QEMUFile *f, void *pv, size_t size,
             qemu_clipboard_info_new(&vd->cbpeer, cbinfo.cbinfo[i].selection);
         /* this will steal clipboard data pointer from cbinfo.types */
         memcpy(info->types, cbinfo.cbinfo[i].types, sizeof(cbinfo.cbinfo[i].types));
+        info->has_serial = cbinfo.cbinfo[i].has_serial;
+        info->serial = cbinfo.cbinfo[i].serial;
         qemu_clipboard_update(info);
     }
 

-- 
2.56.1.663.g77904e546de3


