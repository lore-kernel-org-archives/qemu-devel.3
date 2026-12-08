Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C369D606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Li1lxW8H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayOw-0000wo-1J; Tue, 08 Dec 2026 11:50:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <liguangshuo@mail.sdu.edu.cn>)
 id 1xaxCx-0008Pq-Ow
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:34:23 -0500
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <liguangshuo@mail.sdu.edu.cn>)
 id 1xaxCr-0005AO-SE
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:34:23 -0500
Received: from lgs.. (unknown [101.76.249.61])
 by smtp.qiye.163.com (Hmail) with ESMTP id 702d6705d;
 Tue, 8 Dec 2026 23:26:58 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Subject: [PATCH] backends/dbus-vmstate: avoid UAF and double-free on duplicate
 Id
Date: Tue,  8 Dec 2026 23:26:56 +0800
Message-ID: <20261208152656.3000531-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25643df9b03a1kunm222d09356555
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGUNOVkIYQ0hLQ01NGEJMGFYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
 NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=Li1lxW8HaGo5JlFTLoIAeuFBsGh9tw7BSoxI/A/QPkGUuRq49m2fzceI5XvvQQt0jdLkSly2bsZuA3dupMpeXMd4+jHmH8G/nQnLVYEnPNxgn0nWEqGxDVc2LTfpV1XSx+gEm/6tPYorkTK4RYz6ZbvfVqbqJYlJTo76fvXY65s=;
 s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1; 
 bh=KHK1A43cJ7I9Va+TwLw5aDEJ3niYErnyveOLkmSaItw=;
 h=date:mime-version:subject:message-id:from;
Received-SPF: pass client-ip=45.254.49.197;
 envelope-from=liguangshuo@mail.sdu.edu.cn; helo=mail-m49197.qiye.163.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 08 Dec 2026 11:50:42 -0500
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In dbus_get_proxies(), 'proxies' is created with key_destroy_func=g_free
and value_destroy_func=g_object_unref, while 'id' and 'proxy' are
declared with g_autofree and g_autoptr(GDBusProxy).

In GLib, g_hash_table_insert() returns FALSE when the key already exists
in the table, but it still frees the passed key via key_destroy_func and
replaces the value (taking ownership of 'proxy'). Returning NULL before
clearing 'id' and 'proxy' therefore reads freed 'id' in g_set_error(),
double-frees 'id' via g_autofree, and double-unrefs 'proxy' when both
g_autoptr and 'proxies' clean up.

Check g_hash_table_contains(proxies, id) before inserting, and transfer
ownership via g_steal_pointer() on insertion.

Fixes: 5010cec2bc87 ("Add dbus-vmstate object")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 backends/dbus-vmstate.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/backends/dbus-vmstate.c b/backends/dbus-vmstate.c
index 7d5b58b4c9..d8c4379972 100644
--- a/backends/dbus-vmstate.c
+++ b/backends/dbus-vmstate.c
@@ -141,13 +141,13 @@ dbus_get_proxies(DBusVMState *self, GError **err)
             return NULL;
         }
 
-        if (!g_hash_table_insert(proxies, id, proxy)) {
+        if (g_hash_table_contains(proxies, id)) {
             g_set_error(err, G_IO_ERROR, G_IO_ERROR_FAILED,
                         "Duplicated VMState Id '%s'", id);
             return NULL;
         }
-        id = NULL;
-        proxy = NULL;
+        g_hash_table_insert(proxies, g_steal_pointer(&id),
+                            g_steal_pointer(&proxy));
 
         g_clear_pointer(&result, g_variant_unref);
     }
-- 
2.43.0


