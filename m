Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2500D606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vy1caNqa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf841-0000th-So; Sat, 19 Dec 2026 22:58:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf83y-0000rr-GI
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:22 -0500
Received: from sea.source.kernel.org ([172.234.252.31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf83w-0006W8-Qr
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:58:22 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E9D1742D83;
 Sun, 20 Dec 2026 03:58:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC5E91F000D9;
 Sun, 20 Dec 2026 03:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797739099;
 bh=lLuksc4KJEYWWY4/xiWoeedd+1ekolFhlzG+LPnNyKs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Vy1caNqaKsr2mFNWBoFhu4aYSXopE/ucqeMVPxurb5Cah8w4sp4lI++CK908fFar+
 goYHxsbaeOanaC3cEsWldFiNfAybkVVtP1diAJI8e4GqYq6xEwJYxFHG+kpE4DF7kN
 m01aqhg0GNoxF5RjrHJLCIpBAyvfZek+ghZbl9KcPR6BIS1jgi3+xJFiuBxSCXQN3Q
 dcRIBQOI1LFpYOpRU8uZwZKXS4VPApJdLpbkUjqEsBO0OdaYLutbfIhXHjI7g3+Knw
 bitewIJ3qDr2GFQtTPX+h+f7yy9uJtt9DtX8EVkhjs7qzC/jDZ1TGrMr3tsXOOSjV+
 9G1WbMShFkARg==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Subject: [PULL v2 06/18] linux-user/mmap: fix MAP_SHARED_VALIDATE for guest
 page size != host page size
Date: Sun, 20 Dec 2026 04:57:56 +0100
Message-ID: <20261220035808.3555-7-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220035808.3555-1-deller@kernel.org>
References: <20261220035808.3555-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.234.252.31; envelope-from=deller@kernel.org;
 helo=sea.source.kernel.org
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alex Rønne Petersen <alex@alexrp.com>

MAP_SHARED_VALIDATE | MAP_ANONYMOUS is a nonsensical combination and would
result in the guest seeing EINVAL for a valid MAP_SHARED_VALIDATE mapping
when the guest page size differs from the host page size.

Signed-off-by: Alex Rønne Petersen <alex@alexrp.com>
Reviewed-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Tested-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Helge Deller <deller@gmx.de>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 linux-user/mmap.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index 058f7d4e8d..676964ed8e 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -293,6 +293,21 @@ static int do_munmap(void *addr, size_t len)
     return munmap(addr, len);
 }
 
+/*
+ * Modify @flags to be correct for an anonymous host mapping that
+ * stands in for part of a guest file mapping when host and guest
+ * page sizes differ.
+ */
+static int file_anon_flags(int flags)
+{
+    /* Nothing to do for guest anonymous mappings */
+    if (flags & MAP_ANONYMOUS) {
+        return flags;
+    }
+
+    return (flags & ~MAP_TYPE) | MAP_PRIVATE | MAP_ANONYMOUS;
+}
+
 /*
  * Perform a pread on behalf of target_mmap.  We can reach EOF, we can be
  * interrupted by signals, and in general there's no good error return path.
@@ -377,7 +392,7 @@ static bool mmap_frag(abi_ulong real_start, abi_ulong start, abi_ulong last,
          */
         void *p = mmap(host_start, host_page_size,
                        target_to_host_prot(prot),
-                       flags | MAP_ANONYMOUS, -1, 0);
+                       file_anon_flags(flags), -1, 0);
         if (p != host_start) {
             if (p != MAP_FAILED) {
                 do_munmap(p, host_page_size);
@@ -680,7 +695,7 @@ static abi_long mmap_h_lt_g(abi_ulong start, abi_ulong len, int host_prot,
              * The entire map is beyond the end of the file.
              * Transform it to an anonymous mapping.
              */
-            flags |= MAP_ANONYMOUS;
+            flags = file_anon_flags(flags);
             fd = -1;
             offset = 0;
         } else if (offset + len > sb.st_size) {
@@ -694,7 +709,7 @@ static abi_long mmap_h_lt_g(abi_ulong start, abi_ulong len, int host_prot,
 
     if (flags & (MAP_FIXED | MAP_FIXED_NOREPLACE)) {
         if (fileend_adj) {
-            p = mmap(want_p, len, host_prot, flags | MAP_ANONYMOUS, -1, 0);
+            p = mmap(want_p, len, host_prot, file_anon_flags(flags), -1, 0);
         } else {
             p = mmap(want_p, len, host_prot, flags, fd, offset);
         }
@@ -743,7 +758,7 @@ static abi_long mmap_h_lt_g(abi_ulong start, abi_ulong len, int host_prot,
          * top of that.
          */
         host_len = len + TARGET_PAGE_SIZE - host_page_size;
-        p = mmap(want_p, host_len, host_prot, flags | MAP_ANONYMOUS, -1, 0);
+        p = mmap(want_p, host_len, host_prot, file_anon_flags(flags), -1, 0);
         if (p == MAP_FAILED) {
             return -1;
         }
-- 
2.54.0


