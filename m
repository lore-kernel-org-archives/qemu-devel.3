Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C29606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alexrp.com header.i=@alexrp.com header.a=rsa-sha256 header.s=fm1 header.b=Zzb2Iey1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=roT1HbMo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbuZV-0007YN-AA; Fri, 11 Dec 2026 01:57:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xbuZR-0007Y3-52
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:57:33 -0500
Received: from fhigh-b3-smtp.messagingengine.com ([202.12.124.154])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xbuZM-0003Iz-Ai
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:57:30 -0500
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 915347A0341
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 01:57:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-05.internal (MEProxy); Fri, 11 Dec 2026 01:57:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alexrp.com; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1796972247;
 x=1797058647; bh=9xa+zLIhyw3vDjEcZoP+mImePn0IJtFDIwKsHka0k9s=; b=
 Zzb2Iey1pHMMgIHJHdaoyDX/Hq4vRtFQLb8ypVIjNVEifP7Ty+2cax5ELyYVPNO5
 j0Lw3osVcsGa7BMOTe7HZ8+8TPfebj8xuUHiFeyGMPoZmBoQrPK8ak9d6OCTfU2v
 KDTgMMa1v/ZGmwDZXBcfoF63Z5OAThSkdbC798LuPsGYqneaKMXxqhI6xl6jNCR2
 MKA2LtJ1ivvbD7rl2Og9nKIYN7bQwb5xtczVBNjxiuXDpK813lDN81MS0c9v2Hew
 9o6xmaCNJXGap3O6zZ1qTZiKQNiXxxDAJ9Xeh/mRJ+z3AMj2JW5lPvYBKealwYEC
 Gf1M6qic6qssvzsfC/Fb1Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796972247; x=
 1797058647; bh=9xa+zLIhyw3vDjEcZoP+mImePn0IJtFDIwKsHka0k9s=; b=r
 oT1HbMoJU+t6H97GHzEAkVDmOq7jZE74RQ4TqmDV9ZLz7k+di0QS9Ljju2lVmiq+
 UjsGpw545L8iq02zsN3Y4fHDZVrWBtL5ClYuadu63l5hlLqvFS5zUXyECWKmYU1k
 AwNgjCJdb3imfveseoxVdanFEveVdyaZCZPaQ1I1Q80T0eGL8BATrkbEhVkVi3Ht
 QXaJOxz9xE0Mn3FT354lHMrIhN8+jGSpKioda7XiKNfovKVjQ6UH/1hC2dBdr9dg
 XJCX5GPRh+qnwdDi86GHpaM7VIeeYI7H0H9lGh7zREoPCfHiqhv/jPfGiEHez7pz
 Bhxl3cCNiMYIuq3ME4RMw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alexrp.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796972247; d=alexrp.com;
 mf=PGFsZXhAYWxleHJwLmNvbT4=;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:acFdOSl4Dwu9mKXOIoDfH/RS6c2hBHk43HrxdkQ3GgfDOZJ
 qlbW/rFDZz2LCobMUEuToIFhNMjrKJ20HNkSAnlosPlZRMM1GGomaAxJqeDvWo7r
 pJCVpb3FY6h6PYJSM7+yPRwch4+S938hJGMW8l2r9WYeFqYIAPGopuDfBsU13wKH
 396H80GcsC1eeiNVEixLzwMXFtjhYy1xQvY22aUgo4Gb17x5L6taPPRYL2ErIRgH
 88v3yGCHkDGzHE/1lFSZ8ZpBKODocFN3cH14lt+D1C5W93JQ4O8IZCdbMvAVLnAS
 EAbPEelBKtDgMZvVD2wIMB9DdTKUvdGHm/XOLAw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:MdpwI42Km3VnR+4Tn0Yh3IxSPcy5YwIoSYcyTNQGcB0=:+r5jshcZEmW7E69ki7fFJgdUlTOOwCRO8nGbRM9+drI=;
