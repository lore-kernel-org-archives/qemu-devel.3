Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5F4606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TuYvY0Tf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X9ZEFXCG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyFK-0003cJ-6s; Wed, 16 Dec 2026 18:17:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyEp-0003Qj-Qx
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:16:52 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyEn-0001Gs-6u
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:16:47 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK75GY461756
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:16:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Ur/zyS7esQ2
 0FL93506zh7G18/gZzsxpM5yONniuBF4=; b=TuYvY0Tf95ZRIe2VO+vG1gQfFFa
 insW9rn5SDykkppPVO2K2fYw4hf34yl1gDcAGwvOtmtJ1VAs22i7MT059erGeVJZ
 NuXsgCnuYNvrEM+82emUVQUOuQtYO87++NFOpHB6JFdkrgCoutWZP8NTFPAncsUk
 6Ua/WUdB4l7K+N+OGwAWiYqz7gY0J69KVq4l/D58tf+69/xPyu+sM765jG9qT7zd
 id0Rnupp0zaolWC7d4/OF4/fBlI/uaO3J35Jb6YzDeRqRY5RJfOzO0bZTsZ5tUTj
 mzzV6Q9qNaBBRavnsPdSYr4xrjM/UxSR+8oz0jU2leBA/PaduYjjadOEFAw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbhd7a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:16:44 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-382af5cfc58so215428eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463003; x=1798067803; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ur/zyS7esQ20FL93506zh7G18/gZzsxpM5yONniuBF4=;
 b=X9ZEFXCG0Myim5qnd1rh90ZqUhXh+Cv50tBz78Fypm5tkE+RVi9G2jWNef07oqzcKL
 SWIw8oXn1JJGsu8jHGGdZNK3yHhr6u/tRGnwwEJ1E8Nx72Ri2uMWCyGzP5yG8NxSsqqY
 NeaCrghz9jU2g6IRij6zZdeKIhDcmiKKMCFiRYv3ChDgA7gonirTRMq6OoHYiW/9MKa6
 0H3yizYMV5+4WqoUrEj7tW7a++4Uytl8bj7F40c5VXdu4kakqExIu6A3yoGxZ5vOt3hU
 O5sORZWR5cEZ7ChYQ3KuaXGLddw/5osBqDfo89I7/q/wZkWYklLbCBKfXsAtqwyEnfrV
 ACNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463003; x=1798067803;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ur/zyS7esQ20FL93506zh7G18/gZzsxpM5yONniuBF4=;
 b=xN81emcc4IqwSRMI+czVbAyoEruqOEZXzdQi1NofsgniB9WALYcCo5ay0zui1s763U
 DOnaCAxVYEQH5l1Vhvvzpfot7ANPSrEBxNU6RkF61CrmvbiBGYPwD4Vpmdx3iHjhAM6H
 acfFoW9nO79m9aJA6Nt3OPDaRlYqkecPvj7Td6nR8nuofX4R8M05gycpiL2OsYiscmSt
 gTCyFNSS7vsXhyvXE8YbnJnRlFflZMgf5/J+8nYnCasEjeL18OaFHpozwrE1l3mrmu7X
 WXW/v5DpkZa29Unt/neNMPMNDgBLBYLqqtCXzqw99VYlN1ngclciPxkKDLoHL6n7tGfW
 zTvw==
X-Gm-Message-State: AB4q+uHfyCr4HmBWrt+O+iD3IiB1LVhb5C66eYRLwglJ6GqGYkzh3fIU
 UEhqecp4O/1NL7YmXlklG8viGq37Djy2t5ySbumDn9uAhEGCmKUe+Qk389g/cgJdjAuq0/yfge0
 lhn0k8sc7sYmDp8+rf9MnqZBMygUXpO/y9tt/baEyrEEea4KpFmfXV7UrX5OjbOy3cw==
X-Gm-Gg: AZFdTZc+T9W7UnVRGYQFjp8bCiRxcdwbWqMra7ixtXCRauofNSpWV7gRAgo4dUGY27Z
 wcD2IigQD4YlrrR1ZF9MmmMvezZKTG4Y5Ic6DT6bzXxoCJWbb8dkyUFntz2WIyL4tfUEc7UP3dk
 vOl3XaTZt2iIbeEOPbRy2m7W532YCPT8YCMbAHIInkHsY98rFXadJ7GDCf+vwX9dw9/JUie0qh3
 XLS9sMumdM7/AReKiFRRWafXmvX72/ZS3JyiruwPalizm5s2gG3EOXWRh9H0aTLLa0Mz8y53dFS
 BhWuaz8i7R2I93BR89y60C+RwqD5wADzxPTceiF5yvfGt50Vzf71p4vsGjA9onCYt9s5L0nF0Kq
 rYcFl/4/RaRV6xshdzbJRYQV4VxyHg7UNb2M3zhrfcGtRizcnYbVnBEbrPbhgghEbu+AbuNESWw
 jR1fxJ+90oEiLWwoL0oLlqxSf13lH9iHdo6MWKoLyNWNxy
X-Received: by 2002:a05:7300:a14b:b0:35d:4185:5395 with SMTP id
 5a478bee46e88-38a70897751mr121710eec.16.1797463002934; 
 Wed, 16 Dec 2026 15:16:42 -0800 (PST)
