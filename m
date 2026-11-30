Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46A6606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EurLBBWw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPOG6UAE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9Kv-0008IT-8G; Mon, 30 Nov 2026 16:55:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9Kj-0008AJ-9B
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:51 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9Kg-0000iu-CL
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:48 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQRKY487246
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 C4Q0Rh5UERh0D5OZW29GUS/1qbxDzlY+36Euw6gBjX8=; b=EurLBBWwg+FENQWN
 c2JEntYUEqfMRExNmzjOKiI4bub5itTzI70a7WVH9UJP6ToQo8dPIxFLWdtSlSZG
 SbfLLP60XmHxZvrVxecktSelNCsbVTbd1Def6NeKgRNkkETrmz7GQ24kPGbe746t
 LoVHxZcHkzY3hO0FgQUXPRcmYwuJsFY9jXy++J3iv7Wkzv+gaIlp/MGBfWPi/Z/y
 jH/YNS8VBN4XtlJQ2vtiet0waYwyzCqtlIhm3D38gEBoRy16/VSJ64H+rPlG4CuZ
 PhKw5kcndTRqvc08hOmj3Vl7BLK8zEHdVq5xVoSW5B5vYlK9OLdyaNqIV6huVXTO
 VceRlA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyjj8g-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f2005ce21so1682577185a.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796075683; x=1796680483; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C4Q0Rh5UERh0D5OZW29GUS/1qbxDzlY+36Euw6gBjX8=;
 b=LPOG6UAEVIASybwPAHF1aV1IbnuEmRu3wC8m7psHN8wbv5l90/N8XKW7s6TvMHWIEp
 Xo/DzwC4emvEJd7bep8XvfSY/BCRbUxkMZXq+voWgovkzx6zHiJ/6b9hpEQJBuAjctPL
 UQD2oWCPvFcF0OuJ1lZXXQCMKmbaHl5L14JWRAu8nakOKT5g4onTWJdPsWtLI8fQCDvD
 ZktyAy81f8A6fUnz6D4byWKPz2oljNvHuHwKbFXnASXZ4R7mnXaOXTOdkuZiZ1ouzuFT
 qWR/9v19B8uJMQ2ejcaTZpnKR9HXHO9PPsU1ZwsThHbUzBLfPI5b5N2hkegqS1naIj3U
 NTwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075683; x=1796680483;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C4Q0Rh5UERh0D5OZW29GUS/1qbxDzlY+36Euw6gBjX8=;
 b=resxEoc4JZl5DA9ldjFARAWDeuymKkirZ5sD367vyeX9IYbuYgmdvN5cg+4ve/rvmS
 tseYFwWmuEMXTRBmqmX5oyvwAjtEnSKRW94j7/s5WVDNyjusuS7sO4oHYxieFA+APnPl
 WcamcxL5dF+XlF/5yZPymtGMbiwU4f/wYQSPSnlby/U5JTYNzs3EBl/qjfJ/GATl9fZc
 NhDwPcNYaaG/3H1ieR5HtEzOMcXu5IqHB0Jj9qhtJpbWGrzbFgYnS/iQD4J5BnUz28qh
 yXsVc+Xb6kyaG3dQUK3NPt36zgMkNdDtKskfnpU1ShHTYVcri7DLYr0kP0ZNFtSXVzlj
 9AOw==
X-Gm-Message-State: APuU4Z/ZEAiHXyrLalL7i6U3UKQF3znkYkoTl6Y55E5a/+fmOsNYzDGj
 HFo6B2OZ59dfro/F1JOL7IxmSUFLSiCH/etpJ1qwuCoDDvpUUYiTZRJrMtw5XBlfyEn69OfeIeB
 sWwd5jBBLmi+2gHUDpCXn6BY+qyYxjUwLxeylei3xio7OZSW4xigt7/40/s8BBPdpnw==
X-Gm-Gg: AZFdTZfwqs87j9mq4SEZ93nHCcYJwQ2UhBSeUdNM1T6EI0GUvpk+l+/c1xdSRj9Leiu
 skxHoynEPmSSuEdQRp2QYKNB1ojayaVMtF5oBug1tcN9GOxHGzVNhIM9hRwlGJbkw5F2IcEyPCU
 d8fKLdZTVY/olE0jrKhuTQUUT7XhDgYCkrxWYTkQxjEPPGK+rW+v5Mvv9vo0p0xWzvH1FHzZOrU
 0dZBXALClHhLMB/FrIogtcpA/Z3aALPNBOJYyuUT5CuRdz+B2prNbssjmK6Uduvl69KJYfs5+gE
 FFuEskvRV0N/N9sqdXAJ21qKSwVRvcLWMdLYD9zIUQnKcM5onOt6G/ofbXFc+gD6Qo8fpX0ffUH
 gbS9cMNX9uwmQX/8fsRa0CC5liF+aEMIpJA4QfOmbPnDcJyVKGUmd7/r071vlUwJjdXpqRZabjy
 g/lvowuyUToXeaUuob4I6V1VvTtjw7FZMGpRMKtmAO
X-Received: by 2002:a05:620a:170c:b0:949:7502:696 with SMTP id
 af79cd13be357-949bab33006mr7058837485a.72.1796075683422; 
 Mon, 30 Nov 2026 13:54:43 -0800 (PST)
X-Received: by 2002:a05:620a:170c:b0:949:7502:696 with SMTP id
 af79cd13be357-949bab33006mr7058833485a.72.1796075682904; 
 Mon, 30 Nov 2026 13:54:42 -0800 (PST)
Received: from localhost.localdomain (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4abbd84e661sm62541812f8f.18.2026.11.30.13.54.42
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 13:54:42 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 06/11] hw/i386: Remove the code of the obsolete pc-q35-4.1 and
 pc-i440fx-4.1 machines
