Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60223606A32E
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5iFuSjt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbOYv-0004EU-4m; Wed, 09 Dec 2026 15:46:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOYk-0004Dc-9W
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:46:49 -0500
Received: from mail-yw1-x1133.google.com ([2607:f8b0:4864:20::1133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOYe-0006RG-Av
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:46:37 -0500
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b4c2da74c0so8763847b3.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796849192; x=1797453992; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cs3tXkEMKhVLInarcYYPb5Lhg+Y17Fb/nx4cQZzpIdc=;
 b=D5iFuSjtZYCdxakYzDcV3U4/r4A+5GIIApaG/97c/7HOAaGOUXpw4attYS/jB/Z+md
 rhZDng0gSPd6bavXxsM+6BaaVgSLeUmfDL5T8rZJw6YXqzISvEVdMk6pgxaB88ozxSiJ
 8q49agcOsLBfuZnCKsSnT+0LVA8suxCRLPQuFAvfF0g/Wa8YL6urai33CDcbLurB4Pkc
 bVZx426RFvXgW7iGr+7+gRZSYO7Mr7wGvPHbJv6CaA3bppRDuHl8LAQf5GajE9BpQT/R
 VGnem7Ua24Pmg2BZF0DUuiR02HOxGzpfNC5dlleQQihW8jLgJQKM71yd5gvC8ZepP47O
 w4fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849192; x=1797453992;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cs3tXkEMKhVLInarcYYPb5Lhg+Y17Fb/nx4cQZzpIdc=;
 b=rrW5xBcH8AhecM2ImiGCaQqDsRtb+VmonLWrmM21+4SLhx5+Y9LihSsGsGfHReYkHp
 BUso1uyJZyXPMrjlpd3FWe/ZrWxEPot1xLo8bLvfePbke9bgVUUVupDJNkibXIiyuZCD
 i7CGY0igCjZN0no02lL68GQcbmwhmbyODtw/Z3V8FJsPHHZtJlSL9dRJoyl3SD7bVNh3
 0KJpgxwi5J2S02UU4PNxsiR/FBc3GY6Zs2GCtQn+Qy34LdWWESVeT1AuP3xsqvToZKFZ
 PALazklCZdHtiWUNpJul3pojVeFMsqduzSMRTE3tWNcqQWfTWk5cBp6vzk4ppKKlg/tP
 q2Sw==
X-Gm-Message-State: APuU4Z9iSPhZGZkOvjMzSEMw5E2YaLhiU3DF9mOLj6gRMGtg2JRLvkY7
 bpS8lOK6/27g7xDnBbmP5oB4PK5myEVEkGvkgvJ2VFVxWLNPKQmKHFo8
X-Gm-Gg: AZFdTZeHDhB/AsqVuXFXOMiig27v8vZz5vhQxqC6VWJhHYZ2CpAIVGqUao9GUpjrjSn
 q2DZcQr5oKfK+wpou93NCYmLgP91lzplqH+jGlB+ZTjQtVhExGD1Tg/qVvZtgKUhpmvXHGM8AkX
 SGfSXsXrMp8d/t5kO+JJZO5ebWai3C8Q4e6+SR9PVmOpcZvpOnYIgH6hHWEnUvucjEzXVgok2rx
 wTOYZHQEAzLQlD+UQI+1TAgfeIizdtGsoxr3iMKPZOcqQN4IxozSpNhgxk9SufuJ6XIetbp6tnv
 QqJS7N1ag2xpKNsMi5l21PjKw0/aW7e+iWX8Mlvypq3v44fy02/+cUxrYhrrgQhqHUG2nimLFV1
 RETNG1GqjyhVfTD/LqelM7pTnonqV/RU9ljfY6McR858CxmjIORR7Gbz4Cn0q/Rg/kKAdlWaX/f
 5W6IgbGkWsaWQQ0V/TSys0Crp9ZaAy1zml1vrPDZNaLFiPnctKIXGWWIjNJSx+k7+nzhTZGOMT6
 3G8Zt3um3jvAfTud1yn1Q7PzyJzu0GM0paOd6DKI5Fhy7+AvzByjZwz5hFCQzwj0ycou57T4iW0
 yRHvL9meaYxa5+tgFeGtfcmAiHcHKrPw5pfUj1yuBt58LnzzaS0vvTwrAWBI6SqUCJJlDEvVeLG
 qtZjvoCmvzNNXYtYzpr9/+I3ZxUjvbIt2HL40lw8weA==
X-Received: by 2002:a05:690c:e3ef:b0:8b3:3854:c28b with SMTP id
 00721157ae682-8b735a48654mr14566607b3.22.1796849192375; 
 Wed, 09 Dec 2026 12:46:32 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b736690bdfsm14947507b3.23.2026.12.09.12.46.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:46:31 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 09 Dec 2026 15:46:29 -0500
Subject: [PATCH 1/2] target/hppa: Fix base modification of PA 2.0
 prefetches
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-hppa-prefetch-base-v1-1-9e93e3e10926@gmail.com>
References: <20261209-hppa-prefetch-base-v1-0-9e93e3e10926@gmail.com>
In-Reply-To: <20261209-hppa-prefetch-base-v1-0-9e93e3e10926@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Matt Turner <mattst88@gmail.com>, 
 qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1630; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=1NTmwMot1QPQjr9H1Z1rSVcyxX+fV9vu3rEiLQmFzMo=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIl96nYX+i9b9X1sdYxcgcvlyJH49cXZwRrLWu7dv7j3
 rvxpd2njo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLlmJhvD/8ytZZN2c+
 xvMD522yafu/jKNovdPn+WWDJePr/1qfqByXsZ/oe93vXD3+mCSt2Ehh1H7ROO/MjS+X7AVW2Tq
 f6RCZNZ5nACAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::1133;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x1133.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

A PA 2.0 load to %r0 is a prefetch, but its base modification still
occurs.  trans_nop_addrx adds the unscaled index register to the base,
which is right only for the unscaled indexed form: ldw,mb 8(%r3),%r0
left %r3 alone, and ldwx,s,m with an index of 3 added 3 rather than 12.
Form the offset in trans_nop_addrx as a load does.  Its other users,
fdc, fic and pdc, have neither a displacement nor a scale, so they are
unchanged.

Fixes: b5caa17cdaf1 ("target/hppa: Implement pa2.0 data prefetch instructions")
Cc: qemu-stable@nongnu.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/hppa/translate.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/target/hppa/translate.c b/target/hppa/translate.c
index 70bc7deabd..905eda68ea 100644
--- a/target/hppa/translate.c
+++ b/target/hppa/translate.c
@@ -2573,13 +2573,12 @@ static bool trans_getshadowregs(DisasContext *ctx, arg_getshadowregs *a)
 static bool trans_nop_addrx(DisasContext *ctx, arg_ldst *a)
 {
     if (a->m) {
-        TCGv_i64 dest = dest_gpr(ctx, a->b);
-        TCGv_i64 src1 = load_gpr(ctx, a->b);
-        TCGv_i64 src2 = load_gpr(ctx, a->x);
+        TCGv_i64 addr, ofs;
 
         /* The only thing we need to do is the base register modification.  */
-        tcg_gen_add_i64(dest, src1, src2);
-        save_gpr(ctx, a->b, dest);
+        form_gva(ctx, &addr, &ofs, a->b, a->x, a->scale ? a->size : 0,
+                 a->disp, a->sp, a->m, MMU_DISABLED(ctx));
+        save_gpr(ctx, a->b, ofs);
     }
     ctx->null_cond = cond_make_f(ctx);
     return true;

-- 
2.56.1


