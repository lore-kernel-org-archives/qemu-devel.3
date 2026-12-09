Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B7A606A323
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvyApR2n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbOWs-0002og-7S; Wed, 09 Dec 2026 15:44:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOWh-0002lV-64
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:44:36 -0500
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOWf-0008OA-3v
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:44:34 -0500
Received: by mail-yw1-x112d.google.com with SMTP id
 00721157ae682-8b2d14968c9so10777807b3.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796849072; x=1797453872; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jdcoKCI/n8bYsIKHemyLI6zxBqaSRWjNvkpjKmDJbGE=;
 b=dvyApR2n5XYjA4lUPT6fFbD0HSuGQyofZ0Fe1W+2xl53yJXz71g8vuft39NCBXIxVK
 9bxSKG/1i+PQSC7zu7x4BPhTiKIK+2K9zJtqteWcWOGPI0QYX8BLs3ykk3DrvRq/YzsE
 WFb4BJ2YPSYYqJEQlc2KltFpy6W21rzkxXvvj//diWu7jqF5YJfVYqlck829YdlKdbgv
 h7DfGOV9sb0pW0NvQQZvXgB23zFsi/unS1RlZMGci2twMaiVagklXPZWd7c4BQZcanUp
 Lq1Yf/GoFlGXrl2es2n18mvx+Cmx58ueQP9E+6q/yJ3Wmv1pqTOtTrL4xCVkDX2VQjcX
 vuDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849072; x=1797453872;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jdcoKCI/n8bYsIKHemyLI6zxBqaSRWjNvkpjKmDJbGE=;
 b=12ZSPBD/ZCWPNUHDj/HyqU2qUVPvvNbMno/OWF7us9ZzQqWYguxbLizN5IwRMaT88o
 NiK1QrSfM6kEpesU8xxp/yjc1r3N1uFPjnAN/wJp631jZDuqr8UvaoxEooRuJf/ybiBn
 xo3u9yx1nFLtoYb1qVwdi3iaU0DktKJezbbB+VlHSoi17jPG18QYFMCrJn3fNMcmfjhR
 qz012XqLsS8AMD/XclurT725dTSLMNJII66Ctg11/Nmufs72Rdkl061xOtQpoKhMuANI
 L9ALyUdCHl7TTX5Wh+uKQ1w8vkc2j3MGV8cZudoU9Viw9uo9G1Kr/wLnEY0lzRUAUvWD
 rKgw==
X-Gm-Message-State: APuU4Z8a09YRxokmz2VT9X7q/3ddMRxpXHuPLUppbORMRLnR7WCJVfbC
 +V8Xtq5L+Tp3ErqEIZCGS0imtWjexUUsYUkDvsveKA9wYg5J24VWQJdQQCzhEtTN
X-Gm-Gg: AZFdTZdOYuJFP5poS8C7CmRA5eDeCD4vKjOz/ludfw+mRNWALvN2kjYWWxw2V2WiAnS
 liUm6lgtIEZBCV+BfovQTxz/rrtDV1BY9zx0hHEbXwNjhebtJm4/DAGvpwvynap1zzdAdFdF4JZ
 9zDIjTIXF3YyvWgET+jcXRlqkO0JKRna4CLXXODUAggZuLx1cYQ8TLGDwC4u4orVf5wnHx0Ez7v
 TLI5/5WAvNsXgvu24flrksd49Ek1QX+q+Yz5BF8y3LAYW8GEHX8997SP3Op9RZeVm1JkSn9TgZG
 JRIPq78/NYOlYx3ULPcqZHjanwkPgH70EE58tHo2Fb96aZLUjbRrMB/r2tbS2yva3KSUDgZi9EY
 9NURQpRMovhaNUww+DUS3E8kgumwkz5dI/q1shkrI8y+4DEqgNzGQgIkUlpIqzS7i14so2KuGSz
 1hcUjT10vieFoOWApr8tQ6dwKX+OrfsSrJ+3I+xYe/CvTTiCEsjz+QPODPVY5vVp+XAPFQciiNp
 fPM3QgXXzSLkMRnHcyV02gAo9JWi8LCzaLJ2nTdk2rzKhyg+c9oYNAsJDwdsG+6z8r5TFT3qRi3
 nWYe13WTv/81Ii6zN5Dije2vtHdp4qWil/I6fmHBf4aQBZ6iGSNlrU/oSKDLq+gcbXy9atJGolv
 /h7usHIi7b/TynPgT0bCff+aWwqFDaqjogGj9DZXA7w==
X-Received: by 2002:a05:690e:1244:b0:67c:295b:a0a2 with SMTP id
 956f58d0204a3-6802db65b67mr1262644d50.127.1796849071932; 
 Wed, 09 Dec 2026 12:44:31 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b736690c36sm15108037b3.22.2026.12.09.12.44.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:44:31 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 09 Dec 2026 15:44:29 -0500
Subject: [PATCH 2/3] linux-user/hppa: lay out the initial stack as the
 kernel does
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-hppa-user-stack-v1-2-63dc65238620@gmail.com>
References: <20261209-hppa-user-stack-v1-0-63dc65238620@gmail.com>
In-Reply-To: <20261209-hppa-user-stack-v1-0-63dc65238620@gmail.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4153; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=/6uHDSd2a1P64EplgzueUBLJ+/OEcq9HdDGCbcIbP5M=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIl965ef36zbUXrwrw5HRdsd//8uPHs0WenokNe6dt9q
 BRXk2l43vGRhUGMi2GmmCJL3HpFllltO5b6nJb+BTOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GQIZOkbxEDk9Bo3M4uLS1CLdtIIih7z8ksSSzPy8Yr38gtS8gvQCvbTMtJKMjPyi4lSgEXp5qSW
 mro5uRoYGJpaOFmZOFo6mJs7OToZObo6Ozq5ORpbmJgbOlo4mrpbmDFycAjDXHFZjZFjuW/D4XM
 pFLg99jclhNetakmatd269WigY9jpb9qrq5keMDI9dniUe2LZ+549n9vmOm8OUvcK3unydymrg+
 Fyh1d6skAMA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::112d;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x112d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
2.56.1