Date: Mon, 30 Nov 2026 22:53:55 +0100
Message-ID: <20261130215401.90201-7-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130215401.90201-1-philmd@oss.qualcomm.com>
References: <20261130215401.90201-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX6QOIhvuGgjZJ
 kQtGbXlets5QYcc2wBTrgVIirslCiLkM8Aqr62Uf4zxKNERHwmB4rwKCjOTvVe1Cs3HLOrGKJrl
 v3Iqz6BH2C23DEnCTT0a6OQMtbqRf2/BFQxmH9bPB8uEpRmylCKlIrsAH+1uMi4vbJWWacVl21L
 oZhZoCx0O2HAHnf2UIjlVKieBp05fD6rCaTFvfajH4nZWJ1/Y2T4p07c/Dgr0ihRYAOmnZIX6DB
 W6er6ZHU0sMPvGLmNqS8gqK1GshMD0pKAg9X5miNnTjmt8bx/Ma/Ps5i5zLEAXuApsjeFqbvsaF
 ++sekMIfjpmmXCe1+MOECcZ065yBco5IHZja1AhZLz47x9g/WSz9BKV4wA6eRUZ6YO9va2JYqB9
 K78woNPI53I3VTuaSlW5oCuh2x9pe/QtHteWCWWn2aIbuT9TJN1cLvK8GCtHJhkGoS36IiHUOIY
 HypK/CAB/Pm21p0cyeA==
X-Proofpoint-ORIG-GUID: qQDOuIveruQSpB56w2pH9CxqzDgykHVH
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0df0a4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=a8uB7xTk_4G2XR-kIzsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX+AsylNE2rykx
 RuZLOJtqw0UvnvQgitRdOPurc/hTq3SAvTfEa2RgEVI7nEviUrLrdY2oVWxLDHzaVUy4lSQ0JZz
 GoqqbsgU2x28mTDFzhH+ccMa83V+foE=
X-Proofpoint-GUID: qQDOuIveruQSpB56w2pH9CxqzDgykHVH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300088
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thomas Huth <thuth@redhat.com>

These machines have been disabled already since they are older
than 6 years. Let's clean up the related code now.

Signed-off-by: Thomas Huth <thuth@redhat.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261127144059.278754-2-thuth@redhat.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/i386/pc.h | 3 ---
 hw/i386/pc.c         | 3 ---
 hw/i386/pc_piix.c    | 9 ---------
 hw/i386/pc_q35.c     | 9 ---------
 4 files changed, 24 deletions(-)

diff --git a/include/hw/i386/pc.h b/include/hw/i386/pc.h
index 844ae835784f..4aa5b02fe356 100644
--- a/include/hw/i386/pc.h
+++ b/include/hw/i386/pc.h
@@ -277,9 +277,6 @@ extern const size_t pc_compat_5_0_len;
 extern GlobalProperty pc_compat_4_2[];
 extern const size_t pc_compat_4_2_len;
 
-extern GlobalProperty pc_compat_4_1[];
-extern const size_t pc_compat_4_1_len;
-
 #define DEFINE_PC_MACHINE_EXTENDED(suffix, namestr, initfn, optsfn, issecure) \
     static void pc_machine_##suffix##_class_init(ObjectClass *oc, \
                                                  const void *data) \
diff --git a/hw/i386/pc.c b/hw/i386/pc.c
index 4737eb471c14..d14a82106410 100644
--- a/hw/i386/pc.c
+++ b/hw/i386/pc.c
@@ -182,9 +182,6 @@ GlobalProperty pc_compat_4_2[] = {
 };
 const size_t pc_compat_4_2_len = G_N_ELEMENTS(pc_compat_4_2);
 
-GlobalProperty pc_compat_4_1[] = {};
-const size_t pc_compat_4_1_len = G_N_ELEMENTS(pc_compat_4_1);
-
 /*
  * @PC_FW_DATA:
  * Size of the chunk of memory at the top of RAM for the BIOS ACPI tables
diff --git a/hw/i386/pc_piix.c b/hw/i386/pc_piix.c
index 446590e4e55c..6d04d1c75be7 100644
--- a/hw/i386/pc_piix.c
+++ b/hw/i386/pc_piix.c
@@ -622,15 +622,6 @@ static void pc_i440fx_machine_4_2_options(MachineClass *m)
 
 DEFINE_I440FX_MACHINE(4, 2);
 
-static void pc_i440fx_machine_4_1_options(MachineClass *m)
-{
-    pc_i440fx_machine_4_2_options(m);
-    compat_props_add(m->compat_props, hw_compat_4_1, hw_compat_4_1_len);
-    compat_props_add(m->compat_props, pc_compat_4_1, pc_compat_4_1_len);
-}
-
-DEFINE_I440FX_MACHINE(4, 1);
-
 #ifdef CONFIG_XEN
 static void xenfv_machine_4_2_options(MachineClass *m)
 {
diff --git a/hw/i386/pc_q35.c b/hw/i386/pc_q35.c
index c3ce9c564922..e6a6c711f473 100644
--- a/hw/i386/pc_q35.c
+++ b/hw/i386/pc_q35.c
@@ -598,12 +598,3 @@ static void pc_q35_machine_4_2_options(MachineClass *m)
 }
 
 DEFINE_Q35_MACHINE(4, 2);
-
-static void pc_q35_machine_4_1_options(MachineClass *m)
-{
-    pc_q35_machine_4_2_options(m);
-    compat_props_add(m->compat_props, hw_compat_4_1, hw_compat_4_1_len);
-    compat_props_add(m->compat_props, pc_compat_4_1, pc_compat_4_1_len);
-}
-
-DEFINE_Q35_MACHINE(4, 1);
-- 
2.55.0


