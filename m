Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F2A606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 16:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkuX41l6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfK1A-00034x-Bb; Sun, 20 Dec 2026 11:44:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xfK19-000342-AS
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:44:15 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xfK17-0006S1-MM
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:44:15 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so930294eec.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 08:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797785052; x=1798389852; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y+aIa8CkjoUsiaRez3ecRE5nN5CM7sqler9JZO9pgRE=;
 b=TkuX41l6q2MjjR8Lv1ryFdieGaz9zEq/wO9n+uKgtLkaruOVC6jTRdE0/jXa6QWsgX
 mtaVnsrM8b1SW1JpVK4WGFC7xObQuch0y2SA7TXlF4YGSvSBFiawfIXLkoH2FLkPkNg1
 IQyabEK4qQHrmHjwLG4JFt20W4KfG2xdBtvWfdLlcgTcgWs2rxOM1Wbyja8plNbzb6Yt
 R4fyRyUSgiERfLdfJ1v1GiVWlZeJtsNRwprRozJukA0kM/+1ibpWoEgBbh2mucm5Da1W
 BjpQ626CvUAQzkbQ/4B4J841ybDecijpA+RfsrrQiW0TQ7C/KpGA33vkbJw9fzdoH2vR
 dQhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797785052; x=1798389852;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=y+aIa8CkjoUsiaRez3ecRE5nN5CM7sqler9JZO9pgRE=;
 b=dIrevZlm+S95fmX+d2Zs9SgPL6STYP7HRcFLAVuh+bEzx7oMY8/QIJg3kiT64PQclt
 1FcuTjhTwJdcWfANR9FeGX5+l1chc04lgHGRWRxO/fTYN/b7OHAYMNy0VUCmY5SSfr3T
 yrIrHR/RVvIEEc6fda7o5l6QCLluG+JCe1ZAVpnqNTbVMaWSxwFTrX0KX0siT0KoLlth
 0wFEAezsYmL3UnqydNwjGkpUeno3cNVpI1h8Tcqbd2WGc52/Wam7PvbybxTZ+Mm6z3QA
 XGR6N3ZewnVNltkdrvbNixe7DFO5GQMWKROhlVVKjxkrfVqfRvqnETn6/ECArXPFOQ0A
 87KA==
X-Gm-Message-State: AB4q+uFiOJyo9tk1FFKMcaSgWexswOgraiF7/qIaxE3xcYUokLcsAeWH
 GTrYw1v6Ks6hW4CwtfqD0BncK1ttYAnrAuwWjtJIy6BYpbyvXsNCHoeXqmcNhrH4dvo=
X-Gm-Gg: AZFdTZcpw36wkzMtBORPjKEFEIgeq96kac10/cNIh+GHVsd5KFMPeT05nYoxkJ06kzg
 4N3gG7dHXhbTc0QHEEw8mO+y9pT0R9l5EjozcyGJvYIsKIDdTfsf4uxlrMZQoAnOv/pJl96jQGw
 dmJ87S6K80E0lkVSNoysnK3os9hygZ9IoV2RiV0LFDo5RyXwm8tUKNteShw0wrVtGySqc9LFE+7
 IJ5fqcvOpbxCNlbBHz9T54DNu33T5Ap9aKZ3Hrpsfp9+OLeaF0FWACpVnFAFJHEHrYxZjys93bF
 U+MLYhrCKPEznQwNo9gXk9RW8iSkb64eTI8D0x+55LikGrvMLMh08ndULYaP58nAbD+4J9takyE
 BvWbbiezYrkfHT7N5pMG4GcaYzCNax8i5DMkcEgk4Qz/jUdcz1jJq95Nte23S+iTvdTRMkn9acN
 t+BOGhl9WTsfd6YMhxwl5pYUnOBzdYdpvM0qnR+k7BPgNl+gyltRQJzSPYgBVrpY5VDdUu1DcC8
 Y7n90vHXs3uH/d1pobm46gvQK+ZH3LsNK1bIoeDVpQi+ZOoW23lW0RnI/Dmb1LP/SNlOxuly5tu
 zWmri1QvfBnVsDKH4kIbPMPy9tYk01DPLMYBDVefHg==
