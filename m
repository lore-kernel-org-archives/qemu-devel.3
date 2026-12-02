Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736E3606A325
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 00:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtRJ/+M+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=THFerEcJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYYUR-0003r0-5y; Tue, 01 Dec 2026 19:46:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYYUP-0003qW-Rw
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 19:46:29 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYYUM-0006tn-6r
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 19:46:28 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1NVj2G4073837
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 00:46:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=+b+JIyW4Due
 L0tOPBCy02ZhYR2FibcGnnj4HTtpFimM=; b=LtRJ/+M+U47aKJfKdSSKBtwgWad
 sF1THPtgkFCzSE/dnk26xkhtdOC5utMImJVb/Olp1T+B9ZlzWRvJ+e6fPvmBNhRj
 0V1dKFg+fdgw8w67WQ3MCRXtkBWiJgNVvYqmyqPvGCRIAQ/mPxkDRsFyV35gcGF7
 ugOmfB5EzzCE0oCJf28AEzzLDTmVhY3KoPGtxVw/MoH/AuAmTLOjMk8je9RXbj1O
 1xeoundNy30q9RzcLiDLbL8wZ5C2W/bvyvdX+Uowj/M5NOeAWzrYMfdnmhjs9k48
 IbywmN17CpaAwCWwKo/Pkwj/dKQdyxOjBKPxC22IfB2A+1UfrWsY2Oa8DYw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4ky907f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:46:24 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso2426284a91.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 16:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796172384; x=1796777184; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+b+JIyW4DueL0tOPBCy02ZhYR2FibcGnnj4HTtpFimM=;
 b=THFerEcJybvVMRR7qJOaj7hLfPQ/2AUEM4cdDSRzKfAGYxLPgKtK/iokDFlDptziDS
 +eFg7AFLU2pXkr31zSD1AQm91eHagiVGSLoFzdPxDeag1iM013GGIwD40gMIm95woO+g
 OKWRgAgT8K4hEa4Rl3thCj+F7D12FnFccYfM9MpUhzP8KuvcqNTv32pNiOGN46bxXsCT
 m1CHvvIOl7xiowrHMys2+EscAc2dP6t9QLE7a13l/0kDQAFq7h6vYQCgWX/f2vj3SZWz
 rGiXSIWZkVCySOHVE5Ow7meGmqOF3/f4XB9Vwheli7y3MtHY5MylMbOezu35AUnMFXfi
 +H4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796172384; x=1796777184;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+b+JIyW4DueL0tOPBCy02ZhYR2FibcGnnj4HTtpFimM=;
 b=AERQ9N5MFCYaH3yCsquLCzroZZJEjSF8fi3YIVv7qDKb9C5omlvMlTIEolBLpK/orW
 8VwIzrUEqt8/4DXV2iSGJ/gjZbZqgKKlQKDfBMJXdALzYZ2AYCSI7Ddr18oDuWDFcP2E
 FzVtryQJ0iXYimIToRXvj+W6r4LlOreQD4u/Q793OYmRTU+TtlJr8yFwZhk15qhr4bkt
 LerlzBIFrltDSiqIBAkEUkoaZv8iw8aoNweQRp/q736tSCyDEVMcs/qCr07c40JZCIdc
 4gIkd9PAGKpKPeZb+WOQ2+LTjBXpY/L9+LO2EMlTHKTr+Z658lejyDLYPH7GaOdnmktE
 r0fw==
X-Gm-Message-State: APuU4Z+/hbwzJf0c2L9aIr1otveBR6fkW3xksVURTjb+hwEn0muAIhxX
 mxfASWtf/TDDx7Lop8CGYS5BD8skRWbYxIG6cNnGAWaCGkCIQBAMjPGB7EjRcyMfLH8Efv6epZw
 CuykOFYjXg78FRhsnMUpmQxvRMiIn7gYbDnAX86YnJaj5pX7klBJ9ISSV9mongsU1KQ==
X-Gm-Gg: AZFdTZc5uH66E9OIMQ/0+rBbBl/g2B3Saz1+9DV1Se+qGxyFdGztPM7zh8jj+mdrDwW
 /C3fG0KQE5q4ecICgdW0TxhQ3ZjqpIg+coK0UAei5wukxJNRrhkwY5fmQIb/RmaWVNa2n3qWczu
 ZMsB/Kylk5a2ouwa355nzkLCDhlsykSp4pJcOs/frdMydKB4rvxZ56e9uVO1kGEP/3h007UaaDP
 UkyJjfcYeSU5p9MDq61B45LTMGZUSanliiQnayYZhJsrGhgoKr/fHjP/xQ04IW65SErBCR5xn4a
 bGA5QF2AnxEQPAO5YFhfxRORPZWuvx1msiE2qgsa+C5ilIjRrkBzgVcccA53xyG73WTlTR9Np5U
 Y0wGKXoRibPqoe41HO3AMP0ppVJA3S98VkNKiOqdYQ/f1K8YcjqUfdqxLGxBFvEhnQmqUUXhu29
 ImRBkAOtwWwOyTah19j7ImCPe+PaXAyX1y45ra
X-Received: by 2002:a17:90b:6c6:b0:3b5:32db:12a with SMTP id
 98e67ed59e1d1-3b532db0513mr17965068a91.19.1796172383476; 
 Tue, 01 Dec 2026 16:46:23 -0800 (PST)
X-Received: by 2002:a17:90b:6c6:b0:3b5:32db:12a with SMTP id
 98e67ed59e1d1-3b532db0513mr17965047a91.19.1796172382915; 
 Tue, 01 Dec 2026 16:46:22 -0800 (PST)
