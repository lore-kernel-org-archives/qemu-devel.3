Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B375606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=a/DkH8cX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBNy-00019s-Vk; Mon, 30 Nov 2026 19:06:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMS-0000Ub-K5
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:46 -0500
Received: from ci-2006i-snip6-11.eps.apple.com ([2a01:b747:3005:201::5d]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMQ-0001pX-MQ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:44 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPS id
 6DC47180094E; Tue, 01 Dec 2026 00:04:39 +0000 (UTC)
X-ICL-RepId: 01a22eea-f337-7e19-a3e6-e04d5a46c12a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796083481; x=1827619481;
 bh=1uPqmRLaksLu/TLFTzrwym2999LiVBZBoeMXw7IvlUU=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=a/DkH8cXd6j1+D7TTrNl52e4XDnKkuH1iICIHG8o8n13S49Y6n5UTG6us0AZCbjyK8m2GjaTebZXelJzTTHmWzRzCGQDJjoeXJ6Hn6PvMiZqVWMTLOoRUqvzffCPSJ4J1szY22X4BZ8i+iGlm9YP7/QBcfoSyvbvf0TxtDOssBsXzMCt+HY2bWI4a+j8PmFk0WRrNIqKG3w4OVM5id+ZDT3eOG2zHTG5lJO0VIqXJj3OVLi+YN6tcd+1ZKHVUat3JAMR6bNX6smRfYTOsrtQK7t3hwtlA7Sx6dLury7QaYakBxxwNOyIFqKNJu0PYWxT0xUG8Jk4AW9UalFtLWGQIg==
mail-alias-created-date: 1752046281608
Received: from localhost.localdomain (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPSA id
 926B1180017A; Tue, 01 Dec 2026 00:04:37 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [RFC PATCH 07/11] target/arm: translate-a64: set BTYPE for b/bl
Date: Tue,  1 Dec 2026 01:04:22 +0100
Message-ID: <20261201000426.84449-8-mohamed@unpredictable.fr>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201000426.84449-1-mohamed@unpredictable.fr>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfXxEA31QfnpNzS
 sAIYySoAF6eXSpS32xURMBYJxYthnF2XdeskZ0ftfWAcMG2O3DIShn1W3D+DprmpTd4UPV+d+ad
 +IU785LmVuRprkPgJXdbWdY+0pIXeUc=
X-Proofpoint-GUID: tpFNZ87I1z-qB-EN7PRonP7WHnszO9Og
X-Proofpoint-ORIG-GUID: tpFNZ87I1z-qB-EN7PRonP7WHnszO9Og
X-Authority-Info-Out: v=2.4 cv=XqZvqlF9 c=1 sm=1 tr=0 ts=6b0e0f18
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=x1C4zziCqCbxjpHT2gcQ:22 a=KKAkSRfTAAAA:8
 a=z1SIVPPqoCbIhsUs1IEA:9 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfX617EHicSX65l
 ocesfNfMlZkXA7YIOoD2Uq/5zfEtFG3JVvAt3RspEcHDwLfT0L00sAcvgRf8NC1C7YtH5+RotE5
 9vb1UJ08qnB6D3ZbRpnICNXR7ccDyNG4LZpd/X8mSV72kFQgK/2dIHRDtpwWKGe8oItIGa04a6J
 sccvKRwXR07tpwwE0HAl/mJAua1bPXVpLWxkw83s80kB1UyslVVR3zqASMYHihIDVLHM/FNV4Rp
 Ha6V9VQIMqE7iUqlMbvnaQFhOmaHJGI7dPbanPLF6Toch9OWzQW91dFKLrvrJxF6X7HAy9V4VeR
 ST4uO5Uz9qZYnmpS+tg0MhEPrcHEnEOfoEM58xPNta0lhdnWK5laTKIlWyhN8A=
X-JNJ: AAAAAAABz0Vj7I8TC/sRDgOA3beyU0gn/7lppGFWlcCspUSYCa2ivxaRinPYYkuJ76e/D4
 sy1IzaYZwxnbj8SlBDsq/NNUkhEov55bHJPDYh1rre5SSXGgt8sakp9Vl/PSA7+h+SzfZg
 YZoo4IkW9EXp3+dZ9+Y3jgJO4W//sYsrEXy6me09TlEQen8jkKlrMEgpX/PAppAdhKheDM
 MIhD48L6ldWbsRUzxQPFQUFw+zGmlVeoZFi/n200q+qFFPmNw2pZ3pmp9KzvZWjcXRg7bD
 tstTa3nF2V6skjFQ25zhCgsspbGDIUHN+jlqETsJDjZxkd4nwrfm4q9g8Kc2U5L9H/7nx8
 mjNemrQzgf42NwNu3XiHpMciJtL5qvmZxk5kQqafXpnTqIF15bwsM1NBqYtJK/oY7H3/FD
 d34rVTICSyCiEvbv/w5ZXP+xhg7DDkKcgqooIOjVAPuKeKbDJTXrEdwn4KSUtOjI4cQKyW
 59622QilTI8dnPkc274UmyfKCnmBXWyGcnB0UBs67cXXjkmryZP7qMdsCp/eLcjaC26rgB
 yQvLCZhBsH60fsQMSnsYXjySjn+Mka2PLutVAnoiGf0c8nfulGDNLYSr/9akegImn3cnCM
 Huiwl1iZP0EMxwMp9d4x6cJ9GXo0pN82mDsId8CdPp98DiwmSoUKWsR3hKmQoyP5vEOC2O
 PmveCgcxVzCcL1BFgzjhleapgsisFPwj8P3j2bvkIt7bHgsB+1IOG12aTDr8wgO34yBred
 igJHe+6fgrX4S42umW2cmlHgfiFYa0eMOLNgwN10cQ45y1c8I1t6AuuzC8bOFrovCFpMzP
 fHN2hCb4WS/ptOF7T1gx
Received-SPF: pass client-ip=2a01:b747:3005:201::5d;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.ci.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

FEAT_BTIE has BTI on PC-rel branches, add support.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 34 ++++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 7c58cd7d5e..19f625f55c 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -1778,6 +1778,36 @@ static inline void gen_check_sp_alignment(DisasContext *s)
      */
 }
 
+static void set_btype_for_b(DisasContext *s, int64_t diff)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        if (!s->btie) {
+            set_btype(s, 5);
+        } else if (diff >= -32768 && diff < 32768) {
+            /* small displacement: btype = 0 */
+        } else {
+            set_btype(s, 5);
+        }
+    } else {
+        /* no BTIE: btype = 0 */
+    }
+}
+
+static void set_btype_for_bl(DisasContext *s, int64_t diff)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        if (!s->btie) {
+            set_btype(s, 6);
+        } else if (diff >= -32768 && diff < 32768) {
+            /* small displacement: btype = 0 */
+        } else {
+            set_btype(s, 6);
+        }
+    } else {
+        /* no BTIE: btype = 0 */
+    }
+}
+
 /*
  * The instruction disassembly implemented here matches
  * the instruction encoding classifications in chapter C4
@@ -1788,7 +1818,7 @@ static inline void gen_check_sp_alignment(DisasContext *s)
 
 static bool trans_B(DisasContext *s, arg_i *a)
 {
-    reset_btype(s);
+    set_btype_for_b(s, a->imm);
     return gen_direct_branch(s, a->imm);
 }
 
@@ -1802,7 +1832,7 @@ static bool trans_BL(DisasContext *s, arg_i *a)
     }
     tcg_gen_mov_i64(cpu_reg(s, 30), link);
 
-    reset_btype(s);
+    set_btype_for_bl(s, a->imm);
     return gen_direct_branch(s, a->imm);
 }
 
-- 
2.54.0 (Apple Git-157)


