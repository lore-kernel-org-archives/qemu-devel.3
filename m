Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4C8606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K20uTxIH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeuKY-00019s-OE; Sat, 19 Dec 2026 08:18:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKG-000170-QS
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xeuKE-0000PF-Gm
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 08:18:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797686292;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fo5uSEsED8K21wAx77tEiJyoEu0ftMvhTIgA0alDOWA=;
 b=K20uTxIHADiygiTvAv67MxDOLHJ+7R5QCAIWpAr2vmoI5vMZULubHcEiSDGwWwFoTeRXfn
 y7VxKBBv30hB1sDRDT51lttaUvk2ElAwR22lewfM3vP/prGZ+76tO3WKX14iIWAhc7en20
 a8ixcJu0xDe8Ey6wcoPoWJAEzPfxBNU=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-278-sCn86Dp5NPmgc4faS1rhJw-1; Sat,
 19 Dec 2026 13:18:09 +0000
X-MC-Unique: sCn86Dp5NPmgc4faS1rhJw-1
X-Mimecast-MFC-AGG-ID: sCn86Dp5NPmgc4faS1rhJw_1797686289
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0124E180044D
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 13:18:09 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2FD111956086; Sat, 19 Dec 2026 13:18:07 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 19 Dec 2026 17:17:42 +0400
Subject: [PATCH 07/23] ui/vdagent: unregister vmstate on chardev finalize
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-vdagent-v1-7-16c0418cff2d@redhat.com>
References: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
In-Reply-To: <20261219-vdagent-v1-0-16c0418cff2d@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=985;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=e95L2RTX9kH6ws2gWVejtwscL44wqrn5v6UOY0BtkrE=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrJoP2hphJNTRjyWNqQQigPKd3rtt0RBp86DL4v
 5DI6Gtct12JAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCayaD9gAKCRDa6OEJdZac
 5Yz4EACvqtCToRjbWwCr0z/a8w0dhHLmMNslB1/NTnmiPjgN2fISrasH3sTgWgLy3cA3xoruuxM
 rsPuM7oAgj9oKMZ0AfE3e5g6cZ/uign95vsS8jZ73YCTTgDdEINTuv2ZX9meQctoJF/FX0G8eGi
 18dwiwcUrAQDQ82UMfGoC/JKWORLshMguVZvDEh3EDoufArhMDg+/BonMm7CAF+AqWaEvBmYYOd
 Db/WvwTqHd0UlAcBzAmDOZ6OJGcS3YF49cCqOxkgMP3exW44Cmb/i56fJPbLoFJMSi8mNmT8M6K
 WI/H5uUhGHGEIoFsiS0HdipCB25nWLjLqzi8FTdGASEDV+ZHsYxzuStK/i7uFBby/DwtJTXEiRY
 WngK7X6kydML8PXQIBtMu4T4bp2PNYmlA6KEPyfllZ9jRhdBBjBd6rTn4gNxB5LsFZiQRmIQmvI
 VAqyn+uH8kwxOiylMZC0cmmpoY8A9esKeFHJabGHJg3gaST7CIIWUjsgOUhIKYCalwMtYO5EPCW
 r8fbRUUMcfkU1v41OXmzHORh8SQzLnkXzSg1Oc+ZH9X0KHuAN6hVUT2BtGS1M5cSZFCqSm9n0AS
 Swt2P54PqK5vA82LhzxqlQaCtqtuyZHWPHFMgON7pQ+Hyp1mLvCKEGOAXskl4NVXTqFuwXNpoLl
 Eb6WG6cJweyxOnw==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vdagent_chr_instance_init() registers vmstate_vdagent globally, but
vdagent_chr_fini() never removes it. Removing the chardev or failing to
open it frees the VDAgentChardev while the savevm handler list keeps a
dangling pointer to it, which is used on the next migration or savevm.

Unregister the vmstate before the object is freed.

Fixes: 5d56bff11e3d ("ui/vdagent: add migration support")
AI-used-for: code
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 ui/vdagent.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ui/vdagent.c b/ui/vdagent.c
index 86ea19453c41..04d75ad82e01 100644
--- a/ui/vdagent.c
+++ b/ui/vdagent.c
@@ -1220,6 +1220,8 @@ static void vdagent_chr_fini(Object *obj)
 {
     VDAgentChardev *vd = QEMU_VDAGENT_CHARDEV(obj);
 
+    vmstate_unregister(NULL, &vmstate_vdagent, vd);
+
     if (vd->migration_blocked) {
         migrate_del_blocker(&vd->migration_blocker);
     }

-- 
2.56.1.663.g77904e546de3


