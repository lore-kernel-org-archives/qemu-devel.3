Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25C1606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d1HM4NGX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Txg0zssq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9bT-0007ai-R0; Mon, 30 Nov 2026 17:12:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY9bP-0007aD-KN
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:12:04 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY9bM-0003KG-Ho
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:12:02 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQ97r3467225
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:11:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=oHarSuzgknQZdYZQeqC/IQGRlKgAEocM22+
 0znyYx1Y=; b=d1HM4NGXQ6VHOb0hY3/1xLJaxxIVb608c4PbpeGUJwOsOst2AMC
 UUr/yL27KW8WCha3Yd4Tii4dDFDCppz3xjHktRYSvS1eohE064nQemFM/8nHFAUp
 e49l2ai1nrsRWPjhlHhSbX39/8Ae6NyJs1jnFbW2nSVkrj8dVweRzb7E7HTLMLZW
 iWFcODM/k6r4RwFt9YfAs2sucSCcqiTMb2JpfxpaVZj+V83A090iPikN+Jfb3RPS
 SARGEWZv9OWJl9vt1ps3JE9bHj5RLEyoAoGp/6oRuwgmugcFK+Yh6dY7nUElXYVI
 6qZGmzKTjGK4mSCuh67sTjse5ja2Q6GxkYw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgrgbn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:11:57 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8b6463f95a4so8560459b3a.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 14:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796076717; x=1796681517; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oHarSuzgknQZdYZQeqC/IQGRlKgAEocM22+0znyYx1Y=;
 b=Txg0zssqoWSdm1zFWdmwv+Ld3BG24VIXbIQdu+6MJ0nVX0MvWGCWvQFbX7CAK/1CDY
 DgnP53XSD2KIF4FAGDASCAN0PdxMBysYewfKhVIPFu72GRp4pZXuVBy5s0o3kJ/omOPa
 erpDKX2f6fOVldiOXwnO+iW8ssjPZam5WeDvzw0DtwB9hAdvSl7nbI+IfIAEHFVe29HQ
 +3bfiNwLMNu44ZEJ5ObpQ9asDrMc+d0rX5aJ3eq2+2McbSvx9mBsRpZUAtedq3nWmZF3
 x4sOkgh8i6R4a9wwj0faRoA9XO6P3y6LnSJBget3oKVIedKzu1+R72mujnYcsruotipH
 gMXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796076717; x=1796681517;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oHarSuzgknQZdYZQeqC/IQGRlKgAEocM22+0znyYx1Y=;
 b=nSxwrz4YThK2qtZsK3PQbK8qLjZaP+mkJ/ZvX+cDh1WWPOwSF4GuL0aIlvbw9Xt9jv
 Xw3G7SoG+IJF/fFgbJmJEg8I90wikiCc1+GgdcZfbnb2i8/1VylOdo252aOEisCQW6GA
 DpV71RSLBErLVOQHmzXsQh3qDA9SqW0EmRc2/ICNFrKN3QvYiW0bzIPBshhT4ybGUO5y
 w/MhiaVTmXVUkimqIwq7hqxeXOJmeA/akvMkeFjsbVOYfD1FEGhxezoRuIwqnNIT/EgY
 xxThK0GBnOvMri4LgMfcRaqAY5DLVrTaoqyf+Sfm4e+0MH/lInFxCAY0RpLK3jiiX5tu
 LuGQ==
X-Gm-Message-State: APuU4Z8exRi+Ckkr8QJFeuYRNWoczr39wCGKffdsZEi0WB7aodgUzd7G
 cG+5d/q1jdSNKBbAUDgPLmpTNtoxxuqSHkCHc4wVFSBowXmQSMSjHOO04ljcCipdbTOiKhq4Klc
 XOExn9gE646EhlIkRqPW5HIqJsvMtqfL9nMnijForczuYiBa8MzYneBTw5Dbu8dtWUw==