X-Received: by 2002:a05:7300:a14b:b0:35d:4185:5395 with SMTP id
 5a478bee46e88-38a70897751mr121672eec.16.1797463002324; 
 Wed, 16 Dec 2026 15:16:42 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a619ea61esm6056965eec.2.2026.12.16.15.16.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:16:41 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org, peter.maydell@linaro.org,
 richard.henderson@linaro.org, pbonzini@redhat.com, stefanha@redhat.com
Cc: pierrick.bouvier@oss.qualcomm.com
Subject: [PULL 1/1] tests/tcg/plugins: fix dangling key and free records in
 insn plugin
Date: Wed, 16 Dec 2026 16:16:26 -0700
Message-ID: <20261216231626.87519-2-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231626.87519-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231626.87519-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: IuRFKwsxZ1gTozJaBN8zv-J7wlfUiLW4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9Bb2foEeGnzd
 C87MAwI+oLUEhQXBKoIKTd+xzyQ4s4/lFd91Myq4mhkgWJ4s5orcZBQ0CDBy0dPtpQELeM4TtSd
 pnDKUqQUhNsePWO1FQXv/hEmLhU8XTw=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b231bdc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=vh9gfy2Zzm4lmulvyeAA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: IuRFKwsxZ1gTozJaBN8zv-J7wlfUiLW4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXwmw0uK+S60kK
 nn0DIgNQHTpUAgzesCjFM2U98Xj/zZRJnrLPLLXtng6CL65+EtxiBVEejpeMOxQ/X8XHuSqV1hO
 k/2yvbCDqrSBU8/CQddbtRaCjmW1Bqs2KEggZ2pp1jaERfgrSQkg2L+EGgjtWFBcP6/LcklSQtn
 RM4TTFvqcl3+EWSuzABi3sIDjRUjkANERRYYMn3JpaPvRBt3V8jcj4Yp+kt35tuDXVYGZAn5nv6
 so8O2rLNubjx6UxZOsy0nkEy7emQiE9th8dTtRCkhBZXAuWfMkPuxC06Ka1+G37yXnMrbeHnx6m
 HHwtGM+f+E8RwZJ/3DYi4esdW4UDU4eQpdUrvozp1v2WXJHuo8ymCXPwET/CTE23pFxeH3HLwLs
 LQVp/DdDP78y3/oeiesuTlwAruLVe0Sp7RBnUDfKykNYdo4ZA1AcLv3w7jw/FWwTpJ9tdE5bpvK
 rxvW93rf1x2YJ2vDtGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

In get_insn_record(), 'str_hash' is declared with g_autofree and passed
directly as the key to g_hash_table_insert(match_insn_records, ...),
where 'match_insn_records' stores the raw key pointer without copying
it. When get_insn_record() returns, g_autofree frees 'str_hash', leaving
a dangling key pointer in 'match_insn_records' for subsequent lookups.

Steal 'str_hash' via g_steal_pointer() when inserting a new record, and
initialize 'match_insn_records' with key and value destroy callbacks so
both keys and Instruction records are freed in plugin_exit().

Fixes: ee3878bda105 ("test/plugins: preserve the instruction record over translations")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Link: https://lore.kernel.org/qemu-devel/20261215070818.2156413-1-liguangshuo@mail.sdu.edu.cn
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 tests/tcg/plugins/insn.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/tests/tcg/plugins/insn.c b/tests/tcg/plugins/insn.c
index 4ab30d6df8c..c42ccdae4dd 100644
--- a/tests/tcg/plugins/insn.c
+++ b/tests/tcg/plugins/insn.c
@@ -47,6 +47,13 @@ typedef struct {
 static GHashTable *match_insn_records;
 static GMutex match_hash_lock;
 
+static void free_insn_record(gpointer data)
+{
+    Instruction *rec = data;
+
+    g_free(rec->disas);
+    g_free(rec);
+}
 
 static Instruction * get_insn_record(const char *disas, uint64_t vaddr, Match *m)
 {
@@ -55,10 +62,6 @@ static Instruction * get_insn_record(const char *disas, uint64_t vaddr, Match *m
 
     g_mutex_lock(&match_hash_lock);
 
-    if (!match_insn_records) {
-        match_insn_records = g_hash_table_new(g_str_hash, g_str_equal);
-    }
-
     record = g_hash_table_lookup(match_insn_records, str_hash);
 
     if (!record) {
@@ -69,7 +72,8 @@ static Instruction * get_insn_record(const char *disas, uint64_t vaddr, Match *m
         record->vaddr = vaddr;
         record->match = m;
 
-        g_hash_table_insert(match_insn_records, str_hash, record);
+        g_hash_table_insert(match_insn_records,
+                            g_steal_pointer(&str_hash), record);
 
         g_string_prepend(ts, "Created record for: ");
         g_string_append(ts, "\n");
@@ -242,6 +246,7 @@ static void plugin_exit(void *p)
         qemu_plugin_scoreboard_free(m->counts);
     }
 
+    g_hash_table_destroy(match_insn_records);
     g_mutex_unlock(&match_hash_lock);
 
     g_array_free(matches, TRUE);
@@ -294,6 +299,8 @@ QEMU_PLUGIN_EXPORT int qemu_plugin_install(qemu_plugin_id_t id,
 
     insn_count = qemu_plugin_scoreboard_u64(
         qemu_plugin_scoreboard_new(sizeof(uint64_t)));
+    match_insn_records = g_hash_table_new_full(g_str_hash, g_str_equal,
+                                               g_free, free_insn_record);
 
     /* Register init, translation block and exit callbacks */
     qemu_plugin_register_vcpu_init_cb(id, vcpu_init, NULL);
-- 
2.47.3