Received: from pc.taild8403c.ts.net (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b217a5bsm29510776a91.0.2026.12.01.16.46.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 16:46:22 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org, peter.maydell@linaro.org,
 richard.henderson@linaro.org, pbonzini@redhat.com, stefanha@redhat.com
Cc: pierrick.bouvier@oss.qualcomm.com
Subject: [PULL 1/1] meson.build: windows-arm64 build fix,
 use _setjmpex instead of (removed) __mingw_setjmp
Date: Tue,  1 Dec 2026 17:46:03 -0700
Message-ID: <20261202004603.2002932-2-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202004603.2002932-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261202004603.2002932-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0f6a60 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=NEAV23lmAAAA:8
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=rKrTJiUdjvPNUgpcW0gA:9 a=mQ_c8vxmzFEMiUWkPHU9:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwMiBTYWx0ZWRfX/A5ppeYDglaY
 Y0up4ZRIJ9uNKw/nPMQFePgG6OH04hpMOuKPNAnCoqMVQ5b0AAuqP0z2PUcoa5hm0X5jxEDgl0y
 NGA/4MndbDxU20hxUel/T6bOi9PKlLw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwMiBTYWx0ZWRfXyK/7n+UG60Bn
 j68vMEQlZTSPIuOvAlIzvJeDccQiPOIDwuIdnVVRsWjQWbQF44hP8nMmiHoi0FAVIQ3mDH1VPkp
 E+RFBFyf8hnr/R/thEaily7PHSBG2y7Vh/DHMH2l1wEqv9Umoi0OXol1ePs7V+2xC8NCpAa8OGx
 rJOsWEYBhUiIj9sna6YmyfWo9dYJYPMxAnhiffHvKGtqH9KoS9MuiNbWgqsltoqugVqyygIGAwo
 cvgwmEVXJXpg1OjvZBBiOeYgF/UMwXlnYuGVvGyUVuwJpX8t+hWPp/MPdPURHlyXQmY1q26D5Bk
 PfHV6N6IgSR2NTM8o2J5J0W/NmLXqNJmfFkofTQGhXq8tB6+XfIFcULzUrtvBN5G72DKl9sjeAQ
 P0gRJ08WO0ur8mdCb3NoK4U406DUclxWeP8UJH+6BP3DK9iha0BFq4U55aKt3VBQz7SMQbxh5UY
 6pm+Aiu5HPosvMW8TaA==
X-Proofpoint-ORIG-GUID: tbwcTR7CUIGP8GTUDZzmGdz8zojkd8i-
X-Proofpoint-GUID: tbwcTR7CUIGP8GTUDZzmGdz8zojkd8i-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020002
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mingw-w64 removed __mingw_setjmp for aarch64, as its usage was
replaced by _setjmpex, which has the same functionality:
https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573b7d114a93af1

This change reached MSYS2 with toolchain update a few days ago,
mingw-w64-clang-aarch64-crt14.0.0.r757.g7dceb7d77, and configure now
fails on windows-arm64:

  ld.lld: error: undefined symbol: __mingw_setjmp
  ../meson.build:3226:4: ERROR: Problem encountered: mingw must provide
  setjmp/longjmp for windows-arm64

_setjmpex is provided by the Windows CRT, so this works with
both older and newer mingw-w64 versions.

Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5052
Link: https://lore.kernel.org/qemu-devel/20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 include/system/os-win32.h | 14 ++++++++------
 meson.build               |  6 +++---
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/include/system/os-win32.h b/include/system/os-win32.h
index 22d72babdf4..f3896763cdd 100644
--- a/include/system/os-win32.h
+++ b/include/system/os-win32.h
@@ -56,19 +56,21 @@ extern "C" {
 /*
  * On windows-arm64, setjmp is available in only one variant, and longjmp always
  * does stack unwinding. This crash with generated code.
- * Thus, we use another implementation of setjmp (not windows one), coming from
+ * Thus, we use another implementation of longjmp (not windows one), coming from
  * mingw, which never performs stack unwinding.
+ *
+ * mingw used to provide __mingw_setjmp, but it was removed in favor of
+ * _setjmpex(env, NULL):
+ * https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573b7d114a93af1
  */
 #undef setjmp
 #undef longjmp
 /*
- * These functions are not declared in setjmp.h because __aarch64__ defines
- * setjmp to _setjmpex instead. However, they are still defined in libmingwex.a,
- * which gets linked automatically.
+ * __mingw_longjmp is not always declared in setjmp.h, but it is defined in
+ * libmingwex.a, which gets linked automatically.
  */
-int __mingw_setjmp(jmp_buf);
 void __attribute__((noreturn)) __mingw_longjmp(jmp_buf, int);
-#define setjmp(env) __mingw_setjmp(env)
+#define setjmp(env) _setjmpex(env, NULL)
 #define longjmp(env, val) __mingw_longjmp(env, val)
 #elif defined(_WIN64)
 /*
diff --git a/meson.build b/meson.build
index f8dd3926dd8..35e10d8cf10 100644
--- a/meson.build
+++ b/meson.build
@@ -3209,15 +3209,15 @@ endif
 if host_os == 'windows'
   mingw_has_setjmp_longjmp = cc.links('''
     #include <setjmp.h>
+    #include <stddef.h>
     int main(void) {
       /*
-       * These functions are not available in setjmp header, but may be
+       * __mingw_longjmp is not always declared in setjmp header, but may be
        * available at link time, from libmingwex.a.
        */
-      extern int __mingw_setjmp(jmp_buf);
       extern void __attribute__((noreturn)) __mingw_longjmp(jmp_buf, int);
       jmp_buf env;
-      __mingw_setjmp(env);
+      _setjmpex(env, NULL);
       __mingw_longjmp(env, 0);
     }
   ''', name: 'mingw setjmp and longjmp')
-- 
2.47.3


