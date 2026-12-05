Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8871F606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 07:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0LT4lOdr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZkBW-0000h6-HV; Sat, 05 Dec 2026 02:27:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xZkBU-0000fn-2x
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:27:52 -0500
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bogorodskiy@gmail.com>)
 id 1xZkBS-0004Uc-Cb
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 02:27:51 -0500
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6a642495d81so2217688a12.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 23:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796455669; x=1797060469; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fsRPD7Cc+S/296aJvonbzWsh07yAOmWSmVYGCBL5gPw=;
 b=0LT4lOdr6R6lmJvBWw5dQuCRfXmMfYAnqfiDQPuLsSflfUeaAixKPvd/3LZLSGwG6g
 Y9T7zdlHzYY6uJ6Et7oD2Jrg2XefkdDUyLjF3lk0Frqm1V54P157kQeSGgIsd6MS3jcR
 lI4C5xp9MMWZ5vb3XSFMvpyv0IiZ5UL8383BqzD015rb04mgeQ3EJZR6PCXcuAUgT4hF
 PJoumANoL27mwhz9rbCWR00+aWF+9p2QvjD9qS3wuRFZK8AHcRde/h4hJH7eW4LVFBE0
 DG6wcjO0sTw5513AyRuOKezb+IWKJc4C4umIRt9iH4sWwf53HEe7PYVjqHuMWDEmh2YN
 TYWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796455669; x=1797060469;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fsRPD7Cc+S/296aJvonbzWsh07yAOmWSmVYGCBL5gPw=;
 b=NJ04eEug+qW8f+C0bnMJyqEmJOshtTQw2DozqfKXR2M/ciSqBzT8j3z3/6kQNtrnzO
 mTpyShfHFHgDz+YLe+lQoPtrQM3v6k60KzhGyASeXkwWpli14x9NDES4xgUrbuy8JrKu
 eIzmM4u9rw15LW8tYR0a9xOJeBgNMYhGaE9zcHtd3XqnJo9Yzo7Mq6aeHmW86wT8q6yG
 vCPGwh6+okeMwk5+/yXhrEk0yzVxCVsa/VrGFASzMs/7MnRef0ZdBlYTGTuKyDevirnc
 g+tLoPPuh7E/hSvZMxdKU7dHJ8S2CAwp9LKO2Yd6IdFyPZHwMxPwK/Yf3DjKys/DihhC
 Le6A==
X-Gm-Message-State: AB4q+uH3kt82NYW7/f8EigwTIVPguQ8VdbZgQQlV0yO9ahATXKAMnxiC
 Aj0Tad1q1SdUqaVaawt1GjbObhT43gcCXaf7GKjWshhtpD+orn/T2HVHG+iEm7HO
X-Gm-Gg: AZFdTZenABYn6z6pTwUVQBIgBaIDwNB44LFr8GrSVfq6KdAM8rs6nSUWP2zqP07ddmq
 k8BR/Y55LWJWmj5Yw3ZAH1/3srFUB01U5bmegnJyvQp6cg6egSQY715JfqrTjD+nOGREDQZskDk
 q8JOqc6viTjiF+V+3Qi54gDqo0+HcfLnwh1hNSmplNIWL4OqImKbb68LBtZP45jy2z8Qlo4fJ/g
 roOZV/wiL/1w6dMR1uVN6B6YzcYYjELfQJpB2/UB3R64OQuTsbKoTNaPof+5pRNdr/n3Wc3g4q5
 MKqj+l7ReXaRCowctn9tveJqbMhXQGBQApgdUMKsPeLsNBOzgdBG+Y0XK+IyVPbnnb8IWsNYwA5
 1oU3B4ov2azW8HZTnU7qe7VKYxhhkHz1AZxUDyt+FTY6Wp6xyuTWWUZJqxkUEijYLfsyuYz76UW
 8lSCLJpv7ChZeuNtppeiibfzKN2BHo7Q8XvjggkrVe9l1KbS3VzjhHVjwPBCNu0rps/rFKTMi+Y
 ZM/tY4/98iGNNhqtHeovRiTIW3Yr5TbzZB/JoDXS9naJ9VQ5T1J9s1qkmDZOP0OIYz6UZvMPhd0
 S2zCknVFiSbP/WoS/u6yxUkvOPknZtGcx6mlXt4+J3/9UdhlHhImSKnHw/dALtfL55+uAToPEu2
 9w2+4Ndtz0t+WbelgpcMGh2oBeq1R+SV07FtTO2w=
