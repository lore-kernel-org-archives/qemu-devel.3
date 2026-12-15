Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91D4606A326
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0IThVv8z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdO2u-0002rZ-JY; Tue, 15 Dec 2026 03:38:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scherer.simon89@gmail.com>)
 id 1xdO2t-0002rI-85
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:38:03 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <scherer.simon89@gmail.com>)
 id 1xdO2r-0007Id-AW
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 03:38:02 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-48e47347279so324946f8f.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 00:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797323879; x=1797928679; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Xd3M77zqFx2P7Wk08bHZ5m34yjCYoSusO8oMuyh2VYM=;
 b=0IThVv8zqf1T6CUZsjqGYOn/aVwzybPNF9Br5VjaeAZHE7y2EcdWwQu13/FonL0P2C
 U+zavnTxt+2gaeW1Y4rwzECSZ1JoHofJBRg6CWi/15zTDQI0eoXQ6f/6c42nu7//4GRY
 0xG3EEyT9a5erPMPJoRC9YIa5vvbKfcN9qiP0KcQocE2FLcY1uC8DWlprCawsMuCkUjR
 uGWn6Gix+8NTUpRzRG6Ddpemeezx22vK5SgUuNbszailfASsIbXHV2m9SDjMvn+pjIVN
 SFVpTzBiEuC/yVKKA2Pb9TIDyDvsViSrUgKj0KEr3XMhUOKgtCuZWIFmSUbPzZ3fbG8v
 shlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797323879; x=1797928679;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Xd3M77zqFx2P7Wk08bHZ5m34yjCYoSusO8oMuyh2VYM=;
 b=HYeBi/W8gqSuGtdR4ynn4DOe/c56HYebfAog9sNvvXKFNd2t74wRDzKiY8AD3XKrJw
 IEDwLDBls09/QeK5aWWKMpGN4eerZITIEBsnpOToG5EIHytRbRwotKlEcaQpEX1Obrzb
 XoTjJxrS9teldkrFCDDP4WQYyrAYmFa844YrBMacReDTGTB92bo75HZq8Na5vhCJAP0Q
 otjz0pEe6WfqJrHJpM1irkgBZnMFedPovgPgjif0DDxZqBEYlg8h6H8R8sDpZyYnn4Rl
 2SmU+SGiXwVp4Sdoan7Th4MDHSp+s/TW+7hEILkpsKC3y0urwowbvPIncorCm2AwN2PL
 oh9g==
X-Gm-Message-State: AB4q+uFx2+xKwlRpZi+Fwoz7SSQjWYeBBKQ6HFEahOW4YEy1SfCW8xKP
 U7s1AqBtpdt12ZHAu3d0yI92uPg/nM0MRvVqoIn6/3A5rnNyOip5Z6NQlAP+FcUFpUk=
X-Gm-Gg: AZFdTZeRodbHVKlpMO+FMb8Nlm+PV4l8txupIIquF7mlZxzCYbrLCvepotmcfCxqRM3
 OHKGAZse2gZj/Iuc2e5X7COyTVckCQOInxRvN5/cH6qxgNLS/PqOHz9fskT2WH+asaG6wAo51q6
 rdZe4wVzctYYmsMgpzSN8VxfUOyQD5M0tlvpf4pKe6EzRJG5Cqeh4avtAE4GyAjWXjX23TZPixF
 64vv2xM3IKh67Pzf61W53TdCB+xBF7GiOC2oNLTy3VxOLmaq0OkYtdcxBkOt2+MPB7w0Vz4gRiO
 XrwgwMI6gGhjsqb2JVPNWvEj8zehkwQ4beFYGXXZN5XceF9lZmmLv2vBc8IiDZiJgf9M78KPjVH
 zVyqvq5XssqHWQX9OpUdIUOp3Oe/JuMTNxsI9MYN8uguIKvsP80JftLgYCzklnoUriWBQHrNpP7
 kEqox636f3l9hMGk1JxOkjw7HZkGXRISaRfqiwUwPX6qGBTn96Oo/QY3StcOKQKrruzTR5c4jRJ
 vtP4ekAVV1F4Uq/H7udxy1NFfcxvuOGL7d2xnZb15T0goTx7ivAY7G0WFP3Fp11KlfgS4MxmwX3
 dzJT8xNigOQWPwHS2s8JE3fHUCunc90stbzO79xzeOYyvrFbjOC+wJUuA5vGJW/wbydM9GU9Jzj
 uKQXsCzIRWNXx111V/t1YfMBcsEqFOnMqIZkwt9nvOdlTdFQi/HdEqVnzI8SF/xPeLd0uS6Fyfy
 PAEzW2VxsPhccTUjVw14Jyk4Ek08jOr8VNO1QNfEdCw/1S2Yz+RyLIFJk=
X-Received: by 2002:a05:6000:1acb:b0:4a7:8406:1e91 with SMTP id
 ffacd0b85a97d-4e55b264228mr15512651f8f.30.1797323879338; 
 Tue, 15 Dec 2026 00:37:59 -0800 (PST)
