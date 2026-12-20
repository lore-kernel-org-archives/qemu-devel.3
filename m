Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB01606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 17:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANx9OAMj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfL5N-0004O1-Kn; Sun, 20 Dec 2026 12:52:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xfL5B-0004IG-AJ
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:52:29 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xfL59-0003YO-HV
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 12:52:29 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9CDB84077D;
 Sun, 20 Dec 2026 17:52:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63FFC1F000D9;
 Sun, 20 Dec 2026 17:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797789146;
 bh=kd2HbfVyDCtqQ6Y2JLbpy7kKZd0noM56I6gXj/EEKwI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ANx9OAMjnpuDK1TVKSy2yERarPq92RV9zTcGYPJiQiRqfyaHxRlNe5vp0XehVXK/V
 +qfmtn0GK4DTUIKat+Og9gMS8s90YUmYs3h+UkLYCHBq8Xrm7kMQbq5IHMNVMnZ5hq
 h/Thqnaor96ARWtR0wZDOZMNghlhhuBL0jVrJkFx+VXvIjJe9Ap1ygVWDmggCsNx4r
 1hdgyT7rf5r38w+DdrJfXAbo0lErWc2GD59XOA19rWc1G2E3DZLBa2BFXOPps/rHjm
 4eYHhQcK0RLKWITytUa1Rbq1PZE8/ejrU1+ZEWBIcqqWuTuxW7w4dUBekBDaM1+3lE
 9c75OyjKTTveg==
From: Helge Deller <deller@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, TAKANO Mitsuhiro <takano32@gmail.com>,
 Matt Turner <mattst88@gmail.com>
Subject: [PULL v3 04/18] linux-user/hppa: lay out the initial stack as the
 kernel does
Date: Sun, 20 Dec 2026 18:52:03 +0100
Message-ID: <20261220175217.13751-5-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220175217.13751-1-deller@kernel.org>
References: <20261220175217.13751-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=sea.source.kernel.org
X-Spam_score_int: -57
X-Spam_score: -5.8
X-Spam_bar: -----
X-Spam_report: (-5.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.359,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Turner <mattst88@gmail.com>

The parisc kernel ends the argument and environment strings a pointer
below a page boundary and starts the tables at that boundary. It packs
the platform string and AT_RANDOM bytes without padding, ends the tables
16-byte aligned (STACK_ROUND), and starts sp at the next 64-byte boundary,
with no linkage area above it.

QEMU padded each of these differently, so a guest's stack addresses did
not match a real machine's. The 8-byte gap below the page boundary is
what a 64-bit kernel leaves.  hppa is the only target whose stack grows
up, so the upward branches in elfload.c are hppa's alone.

Signed-off-by: Matt Turner <mattst88@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/elfload.c       | 32 +++++++++++++++++++++++++-------
 linux-user/hppa/cpu_loop.c |  4 ++--
 2 files changed, 27 insertions(+), 9 deletions(-)

diff --git a/linux-user/elfload.c b/linux-user/elfload.c
index c188fa03c3..477c0c4a5c 100644
--- a/linux-user/elfload.c
+++ b/linux-user/elfload.c
@@ -614,17 +614,17 @@ static abi_ulong create_elf_tables(abi_ulong p, int argc, int envc,
         } else {
             memcpy_to_target(sp, k_platform, len);
             u_platform = sp;
-            sp += len + 1;
+            sp += len;
         }
     }
 
-    /* Provide 16 byte alignment for the PRNG, and basic alignment for
-     * the argv and envp pointers.
+    /*
+     * Provide 16 byte alignment for the PRNG, and basic alignment for
+     * the argv and envp pointers.  The kernel packs an upward stack's
+     * strings and PRNG bytes.
      */
     if (STACK_GROWS_DOWN) {
         sp = QEMU_ALIGN_DOWN(sp, 16);
-    } else {
-        sp = QEMU_ALIGN_UP(sp, 16);
     }
 
     /*
@@ -669,8 +669,9 @@ static abi_ulong create_elf_tables(abi_ulong p, int argc, int envc,
         u_argc = QEMU_ALIGN_DOWN(sp - size, STACK_ALIGNMENT);
         sp = u_argc;
     } else {
-        u_argc = sp;
-        sp = QEMU_ALIGN_UP(sp + size, STACK_ALIGNMENT);
+        /* As the kernel's STACK_ROUND: the tables end 16-byte aligned.  */
+        u_argc = QEMU_ALIGN_UP(sp + size, 16) - size;
+        sp = QEMU_ALIGN_UP(u_argc + size, STACK_ALIGNMENT);
     }
 
     u_argv = u_argc + n;
@@ -1585,6 +1586,20 @@ int load_elf_binary(struct linux_binprm *bprm, struct image_info *info)
                                    bprm->p, info->stack_limit);
         info->arg_strings = bprm->p;
     } else {
+        /*
+         * The kernel copies the strings to the top of a page, below a
+         * pointer-sized gap, and the tables start at the next page.
+         */
+        const abi_ulong kgap = 8;   /* sizeof(void *) on a 64-bit kernel */
+        abi_ulong len = strlen(bprm->filename) + 1 + kgap;
+
+        for (int i = 0; i < bprm->argc; ++i) {
+            len += strlen(bprm->argv[i]) + 1;
+        }
+        for (int i = 0; i < bprm->envc; ++i) {
+            len += strlen(bprm->envp[i]) + 1;
+        }
+        bprm->p += -len & (TARGET_PAGE_SIZE - 1);
         info->arg_strings = bprm->p;
         bprm->p = copy_elf_strings(bprm->argc, bprm->argv, scratch,
                                    bprm->p, info->stack_limit);
@@ -1594,6 +1609,9 @@ int load_elf_binary(struct linux_binprm *bprm, struct image_info *info)
         info->file_string = bprm->p;
         bprm->p = copy_elf_strings(1, &bprm->filename, scratch,
                                    bprm->p, info->stack_limit);
+        if (bprm->p) {
+            bprm->p += kgap;
+        }
     }
 
     g_free(scratch);
diff --git a/linux-user/hppa/cpu_loop.c b/linux-user/hppa/cpu_loop.c
index 4b4b663052..57fce8a3b2 100644
--- a/linux-user/hppa/cpu_loop.c
+++ b/linux-user/hppa/cpu_loop.c
@@ -194,7 +194,7 @@ void init_main_thread(CPUState *cs, struct image_info *info)
     env->gr[23] = 0;
     env->gr[24] = info->argv;
     env->gr[25] = info->argc;
-    /* The top-of-stack contains a linkage buffer.  */
-    env->gr[30] = info->start_stack + 64;
+    /* As the kernel's start_thread: no linkage area above the tables.  */
+    env->gr[30] = info->start_stack;
     env->gr[31] = info->entry;
 }
-- 
2.54.0


