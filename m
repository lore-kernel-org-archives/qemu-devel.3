Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06587606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ElY78gzy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaUw-0000ti-RU; Fri, 18 Dec 2026 11:07:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUn-0000so-2E
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:49 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaUk-0008DA-O4
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:07:48 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so15273325e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610065; x=1798214865; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bIi0VZPJgB+dvqW0g65naSVmytXFBnBPxTczh6C8JZE=;
 b=ElY78gzyFoYtLKLFyPxS58xPSLDp8abry5ReWi5s9kmlWs/K73zZBX2KOLwxzuZ/7G
 AvLIIjLlEd/QNeGi9aMjgv4IedIjICk7by0YNWYzrmPuTn4Wj8J//KD0YOaAfW1+Ha18
 P0aRw5cIJRbjEoeR2fmRD/ki1vG0E6Y6vRae1goigczu9CxvqYy2WJcXMk8ZqQldPyJZ
 O+JMBmnP/TtInXZ61R7Yx1iF33gGhTxNatLd15PK/rKBTdbhrS4wGU+99OYXU7ZTXhRJ
 4R4iFwaDNg03EHsWKN16fiHg52wOOFTl3oMJUKFm7mRLQ3rfnjxjhPXYvelcpyxfVuwm
 pxkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610065; x=1798214865;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bIi0VZPJgB+dvqW0g65naSVmytXFBnBPxTczh6C8JZE=;
 b=rbL1YitvJp+YbVKjINXIfrsao6Pw29IPgbBz52YKtpwzlTzogcJQzjspfQP7rB+q6Z
 1Iq9eyaFrlgZXhTVtGAHinpWp2qW1BvMtbN2Jq437PY56rnL/nT1QJW4tFcJ+SZrHqJw
 qGWVFr/ASCXmDBb2XqMJgTDmej2pFxqVzy0aro6IVaujj1LsVr5IYSG+DPqVgsD2FNVe
 eUcuGrO/GwE1ZorGWvwgEdECTUHsF6CZPoJGq61WhhIFCSAuGQ7xMTYLTtwW3e6qGFMG
 KErw3Go1A56+W6s0ce0Hb4Hg/rJ3y6fmWJB1Ej/Np2kmQzW3a3T1OYcJRBCZwz5Q8tSC
 BaEw==
X-Gm-Message-State: AB4q+uFWzmO7jPhQXnLUthh2KS07evIHL4gGUxdd5uHjYbtZ9K//rcLr
 ZxRxLr852p9hwseSaIFq/yPBXSkUdL3LuNgGAlsVw3vVDJvVaq8hc1vgXHXdG+SWDoS+09HAH4I
 tgOnScv4=
X-Gm-Gg: AZFdTZeYMF26LJ0U8Fp2cvx5B57dh5cjwsB4qzwrOhBkR/tn6jOs6ZWmfR81z7Jo4IE
 2CYJP/i0IlqNgZVOvjq41GjKiIUKQLvj8gwp7P2l6EJVVyZaUSiJ70p2NGXCD1j7AKeRI67f+eO
 0Pn6vdTDzZyHWcGurel3cgyfpZBORW1SWOdTGDXR67YmqtQ86+TLSEH4ZUn89q+0M3P0NY10oIj
 x1tQAvk3ff8KWp7oogYKJggsG1nOvkOG33gFFA1bd3WxJES5gQSgExE9KHKmwkvGZiDGJe3E89l
 JlyjdmaylCxIoIFWc9DCMfGYwXwadM+u9fmZQxXLsld8gj8dEzbzwNuMgpOMfyrxt4YGtjiBumc
 9n0YWSm6r/Uu6wnLVIq1aMrEgou17IjMCWqHl7vo4eHP9fU7pD22zttUe/0ELTuU6oSMwTv2oCS
 Ynx9az9sy4Ma8qNM01eO6dkZ+G2534qi8+SkzeNcVwSzPYDUSEO62OuUmYYArQeybFTVzKMIfaI
 jGUn3bVwZdJU6Ykpj845srlq7o0EIkKpW99AqHvhl5nFQ7RINYSuNcx2d/4NPWYBiob8YreBYeM
 Asu+MYAEUePjoEuQkYQABJo9AzhVT+mpgYhXAe1N1Eo3ehwQKClGy/D/Y7ICEZwf+xiPphmxtsc
 TRS0zRgx0K9WMTGE+TK6a7aacb7r/zoG3tCSaAyyWqJay4eFCKDfH0+0=
