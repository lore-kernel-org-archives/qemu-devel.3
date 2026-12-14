Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF25606A324
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WzPYHBv0;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GaT57Jn/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdD9w-0005Zu-Rq; Mon, 14 Dec 2026 16:00:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdD9h-0005Ot-NZ
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:00:29 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdD9f-0003B0-A3
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:00:21 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEK9Shf933289
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:00:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=ifU4mRnY+5Ls9LrimoIz4XkpM0vn/90ntpP
 eW702jxI=; b=WzPYHBv0TPzF4eEg2bz5IofLSgFt01VtmkU3/fGew0BM9BpHgKo
 +2Tel+wMvtcjIGMbXMMYCM5V8VVo7JmLt4595Z3YSE2loU3m8xXOYA+KORBK5SeC
 YoyJhjtHaDGy0UNME6qpY2mt/P/WCKKBwm4s4AN5zWzlWwjpA9/uVxJwHEA3O5xc
 sthWdEGlZlQ5VGjMV+iNRMjS55X7K8p9J2jY/KbBvJwpboov+Ig0puS3RtyNgnuF
 KbzkCUlzowS+CNme/tWvDk8ET6yyqhzrvh+YHvYsCv3NvUjaShgUKBDqzdo+j+0X
 DlvpWHn2whND+EY9hImHaAgBEJI/i3Lmg4g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcjgtx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 21:00:11 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b8eb2422e2so1652196a91.3
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 13:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797282011; x=1797886811; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ifU4mRnY+5Ls9LrimoIz4XkpM0vn/90ntpPeW702jxI=;
 b=GaT57Jn/9wClV9GyMqgt6eAr6re9SAZyFfUAoxoiMqCLbWYA0GopvVxhBX77dqoe6C
 9eMVEKOMPhDu13sT+RkiE0NfG94MavpkHpSi/LcsmFf/FrH/UfsSmNwaYe3czl7BQ7cC
 ScJye21dNwteF/fs/LEIP1eSHgm/xFOOGMz/uExikH0FSqgrU9jcUdcBQu0Sv3OYowsg
 RNxEQu2VDGjE/DFeJY4pONKrkn/nFhEDJBsZ6PdCJMwVghG6P+6VHW65X+Jty04ynmxi
 +Oio+eK4yivGFHtAypdiP21IRCr0km49U5MFHuRkbxWyOxEcbDEXa7oG4p6nOX5kw1xw
 ArWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797282011; x=1797886811;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ifU4mRnY+5Ls9LrimoIz4XkpM0vn/90ntpPeW702jxI=;
 b=vyQX4ahbnQgWobm2Nc3P554+To69u1uB0BEUaAA5vQVhDpS6dsbiQMXzOLgO66S9Qt
 yNMxWiAiUqrEpRFqiKO6/9Ju9P96foC2H4Mj/uEjff7yIwJXrvcabIux4Xl87s7QF/WW
 chVzQGxfUC0fCgn9JTfvmcMlVIC5/lb7gu7TN6FGaiGatZRn2zDDaS7Teu78TaPFgww2
 IZ/DuBMZ+WAkT7N9Gpd/1TPoyXPlOhFzniOJXeSU7aDZjmZ+Z2wd8E51fU9CSzyB7mdt
 cCsjxPYKUUrKJ32CGts0CSCEjpNFuwpzxyiVKsxVGzgyBfNvY+aM2QV/l2p9Smp3xbQJ
 RtNQ==
X-Gm-Message-State: AB4q+uGWIN+5u97MCKM26bltcGupvv9UW6xYcfK5PQRhgZHRak5rH2A2
 6zcU1idExAXqshlMGPY0D2tNI3k9+ZJHQaK6uF0ImFVeGc40BbHDN2qRlBJTdxx9EmLmiq3fbsy
 nzKvc8wUs0fD3bZ1oq+tEz+8iClZmldavtpm0eFxAce9XCNxK7KCYe5BP3vmCDqt0+A==
