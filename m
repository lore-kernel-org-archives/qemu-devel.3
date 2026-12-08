Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101F7606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c5c11qvp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkqHRShw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb03d-00015L-NM; Tue, 08 Dec 2026 13:36:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03X-0000zf-RS
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:51 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03V-0006tx-RU
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:51 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8I7VR5034928
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 18:36:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Vew//ZNYfaKDUk5FWWsak2YmFpe3/EdujLxbaYIS9AU=; b=c5c11qvp2khS2LNd
 /w+Tpcg56Y9HKFMNobD2uO9Lydkigl/fCjh52M6BMxDwrq2wqXyeN47Tveubu4VZ
 sDsuGZSHRv31E+Ot3rUEoAXrejt3PzmelhLU87li0EGMbUIEQ61rWrw/UKgzHN7c
 UR9O/TDMqkiubZiIHt6aBGoPPbxGJKh+8wb+FmQQd18STqm3KVU3EZZVGhbYs+2G
 abB5Hz5wpbO9R/V4QEGBsQ+Ovq9KLo/Prolanlg7DkNssOUPa61MEuv5Z4U612T2
 kuniKk9HRRiSHWWDrTJR5rEOe3q2ZO0LmFozUd1+U617lXQ8Q3c8W5zRX++Ru3Kv
 KxC1MA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nagyq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:36:48 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f1f2fafeaso21145385a.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796755008; x=1797359808; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vew//ZNYfaKDUk5FWWsak2YmFpe3/EdujLxbaYIS9AU=;
 b=FkqHRShwNtsV1tZoRfxC2JCDltXKvfH59yzlLCqPN/w/7AxRuXlamIYmBpwKCnldwt
 18yR5EDUhS587zycIgavsmijUBhy5mQy0yul22PvAs2UXYLsVFFJxTPFIlbgz4zG14Hg
 xhejzExxsIEPHMwFWhPZCzhNnvKLnwtqDkQgBr79giwXJvfpMRt50wCqXoxAnXL8ojlA
 15iuT5hChsg6cG17hHQ4a64nVlYXUuv0UjhmK5szHP6zgmKKTaz8oVtqK4tujav32/JZ
 DnwDM2dkgNGCiio9s2JbSh5agW0KBDBWshnqKKHzCAkPdxhCHmdQGtgnQsY3lmG//faw
 Smzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796755008; x=1797359808;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Vew//ZNYfaKDUk5FWWsak2YmFpe3/EdujLxbaYIS9AU=;
 b=D94UKXjeBDsUdzPzhz1FLgNE/l9N7xR7xKKyTklPUDo9bkp9477NZxWfrt6nW/lsKq
 +d49dy2Ag69xdj+VK+ZtOUd/mawH2eUWOhzRFLO82fPwpWq68G0B+gDWG5erd4P5XTn8
 FVWEsRyMXbSi8XApsQM6c6DhXb2VjBoQCKq9pIKYJv8mYaEn8qtxUHUpsXUpLyutHu1i
 N2YI9G9CDzt29XRqnizGimthsM1eS4/68eRBjOO6zCIx6S87carg6tGrQomTqzLV2WRX
 rTMUD1CdEUyNWKnsoPo+osb1p+OCjQYCjZ0Pt5o6oRRaX/GKIMRchO9qj6C5KIsOwMzQ
 +dRQ==
X-Gm-Message-State: APuU4Z+7jmBkf1j8TrnbgIyPoAsxOKMJzA3foDrIpart8MLpddFReCL6
 ltIOUUN6Jsg+fDnCJFw2wwXUnvCUkO5/dOWCG0dKlth14C9/RB5uBa7m2TBuFT1qmQhrDA9kgZH
 X1px+EGduFDqCgTRiilR486A/ctXA+CwNHNkL8cdpy1X0xqEm3Du8hJFHTgiuAMwbVtFk
X-Gm-Gg: AZFdTZf/3Ej9GWOn7ndiROarjJnqBJsIWTuHoZJfspSOTN89O7gCiX3WkadFeVyOLKp
 OcviwM5RJsNujyb730gJpWA5eJrTgqPUwjkYMlgPOg3O1yb7i39fP+FCBSgQHtk+nkBWAtPHEBh
 0C/Rm61CfFogvbOBPA8sGp9CPFyULuiGw7+jLrJAkmhHdy1NIqsBm7KF1bOhhUYfrMBme2bvNsU
 NFe3TYyYxT1Rmm7w08gYpl1bSb20dQ6R+Qoak7Xfj7qs9OUGEYmE/Wss7u9sm7mK9xsgXeM5f9t
 LOaXF7xsYwSYAGuUD5rWVrtDlOyTkHzF3sVZrpndVmMrz7IxTo72cXJvG6v9YKEHdP9PpS5k2EE
 LG4vMRu5GvrlNEBXnPfxZkzF8RQJAdvU2e9x82cEGaVpzRXgRnhpHnMOSJ+HsQ89WOElz/Zkozo
 r9qRL7tBwWrWnLDg==
