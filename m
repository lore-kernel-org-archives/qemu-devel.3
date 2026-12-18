Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B315606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sjtu.edu.cn header.i=@sjtu.edu.cn header.a=rsa-sha256 header.s=default header.b=buKdT0JG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeSWt-00056d-O4; Fri, 18 Dec 2026 02:37:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <functioner@sjtu.edu.cn>)
 id 1xeSWq-000524-Nr; Fri, 18 Dec 2026 02:37:24 -0500
Received: from smtp186.sjtu.edu.cn ([202.120.2.186])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <functioner@sjtu.edu.cn>)
 id 1xeSWj-00047s-Dm; Fri, 18 Dec 2026 02:37:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=sjtu.edu.cn;
 s=default; t=1797579404;
 bh=EOoSn8ocJdgZ+ELwkL8mLuYSnHZaWGc4CX2+WK3yrnw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=buKdT0JG7zAK7VQQ96CBQQ8VEQOxZZciZvYUpzF9vOxIIjWvQJeJhf8aDLPn0tzer
 qi33xWmDheDCV+M0xOobwyVcrlV5etmQx1qRpvjXVJEW20DjitwdfxcXqXbsNMgZqo
 jpW2jIQzeIEsnn1I8fjGUdX1KFy1WvABnqwYcGAurm78Zw5E9bt/FhToUXnhPNS03x
 uS5nYvtJx9gOmHzkMjYoo3sr/OdmICKR+D284VGUmhK57iPe3VcxN1RB7jfWlzk69N
 sWyjAmfMb12cMRSBtqCXNaf/TLWHfbJZyygeWQMcE0p5b7An3O6TjYm1h+k//GuaX9
 8iVSvF/rTeGuw==
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp186.sjtu.edu.cn (Postfix) with ESMTPS id 0E8422FF3C0;
 Fri, 18 Dec 2026 07:36:44 +0000 (UTC)
Received: from pc.. (unknown [202.120.40.100])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id 09E55143582;
 Fri, 18 Dec 2026 15:36:43 +0800 (CST)
From: Ziyang Zhang <functioner@sjtu.edu.cn>
To: qemu-devel@nongnu.org
Cc: pierrick.bouvier@oss.qualcomm.com, alex.bennee@linaro.org,
 erdnaxe@crans.org, ma.mandourr@gmail.com, riku.voipio@iki.fi,
 laurent@vivier.eu, richard.henderson@linaro.org, florian.hofhammer@epfl.ch,
 qemu-stable@nongnu.org, qizhwei@sjtu.edu.cn, yunwang94@sjtu.edu.cn,
 xiamy@ultrarisc.com, xukl2019@sjtu.edu.cn,
 Ziyang Zhang <functioner@sjtu.edu.cn>
Subject: [PATCH 1/1] docs/about/emulation: pin the Lorelei release used by the
 dlcall example
Date: Fri, 18 Dec 2026 15:36:40 +0800
Message-Id: <20261218073640.487649-2-functioner@sjtu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218073640.487649-1-functioner@sjtu.edu.cn>
References: <20261218073640.487649-1-functioner@sjtu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=202.120.2.186;
 envelope-from=functioner@sjtu.edu.cn; helo=smtp186.sjtu.edu.cn
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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

The dlcall example resolves the Lorelei devkit version through the
releases/latest redirect when it is run. The commands in the documentation
are fixed once a QEMU release ships, but the redirect follows whatever
Lorelei publishes next, so a later Lorelei release that changes its tool
interface or its archive layout would break the example in every QEMU
release that already carries it.

Fetch release 1.0.8.0 by name instead, which is the release the example
was written against. Newer Lorelei releases remain listed on the releases
page that the example already points to.

Fixes: eee8e58eed45 ("docs/about/emulation: document the dlcall plugin")
Cc: qemu-stable@nongnu.org
Signed-off-by: Ziyang Zhang <functioner@sjtu.edu.cn>
---
 docs/about/emulation.rst | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/docs/about/emulation.rst b/docs/about/emulation.rst
index b404c5c5e8..d57a558aef 100644
--- a/docs/about/emulation.rst
+++ b/docs/about/emulation.rst
@@ -1154,8 +1154,7 @@ one for your host and unpack it:
    # ARCH is your host's architecture: x86_64, aarch64 or riscv64. This example uses aarch64.
    # See https://github.com/rover2024/lorelei/releases
    ARCH=aarch64
-   VERSION=$(curl -fsSL -o /dev/null -w '%{url_effective}' \
-         https://github.com/rover2024/lorelei/releases/latest | sed 's|.*/tag/v||')
+   VERSION=1.0.8.0
    wget "https://github.com/rover2024/lorelei/releases/download/v$VERSION/lorelei-devkit-$ARCH-$VERSION.tar.xz"
    tar -xf lorelei-devkit-$ARCH-$VERSION.tar.xz
    DEVKIT=lorelei-devkit-$ARCH
-- 
2.43.0