X-Received: by 2002:a05:600c:c115:b0:4bc:3a74:5cd7 with SMTP id
 5b1f17b1804b1-4bd9e0bf375mr95598635e9.15.1797610065333; 
 Fri, 18 Dec 2026 08:07:45 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.07.44
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:07:44 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 08/42] tests/qtest: Add raw command response helper
Date: Fri, 18 Dec 2026 16:07:02 +0000
Message-ID: <20261218160736.656188-9-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

From: Tao Tang <tangtao1634@phytium.com.cn>

Extract response parsing from qtest_rsp_args() into qtest_rsp_words().
Add qtest_raw_cmd() to send commands and return responses without
requiring an OK status, so callers can inspect ERR and FAIL responses.

Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
Reviewed-by: Fabiano Rosas <farosas@suse.de>
Message-id: 20261115074607.456045-3-tangtao1634@phytium.com.cn
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 tests/qtest/libqtest.h | 13 +++++++++++++
 tests/qtest/libqtest.c | 27 +++++++++++++++++++++++++--
 2 files changed, 38 insertions(+), 2 deletions(-)

diff --git a/tests/qtest/libqtest.h b/tests/qtest/libqtest.h
index 20982d3fe8d..9c17da930e1 100644
--- a/tests/qtest/libqtest.h
+++ b/tests/qtest/libqtest.h
@@ -239,6 +239,19 @@ void qtest_qmp_send(QTestState *s, const char *fmt, ...)
 void qtest_qmp_send_raw(QTestState *s, const char *fmt, ...)
     G_GNUC_PRINTF(2, 3);
 
+/**
+ * qtest_raw_cmd:
+ * @s: #QTestState instance to operate on.
+ * @fmt: raw qtest protocol text to send, formatted like sprintf().
+ *
+ * Sends a raw qtest command and returns the response split on spaces.
+ * The response is not required to start with ``OK``; callers can inspect
+ * ``args[0]`` for ``OK``, ``ERR``, or ``FAIL`` and must free the returned
+ * vector with g_strfreev().
+ */
+gchar **qtest_raw_cmd(QTestState *s, const char *fmt, ...)
+    G_GNUC_PRINTF(2, 3);
+
 /**
  * qtest_socket_server:
  * @socket_path: the UNIX domain socket path
diff --git a/tests/qtest/libqtest.c b/tests/qtest/libqtest.c
index 739ae034178..f870cac340e 100644
--- a/tests/qtest/libqtest.c
+++ b/tests/qtest/libqtest.c
@@ -746,11 +746,10 @@ static GString *qtest_client_socket_recv_line(QTestState *s)
     return line;
 }
 
-static gchar **qtest_rsp_args(QTestState *s, int expected_args)
+static gchar **qtest_rsp_words(QTestState *s)
 {
     GString *line;
     gchar **words;
-    int i;
 
 redo:
     line = s->ops.recv_line(s);
@@ -782,6 +781,15 @@ redo:
     }
 
     g_assert(words[0] != NULL);
+
+    return words;
+}
+
+static gchar **qtest_rsp_args(QTestState *s, int expected_args)
+{
+    gchar **words = qtest_rsp_words(s);
+    int i;
+
     g_assert_cmpstr(words[0], ==, "OK");
 
     for (i = 0; i < expected_args; i++) {
@@ -791,6 +799,21 @@ redo:
     return words;
 }
 
+gchar **qtest_raw_cmd(QTestState *s, const char *fmt, ...)
+{
+    va_list ap;
+    gchar *str;
+
+    va_start(ap, fmt);
+    str = g_strdup_vprintf(fmt, ap);
+    va_end(ap);
+
+    s->ops.send(s, str);
+    g_free(str);
+
+    return qtest_rsp_words(s);
+}
+
 static void qtest_rsp(QTestState *s)
 {
     gchar **words = qtest_rsp_args(s, 0);
-- 
2.43.0