X-Gm-Gg: AZFdTZdWA00a7omhNmzGISoTPH9/Ow4vIenm/2Z+H3GQ0I+bFFIJ5HOE4VoPHBwGVg3
 qXJSHAbNhWnI8+7wo8N4tXoKFGsFzEc2T52ma+gtnC/JfHxtqmC56qvaO+Y4zKNEwsPJuqujapS
 TVIVNqa9XK3gEUuP97r9xsxWYJLqzoHTfU97hmcAk+Zw1wPXobzTbOa/TvaudF/lLHKiHwjFEAJ
 1otfTLW8O0QXxG2BtLKJi8/aJ02zZv5mrFWhSegsZhS3EgUiwoDtobU4Pp3i/kvyBs/FJ/mJi2L
 nM2L7kV7StPJEIbySJ1+d1IX/xvLrRMPB5XDMdWChhDl7L37ovkPEjAUAY18LTMJXDugUmqPtIC
 WkmCWCJcLierNuL96aJYuPeU6r2vORE9uCt2C3K/mdRB0TO2fHrI4EnokNt20HVE+meDur+Gavj
 NKGGyyJfRI43Q+ZITM/8eKcCZ44LiJyZAKGVSO
X-Received: by 2002:a17:90b:180d:b0:3a0:4668:4cb0 with SMTP id
 98e67ed59e1d1-3b8ea012eb9mr5951716a91.47.1797282010628; 
 Mon, 14 Dec 2026 13:00:10 -0800 (PST)
X-Received: by 2002:a17:90b:180d:b0:3a0:4668:4cb0 with SMTP id
 98e67ed59e1d1-3b8ea012eb9mr5951671a91.47.1797282009857; 
 Mon, 14 Dec 2026 13:00:09 -0800 (PST)
Received: from pc.taild8403c.ts.net (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b55a5f7sm1689036a91.2.2026.12.14.13.00.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 13:00:09 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Stefan Weil <sw@weilnetz.de>, Mohamed Mediouni <mohamed@unpredictable.fr>, 
 =?UTF-8?q?Martin=20Storsj=C3=B6?= <martin@martin.st>,
 Richard Henderson <richard.henderson@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH] win32: use __USE_MINGW_SETJMP_NON_SEH instead of overriding
 setjmp/longjmp
Date: Mon, 14 Dec 2026 13:59:41 -0700
Message-ID: <20261214205941.384193-1-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 1PMC0AbTHxo5QtPod_EtcB1GdPAX2ImG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MyBTYWx0ZWRfX5wm1hIURtIVa
 5ayWX/PozICXxAlyRgSzkFc8aAVEL6jFAlJd/QIqMuzeRyJeBLHLjAiCmQZoyLwLnb/MUcFMjLX
 SNkuAUNkHLfWZYvR5xwvevIkph4XgKmpt5DxBfs1ceK+bm86dhe50g75fiYNdHsyMJAuSctJeY0
 cnKthwebJfrYaDFtIo7UmqsL9N7YK4i2ARNIsRiQoRewiyUIhRKaB7mZhSzczkbLc3of6zDo3Zx
 7XhJmoSsbWz3OnE6PN+7CrCUV5X9A91d6b7hI380CgaLBj9y4v+RdrHoAu1dbbOEaoJFY7SeWUZ
 CMENHdWDdWud7Sf+dcUk7kfiQolCesU/zA5Aav2OWo8mfdFCX6D2yj65aOuF1sknx0vN2/nAjru
 y56VkpLn2GYFaYkwBFU7TRcGqhrnngXrvyRiWAyDugRuviW+xerGG6o2ZkPaaknjvcd2JeM/547
 lsUU8WxHrK1AEEZUW6g==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b2058dc cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=NEAV23lmAAAA:8
 a=EUspDBNiAAAA:8 a=l5BSuIbYMq3ps579e34A:9 a=O8hF6Hzn-FEA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 1PMC0AbTHxo5QtPod_EtcB1GdPAX2ImG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MyBTYWx0ZWRfXzqwiSdNrLa7R
 yNQ1QahWTuZWc6vnlbKH36TaMxHGqu5xsmmwYxWEY5tcXv2SB+4qn9dggTzwiOEHgGotSlWuXmC
 EQKXG/AnAoa6XqRBvfzA9EuAKHgNSVQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140083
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QEMU needs setjmp/longjmp that never perform SEH stack unwinding, as
unwinding through generated code crashes. So far, os-win32.h redefined
setjmp (and longjmp on windows-arm64, using __mingw_longjmp) by hand,
and meson.build checked that __mingw_longjmp was available at link time.

mingw-w64 added __USE_MINGW_SETJMP_NON_SEH precisely for this use case
(added in 2023, in v11.0.0):
https://github.com/mingw-w64/mingw-w64/commit/ac7db0d3ff68276d932607a2d88a248572188a10

Define it in osdep.h, right before including setjmp.h, and drop our
own definitions and the configure check.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 include/qemu/osdep.h      | 16 ++++++++++++++--
 include/system/os-win32.h | 30 ------------------------------
 meson.build               | 21 ---------------------
 3 files changed, 14 insertions(+), 53 deletions(-)

