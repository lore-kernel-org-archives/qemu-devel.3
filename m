Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E955606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alexrp.com header.i=@alexrp.com header.a=rsa-sha256 header.s=fm1 header.b=hZZtUUnt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TYn6JX8m
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxya-00010Q-GL; Tue, 08 Dec 2026 11:23:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xaxyY-0000zw-4o
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:23:34 -0500
Received: from fout-b6-smtp.messagingengine.com ([202.12.124.149])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@alexrp.com>) id 1xaxyW-0008Ee-B4
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 11:23:33 -0500
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfout.stl.internal (Postfix) with ESMTP id 96F441D00232
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 11:23:31 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-03.internal (MEProxy); Tue, 08 Dec 2026 11:23:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alexrp.com; h=cc
 :cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1796747011;
 x=1796833411; bh=Wg801N7z8l4mT4Um++GQ1AkWdjiXcZ6AFiZUwzSm8rA=; b=
 hZZtUUntVGbeUOV73GwJssT02hCQ/HoLCJ/Hgkjqcx4lsjb6el1YnBgup+No8a4X
 9GeEd3bnNVO3YyIIONMKWGsOVOtK80lRTOcYfRozH7vcgcu0hOKJmK9MHOsOTZyG
 kCqqrkX45lsMYNOHXYFFlzwR48zvFLvlWnmFjQjCHivByAGw0cNl2uP36ysF1BzC
 vLqv9+f4aFF+kNNmJ3nuJW9gDY9kA2d6H7weLUWuoLurubVgaaB3/R9Sv5WO639c
 evWn4rao2NvrDB1HOvSW0ZGgdHHuzA6PnPZpXWQfLKsgEy3CGphIEgNke11HRh3/
 MC316rt7HeJODwU6y1PQ8A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796747011; x=
 1796833411; bh=Wg801N7z8l4mT4Um++GQ1AkWdjiXcZ6AFiZUwzSm8rA=; b=T
 Yn6JX8mcjunCqTvwzyxD2S0xrSipjXgiz6+YfD0dExUEHCh0l1wcqFx5x5hjrlGt
 Po30nA67eX5CmI23QYiHrnpGkCSKtBCtp69VJIzPQWi1XNRyY3GlycIs+4k/EiKM
 38yhYr3RdDJxGSQE2tBVPIjN4Mbaf+9ItjzfNm8CNmyppKsHSs7StBmPghpq4mgC
 yceOhQRG43ADNkxgYm6KP/VMfuQIxDeHtWV6Vm/GkZ+P8+4HwrUcJ6yP3G67HZ8Q
 ry7znpbkOBF0XfkHH1G4Pn6G2QQKvNM2Z1IBHHUba+V4p3WEsjus9bNDobRMxVEg
 Un6yOqQKCbNci26tXInfQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alexrp.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796747011; d=alexrp.com;
 mf=PGFsZXhAYWxleHJwLmNvbT4=;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:oCMVEwg4pLHvdn6XInIgIf45yWETYAQolP6NGIuPW7oY5KZ
 sEQaLQvAZ+Lg3xxS4l9kcKxO4dbPZZ8FLjVayWjWYefoRPaAlmYT0+wgzmSvsaUt
 ek7JXiMK/MSnRXO4DSaN+oOFbs3Iz06tQFyfIT/EiEjmLCie7RFI3PfZ0/BuHtTL
 cW3BiglX0mULnbtQDLR2olG63mQ3kS7I76u+4ACknOkuOqCAGkw9bWcges/P8BC7
 L160BwR8U+a0Y6poCGTvGOcIEZu/mmOl2HYPCK8rJN+Nabfqz2vl/vmhdeppNZTb
 OvvD2AvelwsSXxheFsPnklXGydHax5zVhB/TYKg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:4auiuDTR8ebhisLlCZbhJxU9t8k9MX1jLOiLe885c40=:EoHtqwjLBG8+oE5Qa1CTPr+dmxoqk/J3Ju4PHFQKDdE=;
X-ME-Sender: <xms:Ay8Ya_rvzqYwlNiCsDwV7T6kt4quBjD8qwfBkXNeJ9iPYhnFVSCyhw>
 <xme:Ay8YawiwWxPPGDCfJQIFNEFxd7K4UHZAIPB79agPa7HfCXXVib1GGjwMgCgYeysqR
 FmOsTvc6capRittcytWswHhdZJEXD4VBiuqqvziVn3za5jcirVqEda4>
