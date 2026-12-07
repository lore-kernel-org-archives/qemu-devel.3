Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37746606A321
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wjsota.com header.i=@wjsota.com header.a=rsa-sha256 header.s=sig1 header.b=en8Ec5QH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaccq-0003oe-0j; Mon, 07 Dec 2026 12:35:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <root@wjsota.com>) id 1xaccn-0003nH-H9
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 12:35:41 -0500
Received: from qs-2005j-snip6-1.eps.apple.com ([2a01:b747:3006:205::5e]
 helo=outbound.qs.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <root@wjsota.com>) id 1xaccl-00032W-Of
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 12:35:41 -0500
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-east-2d-60-percent-9 (Postfix) with ESMTPS id
 B219B300113F; Mon, 07 Dec 2026 17:35:35 +0000 (UTC)
X-ICL-RepId: 01a25193-44f3-7124-80ef-52e5ef80760f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wjsota.com; s=sig1;
 t=1796664936; x=1828200936; bh=v9SN5dX6I0As8xhlylCGH9H/sU72xXu9zIwkN7WC5fI=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=en8Ec5QHEMCg9GNXfgBsEkxgrwuFeyCHfczulHcu6jdK7h5e4ADEAmntIEdJtVRa7KRpTG8Ll5+tV3BYsDhcuxl9h1wacxSpKbb+sFBf2DstUY853/jzKAPMqjFT1gQIPHUyF2IjyoUGwpNm5fI+S22NDGbuQBOm6FpVp4Kr6CSDTBDmoNt2QGt73NYXHrb9rk633TFysD5dXecKd2//BbJLDLl8egR005seIBVILopd9liM5dqu0NpZ7zZh8mWgAfIyzf1z7xaUeo8D3xE9TLAYAHThuaYotro8foXWUx2DKpH24Sb11ewW1kUkvKD4hRZltFtIcas1zsWrqiVlcg==
mail-alias-created-date: 1720232268917
Received: from localhost.localdomain (unknown [17.57.155.37])
 by p00-icloudmta-asmtp-us-east-2d-60-percent-9 (Postfix) with ESMTPSA id
 AE88B30000C9; Mon, 07 Dec 2026 17:35:33 +0000 (UTC)
From: Solomon Tan <root@wjsota.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	peter.maydell@linaro.org
Subject: [PATCH] target/arm: Make FMAXP,
 FMINP UNDEF when SVE2 is not implemented
Date: Tue,  8 Dec 2026 01:35:29 +0800
Message-ID: <20261207173529.4422-1-root@wjsota.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX8Qu4Vuw+YnVz
 PLpc1trMVjSYaixHhkl5+kaByrkNRcO4+H0wV19QIzcWodGpRYBupeUHFBQzu3VeLER+qdwog4I
 cmtIg6fcC+rz0s7qr+J1yz16An/4T5U=
X-Authority-Info-Out: v=2.4 cv=OKuyTiaB c=1 sm=1 tr=0 ts=6b16ee67
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=51JdnUhQRHFq8RItG6ly:22 a=H7SFQoNpLJNAuO5utOd4:22 a=XI2LJoe-AAAA:8
 a=zpMApljxkCLWFBVQexsA:9 a=IgFQe91_eF0xoVkNZwME:22
X-Proofpoint-ORIG-GUID: IU3gzjMLhpRNC1cB_lMZfpUbBWCCKDMZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXw3aXjL08QtnZ
 IVSNXd7vrdo3vCvGyIdZFBFb0V6CLC+jqKG95oa+ubFtKkGZlD20MGMnzZ5DQ0R0iHlIuHRu2kA
 +UWpG9mJqOJIRJhECHmxjDesRJ1af2XkXJ91xBEbE5n28y39UUA05UMj6QTvC0ylNg7WJFWvMfg
 l4/7oEyUPPDsy39dCnYqTe8jIiOH5+qVskNAr+h/y74geufGqfO12iacSeZlRbiOrAnE19J+M9f
 r0J/B7YCMeO4ZvXNl8jvq5gKAAcqHdeP2kpLvVm2LnROhjTj7eyNa6VP7cpqprZ0tJNoWeTIGQW
 3x7BEyI51xDhN7zlLxWkGgFQVvI9W5NvIN3xHIObva9Np+kwVspE/93ZwfwDSw=
