Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0F2606A333
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 16:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FEJDOkyP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfK1C-00035m-PV; Sun, 20 Dec 2026 11:44:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xfK1A-000359-Un
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:44:16 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xfK19-0006au-FV
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:44:16 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38aad6102a7so582092eec.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 08:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797785054; x=1798389854; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TxiuZKP853m56F0sOUUsPGCaW230DVYwNxKZWex9iko=;
 b=FEJDOkyP2N6JL/mTlzG9o92i7NrCoRthGuXrmmHYLVF7ORrZHFoRd2ppVknsz8af/j
 fCaJs/JXiUd63AW6O/iDcyZYqQN9buv0mVJG3hz2bQ820SQ0HPDMnP6fsKgqk05Ps9bS
 BnK/ogtUTzG4YdKLlbBTOgFNJqgL/+zkIwaJRp+Mk7/AX3jBVtNgK8M0pKFyYGLGcnnW
 SkiUwKnwgc8J5/HfvsrEAJMzJxcWqjJLJfIul1LvMCyas8/UdxTbdvG+6mppZS9IQWJs
 DCkYFgydmkx7OqXVwaGzrxHUmoheaO4a2S5CmQaxKlMYQmi5XgW26/UGx+LSDX5IOIvX
 qiiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797785054; x=1798389854;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TxiuZKP853m56F0sOUUsPGCaW230DVYwNxKZWex9iko=;
 b=fsTRJg428tkdH5dokWPrlgoIY5A5yav7bveRrfyINXbHNE23Q1L9QCc0sZlHajaqXa
 zvSTtyDxgMji3w4fBQtK4Z5mznnW68STpdMwNoDcYui8iAh3x0/YrUdgS2Y+kiNyuVW7
 l+4NCIFvAeBCAOKNO2FMF7mYpwm87l2CbXRF7sKlmHRQjPQrSL0+UYhjgE72jbC2iCNS
 0GkfHletzNq/nn9DjlU+1xPX58/hsjeQ9G54fgTeVKyfSZpXpQq1WWqr43PpKlzSJ6XK
 q4hgCUWKFuz1Du2H9O3uJVCLELHa52vqW+IQ0jHy3UXyT7ml0KgVRPKDDU8OZ9KC3isq
 BCHw==
X-Gm-Message-State: AB4q+uF2TG1sl99VjN14sJEiRz7HKYqllA3/FQbZMGyX2045WNnWhOm6
 Bj8GXWZFR0yNkQPA4rENPGR79P7uCqWDapxFpfMbSu/e8ZuRAXxVSywAOKFKWxs7wUA=
X-Gm-Gg: AZFdTZdgF7W8qGLwHO0CjXKtLONMPo8Cfi6q6gnpdkTuSXVf17lOaH61A6hLfGLfLI1
 q6XtYlfXiYhIFDt3rfIH1NMzMWXVO6+FkK1HBCJjGxktR1YTD7s2O4sDwMN7mdlPrdYU+PXOAnV
 eEdOwXj5J4efy5vADPXaj/1RBoP62xToAIaAFyQKjmX3EMGnA9ad+LMeKiwIEIbGbSR0svVlqNQ
 9fUHAuyjtTz0aIpGNK9F10sf0N68Rav8DGPXBeEtwDPAK3Vvm7PKaL3lqmfl5ZMgdXIrO6soTvJ
 bbKCoRMfYmVrAajSDhNYgbF+za3fQybU64bwqr2wCH7QjSzs8Z7AXQo9/umsA3mFg2+45sUfGkU
 bqpp+UEdXxNvyB2iILxXc0vgSKupFBWLJ/HlekCUI2YDK8H4UYHpgPeIn9/o+LQqZr36oeDtDFh
 02VNr0pptqnzswaFNosMdCaf/A3UP301RHHT06vljx+ZkiOcYxOIF0lgNYd9yQK/rP4pV15AKaQ
 kp4oZocMiq0HD2+7oANUvFx07cD7SWFE1QnGGxbsoiNJYLvhSAI1bs1dbDtQbvOeqqPsD9GgHw4
 U8Ey9FmUSIDuwK4GcsPehwsyBWb4DRNr8xR+yk7nqg==
X-Received: by 2002:a05:7301:6191:20b0:386:6685:1492 with SMTP id
 5a478bee46e88-38a9225c612mr5793927eec.12.1797785053566; 
 Sun, 20 Dec 2026 08:44:13 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a366873sm16573400eec.18.2026.12.20.08.44.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 08:44:13 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH v2 3/4] linux-user: check mremap's new_size against the host
 page size too
Date: Mon, 21 Dec 2026 01:44:04 +0900
Message-ID: <20261220164405.472904-4-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220164405.472904-1-takano32@gmail.com>
References: <20261215145511.1169613-2-takano32@gmail.com>
 <20261220164405.472904-1-takano32@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=takano32@gmail.com; helo=mail-dy1-x1332.google.com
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

The new_size check rounds to the target page size.  On a host whose page
is larger than the guest's, a new_size below the host page size still
rounds to 0 there and the zero length reaches mmap_find_vma() again.

Round to the host page size in the same check.

AI-used-for: code
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v2: only the tests changed in this series (see the cover letter);
rebased onto master.

 linux-user/mmap.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/linux-user/mmap.c b/linux-user/mmap.c
index 6e4c54afe54..4ee966f5f20 100644
--- a/linux-user/mmap.c
+++ b/linux-user/mmap.c
@@ -1114,7 +1114,8 @@ abi_long target_mremap(abi_ulong old_addr, abi_ulong old_size,
     int prot;
     void *host_addr;
 
-    if (TARGET_PAGE_ALIGN(new_size) == 0) {
+    if (ROUND_UP(TARGET_PAGE_ALIGN(new_size),
+                 qemu_real_host_page_size()) == 0) {
         errno = EINVAL;
         return -1;
     }
-- 
2.53.0