X-ME-Received: <xmr:Ay8Ya0i2o3jncRstVQBNoRCmZPIePnjTpHL-7IUG2jzi-ThtOz8dlyxmM-ANMrbtrv0>
X-ME-Proxy-Cause: dmFkZTESFhUYgJ9J0D4qtoiSSFG7NFs1hIOlNqSAIMphiITnVqHlIhCVGV4y2IbIHt+Scn
 voKQmbo2Z+JOhvprkgIfV0mSasJB1M+0KjQF0WM5GA0uGvF0X20Hm/gxm/yyusVv1rnffG
 4sPG0IYC5I8U+R9zGN39WqJIPr0oB3+fO3XHwdFfizF3ZWtMeF4XqmPK1s9aKF1on9Plmy
 FKtvWAi7M+UY+dGH9JMv8kcTlyWN5OOolbmGiBfg8g4pOG0kQ1zDEJcpZGYpRaIb1L3mXX
 ndrkdc3i3vghC28zPwXDCVh9q+4aUHYi35RlcWk0nzk4U/oQnjJhxd58fU8S7tblbOHRre
 crEJh78igGxzd0Kk4rZy0os97vlCHhItb3ydh2asL5gwHvMzFnIlzvmGl9U2/0HRxYOyIG
 DPayAAZqFMTO4dSl8HfAKhjzxU0DSg12ekWeVYueEXhlLtwJ2FlEHasoWDAQI6CCij1UTb
 5I3b+DVRBoB2g3uk6H11EFeg2+CeoSBn0J6crRk2cCugnuAQzcFLxdwOJwIelrGYv0Jzu4
 Na0mrrPNs64gLhzDkF4FhUNMUndUV76Drzsl5tqIPYCkpQs+G0sukJ5QxYBbLrjAOrJN9p
 SulONhVWy8eG7ezdggICVuUFLUBB60KqYucZhnQTM1hB+8lwtUWK7ZiJvAmA
X-ME-Proxy: <xmx:Ay8Ya-h2enNdFrA8y3FozPdC5-6884_zY8TZ8WpXc4PLj0vezxjuoA>
 <xmx:Ay8Ya8LN7jTGSwdIj2VS1frmKwzchq1W7KrL19k1VnaovdyeUH4kSw>
 <xmx:Ay8Ya1FBXgUCKyChRrRLuwNztzbuFW3QKOt9K-y_K5Uvipm8U2LkZw>
 <xmx:Ay8Ya4TdtcIG61_ea8uKGGqpT6an5cFMJ3-2MaJDjJMzuT36Hj7eAA>
 <xmx:Ay8Ya_QbZHjtDRSw4F4zEApfpMQd9ow0-CKNd6Qxn1ScD48oVX049HxO>
Feedback-ID: i799648cc:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 11:23:30 -0500 (EST)
From: =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20R=C3=B8nne=20Petersen?= <alex@alexrp.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH v1 2/2] linux-user/mmap: fix MAP_SHARED_VALIDATE for guest
 page size != host page size
Date: Tue,  8 Dec 2026 17:22:37 +0100
Message-ID: <20261208162237.307061-3-alex@alexrp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208162237.307061-1-alex@alexrp.com>
References: <20261208162237.307061-1-alex@alexrp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=202.12.124.149; envelope-from=alex@alexrp.com;
 helo=fout-b6-smtp.messagingengine.com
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
 linux-user/mmap.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index 4e3e360ede..a8b5d420e2 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -293,6 +293,32 @@ static int do_munmap(void *addr, size_t len)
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
+    /*
+     * For a file mapping with MAP_SHARED_VALIDATE, we need to
+     * change the type to MAP_SHARED; otherwise, the guest will
+     * get an unexpected EINVAL for a valid mapping because the
+     * kernel (quite sensibly) rejects MAP_SHARED_VALIDATE
+     * combined with MAP_ANONYMOUS.
+     */
+    if ((flags & MAP_TYPE) == MAP_SHARED_VALIDATE) {
+        flags = (flags & ~MAP_TYPE) | MAP_SHARED;
+    }
+
+    return flags | MAP_ANONYMOUS;
+}
+
 /*
  * Perform a pread on behalf of target_mmap.  We can reach EOF, we can be
  * interrupted by signals, and in general there's no good error return path.
@@ -377,7 +403,7 @@ static bool mmap_frag(abi_ulong real_start, abi_ulong start, abi_ulong last,
          */
         void *p = mmap(host_start, host_page_size,
                        target_to_host_prot(prot),
-                       flags | MAP_ANONYMOUS, -1, 0);
+                       file_anon_flags(flags), -1, 0);
         if (p != host_start) {
             if (p != MAP_FAILED) {
                 do_munmap(p, host_page_size);
@@ -680,7 +706,7 @@ static abi_long mmap_h_lt_g(abi_ulong start, abi_ulong len, int host_prot,
              * The entire map is beyond the end of the file.
              * Transform it to an anonymous mapping.
              */
-            flags |= MAP_ANONYMOUS;
+            flags = file_anon_flags(flags);
             fd = -1;
             offset = 0;
         } else if (offset + len > sb.st_size) {
@@ -694,7 +720,7 @@ static abi_long mmap_h_lt_g(abi_ulong start, abi_ulong len, int host_prot,
 
     if (flags & (MAP_FIXED | MAP_FIXED_NOREPLACE)) {
         if (fileend_adj) {
-            p = mmap(want_p, len, host_prot, flags | MAP_ANONYMOUS, -1, 0);
+            p = mmap(want_p, len, host_prot, file_anon_flags(flags), -1, 0);
         } else {
             p = mmap(want_p, len, host_prot, flags, fd, offset);
         }
@@ -743,7 +769,7 @@ static abi_long mmap_h_lt_g(abi_ulong start, abi_ulong len, int host_prot,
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


