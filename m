Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163BE606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEeNkwap
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdO2x-0002sM-JC; Tue, 15 Dec 2026 03:38:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scherer.simon89@gmail.com>)
 id 1xdO2u-0002re-PR
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:38:04 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <scherer.simon89@gmail.com>)
 id 1xdO2t-0007aj-2F
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:38:04 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so282036f8f.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 00:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797323881; x=1797928681; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WMO/zhbHhtqVlYDl5+rVfO8JVsY7AFhigZO+LJrt0wE=;
 b=SEeNkwaphKUPrbWDfkbGjKvU2mgg/o7vOygloUGVazzFsfYo3VoSrWtj5WoRT3S69X
 SXo4qcodl3If0iBAOSJ0iCWVnLqIZ/EDtJFWQsmaUzGPp6K/Rans1nsW4zHMsJrcz/jl
 STVOtCNF5REoXOwjloH+ENo2/X2zvnwuiE+8AuPUi1CWQI6tpo2Dz+1LFc1y3ss4mPp8
 N+0/Rq6RCVgfsTtH1FnSJclfQJQF88xSEYH+1/eku6NdQY2bHxyp3EswlKp9sYaRLe/t
 D9p58ym7s3HtVvRnHsiqboSbGMOJBS9BXBaaK/y5V8yW+44EnymNqJmhQ8ZxPdq6Fq9L
 e1Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797323881; x=1797928681;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WMO/zhbHhtqVlYDl5+rVfO8JVsY7AFhigZO+LJrt0wE=;
 b=LW5rrVv3PI72hGWdBXz4o87fSW0I/zECLjVcQeBJw0Q74qAMXSUBWwqnMrL2RayPBE
 /vKCZMmVG3t1OUODE0khMGCD0lECq4deKwo/ABg6LPULa4cFp8MzJyFTar8KfhYib6it
 Vl7FFGQhTsnU5bHCqBi78YgpfyR2XS405T2+h1G/SM8HqayvOj8hQKaTRJMcOfZYTdCQ
 k7IDzxj7NvDriKaADd+iRSg0ZZAf1LJXzUGa0uzmFjIboKIqf7V57NoM/0BZGBqOPEg+
 aZghkD4ObZRIiLxHnB5AC5ju3sKuAFnY23zCWteRbnZaqIoOEXP7P6SXm0ID43jcrZ6M
 rU1g==
X-Gm-Message-State: AB4q+uEx8T/5y7/NSKckUl2QnQoMZx9mkpFO8T2cwF3oxlhhhLb0+w76
 3mBmRAcPMO2YBkDO8L15KnVkhjC5peMWC2dvaxl6ZxW5A3fV1ZNMitY+lPCsGFoW80o=
X-Gm-Gg: AZFdTZd9jAAHOQgF9nXOPISuER8w+wZMfRb6xMosA+jD7VDm5/Bf1m49ZiB5JNuFHYJ
 +LDDwTGssD/NhrrCBaSm1ax4T2eMuX7EiqLoR69V51+HU87rlJFzysAY9Am1FFZQVCxC5lEm2YJ
 si2zIdK2yzte9rnOI2SWwVMd+kHy6Af3ppv74f0mBoGhVJg7IlZdpFdMS3wFngdPJLW3QHOpCdJ
 +KA189cp2PGFsmVF5V/OMR0ETTcqC6qSCCm7QHOJBSMuH67AOGa5aRGNMKXalbWZd0iTyjwkv6c
 VUM2lwN1vJQV1VKTEjJWzbici+WYQ7tTcRx9XQqO7zshCTrDOS21fCL/RiLCeHcXS6CR7FV/g6I
 3yA+dAvbAdrEVm9qT7d9bncnbq5j8PBKNXc2S316+Xh4TTwB5Tt5zJS30bJhI0nWZ86QnsrN5Hh
 XdXIUPLahs/QyxyaWZCe0Q5d8EF757ElWCQBPuj3i9jS8TjshY/E9zmIp2L/JZTBunQvjs2A86Y
 5VXZ4ySBwwkgt+BkSyuGFdGqUDW32g7V6bkMqBMC8ijRG3mzpPuRGOjKkJP7SbeqmP/2t4iNlQP
 i7MtYLMLUtkhE5ysqWfTgEDAywVAbnkkcDpKoR5B8vq0cRXZQMhPA2byyo8dcYDG569fnIJWd50
 dz4VNlBy+vZrb87TaNOwVSuS+93tbf5nqE5OYhglG89kqRq8hT0zlFgDbI4+oXXo1i7WrIrV80j
 71eetoTaY9ahG9kUwCpvc6WCjI+B89AUJEzeogwQEuKBfyVWrX700rkyRj
X-Received: by 2002:a05:6000:2410:b0:48e:932:aefa with SMTP id
 ffacd0b85a97d-4e92496e763mr2508117f8f.26.1797323881211; 
 Tue, 15 Dec 2026 00:38:01 -0800 (PST)
Received: from ipn165.tugraz.at (tug-swl-g15.tugraz.at. [129.27.238.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95ae5fbabsm2127559f8f.1.2026.12.15.00.38.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 00:38:00 -0800 (PST)
From: Simon Scherer <scherer.simon89@gmail.com>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com, richard.henderson@linaro.org,
 Simon Scherer <scherer.simon89@gmail.com>
Subject: [PATCH v3 2/3] target/i386: Set aliased x87 exponent bits to all 1s
 for MMX register writes
Date: Tue, 15 Dec 2026 09:37:36 +0100
Message-ID: <20261215083738.67614-3-scherer.simon89@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215083738.67614-1-scherer.simon89@gmail.com>
References: <20261215083738.67614-1-scherer.simon89@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=scherer.simon89@gmail.com; helo=mail-wr1-x42a.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Per the Intel SDM (Vol 3, 15.2), writing an MMX register also sets bits
64-79 of the aliased x87 register to all 1s. gen_writeback() never
does this for X86_OP_MMX destinations, so those bits keep whatever
the x87 side left there (e.g. 0 after finit/fldz). A later x87
instruction such as fucomi/fucomip can then read a stale finite
value where real hardware guarantees a NaN encoding, changing
comparison results and flags.

Set the high 16 bits to 0xffff when writing back to a MMX register (not
memory).

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4105
Signed-off-by: Simon Scherer <scherer.simon89@gmail.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/i386/tcg/emit.c.inc | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/target/i386/tcg/emit.c.inc b/target/i386/tcg/emit.c.inc
index 49d33223f41..873755e5050 100644
--- a/target/i386/tcg/emit.c.inc
+++ b/target/i386/tcg/emit.c.inc
@@ -356,6 +356,10 @@ static void gen_writeback(DisasContext *s, X86DecodedInsn *decode, int opn, TCGv
         }
         break;
     case X86_OP_MMX:
+        if (!op->has_ea) {
+            tcg_gen_st16_i32(tcg_constant_i32(0xffff), tcg_env,
+                             offsetof(CPUX86State, fpregs[op->n].d.high));
+        }
         break;
     case X86_OP_SSE:
         if (!op->has_ea && (s->prefix & PREFIX_VEX) && op->ot <= MO_128) {
-- 
2.43.0


