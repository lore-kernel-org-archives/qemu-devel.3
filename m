Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776CB606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=Rd1ekYI3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBN3-0000ZB-63; Mon, 30 Nov 2026 19:05:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMQ-0000UR-WB
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:44 -0500
Received: from ci-2006i-snip6-1.eps.apple.com ([2a01:b747:3005:201::54]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMN-0001OQ-06
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:41 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPS id
 E199E1800D6D; Tue, 01 Dec 2026 00:04:33 +0000 (UTC)
X-ICL-RepId: 01a22eea-dd9c-7b8f-afd7-b199fdd9a211
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796083476; x=1827619476;
 bh=jDvgpL905k7yt2AdK8xAlgkUi3zhHUTp8uvR5d/65+o=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=Rd1ekYI37XJ68RCUoJP3pg3d5DI3owhuJvLPCIXxob/oTcHDGUkve73aDfHPiKeHqNEHOJz2GYhIjvvTwZ94SumQGgn+wwxrRBuqdDtcTWD6PEw3KLcip3YylRHZmilwebNBMz5U5DDuyT29L+U2RpHu+g+RqbxKTQjc/bsoazp5JFBoBlkl5kC4TYyiVTA9tZwxg0s11A9q/QIHYOCRIj85rHjZwm/pRAx6+9ltp7hbIZoVLEyLUKeiV3cZqGr8tamlv/fXbHYyk2ipfi8VaKOMvBzkxmsrYEijXVZTjxxBNNKMb+BB3SM42FwBRU/leEadk9a14KotT25a+kULbw==
mail-alias-created-date: 1752046281608
Received: from localhost.localdomain (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPSA id
 083A31800239; Tue, 01 Dec 2026 00:04:31 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [RFC PATCH 02/11] target/arm: cpu: handle 3-bit BTYPE
Date: Tue,  1 Dec 2026 01:04:17 +0100
Message-ID: <20261201000426.84449-3-mohamed@unpredictable.fr>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201000426.84449-1-mohamed@unpredictable.fr>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 1zP1faGBM0vYYM-gNOp7fxBwiLB9iGjn
X-Proofpoint-ORIG-GUID: 1zP1faGBM0vYYM-gNOp7fxBwiLB9iGjn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfX5yrRtzpu+t7J
 UeYX4vSYu+z7QUSe1GcWRD8UNy2IdNVqLU9p2K0J5BYINLgNT5JnC5l6tdX5izPKNoSgNwwLp4x
 ySCt7IM3Vt3dAT1TtxKxncUT5+xnzUo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfX2EPrQB/1xM3q
 oKlIWXak5RtQwwuxsuEoirUn97yFRi2PzoNXAwFbA1NvpZqojV/pZcH34cfy0JSkcmZNhLheI/Q
 CCXbGS2KOzKSdrWjh+yqKbc+NCCLvbfg5+ej/NOSeBgCZ6Ylf0cQrhTwweM/+2OUB9KJ+ME+lD/
 k4yOtt/G7k2b8RHF0ltXfM2dEAxFb4TdYTmyc/tbplv64tSk93rPPcdvNLiolAp4fBZyNvEgGAR
 pXaGgtTw7zjQuRoEY06pq9E/73FGe3FlZurkOAsWmNiEQL4EcSf+4onJTdl9fSlojVSZiD7FhKv
 iLUGFYU76+ySTFgJtDbhpjPdp1eyECi0CigmsVNyWZqCEK5ROp/dmQ/rQeHQ6Y=
X-Authority-Info-Out: v=2.4 cv=aONlOr9m c=1 sm=1 tr=0 ts=6b0e0f12
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=DklAH-oqaN1iciwkUFA5:22 a=KKAkSRfTAAAA:8
 a=yR3bDki7i8mVlNU58PcA:9 a=cvBusfyB2V15izCimMoJ:22
X-JNJ: AAAAAAAB9XnDGy8F/WP8Lhq1twEDSuyleOXV43yP3pRoU6NdmpmUahkIs7YUnzwCwy+549
 vTyaqB8SM5wKN6y9/8pCRTgYixEwYTIEWyBwzbynVYKEvuWGQNBkv2ZkNn9PtTixt6ANNo
 wuJvCRCy6G2YD41nvOMD4uBTBi0/cjg7vSj0BRe6V3jxkmUtkLnsUO7yMt89VD7iqEv5m9
 zXXXauquBE3gGoC3Xk4PwWh3uOHZ2+hGNhc4u/NgGQvBAx89ud2CJRX6r017LgB49hKkMq
 NO14PQJgdnxV1JGPFmg8ujYXcHA5vkl63T/zNSgKgC2FZL+FAF+fsHSpEGdCNXGRKyd5Cg
 KzRIiN8lF7sJc67+hPUEZIOE2pdVtuKysZBbeKdp/CJTu29EKSroXE+xBJKSK4pYNWrIZw
 Osl9WOiWKT6X6Yu6S9yEOoL5UayjH50M52d8VgIcj7pQnRpkYMIG7+a0DSJlFWNBgUFiuR
 zbCHxZni1zwjQC4KWJhyoe8bfrAVylceFVDozqUuynHRxeayuEDt4Sztz5hrbkaW58Nvs5
 o0t//qZexSFWxosthmmIF01prpNIbQ78SdFmk3jfE+buFZP5Zw8xJMjDvRmdGeJeQvJBjO
 IvsNESVad5CHHEIdj7+D/WVjDMBeVu0Yz341w5M9L0Tk1wkHLW+jkpc29WuYeCljcnIRug
 9BzYvCNGhwG4m2Csr/zeulZsr8fKmX8aQralcQtDJqkq2n9LdC+8ppo7pWKPVd3ifo9Jfu
 Nha6Zizbnw1mpwZcpmC25k1ShgLBH23X4Re1tOG7tIh7Pg8DHzGwkxTVF7irh6SdeWYJem
 VBVtACxk5p4Gws/y
Received-SPF: pass client-ip=2a01:b747:3005:201::54;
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

FEAT_BTIE extends the btype to 3 bits.

Take that into account for PSTATE and TBFLAG.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/cpu.h | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index b2f393f501..0602accd0f 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -1599,6 +1599,7 @@ void pmu_init(ARMCPU *cpu);
 #define PSTATE_A (1 << 8)
 #define PSTATE_D (1 << 9)
 #define PSTATE_BTYPE (3 << 10)
+#define PSTATE_BTYPE2 (1 << 14)
 #define PSTATE_SSBS (1 << 12)
 #define PSTATE_ALLINT (1 << 13)
 #define PSTATE_IL (1 << 20)
@@ -1615,7 +1616,8 @@ void pmu_init(ARMCPU *cpu);
 #define PSTATE_UINJ (1ULL << 36)
 #define PSTATE_NZCV (PSTATE_N | PSTATE_Z | PSTATE_C | PSTATE_V)
 #define PSTATE_DAIF (PSTATE_D | PSTATE_A | PSTATE_I | PSTATE_F)
-#define CACHED_PSTATE_BITS (PSTATE_NZCV | PSTATE_DAIF | PSTATE_BTYPE)
+#define CACHED_PSTATE_BITS (PSTATE_NZCV | PSTATE_DAIF | PSTATE_BTYPE \
+    | PSTATE_BTYPE2)
 /* Mode values for AArch64 */
 #define PSTATE_MODE_EL3h 13
 #define PSTATE_MODE_EL3t 12
@@ -1656,7 +1658,8 @@ static inline uint64_t pstate_read(CPUARMState *env)
     ZF = (env->ZF == 0);
     return (env->NF & 0x80000000) | (ZF << 30)
         | (env->CF << 29) | ((env->VF & 0x80000000) >> 3)
-        | env->pstate | env->daif | (env->btype << 10);
+        | env->pstate | env->daif | ((env->btype & 3) << 10)
+        | (((env->btype >> 2) & 1) << 14);
 }
 
 static inline void pstate_write(CPUARMState *env, uint64_t val)
