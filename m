Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CF0606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obwyy0Kf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc2sb-0002aW-10; Fri, 11 Dec 2026 10:49:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xc2sZ-0002a2-Ni
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:49:51 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xc2sY-0000hz-63
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:49:51 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b5e015ce05so759923a91.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 07:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797004189; x=1797608989; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Rqy5/3uNLDq04C48ikXBNh8X/VoEGTeqFWIyDA++3tA=;
 b=obwyy0KfSKUr/a46G5KvbD4cbDT4YC/l6tcbzw/QE5eZ3j+JMirU1OjGwbpkrPJlrA
 dOqu/f7CJEgRyNWoTfV7LNXgItDWHYS0+ysN7ykI6k24fxYzKS4pZFqNtudD3Zj4b9eO
 BjoTep9aBEvSMiZYTfCk99mJRP3/IgkOHgazdbAxhaG4UPFt+ZM12ImjKLHerMiG0wkq
 IFDqoF3TB7TeE6/pXhSmRcIuM1p/bLCxYCGCv91VvQvcapKyB79I0yny46V3phbfTOzz
 ETnIxP+38h8ldEquQ0YmD4mobytTP4iXZ7WQKv0xrL0s8/Lnx16lFnJeomyxmFw73sR0
 zLVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797004189; x=1797608989;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Rqy5/3uNLDq04C48ikXBNh8X/VoEGTeqFWIyDA++3tA=;
 b=LNgb9ZBvz3GO3NrL2hU/S2CcYuQMc99In3N9RFjs/3bNcYKAKXyXOJNwu2TRxE+qho
 yBsBR4aYRV4pc2kzusyIKdheVJH48FbupTowkfYSHq1lzseTyaVnEGDI0ICAiI6g4Q76
 rbhymsUDCXLTb/TR0uRItkKSIfEJURRWw5haMBOMPA+m1NVsm3zuALdSONhNnCkxgYwA
 K3YLHRim4T7sYgYC2/s3bwwrW5EWVPxrQPN5GemLbK/6E/SV8rHD8CUnghlPfFTmLBU1
 urt4NDPZyB9SJqqfBhaBlmfDCrycUCraBgjdQFiiGUupcpkk/AIgwe5yo19+PZ7vlCaW
 4xOw==
X-Gm-Message-State: AB4q+uHnOX6upjSqQC4q80JA8myiFEo5tjV0n8Mc4JRhDxrEXHRndZja
 Gtcoqm8jsQTua33hSzFhUtxZ58nYm2RIqIOKTC0UbKrWzd9TAWXzC4phXT9siGdMOOY=
X-Gm-Gg: AZFdTZfs1NaX7pfvvfhWt8qUScxiTSMAZJ+wPlsx3anmRqT1Cv9Urkof6udzAkOHdYe
 kGqQ8hDVGXEDqOV0Fe54sxVtgtPwXRP5Pz6uGoxvL5BgZBORlgfMsTiJ0UUS8zr3K16NA/+Ls2d
 M4ef+h6P+REBdkes6MsyaJFQlq8RFOThVczYFp2zW+cSGNY7yfVR0af+3L8bb4blEhlVcp2lLeu
 ePspfj+HgHth4KTOSFJqx6rHzJY7qaJfVN/IHft9Ny9FvuR3Ns1gA8KmIWJ3sLbgxZfKDDxuLnY
 88adf8Hs2bdIw2pq+7ah/iDCJmXQ3Mkkecf5IooZgumGALPwvfNN8eM+vPcdQhY5Uk7hRMXe6cu
 eQeCmZHGKQSfdfYR4xT7DlU/iPZDLGULOotoqG39UM6hc87EyhB0AyWKiRZ/0nvf9w80A27JOzz
 WEoEa+psQyrrGD432/Rr5fusaflEsFPMPbL2WfEqKuyR/Ox03fDb/64CKNsUWq+VOGyS9NUrxAZ
 gjhX87Wveoh29D5LMe8Y+65fzLPIvkq/qGvFEPKfi4im6wkp9AZJO9UJ5/gwNL32VIoy6uUVxio
 WvueqqlK7e4K83UKGd/AkHmvQuhCmFnZbPdtHCET9s5PB95ew6zkvyIDtsxPLjQ5ptGuqkZSish
 r4QLdl+MZo+dZZJY/ZDIqaMxHzj3mlRDUfeGz1XqCbA1FV1HNi97w
