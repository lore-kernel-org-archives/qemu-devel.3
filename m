Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87003606A32C
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 20:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=Iq2+GDdr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeIYa-00051k-Rm; Thu, 17 Dec 2026 15:58:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE3S-0002Un-Te; Thu, 17 Dec 2026 11:10:22 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE36-0002rW-3R; Thu, 17 Dec 2026 11:09:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797522941; bh=z8fAvROLUPlDopCYI/PBnIm7KJ2kxpZDDPaj8PBOK5M=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Iq2+GDdrNg50wLhL+VD1K0I5SO9YYTltNcE12T1cAV6WY7UvfHNMOJR8BK+K1+Q3w
 xAhFG4DsEgaa8RK50L9IAykwN6/XFWHZ/G6vt4VSUyAIs9nDNCsiacDsEY0tMb58tF
 kdIR+JQQyeOSluB7U/6M60t52hvvtLLopjx3sL/OISs2idkvuSiu9jgD/fUtImcCtg
 MHjmdt44stPKVRAN5XMECf3/mHMl5G1/lCUyCvaF1Kam2MuwkZ5NXbbdRtHC0Nce0i
 k7g5BM8pAIrJ1VGO84eIwCWhcbZ8PntPOSiWKBK9LsqvqQo7467g/4IOnPf66Yonbq
 ylFTteK7C3u8Q==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id E88441F0A57;
 Thu, 17 Dec 2026 18:55:41 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id E63D447BD22;
 Thu, 17 Dec 2026 18:55:41 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id CF090F026A; Thu, 17 Dec 2026 18:55:41 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 34/52] meson.build: windows-arm64 build fix,
 use _setjmpex instead of (removed) __mingw_setjmp
Date: Thu, 17 Dec 2026 18:54:55 +0300
Message-ID: <20261217155527.2551635-34-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

mingw-w64 removed __mingw_setjmp for aarch64, as its usage was
replaced by _setjmpex, which has the same functionality:
https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573b7d114a93af1

This change reached MSYS2 with toolchain update a few days ago,
mingw-w64-clang-aarch64-crt14.0.0.r757.g7dceb7d77, and configure now
fails on windows-arm64:

  ld.lld: error: undefined symbol: __mingw_setjmp
  ../meson.build:3226:4: ERROR: Problem encountered: mingw must provide
  setjmp/longjmp for windows-arm64

_setjmpex is provided by the Windows CRT, so this works with
both older and newer mingw-w64 versions.

Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5052
Link: https://lore.kernel.org/qemu-devel/20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
(cherry picked from commit 36dcd51bbd87168879a29620e8bbefe678d82c12)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/include/system/os-win32.h b/include/system/os-win32.h
index bc623061d82..d0d406c119b 100644
--- a/include/system/os-win32.h
+++ b/include/system/os-win32.h
@@ -56,19 +56,21 @@ extern "C" {
 /*
  * On windows-arm64, setjmp is available in only one variant, and longjmp always
  * does stack unwinding. This crash with generated code.
- * Thus, we use another implementation of setjmp (not windows one), coming from
+ * Thus, we use another implementation of longjmp (not windows one), coming from
  * mingw, which never performs stack unwinding.
+ *
+ * mingw used to provide __mingw_setjmp, but it was removed in favor of
+ * _setjmpex(env, NULL):
+ * https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573b7d114a93af1
  */
 #undef setjmp
 #undef longjmp
 /*
- * These functions are not declared in setjmp.h because __aarch64__ defines
- * setjmp to _setjmpex instead. However, they are still defined in libmingwex.a,
- * which gets linked automatically.
+ * __mingw_longjmp is not always declared in setjmp.h, but it is defined in
+ * libmingwex.a, which gets linked automatically.
  */
-int __mingw_setjmp(jmp_buf);
 void __attribute__((noreturn)) __mingw_longjmp(jmp_buf, int);
-#define setjmp(env) __mingw_setjmp(env)
+#define setjmp(env) _setjmpex(env, NULL)
 #define longjmp(env, val) __mingw_longjmp(env, val)
 #elif defined(_WIN64)
 /*
diff --git a/meson.build b/meson.build
index 9cadd636f74..977e00b447d 100644
--- a/meson.build
+++ b/meson.build
@@ -3182,15 +3182,15 @@ endif
 if host_os == 'windows'
   mingw_has_setjmp_longjmp = cc.links('''
     #include <setjmp.h>
+    #include <stddef.h>
     int main(void) {
       /*
-       * These functions are not available in setjmp header, but may be
+       * __mingw_longjmp is not always declared in setjmp header, but may be
        * available at link time, from libmingwex.a.
        */
-      extern int __mingw_setjmp(jmp_buf);
       extern void __attribute__((noreturn)) __mingw_longjmp(jmp_buf, int);
       jmp_buf env;
-      __mingw_setjmp(env);
+      _setjmpex(env, NULL);
       __mingw_longjmp(env, 0);
     }
   ''', name: 'mingw setjmp and longjmp')
-- 
2.47.3


