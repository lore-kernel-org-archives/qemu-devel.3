Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C985606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 20:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=dhuPGx1p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeI1i-0001dK-0Z; Thu, 17 Dec 2026 15:24:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE1C-0006sK-1B; Thu, 17 Dec 2026 11:07:51 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE1A-00068O-9z; Thu, 17 Dec 2026 11:07:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523012; bh=PhlYd3g43dLmcKVbzPyKslsV+bjoF5+L2KNSJZLgoqA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=dhuPGx1pL5oeIp2ZnlhsFiogqHzilDeq8G4HZ+uIxS4zT80WeLVdXT+bFwFVf+vig
 SmYfPqOPnx/WnKwHOWTsEWgtAMaXIPdh6agkVvD8JXhXQr23VudthhXIXFVXZ/DZP2
 Uf0iZmHsF4da1bHc0jXqxCHhkQ1rgoPhhzWLfoQwVpJAH+OudDsYfgLqKRVDk9BY7+
 c5t4l+sDNaKNCuNB1xit7HJvLrXWOUghUtddaBdXQpmrP8IVHAHEYMcjlAQzblX+L0
 QnyHFOSRhQiTE8JiKcvhET0zUDMWZtS4HuN9ssXfkNcZK/wng7AZXZ7Cw74JFJimLp
 tsd7v09T0+yTg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 325911F0A89;
 Thu, 17 Dec 2026 18:56:52 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 3032447BD3F;
 Thu, 17 Dec 2026 18:56:52 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 23EF9F0298; Thu, 17 Dec 2026 18:56:52 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 04/56] hw/nvram/spapr_nvram: register VM change state
 handler once
Date: Thu, 17 Dec 2026 18:54:58 +0300
Message-ID: <20261217155557.2570656-4-mjt@tls.msk.ru>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Maydell <peter.maydell@linaro.org>

In the spapr_nvram post-load function we register a VM change state
handler callback, which is a one-shot (it deletes itself when run).

However, loading twice before the VM resumes means the post_load hook
adds the handler again, overwriting the old nvram->vmstate.  This can
result in a use-after-free on resume because the first-registered
callback does not delete itself (which is permitted) but the
second-registered callback (which is not).

Follow the pattern used by vapic.c and only register the callback
if it has not already been registered.

Cc: qemu-stable@nongnu.org
Fixes: cf472f48d57a533c ("spapr: fix spapr-nvram migration")
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Amit Machhiwal <amachhiw@linux.ibm.com>
Message-ID: <20261127144439.627586-3-peter.maydell@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
(cherry picked from commit 4c3e4cd88527f865718b2e74df619728f72e675b)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/nvram/spapr_nvram.c b/hw/nvram/spapr_nvram.c
index b0f9fe8633f..0b85412e3e8 100644
--- a/hw/nvram/spapr_nvram.c
+++ b/hw/nvram/spapr_nvram.c
@@ -233,7 +233,7 @@ static int spapr_nvram_post_load(void *opaque, int version_id)
 {
     SpaprNvram *nvram = VIO_SPAPR_NVRAM(opaque);
 
-    if (nvram->blk) {
+    if (nvram->blk && !nvram->vmstate) {
         nvram->vmstate = qemu_add_vm_change_state_handler(postload_update_cb,
                                                           nvram);
     }
-- 
2.47.3