X-Received: by 2002:a05:620a:170d:b0:93e:acdd:acd9 with SMTP id
 af79cd13be357-94ac2ebf62amr72745185a.7.1796755008001; 
 Tue, 08 Dec 2026 10:36:48 -0800 (PST)
X-Received: by 2002:a05:620a:170d:b0:93e:acdd:acd9 with SMTP id
 af79cd13be357-94ac2ebf62amr72740985a.7.1796755007254; 
 Tue, 08 Dec 2026 10:36:47 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0eca7c2asm3907615e9.7.2026.12.08.10.36.46
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 10:36:46 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 6/9] hw/ufs: Complete rejected query requests with OCS SUCCESS
Date: Tue,  8 Dec 2026 19:36:00 +0100
Message-ID: <20261208183603.93556-7-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208183603.93556-1-philmd@oss.qualcomm.com>
References: <20261208183603.93556-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: _IDZBbrndLlvLIb3qA06fYdlkXglGwBx
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b184e40 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=hD80L64hAAAA:8 a=EUspDBNiAAAA:8 a=LTwVTSIKkV1Jid5qvM8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 cc=bnc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX/RdlSmFYyqjc
 25/d0TxBycPT+99jliTh1e4xft4HO5hnUZMGHoJfbeAQDa80uo9GECcNzRyRV+raAQXAvgZH7NW
 gq8YEqdeNDFk1NKV8pvuSttnqQtFYKY=
X-Proofpoint-GUID: _IDZBbrndLlvLIb3qA06fYdlkXglGwBx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX0CqxUBexc3xl
 7CH8b98B/enj5DrfZfAAfNct3386bI/376CgEuSECL4aWEjdW9DtUeSC+pKW3KaaADgWqfWZ/R4
 TUF8KC3SP+xEQSE1hQ4PLBlcm6os5Mq0rJp+ytBblzBJ/NTYmwlKtOhlFo7WEkN3ccR4vXChnbZ
 XrAxtgYapB2FLe7iqyrAKQ0vkYWatC2SLgkkyAt/mAlXD2/RvAfIQvuI7PJoF/Q/RpVTHUpLu+V
 bglDTrWwAT1fDBATbmxN5pwRy+CHwKmFocITCZP5J9TOGaABnD/Mq5J1AQelzhe6rGv7GCn9zBC
 Vv9bOfrUwMjpwy01NOLw9WJ8V2IdM39gw0PVfCgRpue81tZON0Z9N5w/HWYuF3ttLlXGl93FZcw
 v0/XFsky4Znisz9OWrx7fPz/UFcHuZOUSymIV4CauSqD6UJnJFJgbFCofLIDETc5fOAeuiTnZxj
 GzoNekxJFt6n6dXTWZvpwaaxvaGtN4jOqJT5KIEY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc=bounce route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080067
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nayeon Kim <nayeoni.kim@samsung.com>

When the device rejects a QUERY REQUEST, ufs_exec_query_cmd() puts the
Query Response code in the QUERY RESPONSE UPIU but also returns
UFS_REQUEST_FAIL, so the UTRD OCS becomes INVALID COMMAND TABLE
ATTRIBUTES. A rejected query is a device response, not a host
controller error. UFSHCI states that the QUERY RESPONSE UPIU completes
the request.

A Linux guest reads the Query Response code only when OCS is
SUCCESS, so it sees every rejected query as a transfer error.

Report query failures only in the Query Response field and update the
qtest expectations. The tests still check each Query Response code.

Signed-off-by: Nayeon Kim <nayeoni.kim@samsung.com>
Reviewed-by: Jeuk Kim <jeuk20.kim@samsung.com>
Message-ID: <20261113042310epcms2p7ebd28a583ec7a5b7af016f674d88d63c@epcms2p7>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/ufs/ufs.c           |  3 ---
 tests/qtest/ufs-test.c | 26 +++++++++++++-------------
 2 files changed, 13 insertions(+), 16 deletions(-)

