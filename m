Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDB9606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s90zfEY7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfVTl-0001eC-0A; Sun, 20 Dec 2026 23:58:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVTi-0001dZ-8p
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:31 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfVTg-0007s3-Ea
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 23:58:30 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-387486ad5abso6853813eec.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 20:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797829107; x=1798433907; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GTMC0q+Gt22SBoyBaHEFEhuLUAaXLDtPiBrrHR8wB18=;
 b=s90zfEY7QUZeSJ2LWJMgJ8yGpBP/qmdSLl2SNGEopQoNyYzY9iYPeuNCaN3gy24Cc4
 I55akL9zU9MUlCquY5dKm5u6OCpeDE+VQowZbHuYm5l9a8nISuiKSgjnfK+eZhu2imuY
 eIgH4ZEODe748NUV3Ay6YU1JiPedwmin6hHka4I9yMGf4yQwz80u3/dFQF3VmM8fKOY0
 Pf3S/vuWZkW0Klep4n278n5eF7oWUsXoYm19G9P8AhaT3HaPz36wGh53X/8w3tyAmCdi
 f/hvzpRGAE5WKncR0jPvUL5tPtQ7yUKl785AallLawEKtfv3WAhVLqsWynCbKbrPBHVM
 xiRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797829107; x=1798433907;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GTMC0q+Gt22SBoyBaHEFEhuLUAaXLDtPiBrrHR8wB18=;
 b=HdMds0Vtpou/cI5t1jIQjNtEOuKvRKatPyJnkvlp8aKSPWo8cWfahK2WH3JyhwXw1d
 qvVrLxzFBn4FnqBLZjRPaiBGLLVwfTETcrVKdoLVAtWh/o1lwB/oPxsPbqhFLUtGxjXi
 gt5E/5DfA6lfgbkoSdx5RlzCDpeQUmealllZ23Ydah7JvuXpV18tIA+z2MDyIbQrRNTY
 cmaHdhVyhx69JyVhYW/w0SD4+L3rfGh3QzEJC9xkAwL9lSnCFBOpUsrLUKw9LuCZ7u/C
 qBhXmn/zOv+P4v/hwtp8VwildmOfwfkMA0n+cqWKq1PJGMIjEcIQvFmshURCNJ7TRLc0
 GA9w==
X-Gm-Message-State: AB4q+uFZj+kBhSqgFo00EO000EybZg6/Kz3YTUdpchFdlOy1YW6a1DFo
 pnzFut6wlZYms3VSPUJ0FtEZkRZ9BDQr6wZJAcZFUMlArTOGT5rQYgK5WOaIL/Dd6WllmgCzDHh
 ywGJZoQ4=
X-Gm-Gg: AZFdTZei900WDNAr+iKTqF6w86rfI3WtRlNO3LAPgOLV1UNNbZDIEP2ouoSeEk9Tagf
 EWabLI6WAYuHuxSflcI/mBOjrvenXN27OnACnVr7DyBVpnm2/Azwh8gYPEson4lEHrV+mXjgpbk
 qayJM+h+/XwPwfFL9oPS1Bz6F8MAMzCUCZwNcSiieKTzb3SJjVBYcD71WwrZAJMAYmMQKtwOayD
 3p3pp1R+1/NR48LivcZ3YxAr4OaVJU6/bnQQyQ4to1If5eDcn3TJ+JiUjWKgMZ9Fg4/vMDxNU6B
 +coG0FqesT6z3jnQ4Eef2CL87HpojeNzJxkCsb9x0e38msWMkWBA5sE4+C3KTkdSzsyHfS62W2l
 ZzPBVsOFAk8rI17dhFfYiidwPXCJdGqVMMKXTM/Hybbdhdw6AC2NNgL5d/c0IuQBmDGR+Qvv5/k
 9VyjAm7mX3hYWIwLPPn2sCgsBHbSotWEr0Crp78xF1p58wXm77RgjTJr+7F4HKI+lw1Wcb3utIh
 zYSrw8pfuB4JgJ1pjTPr8JJXdaG5eDzUWGx3V4peRFXoSKrFTZXgiLWowbVa3poQGFmOOxtrPND
 FhQeIoYPk52S4/YGMzK7K0lyGrMqZ1JCYQcepU+zxR58c5QFznFWQJRs32SK+X4f07Sp1Z+K
X-Received: by 2002:a05:693c:41d4:10b0:38a:ac63:84a with SMTP id
 5a478bee46e88-38aac630ac2mr3506089eec.30.1797829106797; 
 Sun, 20 Dec 2026 20:58:26 -0800 (PST)
Received: from stoup (61-68-80-90.tpgi.com.au. [61.68.80.90])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a30030bsm22248288eec.9.2026.12.20.20.58.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:58:26 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PULL 01/16] docs/devel/tcg-icount: Describe translator_io_start()
Date: Mon, 21 Dec 2026 15:58:02 +1100
Message-ID: <20261221045817.3069207-2-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221045817.3069207-1-richard.henderson@linaro.org>
References: <20261221045817.3069207-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

gen_io_start() no longer exists, and since commit 18a536f1f8d6
("accel/tcg: Always require can_do_io") I/O instructions end the
TB regardless of icount. Document translator_io_start() instead.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <20261126211851.49019-1-philmd@oss.qualcomm.com>
---
 docs/devel/tcg-icount.rst | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/docs/devel/tcg-icount.rst b/docs/devel/tcg-icount.rst
index a1dcd79e0f..6541d98e17 100644
--- a/docs/devel/tcg-icount.rst
+++ b/docs/devel/tcg-icount.rst
@@ -73,16 +73,14 @@ system registers are the common examples here. These instructions have
 to be handled by the individual translators which have the knowledge
 of which operations are I/O operations.
 
-When the translator is handling an instruction of this kind:
-
-* it must call gen_io_start() if icount is enabled, at some
-   point before the generation of the code which actually does
-   the I/O, using a code fragment similar to:
+When the translator is handling an instruction of this kind, it must
+call translator_io_start() before generating the code which actually
+does the I/O:
 
 .. code:: c
 
-    if (tb_cflags(s->base.tb) & CF_USE_ICOUNT) {
-        gen_io_start();
-    }
+    translator_io_start(&s->base);
 
-* it must end the TB immediately after this instruction
+This makes the instruction the last one of the TB, whether or not
+icount is enabled, so that it executes with ``can_do_io`` set and,
+with icount, reads an exact clock.
-- 
2.53.0