X-Received: by 2002:a05:7300:6145:b0:387:2e08:8085 with SMTP id
 5a478bee46e88-38a9a4d9148mr7450985eec.31.1797785051896; 
 Sun, 20 Dec 2026 08:44:11 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a366873sm16573400eec.18.2026.12.20.08.44.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 08:44:11 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v2 2/4] linux-user: return EINVAL when mremap's new_size
 rounds to zero
Date: Mon, 21 Dec 2026 01:44:03 +0900
Message-ID: <20261220164405.472904-3-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220164405.472904-1-takano32@gmail.com>
References: <20261215145511.1169613-2-takano32@gmail.com>
 <20261220164405.472904-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=takano32@gmail.com; helo=mail-dy1-x1335.google.com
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

target_mremap() does not check that new_size survives page alignment.  A
new_size that rounds to 0 reaches mmap_find_vma() as a length of zero: a
32-bit guest hits the assert in page_find_range_empty(), and a 64-bit
guest gets ENOMEM where the kernel reports EINVAL.

Return EINVAL when the aligned new_size is 0, before any mapping is
touched.

Fixes: 4c13048e02d9 ("linux-user: Use page_find_range_empty for mmap_find_vma_reserved")
AI-used-for: code, tests
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v2: only the tests changed in this series (see the cover letter);
rebased onto master.

 linux-user/mmap.c               |  5 +++++
 tests/tcg/multiarch/test-mmap.c | 21 +++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index 4969a479f9c..6e4c54afe54 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -1114,6 +1114,11 @@ abi_long target_mremap(abi_ulong old_addr, abi_ulong old_size,
     int prot;
     void *host_addr;
 
+    if (TARGET_PAGE_ALIGN(new_size) == 0) {
+        errno = EINVAL;
+        return -1;
+    }
+
     if (((flags & MREMAP_FIXED) &&
          !guest_range_valid_untagged(new_addr, new_size)) ||
         ((flags & MREMAP_MAYMOVE) == 0 &&
diff --git a/tests/tcg/multiarch/test-mmap.c b/tests/tcg/multiarch/test-mmap.c
index 848c1970294..6e719dc2769 100644
--- a/tests/tcg/multiarch/test-mmap.c
+++ b/tests/tcg/multiarch/test-mmap.c
@@ -467,6 +467,27 @@ void check_invalid_mmaps(void)
     fail_unless(addr == MAP_FAILED);
     fail_unless(errno == EFAULT);
 
+    /*
+     * A new size which is, or rounds up to, zero is invalid.  Use the raw
+     * syscall: musl's mremap() fails a new size of SIZE_MAX with ENOMEM
+     * before entering the kernel.
+     */
+    addr = mmap(NULL, pagesize, PROT_READ, MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+    fail_unless(addr != MAP_FAILED);
+    errno = 0;
+    fail_unless(syscall(SYS_mremap, addr, (size_t)pagesize, (size_t)0,
+                        MREMAP_MAYMOVE) == -1);
+    fail_unless(errno == EINVAL);
+    errno = 0;
+    fail_unless(syscall(SYS_mremap, addr, (size_t)0, (size_t)0,
+                        MREMAP_MAYMOVE) == -1);
+    fail_unless(errno == EINVAL);
+    errno = 0;
+    fail_unless(syscall(SYS_mremap, addr, (size_t)pagesize, SIZE_MAX,
+                        MREMAP_MAYMOVE) == -1);
+    fail_unless(errno == EINVAL);
+    munmap(addr, pagesize);
+
     fprintf(stdout, " passed\n");
 }
 
-- 
2.53.0


