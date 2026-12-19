Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7001C606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 22:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=ha2TSnKW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf3Mm-0008Pn-8i; Sat, 19 Dec 2026 17:57:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <904f48fa63058d5bdef3fba74b192d31a2be4529@kylie.crudebyte.com>)
 id 1xf3Mk-0008Pa-Hs
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 17:57:26 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1)
 (envelope-from <904f48fa63058d5bdef3fba74b192d31a2be4529@kylie.crudebyte.com>)
 id 1xf3Mi-0007Xv-VH
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 17:57:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Message-Id:Cc:To:Subject:Date:From:Content-Type:
 Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Content-ID:
 Content-Description; bh=yoHNnWJjbMJbcuaZSl99yCFjuND+jHp1C9BVIxh+T1w=; b=ha2TS
 nKWM374KfggrM8sQtrPyqT3hzalBPxEvX+lXveuPtxUBFcLsbBfPOlujpOZ58mQTtcZ0RM8BXbskS
 Qb7AU4PHp2JYKXwAD/CyWxEfbT2GFBTaxIjxc3KzItaYxvC6RHAyFxvanIZROxTSB2fuF+21nRTDE
 88HaKlc3FMvHSMMNJBjwYU7ayWlkkfCXKhh5nMEJhZYb2DnRuiIorPItugG2xa/7L3CvVLN5KFj3X
 GjvwTQ8/niejgbcdLuV4FRPftkwf9zSB0IaoRkE0i3bb7c7fM9mZcb71epeZpNLlj5DBALU54x9K2
 15Ne9k1oSOr/TCMGtcPJt/+FDXqWvr9vef6TrwwGyzMguncFz2i9quX4rHyJPotRrWUYzr6Y2AtH0
 vaPzOEiY31QgLpV/3asOgQ7NbW9c42cinneXvHe66KXRVp0BdRyJhWd7vF/0q+LgEijijqpNSYxbW
 z/AFeYtiUA2ey4eGUQtOSGwr2naqcZl4CWav+7prXNSTpN6cHDVPDetDKlVljKhI6ArdbWMwT4BYH
 TqI9oysfD0YxRaPOpLs/IeS8vlpFQ7uGGT91Ha9HGxBScgyLVkauiE1b+gx9ymSKh+ShRQ9OvIaLH
 sC5GlUb/q+fpK0+AsU/wgLPWoRDQs8mbkq+qpFNfySWXKqAqtLTUCQMdglPvNA=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
Date: Sat, 19 Dec 2026 23:51:18 +0100
Subject: [PATCH] tests/unit/test-9p-internals: assert opened fd is non-negative
To: qemu-devel@nongnu.org
Cc: Greg Kurz <groug@kaod.org>
Message-Id: <E1xf3Mf-00000000HLB-01qp@kylie.crudebyte.com>
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=904f48fa63058d5bdef3fba74b192d31a2be4529@kylie.crudebyte.com;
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

The fd returned by local_open_nofollow() is already asserted by a
`fd != -1` check, however coverity assumes local_open_nofollow() to
potentially return any negative value.

That's actually not true, and therefore this is actually a false positive
by coverity, because the local_open_nofollow() function (e.g. the syscalls
involved) only returns -1 on error case, never any other negative value.

However addressing this is simple, and who knows what might change in
future with other potential host system support being added to 9pfs (and
their syscalls), so let's just extend the assert to entire negative range
to make coverity happy.

Resolves: Coverity CID 1696071
Signed-off-by: Christian Schoenebeck <qemu_oss@crudebyte.com>
---
 tests/unit/test-9p-internals.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/unit/test-9p-internals.c b/tests/unit/test-9p-internals.c
index 30c7c58afc..aa5238d1ef 100644
--- a/tests/unit/test-9p-internals.c
+++ b/tests/unit/test-9p-internals.c
@@ -168,7 +168,7 @@ static void v9p_internals_local_open_nofollow_legal_paths(void *data)
         const char *path = v9p_internals_legal_paths[i];
 
         fd = local_open_nofollow(&s->ctx, path, O_RDONLY, 0);
-        g_assert_cmpint(fd, !=, -1);
+        g_assert_cmpint(fd, >=, 0);
         close(fd);
     }
 }
-- 
2.47.3


