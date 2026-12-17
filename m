Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922B8606A338
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=ONREQYpA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe9XN-0005zB-54; Thu, 17 Dec 2026 06:20:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <4a14a35c82fd131f9033f424de01cdc8c7bdd40b@kylie.crudebyte.com>)
 id 1xe9XD-0005sn-4S
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:20:32 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <4a14a35c82fd131f9033f424de01cdc8c7bdd40b@kylie.crudebyte.com>)
 id 1xe9XB-0002q4-Dp
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 06:20:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Cc:To:Subject:Date:From:References:In-Reply-To:
 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:Content-ID:
 Content-Description; bh=gFB/5NsaDSEyIGtjqZG+5s2EvZXhhL8hWwsKrDfM93o=; b=ONREQ
 YpAUpA63IK1u0SYbhavJTK7lcLYy/iYLBI9pL5NO1BlLdxaoRGcwiiimYYgVCY78MU0FLZPC4gTWw
 WAVNsZYjM+RXUypoiROPoDCIJQ8x/OzSGHcYX9qoNEQoOzeo+eC4TR/7aGuJmbwXxAPRhvGMINcpm
 6riaANU+dNDxrf2yQodKwI8RaKwAXB3ACj6VEAPEnglln4fCVlw6ocQ5ez0eGmlw//HiS0mCpBJiz
 ndxrmXvqIuD79dGGCw2Hv4+mLC2mli83k7FG53B5FBn0gs+2H5sIXr03sX4KH+ooSKXwfRraGYEhO
 sjWXW1fm45va5z/fzIfkyt0cy0ltz47ROVjMmg4kFMYbBLq8mbsiismMWpT0QD9Vb+oPAjKpBroNe
 CUq2UFW7a7b6NltN4gLunVNQG/RMC7tjc27A/7wm6jOOUbqmg/eOq4Z7zLHkn/HSHcUi3l1p7Bk4T
 sqODKNIIc+Lbkf4c1VVwqLbh2TsOxPpsIkkyjG1Nr/S1nB/DM1lHHSnp+6CdztO2bvEE/bYq1kTnw
 7pmrnTiw3Yj4hFxbzxfIdjPxt9Jm+jHxTb5v1bCAoiJiZ+PfoNlr5uIzsxj6cZwIN2T4RPJejH0rh
 cnW1qOmsJ/QW9hwlN+uHCh5ZWuyAAxG7i8zVLf20E50Tcjo+XI6/vq0Rddniq8=;
Message-ID: <4a14a35c82fd131f9033f424de01cdc8c7bdd40b.1797505880.git.qemu_oss@crudebyte.com>
In-Reply-To: <cover.1797505880.git.qemu_oss@crudebyte.com>
References: <cover.1797505880.git.qemu_oss@crudebyte.com>
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Thu, 17 Dec 2026 12:11:20 +0100
Subject: [PULL 2/8] hw/9pfs: move struct LocalData into 9p-local.h
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>,
    Peter Maydell <peter.maydell@linaro.org>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=4a14a35c82fd131f9033f424de01cdc8c7bdd40b@kylie.crudebyte.com;
 helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

LocalData is the fs driver implementation specific data structure of
the local 9p backend. Its declaration is currently restricted to
9p-local.c.

Move it into 9p-local.h so that the subsequently added new test
suite can use the 9p-local function without having to re-declare
this struct on test site.

Link: https://lore.kernel.org/qemu-devel/6b01fe7e3381a564dd0b80268cdad80fbe45481e.1795447869.git.qemu_oss@crudebyte.com
Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 hw/9pfs/9p-local.c | 4 ----
 hw/9pfs/9p-local.h | 4 ++++
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/9pfs/9p-local.c b/hw/9pfs/9p-local.c
index 710652dbca..8c8cf53bad 100644
--- a/hw/9pfs/9p-local.c
+++ b/hw/9pfs/9p-local.c
@@ -54,10 +54,6 @@
 #define BTRFS_SUPER_MAGIC 0x9123683E
 #endif
 
-typedef struct {
-    int mountfd;
-} LocalData;
-
 int local_open_nofollow(FsContext *fs_ctx, const char *_path, int flags,
                         mode_t mode)
 {
diff --git a/hw/9pfs/9p-local.h b/hw/9pfs/9p-local.h
index 32c72749d9..b61f894195 100644
--- a/hw/9pfs/9p-local.h
+++ b/hw/9pfs/9p-local.h
@@ -13,6 +13,10 @@
 #ifndef QEMU_9P_LOCAL_H
 #define QEMU_9P_LOCAL_H
 
+typedef struct {
+    int mountfd;
+} LocalData;
+
 int local_open_nofollow(FsContext *fs_ctx, const char *path, int flags,
                         mode_t mode);
 int local_opendir_nofollow(FsContext *fs_ctx, const char *path);
-- 
2.47.3