X-Received: by 2002:a17:90b:57c8:b0:3b5:35eb:5e98 with SMTP id
 98e67ed59e1d1-3b8ba1c7320mr2457236a91.6.1797004188576; 
 Fri, 11 Dec 2026 07:49:48 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf05aa35sm4202849a91.8.2026.12.11.07.49.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:49:48 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 15:49:47 +0000
Subject: [PATCH] qapi: Fix memory leak in string_output_set()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-qapi-string-output-leak-v1-1-152d627bab0d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTuJ05QuvIpxUWGEAVJqpzUmh
 LtbYfkW/2+gnIQVbs0GiT+isoYKujTQjT4MjNJXg7kaR4YI3z4Kak4SBlxLjiXjwn5G29reeWe
 ptQy1jolf8j3O98dpLc+Ju/zfwb7/AEqZjkF7AAAA
X-Change-ID: 20261211-qapi-string-output-leak-454d6a64154e
To: qemu-devel@nongnu.org
Cc: Markus Armbruster <armbru@redhat.com>, 
 Michael Roth <michael.roth@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102d.google.com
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

string_output_set() frees the passed string pointer on LM_NONE and LM_STARTED, but leaks it on LM_IN_PROGRESS and LM_END. Free it in all list states and cover strList in test-string-output-visitor.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 qapi/string-output-visitor.c            |  3 ++-
 tests/unit/test-string-output-visitor.c | 26 ++++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/qapi/string-output-visitor.c b/qapi/string-output-visitor.c
index 5115536b15..3fd8303f75 100644
--- a/qapi/string-output-visitor.c
+++ b/qapi/string-output-visitor.c
@@ -84,7 +84,6 @@ static void string_output_set(StringOutputVisitor *sov, char *string)
             g_string_free(sov->string, true);
         }
         sov->string = g_string_new(string);
-        g_free(string);
         break;
 
     case LM_IN_PROGRESS:
@@ -96,6 +95,8 @@ static void string_output_set(StringOutputVisitor *sov, char *string)
     default:
         abort();
     }
+
+    g_free(string);
 }
 
 static void string_output_append(StringOutputVisitor *sov, int64_t a)
diff --git a/tests/unit/test-string-output-visitor.c b/tests/unit/test-string-output-visitor.c
index 7ef305361e..405e758cb1 100644
--- a/tests/unit/test-string-output-visitor.c
+++ b/tests/unit/test-string-output-visitor.c
@@ -153,6 +153,28 @@ static void test_visitor_out_string(TestOutputVisitorData *data,
     }
 }
 
+static void test_visitor_out_strList(TestOutputVisitorData *data,
+                                     const void *unused)
+{
+    const char *value[] = { "alpha", "beta", "gamma" };
+    strList *list = NULL, **tail = &list;
+    char *str;
+
+    for (size_t i = 0; i < ARRAY_SIZE(value); i++) {
+        QAPI_LIST_APPEND(tail, g_strdup(value[i]));
+    }
+
+    visit_type_strList(data->ov, NULL, &list, &error_abort);
+
+    str = visitor_get(data);
+    if (data->human) {
+        g_assert_cmpstr(str, ==, "\"alpha\", \"beta\", \"gamma\"");
+    } else {
+        g_assert_cmpstr(str, ==, "alpha, beta, gamma");
+    }
+    qapi_free_strList(list);
+}
+
 static void test_visitor_out_no_string(TestOutputVisitorData *data,
                                        const void *unused)
 {
@@ -240,6 +262,10 @@ int main(int argc, char **argv)
                             &out_visitor_data, test_visitor_out_intList, false);
     output_visitor_test_add("/string-visitor/output/intList-human",
                             &out_visitor_data, test_visitor_out_intList, true);
+    output_visitor_test_add("/string-visitor/output/strList",
+                            &out_visitor_data, test_visitor_out_strList, false);
+    output_visitor_test_add("/string-visitor/output/strList-human",
+                            &out_visitor_data, test_visitor_out_strList, true);
 
     g_test_run();
 

---
base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
change-id: 20261211-qapi-string-output-leak-454d6a64154e

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