X-Proofpoint-GUID: IU3gzjMLhpRNC1cB_lMZfpUbBWCCKDMZ
X-JNJ: AAAAAAABFCh4ro1o2aLcwmLVQfNEF953VLkWjzdzk5xM9R1b3DGV44tYXn4TNoUMWRFHMz
 G84Q/l+pTVYDKDQsjKrVpB4gnWN7q2I3STS/QCbiL5NKjiCLLK6EHl1ivPXGlKIfRlhX4x
 VflhRj57AOzHgK5I3MpIpPal35tvQzkT1ErK8Zw+XI11PYxrtjyAtcfFiuS0NXuMQvM8zw
 7Rd+hGgAMXUJMCx7SmErgqYCz/pX1ECD1kpFEXFD4C+GeSAfl6x+zQRCZEUpZyQLWTtl2J
 tur2Ngg4PcEnU0xQYgG1zEfdlrgSGwQTwYvgrj9baOAT3eefqT6fTLRDooDNq7rpa17xCx
 uPnF5MHz5kgO5IsxR7H8E8e3vT6fB9flxdKZ670avFbxK5CiA2NPFx2TvPtB80+T5kzVkb
 mvu50Mploalml0MnZQAAF6kpmdOrLzW7vaBVdA/9DLI9Cai6Cukb9VkgEYf2y253xoV3EX
 QZa7staG/dexVUoHbd293x5QOcK8R12k65pB1UcKCeqDH24QQk+5Oppvhl+EjMKghegX+k
 LURtGdlevv33/QjfX/NPn1Z08o8K6EU02uxvUdikIejgRPKFIJAx2EaI77Dkxucm+a3hMB
 1RXNh7V1kGIvyo8KYztbM75zOiWXzcjYaiBzEYMzhqRZVZ8saBNcfwD2g5hrW+6rcjRPPn
 jArEs7tQtSDPZy2c2tnBKvolbHX1T5TRXA2DkuYD7BWD6UWeCrV02TwlGNpmlyfTa12fGy
 S2CtZBTAbSAzHJRuqZwPZsexLTDq1Ql1MnObgRpoikmRRtgveM7ACf1VrID673KOhLbFAO
 Ei4xmI/S9A1G5nV1vux1QF5y8H+IWBluokvo0YOZK9RhksDB6rm/9XNHwspfEykAzogQQp
 fNI7IKxR5koz0cmrvMhqOjTSNFYQp1yZy9oNUet/drTkR8X9z+U4MNgPRsdxOKy5UFQXer
 Egiqa1tjwTbZm1RVChVi7Zjz4iAR7DQBP0eP/HE/4HPgpXyoM4KEhdgJ/G/EP3AqmVHsAo
 8bV+VAahsZN+2vDEQys6suwXmth56VzHG3xe9CdvXC47qxvR95AJaGlDGl6ZvAagIMp3KA
 UXgUZkZowKdzCCb2vcg0yjd4jTOreVJCdJzjo2Q99E4tyH42Lxq/Gna7s6PwVu+H7GWf/Y
 zyp8ahfXHVYjgiXGB+FOriuweIUNyutrM5wZZL+/aH5VmJ
Received-SPF: pass client-ip=2a01:b747:3006:205::5e;
 envelope-from=root@wjsota.com; helo=outbound.qs.icloud.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

According to the Arm A-profile A64 Instruction Set Architecture,
the SVE2 FMAXP and FMINP instructions should be decoded as UNDEF if
neither FEAT_SVE2 nor FEAT_SME is implemented.

The feature test for these two became aa64_sme_or_sve when
DO_ZPZZ_AH_FP was removed. FADDP, FMAXNMP and FMINNMP next to them
still use aa64_sme_or_sve2.

Fixes: cc80ed3524824 ("target/arm: Remove DO_ZPZZ_AH_FP from translate-sme.c")
Signed-off-by: Solomon Tan <root@wjsota.com>
---
 target/arm/tcg/translate-sve.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/translate-sve.c b/target/arm/tcg/translate-sve.c
index 10375577b1..4dc2bbed0a 100644
--- a/target/arm/tcg/translate-sve.c
+++ b/target/arm/tcg/translate-sve.c
@@ -8158,7 +8158,7 @@ static gen_helper_gvec_4_ptr * const sve_fmaxp_zpzz_fns[4][2] = {
     { gen_helper_sve2_fmaxp_zpzz_s, gen_helper_sve2_ah_fmaxp_zpzz_s },
     { gen_helper_sve2_fmaxp_zpzz_d, gen_helper_sve2_ah_fmaxp_zpzz_d },
 };
-TRANS_FEAT(FMAXP, aa64_sme_or_sve, gen_gvec_fpst_arg_zpzz,
+TRANS_FEAT(FMAXP, aa64_sme_or_sve2, gen_gvec_fpst_arg_zpzz,
            sve_fmaxp_zpzz_fns[a->esz][s->fpcr_ah], a)
 
 static gen_helper_gvec_4_ptr * const sve_fminp_zpzz_fns[4][2] = {
@@ -8167,7 +8167,7 @@ static gen_helper_gvec_4_ptr * const sve_fminp_zpzz_fns[4][2] = {
     { gen_helper_sve2_fminp_zpzz_s, gen_helper_sve2_ah_fminp_zpzz_s },
     { gen_helper_sve2_fminp_zpzz_d, gen_helper_sve2_ah_fminp_zpzz_d },
 };
-TRANS_FEAT(FMINP, aa64_sme_or_sve, gen_gvec_fpst_arg_zpzz,
+TRANS_FEAT(FMINP, aa64_sme_or_sve2, gen_gvec_fpst_arg_zpzz,
            sve_fminp_zpzz_fns[a->esz][s->fpcr_ah], a)
 
 static bool do_fmmla(DisasContext *s, arg_rrrr_esz *a,

base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
-- 
2.54.0 (Apple Git-157)