X-ME-Sender: <xms:154ba-1LBsrj3gdCzb6-XFK40ndd38K90hXEDI7TwrdZecWuZ5dcvw>
 <xme:154ba8nUc9Sepy3ZxZanzyWaEV2kPbw0PU90mBtHlJL6zTYm1KpP4z4f73wtG14TI
 TiEV9sUak-g13gs88rzZIOowwK2eDLKkWP89WX3-eXnIfWiJyXLrQoWew>
X-ME-Received: <xmr:154ba9VZa4OaujTPBMTEQ96KLjngSpgMMw_wQ77IvUr1Shd0TuPjucI5REBteYENTLY>
X-ME-Proxy-Cause: dmFkZTGTnNox4e+zfoaIIfoy5wXPTRAvfxG0U7SGmjxk8YSAz2sGgyKwSgDKtusPFs9wCL
 u+4cvF08qCGg640IRE3GTe7Cv9gQ7Ld8kzi5RgztY3bAN8osMzsIpfzsSYY91vBWtqtje3
 veEKKuKQFJpl93CxnAJyWNORpYoRlGLhxZf6HGv3xaxkpPr8ctwgu2++m+vMG0wcnSjCt0
 vr5c6XB3erzCUx87aGlyQBRmVgl+VnKZ7N3vplZt7LBMFl4K931Fi6n29y2csaK9oZH64H
 LA1NsZx2vEV1W5BxEbfOCokdxpdQvg8Tdh1k15JZYcgiQzYJ3sFRabH9d5tFUPWxWbUFVU
 afCCsdtGF9bVblk1EUUpFEE/YgomnjAFMGxjEUX0REGALDL778ie5t/EE3OhWb+xleTjoo
 +3qJwPZ6a017Yr6i9X3q4PyZH4FhnGmAQ5MNgqj51mHIwvaoPtAP3HYwJ5bB8i/nnk8cSL
 cmwVh+XDLy/Mw+AN7X9b1Qk9rbUNp4QfZkkdNovwtePu4YvIS7WG3/szRPiYdxG4V9QDp9
 nhPKjuMNrnxmzEbuEdF7wmALluQ63rwKkvtjZJEk92Yh+5W0Myn8NtZkchQuNJg+uJ0RKW
 9eI0N0WPzs9Z7whhONVnH8aIc99N3AAsqCxR+gJ9o7dqm2wtvG9Stz8q4bcA
X-ME-Proxy: <xmx:154ba6ta3CJWVCOpW4MTQ7aYMhxexMT-b4pkPbZNVS8xjRkat9dWmQ>
 <xmx:154ba4aW6LRHg6ZFwue0NEkD5n5VKRwz57iE_2rOGbrqmwOgmxIL9g>
 <xmx:154baxXDBUymsbeo8F-E4U9HtaMOjvYvubtypCk88Agmh0_I2qk8Kg>
 <xmx:154ba1QvhpDBXVqJM2UHkzpd2mlgmH9DFs8Ku58_r1GrOcjK1un4Vw>
 <xmx:154ba2hkreC8n6ofhE-Vau2uS5uVliiQg5d7Tko3jpdlRkrzDkkGdf7C>
Feedback-ID: i799648cc:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 01:57:26 -0500 (EST)
From: =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH v2 2/2] linux-user/mmap: fix MAP_SHARED_VALIDATE for guest
 page size != host page size
Date: Fri, 11 Dec 2026 07:57:07 +0100
Message-ID: <20261211065707.472451-3-alex@alexrp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211065707.472451-1-alex@alexrp.com>
References: <20261211065707.472451-1-alex@alexrp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=202.12.124.154; envelope-from=alex@alexrp.com;
 helo=fhigh-b3-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

MAP_SHARED_VALIDATE | MAP_ANONYMOUS is a nonsensical combination and would
result in the guest seeing EINVAL for a valid MAP_SHARED_VALIDATE mapping
when the guest page size differs from the host page size.

Signed-off-by: Alex Rønne Petersen <alex@alexrp.com>
---
 linux-user/mmap.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index 4e3e360ede..f57192d75a 100644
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
2.53.0


