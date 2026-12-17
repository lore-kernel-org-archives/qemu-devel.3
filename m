Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FCF606B7A8
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=OlwOBp8u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeGZe-0003kv-7U; Thu, 17 Dec 2026 13:51:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEMT-0007HQ-UR; Thu, 17 Dec 2026 11:29:58 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEMI-0001kO-ID; Thu, 17 Dec 2026 11:29:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523017; bh=ULWIxuFl7oceoaSc9WCG4dsoL3PNm0LBn7SLOKFGZ/8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=OlwOBp8ujGhPkLWNkfzmtRLfa3NkQesttZftgPoMwVKE1v/WhPByPiOPNF0KxGrJk
 G+UbnG3jBaxQR+4vBd0eCPPEw4CPSqe9Ify0AYQwFeMTdHztNlLa9/7atb7+GbrLBj
 eGgMZOO6jugNHU7NrIkBAvX9RplIH+FyJMFC5QRb3lQzw+KWyemnd8nCvDmdo+tINO
 GU5ybikVq1KuIBMx1Yhgiv8zmmWAMM+c7Nhj02eNHVGgXfgsMW4m15Eh/64OKtYtXn
 fzPX4fKgLDcqVjCocgfwjBgDBHCd+GVpqmsCtkxnk06QQOUtZhU9F2br80WXNj0e6o
 VRyyQrbB9Basw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id B3A8F1F0ADD;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id AD60847BD6F;
 Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id A6820F02EC; Thu, 17 Dec 2026 18:56:57 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 46/56] net: Don't assert when net_socket_send() hits
 EWOULDBLOCK
Date: Thu, 17 Dec 2026 18:55:40 +0300
Message-ID: <20261217155557.2570656-46-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Maydell <peter.maydell@linaro.org>

In net_socket_send(), if the recv() call returns with an EWOULDBLOCK
error, we continue in the function to call net_fill_rstate() with a
negative size.  Before commit e9e0a5854b6dc, this was harmless, as
the loop in net_fill_rstate() would not execute, so it did nothing
and returned.  However, in that commit we added an assertion that
when the loop has finished it has completed handling of all the data
and the size is now zero.  That assert will fire if we get
EWOULDBLOCK and pass a negative size into net_fill_rstate().

The code as it stands today has this flow of execution because
originally net_fill_rstate() was inline inside net_socket_send(), and
so it was perhaps a bit more obvious that it would do nothing for a
negative size value.  However, now it's out-of-line it's definitely
confusing to call it in the error case.  Return early instead.

This fixes a bug where using -netdev socket for real world workloads
tends to cause QEMU to hit this assertion. This bug has been present
in the code for a decade, but recent changes to io_uring code in QEMU
in the 10.2 timeframe seem to have made it more likely to occur.

Thanks to Alistair Bayley for tracking down the cause of this bug and
suggesting the fix, and to Travis Frisinger for providing a
standalone test that triggers the assertion.

Cc: qemu-stable@nongnu.org
Fixes: e9e0a5854b6dc ("net/net: properly handle multiple packets in net_fill_rstate()")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3285
Suggested-by: Alistair Bayley <https://gitlab.com/abayley>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261208153541.89661-3-philmd@oss.qualcomm.com>
(cherry picked from commit 2f19344d0343ef5cf51285829b153ceff5188ea5)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/net/socket.c b/net/socket.c
index 1ad03fc9d45..eb0fc4e404b 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -162,8 +162,10 @@ static void net_socket_send(void *opaque)
 
     size = recv(s->fd, buf1, sizeof(buf1), 0);
     if (size < 0) {
-        if (errno != EWOULDBLOCK)
+        if (errno != EWOULDBLOCK) {
             goto eoc;
+        }
+        return;
     } else if (size == 0) {
         /* end of connection */
     eoc:
-- 
2.47.3