diff --git a/include/qemu/osdep.h b/include/qemu/osdep.h
index b27d159d5bb..87fee33ba62 100644
--- a/include/qemu/osdep.h
+++ b/include/qemu/osdep.h
@@ -127,8 +127,20 @@ QEMU_EXTERN_C int daemon(int, int);
 #include <sys/stat.h>
 #include <sys/time.h>
 #include <assert.h>
-/* setjmp must be declared before system/os-win32.h
- * because it is redefined there. */
+/*
+ * setjmp must be declared before system/os-win32.h
+ * because sigsetjmp is defined in terms of it there.
+ */
+#ifdef _WIN32
+/*
+ * setjmp/longjmp must not perform SEH stack unwinding, which crashes when
+ * jumping out of generated code (windows-arm64 longjmp always unwinds
+ * otherwise). This makes mingw setjmp.h use _setjmp/_setjmpex(buf, NULL)
+ * and __mingw_longjmp where needed.
+ * https://github.com/mingw-w64/mingw-w64/commit/ac7db0d3ff68276d932607a2d88a248572188a10
+ */
+#define __USE_MINGW_SETJMP_NON_SEH
+#endif
 #include <setjmp.h>
 #include <signal.h>
 
diff --git a/include/system/os-win32.h b/include/system/os-win32.h
index f3896763cdd..b914c894354 100644
--- a/include/system/os-win32.h
+++ b/include/system/os-win32.h
@@ -52,36 +52,6 @@ typedef struct sockaddr_un {
 extern "C" {
 #endif
 
-#if defined(__aarch64__)
-/*
- * On windows-arm64, setjmp is available in only one variant, and longjmp always
- * does stack unwinding. This crash with generated code.
- * Thus, we use another implementation of longjmp (not windows one), coming from
- * mingw, which never performs stack unwinding.
- *
- * mingw used to provide __mingw_setjmp, but it was removed in favor of
- * _setjmpex(env, NULL):
- * https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573b7d114a93af1
- */
-#undef setjmp
-#undef longjmp
-/*
- * __mingw_longjmp is not always declared in setjmp.h, but it is defined in
- * libmingwex.a, which gets linked automatically.
- */
-void __attribute__((noreturn)) __mingw_longjmp(jmp_buf, int);
-#define setjmp(env) _setjmpex(env, NULL)
-#define longjmp(env, val) __mingw_longjmp(env, val)
-#elif defined(_WIN64)
-/*
- * On windows-x64, setjmp is implemented by _setjmp which needs a second parameter.
- * If this parameter is NULL, longjump does no stack unwinding.
- * That is what we need for QEMU. Passing the value of register rsp (default)
- * lets longjmp try a stack unwinding which will crash with generated code.
- */
-# undef setjmp
-# define setjmp(env) _setjmp(env, NULL)
-#endif /* __aarch64__ */
 /* QEMU uses sigsetjmp()/siglongjmp() as the portable way to specify
  * "longjmp and don't touch the signal masks". Since we know that the
  * savemask parameter will always be zero we can safely define these
diff --git a/meson.build b/meson.build
index 35e10d8cf10..3b1ba2d51a1 100644
--- a/meson.build
+++ b/meson.build
@@ -3206,27 +3206,6 @@ if spice.found()
     cc.has_function('spice_qxl_gl_scanout2', dependencies: spice))
 endif
 
-if host_os == 'windows'
-  mingw_has_setjmp_longjmp = cc.links('''
-    #include <setjmp.h>
-    #include <stddef.h>
-    int main(void) {
-      /*
-       * __mingw_longjmp is not always declared in setjmp header, but may be
-       * available at link time, from libmingwex.a.
-       */
-      extern void __attribute__((noreturn)) __mingw_longjmp(jmp_buf, int);
-      jmp_buf env;
-      _setjmpex(env, NULL);
-      __mingw_longjmp(env, 0);
-    }
-  ''', name: 'mingw setjmp and longjmp')
-
-  if cpu == 'aarch64' and not mingw_has_setjmp_longjmp
-    error('mingw must provide setjmp/longjmp for windows-arm64')
-  endif
-endif
-
 # Detect if ConvertStringToBSTR has been defined in _com_util namespace
 if host_os == 'windows' and 'cpp' in all_languages
   has_convert_string_to_bstr = cxx.links('''
-- 
2.53.0