diff --git a/hw/ufs/ufs.c b/hw/ufs/ufs.c
index 3de67831eaeb..6e441b0c8557 100644
--- a/hw/ufs/ufs.c
+++ b/hw/ufs/ufs.c
@@ -2577,9 +2577,6 @@ static UfsReqResult ufs_exec_query_cmd(UfsRequest *req)
                           data_segment_length);
     ufs_build_query_response(req);
 
-    if (status != UFS_QUERY_RESULT_SUCCESS) {
-        return UFS_REQUEST_FAIL;
-    }
     return UFS_REQUEST_SUCCESS;
 }
 
diff --git a/tests/qtest/ufs-test.c b/tests/qtest/ufs-test.c
index 1f86d834ac97..e64954872f6d 100644
--- a/tests/qtest/ufs-test.c
+++ b/tests/qtest/ufs-test.c
@@ -1106,7 +1106,7 @@ static void ufstest_query_flag_request(void *obj, void *data,
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_READ_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_READ_FLAG,
                          UFS_QUERY_FLAG_IDN_PURGE_ENABLE, 0, 0, 0, &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_NOT_READABLE);
 
@@ -1114,7 +1114,7 @@ static void ufstest_query_flag_request(void *obj, void *data,
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_WRITE_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_SET_FLAG,
                          UFS_QUERY_FLAG_IDN_BUSY_RTC, 0, 0, 0, &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_NOT_WRITEABLE);
 
@@ -1206,7 +1206,7 @@ static void ufstest_query_attr_request(void *obj, void *data,
                          UFS_UPIU_QUERY_OPCODE_WRITE_ATTR,
                          UFS_QUERY_ATTR_IDN_ACTIVE_ICC_LVL, 0, 0, 0x10,
                          &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_INVALID_VALUE);
 
@@ -1221,7 +1221,7 @@ static void ufstest_query_attr_request(void *obj, void *data,
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_READ_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_READ_ATTR,
                          UFS_QUERY_ATTR_IDN_SECONDS_PASSED, 0, 0, 0, &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_NOT_READABLE);
 
@@ -1229,7 +1229,7 @@ static void ufstest_query_attr_request(void *obj, void *data,
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_WRITE_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_WRITE_ATTR,
                          UFS_QUERY_ATTR_IDN_POWER_MODE, 0, 0, 0x01, &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_NOT_WRITEABLE);
 
@@ -1391,14 +1391,14 @@ static void ufstest_query_desc_request(void *obj, void *data,
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_READ_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_READ_DESC,
                          UFS_QUERY_DESC_IDN_UNIT, 4, 0, 0, &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_INVALID_INDEX);
 
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_READ_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_READ_DESC,
                          UFS_QUERY_DESC_IDN_STRING, 5, 0, 0, &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_INVALID_INDEX);
 
@@ -1406,14 +1406,14 @@ static void ufstest_query_desc_request(void *obj, void *data,
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_READ_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_READ_DESC,
                          UFS_QUERY_DESC_IDN_DEVICE, 0, 1, 0, &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_INVALID_SELECTOR);
 
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_READ_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_READ_DESC,
                          UFS_QUERY_DESC_IDN_STRING, 0, 1, 0, &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_INVALID_SELECTOR);
 
@@ -1748,19 +1748,19 @@ static void ufstest_hid(void *obj, void *data, QGuestAllocator *alloc)
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_WRITE_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_WRITE_ATTR,
                          UFS_QUERY_ATTR_IDN_HID_AVAIL_SIZE, 0, 0, 0x100, &rsp);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp.header.response, ==, UFS_QUERY_RESULT_NOT_WRITEABLE);
 
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_WRITE_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_WRITE_ATTR,
                          UFS_QUERY_ATTR_IDN_HID_PROG_RATIO, 0, 0, 50, &rsp);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp.header.response, ==, UFS_QUERY_RESULT_NOT_WRITEABLE);
 
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_WRITE_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_WRITE_ATTR,
                          UFS_QUERY_ATTR_IDN_HID_STATE, 0, 0, 0x01, &rsp);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp.header.response, ==, UFS_QUERY_RESULT_NOT_WRITEABLE);
 
     /*
@@ -1769,7 +1769,7 @@ static void ufstest_hid(void *obj, void *data, QGuestAllocator *alloc)
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_WRITE_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_WRITE_ATTR,
                          UFS_QUERY_ATTR_IDN_DEFRAG_OP, 0, 0, 0x03, &rsp);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp.header.response, ==, UFS_QUERY_RESULT_INVALID_VALUE);
 
     /*
-- 
2.55.0


