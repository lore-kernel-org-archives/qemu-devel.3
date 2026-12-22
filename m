Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B818B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vf3eO9tL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfo9X-0004nf-9r; Mon, 21 Dec 2026 19:54:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9G-0004iT-C2
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:39 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9E-0000xW-7h
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:37 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-ce1d97764b4so166175a12.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900874; x=1798505674; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GZ3l6OOZk+wA/8Cz/1Ja4nOo0o3QqmQ/VDifTg+2kLc=;
 b=vf3eO9tL2EeuwRcPIX5WyLJ/wW2A434pO3ILXZKa66h4+ktv/+xite9KQvOcVeHXmm
 UYV3m5nxnd/z/iPSAdUS0PKazIste6676QiJCHzrr2sE7Ak1L9f3XxKQAZM63izd98By
 vZSfdr2SDT/nbaLd0y/K0QzPhLiSbRHKwTor8gPBAuJ0ReFDvNP20tI0uQxBtD3vW3n+
 S89kO0IjKV+R8ZL6YgM0BioT+ilU1sSkWe7AS1qepMLKDII2IDaS2GvJbQFLkFFnxR7x
 eXSzgMicJGZGGYhiIoiymI6I9J4zzwvhvnS4wTC5kPIJ+otrEhethnLA8NCyeUxmuMau
 y2IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900874; x=1798505674;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GZ3l6OOZk+wA/8Cz/1Ja4nOo0o3QqmQ/VDifTg+2kLc=;
 b=BKp7fi+jmAD3RgbBkQuf/k60CtaH3NMa92zhhC0+6zMsbZLlCL4FRhl4QBYAcCvKQ0
 bORiEppgeBnrvxH914eFAum++XcOU+CB7ID+cF1SIFlAI12O0vRp4Ay7JbqjkB3VgVTG
 Tgqj4RBtmTYkSJc0Mvjw0OCIFRgxie40DcRXiOHWzAYFndjd7l9Z1C9YlSUzgBUuhIsu
 h4K022+nSlPsm0tgJYfexpUVAh5rnoiIvRxyFC5UKZ7X+HykkKerMTykhzLMDeEvZHuo
 d87QMY8vs4D6p3znLsYiE3pJjV1VhlRh6R9SPTwLPyndWZqHy3ZLSuqGK3dWfwn/Devi
 RAsg==
X-Gm-Message-State: AB4q+uG3PdMaVpyNfKYGFGe/6fQ889AocWD84m8iC0uwyTYczKS6X8zB
 a7bjPZ3pCAemLC8OsAMWMsll8HzZ1TwTFu+C6DnCzokibQdWB/uaMacQlADr9+cD
X-Gm-Gg: AZFdTZcdDoXxbjSIcutAouSjGSom5hznZPsrAkGChxO4h8w1T8KNRGJxk5p5DM0Hvqp
 MdRNajOWhBl/UHyxJF1vfZIdvzMjDcRJrYxsd8mjy8UeDb4OTiA1XgFo77OUYuhJIV+mVNnKUYa
 RtNmSH6gZmJfUM+WtEiII4Oenoxle3svTExV+x88ToCauXwN6whDvk6scFfM6IuufOivEy3alVQ
 6qgzQ1NPM2yPUGICbTT0R1MyUaya2OyfYrb0cYCQxCxlkcevX5p3g6m5pqm/dD6kmDhvVce8dDl
 eSGYA1war3VC3ZvMtKZD52rGXD5wZmbusr4gv5f84CQS6+QwaG5oxHSn7AjpNobcUMvpzBsZTuN
 pJP5t89L4TVIqG5jFRPw4XZl0sNetJGoMbi41lMXq3A5nyerZdfRgYtVh9Aji13UA3nUcnEQMcZ
 iQRX2Wmo0XW5+8rWrz0lVjgYje7wYaGMJl7dzB52i3GiAB+Toe1oQ+eIiO7O3KbAQ9otigU6Bzt
 82DOrpH3o0qqcveKD4nc3O605jvnBnuSCkwsbDsy/TRCo9W86FXi9fGOUyFBDq0zOR2B2f07ywZ
 7sARV0RGaRgxiqNG7ZSIujSq1IwgYARRIee9RKXpOgm1JfG8/c5cY9rttplZlZW1gpzz