X-Received: by 2002:a05:6402:5418:b0:6b5:817e:4bd5 with SMTP id
 4fb4d7f45d1cf-6bcc192e358mr2780935a12.18.1796455668748; 
 Fri, 04 Dec 2026 23:27:48 -0800 (PST)
Received: from tulp.my.domain
 (2001-1c02-1a15-3000-2727-f7d1-9628-aa81.cable.dynamic.v6.ziggo.nl.
 [2001:1c02:1a15:3000:2727:f7d1:9628:aa81])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbbfe0f76sm1590857a12.18.2026.12.04.23.27.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 23:27:48 -0800 (PST)
From: Roman Bogorodskiy <bogorodskiy@gmail.com>
To: qemu-devel@nongnu.org
Cc: Roman Bogorodskiy <bogorodskiy@gmail.com>,
 Michael Roth <michael.roth@amd.com>,
 Kostiantyn Kostiuk <kkostiuk@redhat.com>
Subject: [PATCH v2 4/5] tests/unit/test-qga: test 'guest-get-disks'
Date: Sat,  5 Dec 2026 08:26:35 +0100
Message-ID: <20261205072637.90459-5-bogorodskiy@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261205072637.90459-1-bogorodskiy@gmail.com>
References: <20261205072637.90459-1-bogorodskiy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::533;
 envelope-from=bogorodskiy@gmail.com; helo=mail-ed1-x533.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test for the 'guest-get-disks' command.
As it's implemented only for CONFIG_WIN32, CONFIG_LIBUDEV,
and CONFIG_FREEBSD, guard the test similarly.

Signed-off-by: Roman Bogorodskiy <bogorodskiy@gmail.com>
---
 tests/unit/test-qga.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/tests/unit/test-qga.c b/tests/unit/test-qga.c
index a8387bd8e8..a8ef6b0e21 100644
--- a/tests/unit/test-qga.c
+++ b/tests/unit/test-qga.c
@@ -1095,6 +1095,30 @@ static void test_qga_guest_get_osinfo(gconstpointer data)
     fixture_tear_down(&fixture, NULL);
 }
 
+#if defined(CONFIG_WIN32) || defined(CONFIG_LIBUDEV) || defined(CONFIG_FREEBSD)
+static void test_qga_get_disks(gconstpointer fix)
+{
+    const TestFixture *fixture = fix;
+    g_autoptr(QDict) ret = NULL;
+    QList *list;
+    const QListEntry *entry;
+
+    ret = qmp_fd(fixture->fd, "{'execute': 'guest-get-disks'}");
+    g_assert_nonnull(ret);
+    qmp_assert_no_error(ret);
+
+    list = qdict_get_qlist(ret, "return");
+    QLIST_FOREACH_ENTRY(list, entry) {
+        QDict *qdict;
+
+        qdict = qobject_to(QDict, entry->value);
+        g_assert(qdict);
+        g_assert_cmpuint(strlen(qdict_get_str(qdict, "name")), >, 0);
+        g_assert_nonnull(qobject_to(QBool, qdict_get(qdict, "partition")));
+    }
+}
+#endif
+
 int main(int argc, char **argv)
 {
     TestFixture fix;
@@ -1158,6 +1182,9 @@ int main(int argc, char **argv)
                          test_qga_guest_get_timezone);
     g_test_add_data_func("/qga/guest-get-users", &fix,
                          test_qga_guest_get_users);
+#if defined(CONFIG_WIN32) || defined(CONFIG_LIBUDEV) || defined(CONFIG_FREEBSD)
+    g_test_add_data_func("/qga/get-disks", &fix, test_qga_get_disks);
+#endif
 
     ret = g_test_run();
 
-- 
2.56.0


