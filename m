Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B15606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=uuULnxwm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBMX-0000VO-AB; Mon, 30 Nov 2026 19:04:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMP-0000Tx-1E
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:41 -0500
Received: from ci-2006l-snip6-11.eps.apple.com ([2a01:b747:3005:201::7b]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBML-0001T1-SP
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:40 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPS id
 CBD2E1800213; Tue, 01 Dec 2026 00:04:35 +0000 (UTC)
X-ICL-RepId: 01a22eea-e528-7c98-8900-fd4e0a616c5b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796083477; x=1827619477;
 bh=VGoibOBkHnhLRnyI0nIcHC/Q/LKjrUA4BmL2WKb+zTE=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=uuULnxwm2ziqr5Hbs6gI4+r74TRUU38oYe4P4TKGOgaUTKIg/N4TqppxkN9RO6wtsnsUtxY//QUNx/oJbZ7nzhxslpplA3cM8m9+L64ko/xuvziaFrO6oNTf8AMSHgfbsMHEDjnWKQrwzrulOClPmtexuGsAYJLeJI7BcJyMaEGEKFZUgdMb/wH8C4sc7q5xcWYEWGlIi9ubGteyGzcRq1+tHlLAZ+3Fn4HAHP29XpomnYMvsWzvc94eKdSCpX1apUqmIaqdvy2VIfjN78dfZQ3vBHHC5a9ffXvyK5uyrctkDQjVHtyr/uTTEoWd/J0l9LmpeD56TDosQiz5fWKatg==
mail-alias-created-date: 1752046281608
Received: from localhost.localdomain (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPSA id
 40BC0180033D; Tue, 01 Dec 2026 00:04:34 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [RFC PATCH 04/11] target/arm: translate-a64: implementing
 btype_destination_ok for BTIE
Date: Tue,  1 Dec 2026 01:04:19 +0100
Message-ID: <20261201000426.84449-5-mohamed@unpredictable.fr>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201000426.84449-1-mohamed@unpredictable.fr>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NiBTYWx0ZWRfX6V3BhE8kBAfZ
 Z3YGL2r2y7oJ7LOoDKqY0BFx7Es1lV29kCMF5C+dc0EeYsUfm5ROOpHrmk96F8TY6Kgp6oamkJw
 4pkzg6TNI0cWKiuqVNY7zTju9Vki+Og=
X-Proofpoint-GUID: BJlvRw8gElPZgqbdJzyLLPi1dOVy6S2s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NiBTYWx0ZWRfX+2D97nHdqnGV
 fbDQQUVyFIEHyzz2ZJuHBec3Z3yWMpQRRLQDjkmkSSXNf9LydvYwuBjAnTn9b8/uY3ZxxG7kvmd
 RMTP4gfgs3o9wzwlYgHSLyq3H0jEJWuxZp8uj6b8xi7d0TDRC8PZOspq5dlQ/Un++PPEfwY7zEW
 nVut7T/VXfpaW+ORxjT6DSjIyO1IC0FcmzVsz4naGDGLNiDfIpbJ6ww0l3P1Mnd8fF8PoAOQC61
 GQwPDJ88syU5ayerXspj2sP1SvUb00FJZ2pLJWjj62PnjHbJbVbYRnIdx/e0vYOXeqv+fKCmFzl
 Knyd/06ipPA32qsWs88BU8ezjPpURUBKt2J8vBuULIqWpbIYL1pGBgPp4U15lw=
X-Proofpoint-ORIG-GUID: BJlvRw8gElPZgqbdJzyLLPi1dOVy6S2s
X-Authority-Info-Out: v=2.4 cv=ZeqIpcVA c=1 sm=1 tr=0 ts=6b0e0f14
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=D0kUTowvKtqSzddxsic5:22 a=KKAkSRfTAAAA:8
 a=pDN4P3QuyCPKnDRUtBAA:9 a=cvBusfyB2V15izCimMoJ:22
X-JNJ: AAAAAAAB1lKdImSE7IV6aMKHn0R94qrIpMH8CHgm7NexVgAFnRTQtCLdKhDjioyhrO8nct
 W6XSd23EIUwZtM9dggl/ZPpKhfdZRLYy2f22duuUny1Hhdt+qDTtnOUdskRBz9g5YPMTMe
 CLQd0G3tewdKBVn61U/sfv5mWFohFzP2ExFhW7UgLJqgf/jaAa2nJJMF5lOif6rP/BLOrE
 r3dYTWt1c1aMYV6rYHxAlYLjfSvv7qVpYBrBtu83FIS4CbcF/6ID5W794S4+8qVJT6d9NA
 IUVfnrVe7mprtP42YxCVndHgeuZorIWyxB/OdF68v0w+0H7/88wvPqCd0zpwyUFqG5HqPl
 MWWjGgOMRCISIc6vi1azYQ+iwbe4is4cOyRfoTNP8XvFlwjxjUR1OBft85oSKVAHbf/4Fb
 r740J28cK+TGlbrYEW7HmiraCP2o9ie4OAstr3ggTnLnqZS3p1iJxX08WlG1DYs6hs6AKW
 HT7DCSu8BQYgKRdpmnj47fPkgg/glhV9YUvN+/y3FT4W7tj9ZDoEZSj0WFTDOuUBsUj+03
 v7iYOk2sSLnJjNBnP55/+JMI9Nq8SUxQN664u7wo6FBx32Zrsa+LvQogEHl92IhK16QF1t
 DJrU39uPF32TJNsccTfKPXA2ROmUFoFnykiQBJJ5Ea+fkTo/O/udxiXCmM4df03mA5ES4O
 n7TETNE3vzJzmGYVza1n9b45I0Z74K4y9doLE5U3InwMBeaFXngcWGbXWpsKUluKc2wr4g
 olBrkvUjVCHwThnQuPQqfsXG4qDMG+eix9f2TaVPfvEMFoY71gLj6QfXixrng4WyS/EQqs
 OQTS+f9kF4x61jiEjtCLFYcmNA==
Received-SPF: pass client-ip=2a01:b747:3005:201::7b;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.ci.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 12e4f366e3..1d2356b281 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -10982,6 +10982,34 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
     return true;
 }
 
+/* BTIE variant of btype_destination_ok */
+static bool btype_destination_ok_btie(uint32_t insn, int btype)
+{
+    if ((insn & 0xfffff01fu) == 0xd503201fu) {
+        /* HINT space */
+        switch (extract32(insn, 5, 7)) {
+        case 0b011001: /* PACIASP */
+        case 0b011011: /* PACIBSP */
+        case 0b100010: /* BTI c */
+            return btype == 0b110 || btype == 0b010;
+        case 0b100000: /* BTI r */
+            return btype == 0b100;
+        case 0b100100: /* BTI j */
+            return btype == 0b011 || btype == 0b101 || btype == 0b001;
+        case 0b100110: /* BTI jc */
+            return btype == 0b101 || btype == 0b110 || btype < 0b100;
+        }
+    } else {
+        switch (insn & 0xffe0001fu) {
+        case 0xd4200000u: /* BRK */
+        case 0xd4400000u: /* HLT */
+            /* Give priority to the breakpoint exception.  */
+            return true;
+        }
+    }
+    return false;
+}
+
 /**
  * btype_destination_ok:
  * @insn: The instruction at the branch destination
@@ -11001,6 +11029,10 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
  */
 static bool btype_destination_ok(uint32_t insn, bool bt, int btype, bool btie)
 {
+    if (btie) {
+        return btype_destination_ok_btie(insn, btype);
+    }
+
     if ((insn & 0xfffff01fu) == 0xd503201fu) {
         /* HINT space */
         switch (extract32(insn, 5, 7)) {
-- 
2.54.0 (Apple Git-157)


