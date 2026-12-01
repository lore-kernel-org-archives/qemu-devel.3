Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A6A606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=bzvhf/Qp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBNW-0000nG-Qg; Mon, 30 Nov 2026 19:05:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMS-0000Ua-EB
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:44 -0500
Received: from ci-2006i-snip6-1.eps.apple.com ([2a01:b747:3005:201::54]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBMQ-0001jk-KH
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:04:44 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPS id
 59E6D18004CB; Tue, 01 Dec 2026 00:04:38 +0000 (UTC)
X-ICL-RepId: 01a22eea-eef5-76fd-9a10-eabf659cf14d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796083480; x=1827619480;
 bh=tXgcgzst5hhGyoUu3mVixSUI+xgnQTTLwWJ/LNce+Xs=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=bzvhf/QpZv2KFGL3B1IA3XbINyiCcsBggcxGzMJSQrOoViVcV8IobDfBjIjaGV7zqZcL77R3mb8H9377vPXKt74DNh6jGzXMkUsl18MaH1jl1H1sEFiOcog5i3WY51VAlkmUi6oF+85BLlS+QEdkWc8ky4eUiWm+XVKWe9fe38WbuUE6uRATIENBJd7iTiH9N6j4hPAr08VvOvM43f9UQ3CcKGYcwo93nx3tz1zEyY/CzyuTK+7NeGBricNulNiGDGMnocPIm2Q573VRMb/y3FypkbqIHGuAkr8qVee6kX5KJYy4f07zKiJz5zFfbtrTxLKhcJh4W4Qr943s8yqrxA==
mail-alias-created-date: 1752046281608
Received: from localhost.localdomain (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-20-percent-0 (Postfix) with ESMTPSA id
 7862F1800153; Tue, 01 Dec 2026 00:04:36 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [RFC PATCH 06/11] target/arm: translate-a64: set btype on returns
Date: Tue,  1 Dec 2026 01:04:21 +0100
Message-ID: <20261201000426.84449-7-mohamed@unpredictable.fr>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201000426.84449-1-mohamed@unpredictable.fr>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfXzCpKG6L4gdTc
 0UsVyTw6qxsd9K6bQBUaszWlxGXiBk+c/cD9x3U0GdVx4hf2svDiISxOCljExFBQLMYpv+QNiZo
 bGGHkPJgHSmct7GXX7wmwu2EQ2uoDqs=
X-Authority-Info-Out: v=2.4 cv=WLfqzXsR c=1 sm=1 tr=0 ts=6b0e0f17
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=M9Sav1zvfn_GK7Wt-FcF:22 a=KKAkSRfTAAAA:8
 a=CyOuGQX7Zto5d_FOwEkA:9 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfX/yW3SDET95Cs
 GjvKKz52N94RVt7cYgUBPnfhQeDqk28Epl8j3Rq7l8wKaa5DBDu9pbl2e2jMleXCjBo7YlQe5ER
 3d+Rf+6QDeiqipjArP5eZvtcwEWq1iBV2JVrYNtIS/w6CDaJV8MoLu6PMdX595190T128gcjHXD
 sSSeS6hlQc64UtKXJGjG2poBbsURd0X+h3nQI9IXRkhCKFoSTBbksVbGHmBzynIptmfNCT/H7hf
 9P+vYzOTRIMN+mIbJYJcJAi4okeHhUBTR+koBzPRj5yj6qnYlMvfi6eT/9lGscfwsuQL37gYoiS
 vsWw3WT62vqZ2RVVbOuNxVNGfQZ17+66Ox6GIidiUu80wtAeL93xL57OZkEgPU=
X-Proofpoint-GUID: DJ0IGVqr1MDhRJ3Ohe5s2ArSj7be6-9v
X-Proofpoint-ORIG-GUID: DJ0IGVqr1MDhRJ3Ohe5s2ArSj7be6-9v
X-JNJ: AAAAAAAB3P0ciryQ6jhtSdF5NiaBXMp4uZdN7vHmigLmxyG+tM09TzRSq1Alppu7PxTF9u
 xvA4ueL8BK9s2oJWmFzS0vc2Yfa44gr2XDs0rWwEsQbfnK3tQNIjnP9KzU6Y66CBhaVVWw
 3VWUafXe52GMsVEs5X/mgZVaIr+ieoG35Vc0pYVrvKKgVK9EfIpOkqEChxtFEX4CpNgPUK
 SbKWo9wHYpbUw53QThITCm6wxGZrLKy4NvzVcBrhSYKi6b4NqEIYdora+NWP6kWk9pQqbX
 N64BHL11Sev2KN0S5CpdajFlbRAPyXNHYw1A46n3VxVTmNOcfXgV6RPN+ef5yTNOgRV3TE
 0oELTbxD6woTdjknyIziWV/LB6IUTFSIXnOiMnX/ZHK5CXRZelKTzPJILvfcGXqbwyZ+Ua
 aIrN/gJfam1WhyXy6ObRbRxYWB0dVZ/LG0V5all3iScXlw7ThSP5BUlprgTodpu4+Bzqbn
 r4yoRaVMyiJbvS2RG1Sk0hTBnTqXwocc4ZJnIwL9gGzboUuYBiZdzxaxIpS/kZmlztddq4
 qo8ZQr1HMbRYsqTSKkrmfXMXlv4HcMklD/GjeyDkD22nLI9/KZgz0pqJjTsxRWI3fiYYiW
 aMTR+NW4h8UUbwNx/ibglhS7GzB/8Wf0hZtUWaS55jQXguOcDD2/h0sJmZ+QiD8pDYzRVm
 MsUJ+hImuwwOSeime8SCA9i1/Qom1AqZhh8ROxAHWaldclYBOvmABzUH3auWu69Op70Xd3
 SuRLiUO/hkWQhHPVcJbaN+5wG3+eyvmUXE1hC2Y/Kgw2ke
Received-SPF: pass client-ip=2a01:b747:3005:201::54;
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

FEAT_BTIE introduces 0b100 as the btype on a return.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 2a9fa7c198..7c58cd7d5e 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -1944,6 +1944,13 @@ static void set_btype_for_blr(DisasContext *s)
     }
 }
 
+static void set_btype_for_ret(DisasContext *s)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        set_btype(s, 4);
+    }
+}
+
 static bool trans_BR(DisasContext *s, arg_r *a)
 {
     set_btype_for_br(s, a->rn);
@@ -1970,6 +1977,7 @@ static bool trans_RET(DisasContext *s, arg_r *a)
 {
     TCGv_i64 target = cpu_reg(s, a->rn);
 
+    set_btype_for_ret(s);
     if (s->gcs_en) {
         gen_load_check_gcs_record(s, target, GCS_IT_RET_nPauth, a->rn);
     } else {
@@ -2043,6 +2051,7 @@ static bool trans_RETA(DisasContext *s, arg_reta *a)
         return false;
     }
 
+    set_btype_for_ret(s);
     dst = auth_branch_target(s, cpu_reg(s, 30), cpu_X[31], !a->m);
     if (s->gcs_en) {
         GCSInstructionType it = a->m ? GCS_IT_RET_PauthB : GCS_IT_RET_PauthA;
-- 
2.54.0 (Apple Git-157)


