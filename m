Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B347D606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=cGJ+mShY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJMb-0006oI-Hu; Thu, 17 Dec 2026 16:51:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEL4-0006rM-Qq; Thu, 17 Dec 2026 11:28:30 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeEKt-0000BI-2y; Thu, 17 Dec 2026 11:28:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797522942; bh=rDPzWcW0jCsZ0XimOfi6OLgRQ/dCWrS8zMx2C76QnPo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=cGJ+mShY85IsD/HylkWFXptNg/8SWk1CJ59xr03foMQHebc1fKOK1svSo2nuwCmgz
 Xd3TVWPvyZhgYiZA/qYhv7Nn2L/v+gqnWguwFX/lNwpR94tBixJ7iniPZLccaK8HIl
 5JEJibar/gX4z5bpQLzfSqQke8WgQM2Bo4m7HDBAw2wNgBMcSkdosU3SrOW+NZW/Jc
 /XN9OsWxKJiX6L/Aeeh4ST/2Q/FNxKIcT9TWNo1DzthigdMIKaPLAUNGU2TrlR3+aW
 76ibwSKoJjWuu8TuHwlGnIf4xSQjmtVrvA3Nq9t/VliZjYiH+zhHx/is9eNKkuKqjj
 qf7It87spkydA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 1142D1F0A61;
 Thu, 17 Dec 2026 18:55:42 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 0D24647BD2A;
 Thu, 17 Dec 2026 18:55:42 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id E090EF0274; Thu, 17 Dec 2026 18:55:41 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Nayeon Kim <nayeoni.kim@samsung.com>,
 Jeuk Kim <jeuk20.kim@samsung.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 39/52] hw/ufs: Complete rejected query requests with
 OCS SUCCESS
Date: Thu, 17 Dec 2026 18:55:00 +0300
Message-ID: <20261217155527.2551635-39-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
(cherry picked from commit e4724157f016c58af83fa0fc69e8d0a811827b6e)
(Mjt: remove some changes in tests/qtest/ufs-test.c which are not in 10.0.x)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/ufs/ufs.c b/hw/ufs/ufs.c
index 3fd3db10423..1d76b1bcdfe 100644
--- a/hw/ufs/ufs.c
+++ b/hw/ufs/ufs.c
@@ -1620,9 +1620,6 @@ static UfsReqResult ufs_exec_query_cmd(UfsRequest *req)
                           data_segment_length);
     ufs_build_query_response(req);
 
-    if (status != UFS_QUERY_RESULT_SUCCESS) {
-        return UFS_REQUEST_FAIL;
-    }
     return UFS_REQUEST_SUCCESS;
 }
 
diff --git a/tests/qtest/ufs-test.c b/tests/qtest/ufs-test.c
index 95f71a15b17..d35cdd691c6 100644
--- a/tests/qtest/ufs-test.c
+++ b/tests/qtest/ufs-test.c
@@ -1105,7 +1105,7 @@ static void ufstest_query_flag_request(void *obj, void *data,
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_READ_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_READ_FLAG,
                          UFS_QUERY_FLAG_IDN_PURGE_ENABLE, 0, 0, 0, &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_NOT_READABLE);
 
@@ -1113,7 +1113,7 @@ static void ufstest_query_flag_request(void *obj, void *data,
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_WRITE_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_SET_FLAG,
                          UFS_QUERY_FLAG_IDN_BUSY_RTC, 0, 0, 0, &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_NOT_WRITEABLE);
 
@@ -1205,7 +1205,7 @@ static void ufstest_query_attr_request(void *obj, void *data,
                          UFS_UPIU_QUERY_OPCODE_WRITE_ATTR,
                          UFS_QUERY_ATTR_IDN_ACTIVE_ICC_LVL, 0, 0, 0x10,
                          &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_INVALID_VALUE);
 
@@ -1220,7 +1220,7 @@ static void ufstest_query_attr_request(void *obj, void *data,
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_READ_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_READ_ATTR,
                          UFS_QUERY_ATTR_IDN_SECONDS_PASSED, 0, 0, 0, &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_NOT_READABLE);
 
@@ -1228,7 +1228,7 @@ static void ufstest_query_attr_request(void *obj, void *data,
     ocs = ufs_send_query(ufs, UFS_UPIU_QUERY_FUNC_STANDARD_WRITE_REQUEST,
                          UFS_UPIU_QUERY_OPCODE_WRITE_ATTR,
                          UFS_QUERY_ATTR_IDN_POWER_MODE, 0, 0, 0x01, &rsp_upiu);
-    g_assert_cmpuint(ocs, ==, UFS_OCS_INVALID_CMD_TABLE_ATTR);
+    g_assert_cmpuint(ocs, ==, UFS_OCS_SUCCESS);
     g_assert_cmpuint(rsp_upiu.header.response, ==,
                      UFS_QUERY_RESULT_NOT_WRITEABLE);
 
@@ -1390,14 +1390,14 @@ static void ufstest_query_desc_request(void *obj, void *data,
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
 
@@ -1405,14 +1405,14 @@ static void ufstest_query_desc_request(void *obj, void *data,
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
 
-- 
2.47.3


