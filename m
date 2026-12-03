Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3731606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 06:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfsif0X2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzrI-0002xd-06; Thu, 03 Dec 2026 00:59:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xYzrG-0002xG-Do
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:59:54 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xYzrD-0008Bc-3n
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:59:52 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso69435645ad.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796277590; x=1796882390; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8OUSLGw4P84Dsga3gVLrpiXzZtRkgcIVWDki3wL7OMQ=;
 b=lfsif0X2xwjYrOY5ksoqMuTm8hIIP/Ll3Z0BFJdutF+ZKaeDTPaAXOUgDxsGI7td0w
 Jwt3kZPNAGnMDEE0MhemY+1VQtBIxM1zEtdRV2KpQwj0z0T/BMqKGgXcXPSggTSs1Bvo
 cD9Sm1xHCCQOV2wtdR4ReIzrt76mGJNkN/s4QYY2CEVDyZ+0NUSqguBBavtaAgPn2d6l
 U1cvfcyht8UEwgJReJXFRhbDTh+/2px+JUBZszPOYNmsF3IQBYuF505VIayMFbecoxnk
 nJX2zsVHKr44pfUa9f+QPQjWPT4a5x/B9aPRO4nx86/cznHNg/nEUwW7Dt7K10t0l4DG
 IZTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796277590; x=1796882390;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8OUSLGw4P84Dsga3gVLrpiXzZtRkgcIVWDki3wL7OMQ=;
 b=olqTX6qdIN4UciAy0FZ9Bg0Guwh08AOFBv1KgXtWNHRdDhGSeNbFEDq8vU9XrY0D8F
 KW9GUqzztPFbb1FBr/lWBaD/1xF8C/w4yqGaqd1P46G/wrEPSge4OUR9C7exyCwLi/FA
 tlgTUALzDwKUvJjEn8uqI5399tv7XiBpzgwffyJyJ+fluEqTX3hEvsYuKJBdT49auWRA
 ES+CIvhw8kD7B6H6YVCXAcqd4TElvdDZtiIPtku49DrlQFe77FB3/jduA99b/NJlCpFq
 nMseFxcM7rrcjg9p36w3DEBvrlbDDTOfzeEWOpI7aJz6nUpGNZLx+MO/mKESN+sEjb4N
 EkaA==
X-Gm-Message-State: APuU4Z88ICasKYTcRaJQ6R5hUS8xJv8F8UOX/gA2he+8ayUw2QvYYMN2
 rUbslyNAi9pee4tOlP1qoSgQ6qDOWhNCauWQ60+t7g+bvBWmQhLcteyJ
X-Gm-Gg: AZFdTZdIG4GRPVdwGlkr7UasFQtkISrhXbnwzptjXy9rwUt6RQMverjzbx/r2b430nF
 FgE6P8tVhwWQgmgty24gZvLdlip7qSb+FwlskrFrVxkQygBSoRxeXxCe6E6lzaSUNN6Xg9uifEc
 SzcArwDsBX4aAHuKi38p2N0rSkDAbXqn5Cu0bc5i5elhUsq/6F0Rw9uiFrakE2v/40+RDsWT0UA
 LcAG8/vtd9u0daMmXfLNBaQLppRTPGqhh/nmGIGKcIYRQqnkiDIO2uSR7r5KrvVSeWP5eETZBoh
 UZVAtvqXhEM6FKlDGcGn3omVtbU1NH1wu8S7gKWqoR2il/Mx/j5wMzvCajbzvGC3OhhRUSSRAGt
 Fy+sRi2cGebg03jKuI0eQHry02B48qhc2dFDJUgiAiSnDoAqN/IufnZObwkACh41paYAImvyV6B
 TsS/xwke08YGs6FcLKJ6OJQCEH6tGGdjVeosQZAchN3AAfQVbl9qAv0A49BRz8gxwQiZf/NF3q/
 hXLD8qOyTj5i8TrXFD2prxB0ImOmexRgfj2nTIAVviY5A/N+guWAsTDvzqyjOoFodZ/ItqnxQgT
 svtcJXFqdGeyKsB3u6gsjrdaNgia
