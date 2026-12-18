Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C7B606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 05:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=N4cCXsuA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeQUq-00071y-MZ; Fri, 18 Dec 2026 00:27:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2141602904@qq.com>) id 1xeQUj-00071b-I1
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 00:27:05 -0500
Received: from out162-62-57-252.mail.qq.com ([162.62.57.252])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2141602904@qq.com>) id 1xeQUe-0004jr-Ig
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 00:27:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797571613; bh=+KjYtr34WeB8mKG00UcoBLaNV1IPKGeRKJho8ZZwRY0=;
 h=From:To:Cc:Subject:Date;
 b=N4cCXsuAxg+Ld6T9Mg0aVl9vADZj4vAvc+82OT2RLBpKms5zKrXXrOOuPhOWa9NYo
 HEch8dsbgF8iDG2X0ip/6QHYi+XokfcQRMJtO3SbarOwKNaz/UsKS5qP8Ciy46TnF2
 BkcU06TQj+33AcQn5nMS7FPBMFGKNck6A+isaCuU=
Received: from localhost.localdomain ([223.160.160.152])
 by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
 id 6B328C6E; Fri, 18 Dec 2026 13:26:51 +0800
X-QQ-mid: xmsmtpt1797571611tldo5laah
Message-ID: <tencent_D3B0DC3D8FF3EB5737203010C7ED9DA93908@qq.com>
X-QQ-XMAILINFO: Mh8zSn5h7V45mhNECsenWQhHSnJis9fBicHIOA4RDRBYY+ahUe1vivY9rvLE0h
 eKrBB5GO675vEvwcDZxotfsybQONxcihzm+oDQy/mux8TVzs90fOYREIkYwaEILva5q4LlIYU7fn
 fxjUnbaY/G6j213t37bgDUDWMXUr9FIdZLiTAa4lgmsIj1TLovJ+S4h4GTX0v/YU7XUObEvu3mHI
 NYnJX2g416W7I5P14YOmxIPImx9SHt/H95G8743gbnAaQOn8NA7wmK1EPgnjFXHv0A1eSQdXm/TS
 THyKPnK5Jtnw7U35JgPvRt7zgvkH40V9aNr8NwXswh2OsvJWxyxK1gSSVPxNIs8p5LeK2NnoyCAh
 KhM0HXAjxJAL9aIutln2pX2McbrUIqZy7pZSre1lB9x2wHoN0bylsZYVGPgTS3Wo00Qj2HlMfHEi
 sD6ZvOpfm4fpou7xScc/JYuCDi85966le+q5BiAhVsOQypmxK+HozI6P9tbCQstPqR3V/9Wu7ex0
 btqHLep7K4Q6e/9Fu1iXTndIiv05AunMPSiMPkrthyw0/Hk6uVp6tCaxzkI18y6jq5bEhG0rSrXB
 wqu6I8KXdzCW01SMDmgs8vwiH0vO+Ao7QgtecJoW0t/BVBWBYi1VOo5J76SyMHfGubw8Nh15Xm1Q
 ZOaJYlsTnbzECWUGRNAhMdk8A/weNqryp247dX5cxOpyFylUBohIUkV8equTK3seTfIMgg/+Oreg
 zxjCciTioiif3ImLHqxG031eCZifYLAbntOukyjLJpuF5BLH1kiD92NjFcYypLMkB88nvoOKBFYw
 9gxAmv3Ci1vXekecY+zYyskId1S9ItW/WQzwuVnVmAP5zFuDGbUBasLo8SGjDn+US8OYUELiX62O
 3AmGGk8+pxNz3qE9EbwQXJ0iwEEgLzzOVovhhbv4VTF/XAkVEwHA6WxUutc3IkmHpzKOmNlKq+WD
 twEbliPa2ZdpRXKU9sf3x46Due2Gzs3bfusCBTLHh07VemZzTWGmxM/kIDdbtG0BiawbMaY099Va
 ZlOonw1yPanTcbaI+au3MvEZTgJN0=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: chenjiuliang <2141602904@qq.com>
To: qemu-devel@nongnu.org
Cc: alex.bennee@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 erdnaxe@crans.org
Subject: [PATCH] contrib/plugins/hwprofile: Fix missing output for a single
 device
Date: Fri, 18 Dec 2026 13:26:48 +0800
X-OQ-MSGID: <20261218052648.63261-1-2141602904@qq.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.252; envelope-from=2141602904@qq.com;
 helo=out162-62-57-252.mail.qq.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We noticed that hwprofile prints only the header when the guest
accesses a single device. When the guest accesses a second device,
the report shows the statistics for both.

Testing showed that the output loop is skipped unless the device
list contains at least two entries. Check only that the list is
nonempty so that a single device is also reported.

Fixes: a622d64eea14 ("plugins: new hwprofile plugin")
AI-used-for: code
Signed-off-by: chenjiuliang <2141602904@qq.com>
---
 contrib/plugins/hwprofile.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/contrib/plugins/hwprofile.c b/contrib/plugins/hwprofile.c
index 87b0267ffe..f038cfed84 100644
--- a/contrib/plugins/hwprofile.c
+++ b/contrib/plugins/hwprofile.c
@@ -123,7 +123,7 @@ static void plugin_exit(void *p)
     }
 
     counts = g_hash_table_get_values(devices);
-    if (counts && g_list_next(counts)) {
+    if (counts) {
         GList *it;
 
         it = g_list_sort_with_data(counts, sort_cmp, NULL);
-- 
2.54.0 (Apple Git-157)


