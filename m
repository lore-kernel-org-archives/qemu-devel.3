Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FE6606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 05:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=hgBWuiwU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:Date:Subject:To:in-reply-to:
	references; bh=b3UZ2lnrVZWVUnGX3gci7iz9OM5vtX8KoO93Npo2x+c=; b=hgBWuiwUDosgnr
	WwPwOAKijRHfsGbKYyR6DIQrTWHqNH2r+UNaIWnK0esuZzldaOLhbaHb3S8lFHDxpkj9S25s3X13H
	3Vom888MRdH/MJlrOtecOUgKTykwGhyR4dwUTJyY0QaiC0cJDTLbmawDDs3dOCd6qVYKXHq6X0UMJ
	EM2yxGvW2DggYQ5l99mvYYHjlKTvrvf1XE0LTxra/A3j7OifakMJ94BBowPE25FcWRPyDWh5kcbLn
	Ey7VGdoGNRPS4aM0hQJCX4eMfPiM7j24VOHk4Py0XAD51oO9TQf90J/vhDV3Ngxf4Xpwmfm6qgF3v
	MFCJiMToZqX6nPwwBTPA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbssC-0002UG-Hg; Fri, 11 Dec 2026 00:08:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@v22024089067283036.luckysrv.de>)
 id 1xbssA-0002Tn-MS; Fri, 11 Dec 2026 00:08:46 -0500
Received: from v22024089067283036.luckysrv.de ([89.58.38.52])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@v22024089067283036.luckysrv.de>)
 id 1xbss8-0002JV-PW; Fri, 11 Dec 2026 00:08:46 -0500
Received: by v22024089067283036.luckysrv.de (Postfix, from userid 1000)
 id 17FF522A957E; Fri, 11 Dec 2026 06:06:38 +0100 (CET)
To: Richard Henderson <richard.henderson@linaro.org>,
 John Snow <jsnow@redhat.com>, Cleber Rosa <crosa@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-trivial@nongnu.org,
 Stefan Weil <sw@weilnetz.de>
Subject: [PATCH for-11.2.0] scripts/nsis.py: Update for latest SDL2.dll
Date: Fri, 11 Dec 2026 06:06:36 +0100
Message-ID: <20261211050636.209019-1-sw@weilnetz.de>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=89.58.38.52;
 envelope-from=stefan@v22024089067283036.luckysrv.de;
 helo=v22024089067283036.luckysrv.de
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
Reply-to:  Stefan Weil <sw@weilnetz.de>
From:  Stefan Weil via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MSYS2 now uses SDL3.dll. QEMU still uses SDL2.dll which loads SDL3.dll at runtime.

Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4894
Signed-off-by: Stefan Weil <sw@weilnetz.de>
---

This is a last minute fix for 11.2.0. I missed the related issue until today.

QEMU should switch from SDL2 to SDL3, but for now this fixes new builds
of the installer for Windows.

Regards,
Stefan W.

 scripts/nsis.py | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/scripts/nsis.py b/scripts/nsis.py
index 33069f4a86e..7c6e87d71dc 100644
--- a/scripts/nsis.py
+++ b/scripts/nsis.py
@@ -36,6 +36,15 @@ def find_deps(exe_or_dll, search_path, analyzed_deps):
             continue
 
         analyzed_deps.add(dep)
+
+        # Special case: sdl2-compat loads SDL3.dll at runtime via LoadLibrary
+        # which objdump doesn't detect. We need to explicitly check for it.
+        if dep.upper() == "SDL2.DLL":
+            sdl3_dll = os.path.join(search_path, "SDL3.dll")
+            if os.path.exists(sdl3_dll) and "SDL3.dll" not in analyzed_deps:
+                analyzed_deps.add("SDL3.dll")
+                deps.append(sdl3_dll)
+
         # locate the dll dependencies recursively
         analyzed_deps, rdeps = find_deps(dll, search_path, analyzed_deps)
         deps.extend(rdeps)
-- 
2.47.3