X-Received: by 2002:a17:903:2410:b0:2ef:cf88:25e1 with SMTP id
 d9443c01a7336-2f03ef59bd9mr440868795ad.5.1796277589704; 
 Wed, 02 Dec 2026 21:59:49 -0800 (PST)
Received: from [127.0.1.1] ([183.6.125.102]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f0d537a522sm142086775ad.47.2026.12.02.21.59.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:59:49 -0800 (PST)
From: WX Chen <wxchen0913@gmail.com>
Date: Thu, 03 Dec 2026 13:59:17 +0800
Subject: [PATCH 1/3] target/riscv: Add a macro for three-operand integer
 vector helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-optim-rvv_gvec-v1-1-062bda6c3495@gmail.com>
References: <20261203-optim-rvv_gvec-v1-0-062bda6c3495@gmail.com>
In-Reply-To: <20261203-optim-rvv_gvec-v1-0-062bda6c3495@gmail.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 WX Chen <wxchen0913@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796277580; l=2068;
 i=wxchen0913@gmail.com; s=20260725; h=from:subject:message-id;
 bh=VSH0e3i5R6Vy5jcwVxspdt4oAf9sQhiEQIhsV+yjjgg=;
 b=5AYM/dEDzuwSVoHcZGZg1H0NmByqSK4FZcqOGHQFHQLmTI39Z4zddQ1k80jbkN5NzYATURvgs
 x7FseUfd+CHCtafTEgrpuwZrylHXE50WJNM2OOI7mnhifCSPYVm+w75
X-Developer-Key: i=wxchen0913@gmail.com; a=ed25519;
 pk=FX63IRxmtz1BCNzHxOOWDPTo8L/D0YUxlIKc1WKi7wo=
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=wxchen0913@gmail.com; helo=mail-pl1-x630.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add GEN_VEC_OPIVV3 to generate GVEC helpers that read two source
elements and the old destination element.

Here I separate the arithmetic and storage type considering that the
type narrower than int will be promoted to signed int in C, which
may cause undefined signed integer overflow.

The following patches use this macro for single-width integer
multiply-add and multiply-subtract instructions:
- vmadd.vv
- vnmsub.vv
- vmacc.vv
- vnmsac.vv

Signed-off-by: WX Chen <wxchen0913@gmail.com>
---
 target/riscv/tcg/vector_helper.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/target/riscv/tcg/vector_helper.c b/target/riscv/tcg/vector_helper.c
index 917a48b5106fbbafe46b7a10a5febcd4d003eb69..79908fae0b42e6e47578f98214b860bffd80d6a7 100644
--- a/target/riscv/tcg/vector_helper.c
+++ b/target/riscv/tcg/vector_helper.c
@@ -2012,6 +2012,19 @@ static void do_##NAME(void *vd, void *vs1, void *vs2, int i)       \
     *((TD *)vd + HD(i)) = OP(s2, s1, d);                           \
 }
 
+#define GEN_VEC_OPIVV3(NAME, ETYPE, ATYPE, OP)                               \
+void HELPER(NAME)(void *d, void *a, void *b, uint32_t desc)                  \
+{                                                                            \
+    intptr_t oprsz = simd_oprsz(desc);                                       \
+    intptr_t i;                                                              \
+                                                                             \
+    for (i = 0; i < oprsz; i += sizeof(ETYPE)) {                             \
+        *(ETYPE *)(d + i) = OP((ATYPE)(*(ETYPE *)(a + i)),                   \
+                               (ATYPE)(*(ETYPE *)(b + i)),                   \
+                               (ATYPE)(*(ETYPE *)(d + i)));                  \
+    }                                                                        \
+}
+
 #define DO_MACC(N, M, D) (M * N + D)
 #define DO_NMSAC(N, M, D) (-(M * N) + D)
 #define DO_MADD(N, M, D) (M * D + N)

-- 
2.48.1