@@ -1666,7 +1669,7 @@ static inline void pstate_write(CPUARMState *env, uint64_t val)
     env->CF = (val >> 29) & 1;
     env->VF = (val << 3) & 0x80000000;
     env->daif = val & PSTATE_DAIF;
-    env->btype = (val >> 10) & 3;
+    env->btype = ((val >> 14) & 1) << 2 | ((val >> 10) & 3);
     env->pstate = val & ~CACHED_PSTATE_BITS;
 }
 
@@ -2580,7 +2583,7 @@ FIELD(TBFLAG_A64, SVEEXC_EL, 2, 2)
 FIELD(TBFLAG_A64, VL, 4, 4)
 FIELD(TBFLAG_A64, PAUTH_ACTIVE, 8, 1)
 FIELD(TBFLAG_A64, BT, 9, 1)
-FIELD(TBFLAG_A64, BTYPE, 10, 2)         /* Not cached. */
+/* formerly BTYPE, can be reused */
 FIELD(TBFLAG_A64, TBID, 12, 2)
 FIELD(TBFLAG_A64, UNPRIV, 14, 1)
 FIELD(TBFLAG_A64, ATA, 15, 1)
@@ -2612,6 +2615,7 @@ FIELD(TBFLAG_A64, FPMR_EL, 45, 2)
 FIELD(TBFLAG_A64, MTE_STORE_ONLY, 47, 1)
 FIELD(TBFLAG_A64, MTE0_STORE_ONLY, 48, 1)
 FIELD(TBFLAG_A64, MTX, 49, 2)
+FIELD(TBFLAG_A64, BTYPE, 51, 3)         /* Not cached. */
 
 /*
  * Helpers for using the above. Note that only the A64 accessors use
-- 
2.54.0 (Apple Git-157)