Received: from ipn165.tugraz.at (tug-swl-g15.tugraz.at. [129.27.238.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95ae5fbabsm2127559f8f.1.2026.12.15.00.37.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 00:37:59 -0800 (PST)
From: Simon Scherer <scherer.simon89@gmail.com>
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com, richard.henderson@linaro.org,
 Simon Scherer <scherer.simon89@gmail.com>
Subject: [PATCH v3 1/3] target/i386: do not zero-extend BSR/BSF dest when
 source is zero
Date: Tue, 15 Dec 2026 09:37:35 +0100
Message-ID: <20261215083738.67614-2-scherer.simon89@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215083738.67614-1-scherer.simon89@gmail.com>
References: <20261215083738.67614-1-scherer.simon89@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=scherer.simon89@gmail.com; helo=mail-wr1-x42d.google.com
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

For the bsr and bsf instructions per the Intel SDM: "If the content
of the source operand is 0, the content of the destination operand
is undefined." The AMD64 Architecture Programmer's Manual is more
specific: it states the destination operand remains unchanged when
the source is zero. Testing on real hardware (multiple Intel and
AMD systems) confirms that when the source operand is zero, the CPU
leaves the entire 64-bit destination register untouched, including
the upper 32 bits, even when executing the 32-bit form of the
instruction (e.g. "bsr edx, ecx") in 64-bit mode.

gen_BSF()/gen_BSR() already encode this intent (see the existing
comment) by arranging for T0 to hold the correct full-width
passthrough value when the source is zero. However, that correct
value was then handed to the generic register writeback path
(gen_writeback), which for a 32-bit destination unconditionally
applies tcg_gen_ext32u_tl() and clears the upper 32 bits regardless
of what gen_BSF()/gen_BSR() had just computed.

Fix this at the operand-decode level instead: give the destination
(G) and its 2op copy the d64 size class instead of v, so gen_writeback
treats the write as full-width in the one case that was buggy (64-bit
mode, 32-bit operand size), leaving every other case unchanged. The
source (E) must stay v, or the decoder would scan the full 64-bit
source register instead of just its low 32 bits. No changes to
gen_BSF()/gen_BSR() are needed.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4132
Signed-off-by: Simon Scherer <scherer.simon89@gmail.com>
---
v3: rebased onto ecc64b9d95a, which converted BSF/BSR to X86_OP_ENTRY2;
    the fix is now G,v -> G,d64 on those entries.  Comment shortened.

 target/i386/tcg/decode-new.c.inc | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/target/i386/tcg/decode-new.c.inc b/target/i386/tcg/decode-new.c.inc
index a10641995e0..e4877d98b97 100644
--- a/target/i386/tcg/decode-new.c.inc
+++ b/target/i386/tcg/decode-new.c.inc
@@ -686,11 +686,16 @@ static void decode_0FB8(DisasContext *s, CPUX86State *env, X86OpEntry *entry, ui
 
 static void decode_0FBC(DisasContext *s, CPUX86State *env, X86OpEntry *entry, uint8_t *b)
 {
+    /*
+     * G uses d64 so that a zero source leaves the full 64-bit destination
+     * unchanged; ctz already zero-extends its result.  E stays v so that only
+     * the 32-bit source is scanned.
+     */
     static const X86OpEntry opcodes_0FBC[4] = {
-        X86_OP_ENTRY2(BSF,    G,v, E,v, zextT1),
-        X86_OP_ENTRY2(BSF,    G,v, E,v, zextT1), /* 0x66 */
-        X86_OP_ENTRYwr(TZCNT, G,v, E,v, zextT0), /* 0xf3 */
-        X86_OP_ENTRY2(BSF,    G,v, E,v, zextT1), /* 0xf2 */
+        X86_OP_ENTRY2(BSF,    G,d64, E,v, zextT1),
+        X86_OP_ENTRY2(BSF,    G,d64, E,v, zextT1), /* 0x66 */
+        X86_OP_ENTRYwr(TZCNT, G,v,   E,v, zextT0), /* 0xf3 */
+        X86_OP_ENTRY2(BSF,    G,d64, E,v, zextT1), /* 0xf2 */
     };
     if (!(s->cpuid_7_0_ebx_features & CPUID_7_0_EBX_BMI1)) {
         *entry = opcodes_0FBC[0];
@@ -701,11 +706,16 @@ static void decode_0FBC(DisasContext *s, CPUX86State *env, X86OpEntry *entry, ui
 
 static void decode_0FBD(DisasContext *s, CPUX86State *env, X86OpEntry *entry, uint8_t *b)
 {
+    /*
+     * G uses d64 so that a zero source leaves the full 64-bit destination
+     * unchanged; clz already zero-extends its result.  E stays v so that only
+     * the 32-bit source is scanned.
+     */
     static const X86OpEntry opcodes_0FBD[4] = {
-        X86_OP_ENTRY2(BSR,    G,v, E,v, zextT1),
-        X86_OP_ENTRY2(BSR,    G,v, E,v, zextT1), /* 0x66 */
-        X86_OP_ENTRYwr(LZCNT, G,v, E,v, zextT0), /* 0xf3 */
-        X86_OP_ENTRY2(BSR,    G,v, E,v, zextT1), /* 0xf2 */
+        X86_OP_ENTRY2(BSR,    G,d64, E,v, zextT1),
+        X86_OP_ENTRY2(BSR,    G,d64, E,v, zextT1), /* 0x66 */
+        X86_OP_ENTRYwr(LZCNT, G,v,   E,v, zextT0), /* 0xf3 */
+        X86_OP_ENTRY2(BSR,    G,d64, E,v, zextT1), /* 0xf2 */
     };
     if (!(s->cpuid_ext3_features & CPUID_EXT3_ABM)) {
         *entry = opcodes_0FBD[0];
-- 
2.43.0