X-Gm-Gg: AZFdTZfbP4Xs+8H78mSMJrPDka9HI9/fKR2I4NvgmIriaJCvv1BlETE8Eh26iYD0fyh
 6Gh+ppGcu2gRqO1a1M1vskIDCvJHFpisd3Nu/CMLkZzI/WK5BsPy0nWs/x9byJ5Y6k1NfvelNkF
 /3+w5X6HYd2ytB7Nte9TCsFu95TTp/UqJ269kGkz+686M6k3PfuQInScoiOYmvHJWdfFbfo6597
 qd4w7RBF9aWFnUcg/z5pcIEPdxleX79sfTpq93K5t84xSEf/8tjQCPzymT3IyqvpEDQzKzDzU/s
 XBpEaXyrJVL5Ll/qB0CKMHg/+fCTQJRc6oZrnA4wA+T4n7FIUSLAekjuk5QnhpwsYND9jl+q2la
 tlbYuOGpedj07p1OwkTHvtKjtFIHxf5YMYPi+N9waV+ciKMV/krBcl1azpoJ3C6Y9jWCWxesWAU
 EtM1ILV6rIWHXzQCEtZ0osRGQ0nCFzDztYiu/s
X-Received: by 2002:a05:6a00:18a0:b0:8a0:76ea:36e0 with SMTP id
 d2e1a72fcca58-8c87cc45db1mr32200667b3a.40.1796076716562; 
 Mon, 30 Nov 2026 14:11:56 -0800 (PST)
X-Received: by 2002:a05:6a00:18a0:b0:8a0:76ea:36e0 with SMTP id
 d2e1a72fcca58-8c87cc45db1mr32200645b3a.40.1796076716072; 
 Mon, 30 Nov 2026 14:11:56 -0800 (PST)
Received: from pc.taild8403c.ts.net (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87285c228sm18322595b3a.10.2026.11.30.14.11.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 14:11:55 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Stefan Weil <sw@weilnetz.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH] meson.build: windows-arm64 build fix,
 use _setjmpex instead of (removed) __mingw_setjmp
Date: Mon, 30 Nov 2026 15:11:53 -0700
Message-ID: <20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OSBTYWx0ZWRfX6plZpmRPRTTs
 4c9YDZqXwBOJRX4VAD1V0FHaoRPBS1YPWxlZ78aMOotH1Hbz3yJa8csjDuabZBe1QQU2WSBsh1r
 Fw+5ESBtLA7No5VCYldafv300Qy/9uig086DY/JpC7ZQDrYcNoEvKfXgvAXHjHWHGoLaENcfEe0
 ZVvJdNwYeRtSxiLz1DI7gU83yeiOgV4LYBLcUvS4bGSRUShY+pmQte7D3Zq2Rx/LrBpbVdm8JTf
 OUxTZ3PPsVspiKtAIPBUG/7Gqn4TMXFQ0vIKGjAyxMEoLQC7R9m4YJdW+ChBTdcIoXOzNS7R3fU
 h1biA0DGfyjgoda+na3HAgxeM7oZMgoMYU7xhi3QQ56/Q6R8vKNiat9aHUVFS+Ph19eebsIdG2V
 4uka/i66JJMcgDvhaaGgwxJ8s9sbMuzly7GczWn5r5IN5uu0pT8fQ3GXAgWaLFP5AzuYRsM5pWW
 eU8mRMKylJmvK/ISC+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OSBTYWx0ZWRfX0hvl6eOjH+jS
 owjNQ2KMciQN9swQjGdg7BMZ5xyDPAed1/VzoAfXzyvBxtjn3a7qSPjQbUJZ/N+gOYBT0yyK4kK
 NvLC2UxawWrjHdMrgTAlEfgOao4zXoM=
X-Proofpoint-GUID: ev2OqItwDh7Ug8gNHNQzSObk6PYhFLXh
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0df4ad cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=NEAV23lmAAAA:8
 a=EUspDBNiAAAA:8 a=rKrTJiUdjvPNUgpcW0gA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: ev2OqItwDh7Ug8gNHNQzSObk6PYhFLXh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300089
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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