X-Received: by 2002:a17:90b:2f4b:b0:3b5:a3:4424 with SMTP id
 98e67ed59e1d1-3bbbb7c652fmr454416a91.38.1797900874453; 
 Mon, 21 Dec 2026 16:54:34 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:34 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Wang Yechao <wang.yechao255@zte.com.cn>,
 Xuemei Liu <liu.xuemei1@zte.com.cn>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Nutty Liu <nutty.liu@hotmail.com>
Subject: [PULL 20/91] include/qemu/bitops: Move BITS_TO_U64S to bitops.h
Date: Tue, 22 Dec 2026 10:50:11 +1000
Message-ID: <20261222005122.284896-21-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=alistair23@gmail.com; helo=mail-pg1-x52f.google.com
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

From: Wang Yechao <wang.yechao255@zte.com.cn>

BITS_TO_U64S was a private macro in migration/vmstate-types.c,
defining the number of 64-bit words used on the wire for bitmaps.
Move it to include/qemu/bitops.h alongside the existing
BITS_TO_U32S so it can be shared with other code.

While moving it, express the divisor with sizeof(uint64_t) instead
of the hardcoded 64, keeping it consistent with BITS_TO_U32S. This
is semantically equivalent.

Signed-off-by: Wang Yechao <wang.yechao255@zte.com.cn>
Signed-off-by: Xuemei Liu <liu.xuemei1@zte.com.cn>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Message-ID: <20261026024048.630015-4-wang.yechao255@zte.com.cn>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 include/qemu/bitops.h     | 1 +
 migration/vmstate-types.c | 3 +--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/qemu/bitops.h b/include/qemu/bitops.h
index f7363a5479ff..383648fe590e 100644
--- a/include/qemu/bitops.h
+++ b/include/qemu/bitops.h
@@ -20,6 +20,7 @@
 #define BITS_PER_LONG           (sizeof (unsigned long) * BITS_PER_BYTE)
 #define BITS_TO_LONGS(nr)       DIV_ROUND_UP(nr, BITS_PER_BYTE * sizeof(long))
 #define BITS_TO_U32S(nr)        DIV_ROUND_UP(nr, BITS_PER_BYTE * sizeof(uint32_t))
+#define BITS_TO_U64S(nr)        DIV_ROUND_UP(nr, BITS_PER_BYTE * sizeof(uint64_t))
 
 #define BIT(nr)                 (1UL << (nr))
 #define BIT_ULL(nr)             (1ULL << (nr))
diff --git a/migration/vmstate-types.c b/migration/vmstate-types.c
index c2d4645f3174..8094d76f1b6a 100644
--- a/migration/vmstate-types.c
+++ b/migration/vmstate-types.c
@@ -16,6 +16,7 @@
 #include "migration.h"
 #include "migration/vmstate.h"
 #include "migration/client-options.h"
+#include "qemu/bitops.h"
 #include "qemu/error-report.h"
 #include "qemu/queue.h"
 #include "trace.h"
@@ -596,8 +597,6 @@ const VMStateInfo vmstate_info_tmp = {
  * bit words with the bits in big endian order. The in-memory format
  * is an array of 'unsigned long', which may be either 32 or 64 bits.
  */
-/* This is the number of 64 bit words sent over the wire */
-#define BITS_TO_U64S(nr) DIV_ROUND_UP(nr, 64)
 static bool load_bitmap(QEMUFile *f, void *pv, size_t size,
                         const VMStateField *field, Error **errp)
 {
-- 
2.56.1


